# Sensor Logger Android 1.72 — Zstandard native JNI static trace

**Status: STATIC CLOSED for the recovered Zstandard TurboModule/JNI path; RUNTIME BYTE-COMPATIBILITY OPEN.**

**Target:** original Android Sensor Logger 1.72 only.  
**Scope:** the native codec used by configuration clipboard export/import. The separate Parquet exporter JNI method is identified but is not analyzed here.

## Executive result

The exact libsensorlogger-parquet.so is packaged in the arm64 ABI split, not in base.apk:

- APK: split_config.arm64_v8a.apk
- Archive member: lib/arm64-v8a/libsensorlogger-parquet.so
- ABI: arm64-v8a
- Size: 594,608 bytes
- SHA-256: 9d0428592fde4933e6db6cc4f1f67e00025efc5d593692c23ff855113d5f13fd

The six-APK exact-filename scan is retained in original-apk-1.72/native-smali/zstd/native-libraries/. It found the library once in the arm64 split and no matching entry in base.apk or the language/density splits.

ELF inspection identifies an ELF64 little-endian AArch64 Android shared object, built with NDK r27b for Android 21. It is stripped, but its dynamic symbol table retains the two Zstandard JNI entry points:

| Exported JNI method | ELF address | Size |
|---|---:|---:|
| Java_com_reactlibrary_ZstdModule_nativeCompress | 0x121d8 | 628 bytes |
| Java_com_reactlibrary_ZstdModule_nativeDecompress | 0x1244c | 720 bytes |

The same library exports the separate Java_com_reactlibrary_ParquetExporter_nativeExport method. Its DT_NEEDED entries include libz.so, libm.so, libdl.so and libc.so; there is no separate libzstd.so dependency. The Zstandard implementation is therefore present inside this shared object rather than loaded through a separately named Zstd shared library.

## 1. Java/Kotlin TurboModule boundary

ZstdModule loads sensorlogger-parquet through System.loadLibrary. Its TurboModule name is BackgroundSensorsZstd. NativeZstdSpec declares synchronous methods:

- compress(String, double): WritableArray
- decompress(ReadableArray): String

The concrete bridge in ZstdModule.smali performs these conversions:

### Compression bridge

1. Converts the input JavaScript string to bytes using the module's selected Charset.
2. Converts the double compression level to an integer with double-to-int (truncation toward zero).
3. Calls native nativeCompress(byte[], int).
4. Converts each returned signed Java byte to an unsigned integer (byte & 0xff) and pushes it into a WritableArray.

### Decompression bridge

1. Returns an empty string immediately when the incoming ReadableArray has length zero; it does not call native decompression for this case.
2. Converts each array integer to a Java byte.
3. Calls native nativeDecompress(byte[]).
4. Builds the result string from the returned bytes using the same Charset.

The native calls are synchronous, and the inspected bridge methods contain no local catch/translation block around them. A native exception therefore propagates through the TurboModule call rather than being converted by this class into an empty/default payload.

## 2. Native compression

**Entry point:** Java_com_reactlibrary_ZstdModule_nativeCompress at 0x121d8.

The AArch64 JNI arguments are the usual JNIEnv*, receiver, input jbyteArray, and compression-level integer. The wrapper's recovered control flow is:

1. Check the input array for null. A null array raises java.lang.IllegalArgumentException with ZSTD input bytes are null.
2. Call GetArrayLength. For non-empty input, call GetByteArrayElements; if the input is empty, the wrapper skips byte acquisition and still proceeds through the zero-length compression path.
3. Call the internal bound helper at 0x39370. Its arithmetic matches the Zstandard compressBound contract: it adds the source size, the sourceSize >> 8 allowance and the small-input adjustment. It returns the Zstandard error sentinel for an overflowing/unrepresentable bound. The wrapper rejects that result with java.lang.IllegalArgumentException and ZSTD output is too large.
4. Allocate the calculated output capacity with malloc. Failure raises java.lang.OutOfMemoryError with Could not allocate ZSTD output.
5. Call the internal compression wrapper at 0x3c0d0. It initializes the internal compression context and calls the helper at 0x3be4c with the equivalent argument layout:
   - compression context;
   - destination pointer and destination capacity;
   - source pointer and source length;
   - null dictionary pointer and zero dictionary length;
   - requested compression level.

   The level received from Java/Kotlin is therefore consumed by the native compression path; it is not merely accepted and discarded. No dictionary is supplied by this wrapper.
6. Call the Zstandard error predicate at 0x34d5c (ZSTD_isError-equivalent). On codec error, call the error-name helper at 0x34d68 (ZSTD_getErrorName-equivalent), then raise java.lang.IllegalArgumentException using that native error-name string.
7. On success, allocate a Java byte[] sized to the actual compressed result, copy the compressed bytes with SetByteArrayRegion, free the native output buffer, and return the array. The acquired source bytes are released with JNI mode 2 (JNI_ABORT), because the input is not modified.

The compressed output is the native Zstandard frame returned by the internal compressor. This path does not apply a second native application-level envelope. The outer application layer subsequently converts bytes to Base64 and adds the sensorlogger://config/ scheme prefix.

## 3. Native decompression

**Entry point:** Java_com_reactlibrary_ZstdModule_nativeDecompress at 0x1244c.

The wrapper:

1. Rejects a null input array with java.lang.IllegalArgumentException and ZSTD input array is null.
2. Reads the array length and acquires its bytes.
3. Calls the internal frame-content-size helper at 0x87b04, which follows the ZSTD_getFrameContentSize contract. The wrapper rejects both special sentinel results: invalid frame (ZSTD_CONTENTSIZE_ERROR) and unknown original content size (ZSTD_CONTENTSIZE_UNKNOWN). It raises java.lang.IllegalArgumentException with Invalid ZSTD frame or original size is unknown.
4. Rejects an output size whose high-bit/range check indicates it cannot be represented safely by the wrapper. It raises java.lang.IllegalArgumentException with ZSTD output is too large.
5. Allocates a destination buffer using the declared frame content size. A failed allocation raises java.lang.OutOfMemoryError with Could not allocate ZSTD output.
6. Calls the internal decompression context/helper path at 0x883a4. That routine creates and initializes its decoder context, performs the decompression, and destroys/frees the context before returning.
7. Checks the returned value using the Zstandard error predicate. A codec error is converted to the native error-name string and raised as java.lang.IllegalArgumentException.
8. Compares the actual decompressed byte count with the frame-declared content size. A mismatch raises java.lang.IllegalArgumentException with ZSTD output size mismatch.
9. On success, creates a Java byte[] of exactly the declared size, copies the decompressed bytes, frees the native output buffer, releases the acquired input bytes with JNI_ABORT, and returns the byte array.

**Compatibility consequence:** this implementation needs the original uncompressed size in the Zstandard frame header. It does not use a streaming/unknown-size fallback in this bridge. Frames for which ZSTD_getFrameContentSize reports unknown size are rejected before decompression.

The Java/Kotlin bridge has a separate empty-array shortcut: an empty ReadableArray returns an empty string without invoking this native method.

## 4. Native error and exception mapping

The strings were resolved by ELF file offset using strings -a -t x; their callsites are visible in the JNI wrapper disassembly.

| Condition | Java exception class | Message / behavior |
|---|---|---|
| Compression input array null | java.lang.IllegalArgumentException | ZSTD input bytes are null |
| Compression bound overflow / too large | java.lang.IllegalArgumentException | ZSTD output is too large |
| Compression malloc failure | java.lang.OutOfMemoryError | Could not allocate ZSTD output |
| Compression Zstd codec error | java.lang.IllegalArgumentException | Native Zstandard error-name string |
| Decompression input array null | java.lang.IllegalArgumentException | ZSTD input array is null |
| Invalid frame or unknown content size | java.lang.IllegalArgumentException | Invalid ZSTD frame or original size is unknown |
| Declared output size not safely representable | java.lang.IllegalArgumentException | ZSTD output is too large |
| Decompression output malloc failure | java.lang.OutOfMemoryError | Could not allocate ZSTD output |
| Decompression Zstd codec error | java.lang.IllegalArgumentException | Native Zstandard error-name string |
| Actual output length differs from frame size | java.lang.IllegalArgumentException | ZSTD output size mismatch |

These are explicit native exception paths. The TurboModule bridge does not catch them locally.

## 5. Reproducible evidence

- Exact all-APK extractor: extract_zstd_native_library_1_72.py
- Exact library manifest: original-apk-1.72/native-smali/zstd/native-libraries/exact-library-manifest.tsv
- Six-APK scan inventory: original-apk-1.72/native-smali/zstd/native-libraries/apk-scan-manifest.tsv
- ELF header, dependencies, dynamic symbols, JNI/error strings with offsets and AArch64 disassembly: original-apk-1.72/native-smali/zstd/native-libraries/elf-analysis/arm64-v8a_split_config.arm64_v8a_libsensorlogger-parquet.so.txt
- Java/Kotlin wrapper: original-apk-1.72/native-smali/zstd/smali/com/reactlibrary/ZstdModule.smali
- TurboModule spec: original-apk-1.72/native-smali/zstd/smali/com/reactlibrary/NativeZstdSpec.smali
- Reproducible extraction/disassembly workflow: .github/workflows/extract-native-acquisition.yml
- Successful exact extraction and JNI disassembly: GitHub Actions run #192 (https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52575187816)

## 6. Remaining runtime boundary

Static native implementation recovery is closed for the two configuration-codec JNI entry points. The following still require an original app/device payload or equivalent captured artifact:

- Capture an original clipboard export and retain the exact sensorlogger://config/ payload.
- Decode it independently and verify the frame's declared content size, decompressed bytes, JSON bytes and Charset behavior.
- Re-export an equivalent configuration and compare compressed bytes separately from semantic JSON equality; compression output can vary with compressor/version/level even when decompressed content is identical.
- Import the captured payload in the original app, verify the resulting local settings state, and verify persistence after app restart.
- Record malformed-frame, corrupt-data and native-allocation behavior only through controlled tests; do not infer user-visible UI messaging from the native exception strings alone.

No original-device runtime fixture or clipboard payload round-trip is claimed by this report.
