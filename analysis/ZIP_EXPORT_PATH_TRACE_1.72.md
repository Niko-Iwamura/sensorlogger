# Sensor Logger Android 1.72 — ZIP export path trace

Inputs: checked-in 1.72 Hermes pseudo-source, raw HBC disassembly, and HBC parser output.
The pseudo-source is reconstructed output, not original JavaScript. Raw HBC instruction operands are the primary evidence for call/closure flow.

## Verified seed function map

- Function #15492: => [Function #15492 processQueue of 32 bytes]: 1 params @ offset 0x00604b7f
- Function #15493: => [Function #15493 queueExportTask of 40 bytes]: 2 params @ offset 0x00604b9f
- Function #18497: => [Function #18497 zip of 356 bytes]: 3 params @ offset 0x0063fc68
- Function #34916: => [Function #34916 ?anon_2_prepareExport of 755 bytes]: 7 params @ offset 0x00876158
- Function #37753: => [Function #37753  of 32 bytes]: 2 params @ offset 0x008f06c2
- Function #39957: => [Function #39957 ?anon_0_ of 24 bytes]: 1 params @ offset 0x009358b5

## Nested function graph

Extracted 15 functions total (seed count 6; bounded descendants up to 36).
Each CreateClosure operand in a selected body is listed under its parent. Descendant functions are included so the per-record worker and queued ZIP task are not guessed from decompiler labels.

### Function #15492

Parser record: => [Function #15492 processQueue of 32 bytes]: 1 params @ offset 0x00604b7f

CreateClosure/CreateGenerator function references:
- line 637296: function #26217 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 26217>  # Function: [#26217 ?anon_0_processQueue of 24 bytes]: 1 params @ offset 0x0073cc1a

~~~text
=> [Async function #15492 "processQueue" of 32 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x00604b7f

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 2>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 2>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 2>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 2, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 26217>  # Function: [#26217 ?anon_0_processQueue of 24 bytes]: 1 params @ offset 0x0073cc1a
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 2, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 2>


===============

~~~

### Function #15493

Parser record: => [Function #15493 queueExportTask of 40 bytes]: 2 params @ offset 0x00604b9f

CreateClosure/CreateGenerator function references:
- line 637314: function #26218 — ==> 00000016: <CreateClosure>: <Reg8: 3, Reg8: 0, function_id: 26218>  # Function: [#26218  of 60 bytes]: 3 params @ offset 0x0073cc32

~~~text
=> [Function #15493 "queueExportTask" of 40 bytes]: 2 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x00604b9f

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 0, UInt8: 1>
==> 00000003: <LoadParam>: <Reg8: 1, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 0, UInt8: 0, Reg8: 1>
==> 0000000a: <GetGlobalObject>: <Reg8: 1>
==> 0000000c: <TryGetById>: <Reg8: 2, Reg8: 1, UInt8: 0, string_id: 44>  # String: 'Promise' (Identifier)
==> 00000012: <CreateThisForNew>: <Reg8: 1, Reg8: 2, UInt8: 1>
==> 00000016: <CreateClosure>: <Reg8: 3, Reg8: 0, function_id: 26218>  # Function: [#26218  of 60 bytes]: 3 params @ offset 0x0073cc32
==> 0000001b: <Mov>: <Reg8: 4, Reg8: 1>
==> 0000001e: <Construct>: <Reg8: 0, Reg8: 2, UInt8: 2>
==> 00000022: <SelectObject>: <Reg8: 0, Reg8: 1, Reg8: 0>
==> 00000026: <Ret>: <Reg8: 0>


===============

~~~

### Function #18497

Parser record: => [Function #18497 zip of 356 bytes]: 3 params @ offset 0x0063fc68

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #18497 "zip" of 356 bytes]: 3 params, frame size=23, strict=1, exc handler=0, debug info=0  @ offset 0x0063fc68

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 3, UInt8: 0>
==> 00000003: <LoadParam>: <Reg8: 7, UInt8: 3>
==> 00000006: <LoadConstUndefined>: <Reg8: 1>
==> 00000008: <JStrictNotEqual>: <Addr8: 8, Reg8: 7, Reg8: 1>  # Address: 00000010
==> 0000000c: <LoadFromEnvironment>: <Reg8: 7, Reg8: 3, UInt8: 5>
==> 00000010: <LoadFromEnvironment>: <Reg8: 2, Reg8: 3, UInt8: 1>
==> 00000014: <JmpTrue>: <Addr8: 114, Reg8: 2>  # Address: 00000086
==> 00000017: <LoadFromEnvironment>: <Reg8: 2, Reg8: 3, UInt8: 0>
==> 0000001b: <GetById>: <Reg8: 6, Reg8: 2, UInt8: 0, string_id: 43604>  # String: 'TurboModuleRegistry' (Identifier)
==> 00000021: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 1, string_id: 161>  # String: 'get' (Identifier)
==> 00000026: <LoadConstString>: <Reg8: 4, string_id: 59292>  # String: 'RNZipArchive' (Identifier)
==> 0000002a: <Call2>: <Reg8: 4, Reg8: 5, Reg8: 6, Reg8: 4>
==> 0000002f: <StoreToEnvironment>: <Reg8: 3, UInt8: 1, Reg8: 4>
==> 00000033: <JmpTrue>: <Addr8: 22, Reg8: 4>  # Address: 00000049
==> 00000036: <GetById>: <Reg8: 5, Reg8: 2, UInt8: 2, string_id: 49946>  # String: 'NativeModules' (Identifier)
==> 0000003c: <GetById>: <Reg8: 5, Reg8: 5, UInt8: 3, string_id: 59292>  # String: 'RNZipArchive' (Identifier)
==> 00000042: <StoreToEnvironment>: <Reg8: 3, UInt8: 1, Reg8: 5>
==> 00000046: <Mov>: <Reg8: 4, Reg8: 5>
==> 00000049: <JmpTrue>: <Addr8: 32, Reg8: 4>  # Address: 00000069
==> 0000004c: <GetGlobalObject>: <Reg8: 4>
==> 0000004e: <TryGetById>: <Reg8: 6, Reg8: 4, UInt8: 4, string_id: 15>  # String: 'Error' (Identifier)
==> 00000054: <CreateThisForNew>: <Reg8: 5, Reg8: 6, UInt8: 5>
==> 00000058: <LoadConstString>: <Reg8: 14, string_id: 19866>  # String: 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0' (String)
==> 0000005c: <Mov>: <Reg8: 15, Reg8: 5>
==> 0000005f: <Construct>: <Reg8: 4, Reg8: 6, UInt8: 2>
==> 00000063: <SelectObject>: <Reg8: 4, Reg8: 5, Reg8: 4>
==> 00000067: <Throw>: <Reg8: 4>
==> 00000069: <GetById>: <Reg8: 5, Reg8: 2, UInt8: 6, string_id: 50597>  # String: 'NativeEventEmitter' (Identifier)
==> 0000006f: <LoadFromEnvironment>: <Reg8: 14, Reg8: 3, UInt8: 1>
==> 00000073: <CreateThisForNew>: <Reg8: 4, Reg8: 5, UInt8: 5>
==> 00000077: <Mov>: <Reg8: 15, Reg8: 4>
==> 0000007a: <Construct>: <Reg8: 2, Reg8: 5, UInt8: 2>
==> 0000007e: <SelectObject>: <Reg8: 2, Reg8: 4, Reg8: 2>
==> 00000082: <StoreToEnvironment>: <Reg8: 3, UInt8: 2, Reg8: 2>
==> 00000086: <LoadParam>: <Reg8: 8, UInt8: 1>
==> 00000089: <LoadParam>: <Reg8: 9, UInt8: 2>
==> 0000008c: <LoadFromEnvironment>: <Reg8: 6, Reg8: 3, UInt8: 1>
==> 00000090: <GetGlobalObject>: <Reg8: 2>
==> 00000092: <TryGetById>: <Reg8: 4, Reg8: 2, UInt8: 7, string_id: 8>  # String: 'Array' (Identifier)
==> 00000098: <GetByIdShort>: <Reg8: 2, Reg8: 4, UInt8: 8, string_id: 71>  # String: 'isArray' (Identifier)
==> 0000009d: <Call2>: <Reg8: 2, Reg8: 2, Reg8: 4, Reg8: 8>
==> 000000a2: <JmpTrue>: <Addr8: 116, Reg8: 2>  # Address: 00000116
==> 000000a5: <GetById>: <Reg8: 5, Reg8: 6, UInt8: 9, string_id: 52483>  # String: 'zipFolder' (Identifier)
==> 000000ab: <LoadFromEnvironment>: <Reg8: 2, Reg8: 3, UInt8: 3>
==> 000000af: <JmpTypeOfIs>: <Addr32: 16, Reg8: 2, UInt16: 128>  # Address: 000000bf
==> 000000b7: <LoadConstString>: <Reg8: 14, string_id: 22356>  # String: 'Trying to call a non-function' (String)
==> 000000bb: <CallBuiltin>: <Reg8: 4, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]
==> 000000bf: <GetByIdShort>: <Reg8: 4, Reg8: 8, UInt8: 10, string_id: 229>  # String: 'startsWith' (Identifier)
==> 000000c4: <LoadConstString>: <Reg8: 10, string_id: 5613>  # String: 'file://' (String)
==> 000000c8: <Call2>: <Reg8: 11, Reg8: 4, Reg8: 8, Reg8: 10>
==> 000000cd: <Mov>: <Reg8: 4, Reg8: 8>
==> 000000d0: <JmpFalse>: <Addr8: 16, Reg8: 11>  # Address: 000000e0
==> 000000d3: <GetByIdShort>: <Reg8: 11, Reg8: 8, UInt8: 11, string_id: 225>  # String: 'slice' (Identifier)
==> 000000d8: <LoadConstUInt8>: <Reg8: 0, UInt8: 7>
==> 000000db: <Call2>: <Reg8: 4, Reg8: 11, Reg8: 8, Reg8: 0>
==> 000000e0: <JmpTypeOfIs>: <Addr32: 16, Reg8: 2, UInt16: 128>  # Address: 000000f0
==> 000000e8: <LoadConstString>: <Reg8: 14, string_id: 22356>  # String: 'Trying to call a non-function' (String)
==> 000000ec: <CallBuiltin>: <Reg8: 2, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]
==> 000000f0: <GetByIdShort>: <Reg8: 2, Reg8: 9, UInt8: 10, string_id: 229>  # String: 'startsWith' (Identifier)
==> 000000f5: <Call2>: <Reg8: 10, Reg8: 2, Reg8: 9, Reg8: 10>
==> 000000fa: <Mov>: <Reg8: 2, Reg8: 9>
==> 000000fd: <JmpFalse>: <Addr8: 16, Reg8: 10>  # Address: 0000010d
==> 00000100: <GetByIdShort>: <Reg8: 10, Reg8: 9, UInt8: 11, string_id: 225>  # String: 'slice' (Identifier)
==> 00000105: <LoadConstUInt8>: <Reg8: 0, UInt8: 7>
==> 00000108: <Call2>: <Reg8: 2, Reg8: 10, Reg8: 9, Reg8: 0>
==> 0000010d: <Call4>: <Reg8: 2, Reg8: 5, Reg8: 6, Reg8: 4, Reg8: 2, Reg8: 7>
==> 00000114: <Jmp>: <Addr8: 78>  # Address: 00000162
==> 00000116: <GetById>: <Reg8: 5, Reg8: 6, UInt8: 12, string_id: 43388>  # String: 'zipFiles' (Identifier)
==> 0000011c: <GetByIdShort>: <Reg8: 4, Reg8: 8, UInt8: 13, string_id: 187>  # String: 'map' (Identifier)
==> 00000121: <LoadFromEnvironment>: <Reg8: 3, Reg8: 3, UInt8: 3>
==> 00000125: <Call2>: <Reg8: 4, Reg8: 4, Reg8: 8, Reg8: 3>
==> 0000012a: <JmpTypeOfIs>: <Addr32: 16, Reg8: 3, UInt16: 128>  # Address: 0000013a
==> 00000132: <LoadConstString>: <Reg8: 14, string_id: 22356>  # String: 'Trying to call a non-function' (String)
==> 00000136: <CallBuiltin>: <Reg8: 3, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]
==> 0000013a: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 10, string_id: 229>  # String: 'startsWith' (Identifier)
==> 0000013f: <LoadConstString>: <Reg8: 3, string_id: 5613>  # String: 'file://' (String)
==> 00000143: <Call2>: <Reg8: 8, Reg8: 8, Reg8: 9, Reg8: 3>
==> 00000148: <Mov>: <Reg8: 3, Reg8: 9>
==> 0000014b: <JmpFalse>: <Addr8: 16, Reg8: 8>  # Address: 0000015b
==> 0000014e: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 11, string_id: 225>  # String: 'slice' (Identifier)
==> 00000153: <LoadConstUInt8>: <Reg8: 0, UInt8: 7>
==> 00000156: <Call2>: <Reg8: 3, Reg8: 8, Reg8: 9, Reg8: 0>
==> 0000015b: <Call4>: <Reg8: 2, Reg8: 5, Reg8: 6, Reg8: 4, Reg8: 3, Reg8: 7>
==> 00000162: <Ret>: <Reg8: 2>


===============

~~~

### Function #26217

Parser record: => [Function #26217 ?anon_0_processQueue of 24 bytes]: 1 params @ offset 0x0073cc1a

CreateClosure/CreateGenerator function references:
- line 1045849: function #32877 — ==> 00000011: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 32877>  # Function: [#32877 ?anon_0_processQueue of 492 bytes]: 1 params @ offset 0x0083a29f

~~~text
=> [Generator function #26217 "?anon_0_processQueue" of 24 bytes]: 1 params, frame size=2, strict=1, exc handler=0, debug info=0  @ offset 0x0073cc1a

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 6>
==> 00000003: <LoadConstZero>: <Reg8: 0>
==> 00000005: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 0>
==> 00000009: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 0000000d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 0>
==> 00000011: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 32877>  # Function: [#32877 ?anon_0_processQueue of 492 bytes]: 1 params @ offset 0x0083a29f
==> 00000016: <Ret>: <Reg8: 1>


===============

~~~

### Function #26218

Parser record: => [Function #26218  of 60 bytes]: 3 params @ offset 0x0073cc32

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #26218 "" of 60 bytes]: 3 params, frame size=15, strict=1, exc handler=0, debug info=0  @ offset 0x0073cc32

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 1>
==> 00000003: <LoadFromEnvironment>: <Reg8: 4, Reg8: 1, UInt8: 26>
==> 00000007: <GetByIdShort>: <Reg8: 3, Reg8: 4, UInt8: 0, string_id: 216>  # String: 'push' (Identifier)
==> 0000000c: <NewObjectWithBuffer>: <Reg8: 2, UInt16: 4849, UInt16: 44266>  # Object: {'task': null, 'resolve': null, 'reject': null}
==> 00000012: <GetParentEnvironment>: <Reg8: 5, UInt8: 0>
==> 00000015: <LoadFromEnvironment>: <Reg8: 5, Reg8: 5, UInt8: 0>
==> 00000019: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 5, UInt8: 0>
==> 0000001d: <LoadParam>: <Reg8: 5, UInt8: 1>
==> 00000020: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 5, UInt8: 1>
==> 00000024: <LoadParam>: <Reg8: 5, UInt8: 2>
==> 00000027: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 5, UInt8: 2>
==> 0000002b: <Call2>: <Reg8: 2, Reg8: 3, Reg8: 4, Reg8: 2>
==> 00000030: <LoadFromEnvironment>: <Reg8: 1, Reg8: 1, UInt8: 28>
==> 00000034: <LoadConstUndefined>: <Reg8: 0>
==> 00000036: <Call1>: <Reg8: 1, Reg8: 1, Reg8: 0>
==> 0000003a: <Ret>: <Reg8: 0>


===============

~~~

### Function #32877

Parser record: => [Function #32877 ?anon_0_processQueue of 492 bytes]: 1 params @ offset 0x0083a29f

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #32877 "?anon_0_processQueue" of 492 bytes]: 1 params, frame size=25, strict=1, exc handler=1, debug info=0  @ offset 0x0083a29f
  [Exception handlers: [start=0x35, end=0x76, target=0x199] [start=0x82, end=0x10c, target=0x199] [start=0x114, end=0x162, target=0x199] [start=0x16e, end=0x175, target=0x199] [start=0x17d, end=0x184, target=0x199] [start=0x190, end=0x199, target=0x199] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 5>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 461, Reg8: 0, Reg8: 4>  # Address: 000001da
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 13, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 00000023: <LoadConstZero>: <Reg8: 12>
==> 00000025: <LoadConstUndefined>: <Reg8: 11>
==> 00000027: <LoadConstFalse>: <Reg8: 10>
==> 00000029: <LoadConstTrue>: <Reg8: 9>
==> 0000002b: <GetParentEnvironment>: <Reg8: 8, UInt8: 1>
==> 0000002e: <JStrictEqualLong>: <Addr32: 398, Reg8: 13, Reg8: 7>  # Address: 000001bc
==> 00000035: <Mov>: <Reg8: 2, Reg8: 4>
==> 00000038: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 4>
==> 0000003c: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 4>
==> 00000040: <JStrictEqual>: <Addr8: 118, Reg8: 12, Reg8: 13>  # Address: 000000b6
==> 00000044: <JStrictEqual>: <Addr8: 71, Reg8: 5, Reg8: 13>  # Address: 0000008b
==> 00000048: <JStrictEqual>: <Addr8: 58, Reg8: 3, Reg8: 5>  # Address: 00000082
==> 0000004c: <JStrictEqual>: <Addr8: 31, Reg8: 3, Reg8: 4>  # Address: 0000006b
==> 00000050: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 0>
==> 00000054: <StoreToEnvironment>: <Reg8: 13, UInt8: 3, Reg8: 0>
==> 00000058: <LoadFromEnvironment>: <Reg8: 14, Reg8: 13, UInt8: 1>
==> 0000005c: <LoadFromEnvironment>: <Reg8: 13, Reg8: 13, UInt8: 3>
==> 00000060: <Call2>: <Reg8: 13, Reg8: 14, Reg8: 11, Reg8: 13>
==> 00000065: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 12>
==> 00000069: <Jmp>: <Addr8: 58>  # Address: 000000a3
==> 0000006b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 12>
==> 0000006f: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000072: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 00000076: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000007c: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 0, UInt8: 0>
==> 00000080: <Ret>: <Reg8: 13>
==> 00000082: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000085: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 00000089: <Throw>: <Reg8: 0>
==> 0000008b: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 0>
==> 0000008f: <LoadFromEnvironment>: <Reg8: 14, Reg8: 1, UInt8: 2>
==> 00000093: <Mov>: <Reg8: 6, Reg8: 14>
==> 00000096: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 12>
==> 0000009a: <LoadFromEnvironment>: <Reg8: 13, Reg8: 13, UInt8: 2>
==> 0000009e: <Call2>: <Reg8: 13, Reg8: 13, Reg8: 11, Reg8: 14>
==> 000000a3: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 1>
==> 000000a7: <LoadFromEnvironment>: <Reg8: 13, Reg8: 13, UInt8: 26>
==> 000000ab: <GetByIdShort>: <Reg8: 13, Reg8: 13, UInt8: 0, string_id: 51>  # String: 'length' (Identifier)
==> 000000b0: <JGreater>: <Addr8: 100, Reg8: 13, Reg8: 12>  # Address: 00000114
==> 000000b4: <Jmp>: <Addr8: 73>  # Address: 000000fd
==> 000000b6: <JStrictEqualLong>: <Addr32: 218, Reg8: 3, Reg8: 5>  # Address: 00000190
==> 000000bd: <JStrictEqualLong>: <Addr32: 192, Reg8: 3, Reg8: 4>  # Address: 0000017d
==> 000000c4: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 8>
==> 000000c8: <CreateTopLevelEnvironment>: <Reg8: 13, UInt32: 4>
==> 000000ce: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 13>
==> 000000d2: <StoreNPToEnvironment>: <Reg8: 13, UInt8: 0, Reg8: 11>
==> 000000d6: <StoreNPToEnvironment>: <Reg8: 13, UInt8: 1, Reg8: 11>
==> 000000da: <StoreNPToEnvironment>: <Reg8: 13, UInt8: 2, Reg8: 11>
==> 000000de: <StoreNPToEnvironment>: <Reg8: 13, UInt8: 3, Reg8: 11>
==> 000000e2: <LoadFromEnvironment>: <Reg8: 13, Reg8: 8, UInt8: 27>
==> 000000e6: <JmpTrueLong>: <Addr32: 136, Reg8: 13>  # Address: 0000016e
==> 000000ec: <StoreNPToEnvironment>: <Reg8: 8, UInt8: 27, Reg8: 9>
==> 000000f0: <LoadFromEnvironment>: <Reg8: 13, Reg8: 8, UInt8: 26>
==> 000000f4: <GetByIdShort>: <Reg8: 13, Reg8: 13, UInt8: 0, string_id: 51>  # String: 'length' (Identifier)
==> 000000f9: <JGreater>: <Addr8: 27, Reg8: 13, Reg8: 12>  # Address: 00000114
==> 000000fd: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 1>
==> 00000101: <StoreNPToEnvironment>: <Reg8: 13, UInt8: 27, Reg8: 10>
==> 00000105: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000108: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 0000010c: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000112: <Ret>: <Reg8: 13>
==> 00000114: <LoadFromEnvironment>: <Reg8: 14, Reg8: 1, UInt8: 0>
==> 00000118: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 1>
==> 0000011c: <LoadFromEnvironment>: <Reg8: 15, Reg8: 13, UInt8: 26>
==> 00000120: <GetById>: <Reg8: 13, Reg8: 15, UInt8: 1, string_id: 44264>  # String: 'shift' (Identifier)
==> 00000126: <Call1>: <Reg8: 13, Reg8: 13, Reg8: 15>
==> 0000012a: <GetById>: <Reg8: 15, Reg8: 13, UInt8: 2, string_id: 43795>  # String: 'task' (Identifier)
==> 00000130: <StoreToEnvironment>: <Reg8: 14, UInt8: 0, Reg8: 15>
==> 00000134: <GetByIdShort>: <Reg8: 15, Reg8: 13, UInt8: 3, string_id: 221>  # String: 'resolve' (Identifier)
==> 00000139: <StoreToEnvironment>: <Reg8: 14, UInt8: 1, Reg8: 15>
==> 0000013d: <GetById>: <Reg8: 13, Reg8: 13, UInt8: 4, string_id: 42705>  # String: 'reject' (Identifier)
==> 00000143: <StoreToEnvironment>: <Reg8: 14, UInt8: 2, Reg8: 13>
==> 00000147: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 0>
==> 0000014b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 5>
==> 0000014f: <LoadFromEnvironment>: <Reg8: 13, Reg8: 13, UInt8: 0>
==> 00000153: <Call1>: <Reg8: 14, Reg8: 13, Reg8: 11>
==> 00000157: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 4>
==> 0000015b: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000015e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 5>
==> 00000162: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000168: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 14, UInt8: 0>
==> 0000016c: <Ret>: <Reg8: 13>
==> 0000016e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000171: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 00000175: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000017b: <Ret>: <Reg8: 13>
==> 0000017d: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000180: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 00000184: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000018a: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 0, UInt8: 0>
==> 0000018e: <Ret>: <Reg8: 13>
==> 00000190: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000193: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 00000197: <Throw>: <Reg8: 0>
==> 00000199: <Catch>: <Reg8: 13>
==> 0000019b: <Mov>: <Reg8: 6, Reg8: 13>
==> 0000019e: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 13>
==> 000001a2: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 3>
==> 000001a6: <JStrictEqual>: <Addr8: 13, Reg8: 12, Reg8: 13>  # Address: 000001b3
==> 000001aa: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 000001ae: <JmpLong>: <Addr32: -377>  # Address: 00000035
==> 000001b3: <Mov>: <Reg8: 2, Reg8: 7>
==> 000001b6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 000001ba: <Throw>: <Reg8: 6>
==> 000001bc: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 000001d8
==> 000001c0: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 000001cc
==> 000001c4: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000001ca: <Ret>: <Reg8: 3>
==> 000001cc: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000001d2: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 000001d6: <Ret>: <Reg8: 3>
==> 000001d8: <Throw>: <Reg8: 0>
==> 000001da: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 000001dd: <Mov>: <Reg8: 2, Reg8: 0>
==> 000001e0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 000001e4: <LoadConstString>: <Reg8: 16, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 000001e8: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #34916

Parser record: => [Function #34916 ?anon_2_prepareExport of 755 bytes]: 7 params @ offset 0x00876158

CreateClosure/CreateGenerator function references:
- line 1444592: function #37751 — ==> 000001ed: <CreateClosure>: <Reg8: 12, Reg8: 7, function_id: 37751>  # Function: [#37751  of 21 bytes]: 2 params @ offset 0x008f0694
- line 1444599: function #37752 — ==> 00000215: <CreateClosure>: <Reg8: 12, Reg8: 7, function_id: 37752>  # Function: [#37752  of 25 bytes]: 2 params @ offset 0x008f06a9
- line 1444620: function #37753 — ==> 00000273: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 37753>  # Function: [#37753  of 32 bytes]: 2 params @ offset 0x008f06c2

~~~text
=> [Function #34916 "?anon_2_prepareExport" of 755 bytes]: 7 params, frame size=31, strict=1, exc handler=1, debug info=0  @ offset 0x00876158
  [Exception handlers: [start=0x27, end=0xf3, target=0x2b5] [start=0xff, end=0x106, target=0x2b5] [start=0x112, end=0x28d, target=0x2b5] [start=0x299, end=0x2a0, target=0x2b5] [start=0x2ac, end=0x2b5, target=0x2b5] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 9>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 724, Reg8: 0, Reg8: 4>  # Address: 000002e1
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 5, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 6, UInt8: 3>
==> 00000020: <JStrictEqualLong>: <Addr32: 672, Reg8: 5, Reg8: 6>  # Address: 000002c0
==> 00000027: <Mov>: <Reg8: 2, Reg8: 4>
==> 0000002a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 4>
==> 0000002e: <LoadFromEnvironment>: <Reg8: 5, Reg8: 1, UInt8: 8>
==> 00000032: <LoadConstZero>: <Reg8: 7>
==> 00000034: <JStrictEqualLong>: <Addr32: 231, Reg8: 7, Reg8: 5>  # Address: 0000011b
==> 0000003b: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000003e: <JStrictEqualLong>: <Addr32: 212, Reg8: 3, Reg8: 5>  # Address: 00000112
==> 00000045: <JStrictEqualLong>: <Addr32: 186, Reg8: 3, Reg8: 4>  # Address: 000000ff
==> 0000004c: <LoadFromEnvironment>: <Reg8: 5, Reg8: 1, UInt8: 6>
==> 00000050: <LoadFromEnvironment>: <Reg8: 8, Reg8: 1, UInt8: 7>
==> 00000054: <LoadFromEnvironment>: <Reg8: 8, Reg8: 8, UInt8: 5>
==> 00000058: <GetById>: <Reg8: 9, Reg8: 8, UInt8: 0, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
==> 0000005e: <LoadConstString>: <Reg8: 8, string_id: 41337>  # String: 'export' (Identifier)
==> 00000062: <LoadConstUndefined>: <Reg8: 10>
==> 00000064: <Call2>: <Reg8: 8, Reg8: 9, Reg8: 10, Reg8: 8>
==> 00000069: <LoadFromEnvironment>: <Reg8: 9, Reg8: 5, UInt8: 4>
==> 0000006d: <LoadConstFalse>: <Reg8: 8>
==> 0000006f: <Call2>: <Reg8: 8, Reg8: 9, Reg8: 10, Reg8: 8>
==> 00000074: <LoadFromEnvironment>: <Reg8: 5, Reg8: 5, UInt8: 10>
==> 00000078: <GetByIdShort>: <Reg8: 5, Reg8: 5, UInt8: 1, string_id: 51>  # String: 'length' (Identifier)
==> 0000007d: <JNotGreater>: <Addr8: 103, Reg8: 5, Reg8: 7>  # Address: 000000e4
==> 00000081: <LoadFromEnvironment>: <Reg8: 5, Reg8: 1, UInt8: 6>
==> 00000085: <LoadFromEnvironment>: <Reg8: 7, Reg8: 1, UInt8: 7>
==> 00000089: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 10>
==> 0000008d: <GetByIdShort>: <Reg8: 9, Reg8: 8, UInt8: 2, string_id: 0>  # String: 'Alert' (Identifier)
==> 00000092: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 3, string_id: 73>  # String: 'alert' (Identifier)
==> 00000097: <LoadFromEnvironment>: <Reg8: 10, Reg8: 7, UInt8: 28>
==> 0000009b: <GetByIdShort>: <Reg8: 12, Reg8: 10, UInt8: 4, string_id: 166>  # String: 'i18n' (Identifier)
==> 000000a0: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 5, string_id: 2>  # String: 't' (Identifier)
==> 000000a5: <LoadConstString>: <Reg8: 7, string_id: 24627>  # String: 'detailsScreen.alerts.keptAsCsv.title' (String)
==> 000000a9: <Call2>: <Reg8: 7, Reg8: 11, Reg8: 12, Reg8: 7>
==> 000000ae: <GetByIdShort>: <Reg8: 12, Reg8: 10, UInt8: 4, string_id: 166>  # String: 'i18n' (Identifier)
==> 000000b3: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 5, string_id: 2>  # String: 't' (Identifier)
==> 000000b8: <NewObjectWithBuffer>: <Reg8: 10, UInt16: 5774, UInt16: 12859>  # Object: {'files': null}
==> 000000be: <LoadFromEnvironment>: <Reg8: 14, Reg8: 5, UInt8: 10>
==> 000000c2: <GetByIdShort>: <Reg8: 13, Reg8: 14, UInt8: 6, string_id: 181>  # String: 'join' (Identifier)
==> 000000c7: <LoadConstString>: <Reg8: 5, string_id: 41569>  # String: '\n' (Identifier)
==> 000000cb: <Call2>: <Reg8: 5, Reg8: 13, Reg8: 14, Reg8: 5>
==> 000000d0: <PutOwnBySlotIdx>: <Reg8: 10, Reg8: 5, UInt8: 0>
==> 000000d4: <LoadConstString>: <Reg8: 5, string_id: 24626>  # String: 'detailsScreen.alerts.keptAsCsv.message' (String)
==> 000000d8: <Call3>: <Reg8: 5, Reg8: 11, Reg8: 12, Reg8: 5, Reg8: 10>
==> 000000de: <Call3>: <Reg8: 5, Reg8: 8, Reg8: 9, Reg8: 7, Reg8: 5>
==> 000000e4: <LoadFromEnvironment>: <Reg8: 5, Reg8: 1, UInt8: 6>
==> 000000e8: <LoadFromEnvironment>: <Reg8: 7, Reg8: 5, UInt8: 9>
==> 000000ec: <Mov>: <Reg8: 2, Reg8: 6>
==> 000000ef: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 6>
==> 000000f3: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000f9: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 7, UInt8: 0>
==> 000000fd: <Ret>: <Reg8: 5>
==> 000000ff: <Mov>: <Reg8: 2, Reg8: 6>
==> 00000102: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 6>
==> 00000106: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000010c: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 0, UInt8: 0>
==> 00000110: <Ret>: <Reg8: 5>
==> 00000112: <Mov>: <Reg8: 2, Reg8: 6>
==> 00000115: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 6>
==> 00000119: <Throw>: <Reg8: 0>
==> 0000011b: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000011e: <JStrictEqualLong>: <Addr32: 398, Reg8: 3, Reg8: 5>  # Address: 000002ac
==> 00000125: <JStrictEqualLong>: <Addr32: 372, Reg8: 3, Reg8: 4>  # Address: 00000299
==> 0000012c: <GetParentEnvironment>: <Reg8: 8, UInt8: 1>
==> 0000012f: <StoreToEnvironment>: <Reg8: 1, UInt8: 7, Reg8: 8>
==> 00000133: <CreateEnvironment>: <Reg8: 7, Reg8: 8, UInt32: 11>
==> 0000013a: <StoreToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000013e: <LoadFromEnvironment>: <Reg8: 11, Reg8: 1, UInt8: 0>
==> 00000142: <StoreToEnvironment>: <Reg8: 7, UInt8: 0, Reg8: 11>
==> 00000146: <LoadFromEnvironment>: <Reg8: 19, Reg8: 1, UInt8: 1>
==> 0000014a: <StoreToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 19>
==> 0000014e: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 2>
==> 00000152: <StoreToEnvironment>: <Reg8: 7, UInt8: 2, Reg8: 18>
==> 00000156: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 3>
==> 0000015a: <StoreToEnvironment>: <Reg8: 7, UInt8: 3, Reg8: 17>
==> 0000015e: <LoadFromEnvironment>: <Reg8: 10, Reg8: 1, UInt8: 4>
==> 00000162: <StoreToEnvironment>: <Reg8: 7, UInt8: 4, Reg8: 10>
==> 00000166: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 5>
==> 0000016a: <LoadConstUndefined>: <Reg8: 9>
==> 0000016c: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 5, Reg8: 9>
==> 00000170: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 6, Reg8: 9>
==> 00000174: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 7, Reg8: 9>
==> 00000178: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 8, Reg8: 9>
==> 0000017c: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 9, Reg8: 9>
==> 00000180: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 10, Reg8: 9>
==> 00000184: <LoadFromEnvironment>: <Reg8: 16, Reg8: 8, UInt8: 4>
==> 00000188: <GetById>: <Reg8: 15, Reg8: 16, UInt8: 7, string_id: 42213>  # String: 'captureMessage' (Identifier)
==> 0000018e: <NewObjectWithBufferLong>: <Reg8: 14, UInt32: 3055, UInt32: 91780>  # Object: {'level': 'info', 'extra': null}
==> 00000198: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 5773, UInt16: 44517>  # Object: {'deviceId': null, 'customerId': null, 'exportType': null, 'exportName': null, 'agg': null, 'numRecordings': null, 'numRecordingsShared': null}
==> 0000019e: <GetById>: <Reg8: 20, Reg8: 13, UInt8: 8, string_id: 64714>  # String: 'uniqueId' (Identifier)
==> 000001a4: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 20, UInt8: 0>
==> 000001a8: <GetById>: <Reg8: 20, Reg8: 13, UInt8: 9, string_id: 47638>  # String: 'customerId' (Identifier)
==> 000001ae: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 20, UInt8: 1>
==> 000001b2: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 19, UInt8: 2>
==> 000001b6: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 18, UInt8: 3>
==> 000001ba: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 17, UInt8: 4>
==> 000001be: <GetById>: <Reg8: 17, Reg8: 13, UInt8: 10, string_id: 41280>  # String: 'recordings' (Identifier)
==> 000001c4: <GetByIdShort>: <Reg8: 17, Reg8: 17, UInt8: 1, string_id: 51>  # String: 'length' (Identifier)
==> 000001c9: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 17, UInt8: 5>
==> 000001cd: <GetByIdShort>: <Reg8: 17, Reg8: 11, UInt8: 1, string_id: 51>  # String: 'length' (Identifier)
==> 000001d2: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 17, UInt8: 6>
==> 000001d6: <PutOwnBySlotIdx>: <Reg8: 14, Reg8: 12, UInt8: 1>
==> 000001da: <LoadConstString>: <Reg8: 12, string_id: 15326>  # String: 'Exporting recordings' (String)
==> 000001de: <Call3>: <Reg8: 12, Reg8: 15, Reg8: 16, Reg8: 12, Reg8: 14>
==> 000001e4: <LoadFromEnvironment>: <Reg8: 15, Reg8: 8, UInt8: 32>
==> 000001e8: <GetByIdShort>: <Reg8: 14, Reg8: 15, UInt8: 11, string_id: 66>  # String: 'find' (Identifier)
==> 000001ed: <CreateClosure>: <Reg8: 12, Reg8: 7, function_id: 37751>  # Function: [#37751  of 21 bytes]: 2 params @ offset 0x008f0694
==> 000001f2: <Call2>: <Reg8: 12, Reg8: 14, Reg8: 15, Reg8: 12>
==> 000001f7: <GetById>: <Reg8: 15, Reg8: 12, UInt8: 12, string_id: 43421>  # String: 'sequence' (Identifier)
==> 000001fd: <StoreToEnvironment>: <Reg8: 7, UInt8: 5, Reg8: 15>
==> 00000201: <NewArrayWithBufferLong>: <Reg8: 12, UInt16: 3, UInt16: 3, UInt32: 186476>  # Array: ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH']
==> 0000020b: <StoreToEnvironment>: <Reg8: 7, UInt8: 6, Reg8: 12>
==> 0000020f: <GetById>: <Reg8: 14, Reg8: 15, UInt8: 13, string_id: 41025>  # String: 'every' (Identifier)
==> 00000215: <CreateClosure>: <Reg8: 12, Reg8: 7, function_id: 37752>  # Function: [#37752  of 25 bytes]: 2 params @ offset 0x008f06a9
==> 0000021a: <Call2>: <Reg8: 12, Reg8: 14, Reg8: 15, Reg8: 12>
==> 0000021f: <StoreToEnvironment>: <Reg8: 7, UInt8: 7, Reg8: 12>
==> 00000223: <LoadFromEnvironment>: <Reg8: 12, Reg8: 8, UInt8: 18>
==> 00000227: <GetById>: <Reg8: 12, Reg8: 12, UInt8: 14, string_id: 42505>  # String: 'getUniqueDeviceId' (Identifier)
==> 0000022d: <Call2>: <Reg8: 12, Reg8: 12, Reg8: 9, Reg8: 13>
==> 00000232: <StoreToEnvironment>: <Reg8: 7, UInt8: 8, Reg8: 12>
==> 00000236: <LoadFromEnvironment>: <Reg8: 8, Reg8: 8, UInt8: 5>
==> 0000023a: <GetById>: <Reg8: 12, Reg8: 8, UInt8: 15, string_id: 46779>  # String: 'activateKeepAwakeAsync' (Identifier)
==> 00000240: <LoadConstString>: <Reg8: 8, string_id: 41337>  # String: 'export' (Identifier)
==> 00000244: <Call2>: <Reg8: 8, Reg8: 12, Reg8: 9, Reg8: 8>
==> 00000249: <LoadConstTrue>: <Reg8: 8>
==> 0000024b: <Call2>: <Reg8: 8, Reg8: 10, Reg8: 9, Reg8: 8>
==> 00000250: <NewArray>: <Reg8: 8, UInt16: 0>
==> 00000254: <StoreToEnvironment>: <Reg8: 7, UInt8: 9, Reg8: 8>
==> 00000258: <NewArray>: <Reg8: 8, UInt16: 0>
==> 0000025c: <StoreToEnvironment>: <Reg8: 7, UInt8: 10, Reg8: 8>
==> 00000260: <GetGlobalObject>: <Reg8: 8>
==> 00000262: <TryGetById>: <Reg8: 9, Reg8: 8, UInt8: 16, string_id: 44>  # String: 'Promise' (Identifier)
==> 00000268: <GetById>: <Reg8: 8, Reg8: 9, UInt8: 17, string_id: 41101>  # String: 'all' (Identifier)
==> 0000026e: <GetByIdShort>: <Reg8: 10, Reg8: 11, UInt8: 18, string_id: 187>  # String: 'map' (Identifier)
==> 00000273: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 37753>  # Function: [#37753  of 32 bytes]: 2 params @ offset 0x008f06c2
==> 00000278: <Call2>: <Reg8: 7, Reg8: 10, Reg8: 11, Reg8: 7>
==> 0000027d: <Call2>: <Reg8: 7, Reg8: 8, Reg8: 9, Reg8: 7>
==> 00000282: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 5>
==> 00000286: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000289: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 5>
==> 0000028d: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000293: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 7, UInt8: 0>
==> 00000297: <Ret>: <Reg8: 5>
==> 00000299: <Mov>: <Reg8: 2, Reg8: 6>
==> 0000029c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 6>
==> 000002a0: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000002a6: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 0, UInt8: 0>
==> 000002aa: <Ret>: <Reg8: 5>
==> 000002ac: <Mov>: <Reg8: 2, Reg8: 6>
==> 000002af: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 6>
==> 000002b3: <Throw>: <Reg8: 0>
==> 000002b5: <Catch>: <Reg8: 5>
==> 000002b7: <Mov>: <Reg8: 2, Reg8: 6>
==> 000002ba: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 6>
==> 000002be: <Throw>: <Reg8: 5>
==> 000002c0: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 000002c3: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 000002df
==> 000002c7: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 000002d3
==> 000002cb: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000002d1: <Ret>: <Reg8: 3>
==> 000002d3: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000002d9: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 000002dd: <Ret>: <Reg8: 3>
==> 000002df: <Throw>: <Reg8: 0>
==> 000002e1: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 000002e4: <Mov>: <Reg8: 2, Reg8: 0>
==> 000002e7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 0>
==> 000002eb: <LoadConstString>: <Reg8: 22, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 000002ef: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #37751

Parser record: => [Function #37751  of 21 bytes]: 2 params @ offset 0x008f0694

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #37751 "" of 21 bytes]: 2 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x008f0694

Bytecode listing:

==> 00000000: <LoadParam>: <Reg8: 1, UInt8: 1>
==> 00000003: <GetByIdShort>: <Reg8: 2, Reg8: 1, UInt8: 0, string_id: 172>  # String: 'id' (Identifier)
==> 00000008: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000b: <LoadFromEnvironment>: <Reg8: 1, Reg8: 1, UInt8: 2>
==> 0000000f: <StrictEq>: <Reg8: 0, Reg8: 2, Reg8: 1>
==> 00000013: <Ret>: <Reg8: 0>


===============

~~~

### Function #37752

Parser record: => [Function #37752  of 25 bytes]: 2 params @ offset 0x008f06a9

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #37752 "" of 25 bytes]: 2 params, frame size=13, strict=1, exc handler=0, debug info=0  @ offset 0x008f06a9

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 3, Reg8: 1, UInt8: 6>
==> 00000007: <GetByIdShort>: <Reg8: 2, Reg8: 3, UInt8: 0, string_id: 174>  # String: 'includes' (Identifier)
==> 0000000c: <LoadParam>: <Reg8: 1, UInt8: 1>
==> 0000000f: <Call2>: <Reg8: 1, Reg8: 2, Reg8: 3, Reg8: 1>
==> 00000014: <Not>: <Reg8: 0, Reg8: 1>
==> 00000017: <Ret>: <Reg8: 0>


===============

~~~

### Function #37753

Parser record: => [Function #37753  of 32 bytes]: 2 params @ offset 0x008f06c2

CreateClosure/CreateGenerator function references:
- line 1593970: function #39000 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 39000>  # Function: [#39000 ?anon_0_ of 31 bytes]: 2 params @ offset 0x0091953f

~~~text
=> [Async function #37753 "" of 32 bytes]: 2 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x008f06c2

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 39000>  # Function: [#39000 ?anon_0_ of 31 bytes]: 2 params @ offset 0x0091953f
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 1>


===============

~~~

### Function #39000

Parser record: => [Function #39000 ?anon_0_ of 31 bytes]: 2 params @ offset 0x0091953f

CreateClosure/CreateGenerator function references:
- line 1647457: function #39578 — ==> 00000018: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39578>  # Function: [#39578 ?anon_0_ of 926 bytes]: 2 params @ offset 0x00927f7b

~~~text
=> [Generator function #39000 "?anon_0_" of 31 bytes]: 2 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x0091953f

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 7>
==> 00000003: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 2>
==> 0000000a: <LoadConstZero>: <Reg8: 0>
==> 0000000c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 00000010: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 0>
==> 00000014: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 0>
==> 00000018: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39578>  # Function: [#39578 ?anon_0_ of 926 bytes]: 2 params @ offset 0x00927f7b
==> 0000001d: <Ret>: <Reg8: 1>


===============

~~~

### Function #39578

Parser record: => [Function #39578 ?anon_0_ of 926 bytes]: 2 params @ offset 0x00927f7b

CreateClosure/CreateGenerator function references:
- line 1668088: function #39830 — ==> 000001ec: <CreateClosure>: <Reg8: 21, Reg8: 21, function_id: 39830>  # Function: [#39830  of 32 bytes]: 1 params @ offset 0x0093110b

~~~text
=> [Function #39578 "?anon_0_" of 926 bytes]: 2 params, frame size=43, strict=1, exc handler=1, debug info=0  @ offset 0x00927f7b
  [Exception handlers: [start=0x53, end=0xc7, target=0x34b] [start=0xcf, end=0xda, target=0x34b] [start=0xe6, end=0x108, target=0x34b] [start=0x114, end=0x12c, target=0x34b] [start=0x138, end=0x17a, target=0x34b] [start=0x186, end=0x201, target=0x34b] [start=0x20d, end=0x267, target=0x34b] [start=0x26f, end=0x299, target=0x34b] [start=0x2a5, end=0x2ac, target=0x34b] [start=0x2b8, end=0x33f, target=0x34b] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 6>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 895, Reg8: 0, Reg8: 4>  # Address: 0000038c
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 21, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstZero>: <Reg8: 20>
==> 00000022: <GetParentEnvironment>: <Reg8: 19, UInt8: 1>
==> 00000025: <LoadConstUndefined>: <Reg8: 18>
==> 00000027: <GetEnvironment>: <Reg8: 17, Reg8: 19, UInt8: 1>
==> 0000002b: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000002e: <GetGlobalObject>: <Reg8: 16>
==> 00000030: <LoadConstString>: <Reg8: 15, string_id: 5613>  # String: 'file://' (String)
==> 00000034: <LoadConstString>: <Reg8: 14, string_id: 44688>  # String: '.csv' (Identifier)
==> 00000038: <LoadConstString>: <Reg8: 13, string_id: 1146>  # String: '/' (String)
==> 0000003c: <LoadConstString>: <Reg8: 12, string_id: 40566>  # String: '' (Identifier)
==> 00000040: <LoadConstString>: <Reg8: 11, string_id: 1124>  # String: '.tmp' (String)
==> 00000044: <LoadConstUInt8>: <Reg8: 10, UInt8: 5>
==> 00000047: <LoadConstUInt8>: <Reg8: 9, UInt8: 4>
==> 0000004a: <LoadConstNull>: <Reg8: 8>
==> 0000004c: <JStrictEqualLong>: <Addr32: 802, Reg8: 21, Reg8: 7>  # Address: 0000036e
==> 00000053: <Mov>: <Reg8: 2, Reg8: 4>
==> 00000056: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 4>
==> 0000005a: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 5>
==> 0000005e: <JStrictEqualLong>: <Addr32: 611, Reg8: 20, Reg8: 21>  # Address: 000002c1
==> 00000065: <JStrictEqualLong>: <Addr32: 289, Reg8: 5, Reg8: 21>  # Address: 00000186
==> 0000006c: <JStrictEqualLong>: <Addr32: 213, Reg8: 4, Reg8: 21>  # Address: 00000141
==> 00000073: <JStrictEqualLong>: <Addr32: 170, Reg8: 7, Reg8: 21>  # Address: 0000011d
==> 0000007a: <JStrictEqual>: <Addr8: 117, Reg8: 9, Reg8: 21>  # Address: 000000ef
==> 0000007e: <JStrictEqual>: <Addr8: 104, Reg8: 3, Reg8: 5>  # Address: 000000e6
==> 00000082: <JStrictEqual>: <Addr8: 77, Reg8: 3, Reg8: 4>  # Address: 000000cf
==> 00000086: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 20>
==> 0000008a: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 0000008e: <LoadFromEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 2>
==> 00000092: <JEqual>: <Addr8: 46, Reg8: 21, Reg8: 8>  # Address: 000000c0
==> 00000096: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 0000009a: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 2>
==> 0000009e: <LoadFromEnvironment>: <Reg8: 23, Reg8: 22, UInt8: 9>
==> 000000a2: <GetByIdShort>: <Reg8: 22, Reg8: 23, UInt8: 0, string_id: 216>  # String: 'push' (Identifier)
==> 000000a7: <LoadFromEnvironment>: <Reg8: 24, Reg8: 21, UInt8: 2>
==> 000000ab: <TryGetById>: <Reg8: 21, Reg8: 16, UInt8: 1, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 000000b1: <GetByIdShort>: <Reg8: 21, Reg8: 21, UInt8: 2, string_id: 31>  # String: 'concat' (Identifier)
==> 000000b6: <Call2>: <Reg8: 21, Reg8: 21, Reg8: 15, Reg8: 24>
==> 000000bb: <Call2>: <Reg8: 21, Reg8: 22, Reg8: 23, Reg8: 21>
==> 000000c0: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000c3: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000000c7: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000000cd: <Ret>: <Reg8: 21>
==> 000000cf: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 20>
==> 000000d3: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000d6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000000da: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000e0: <PutOwnBySlotIdx>: <Reg8: 21, Reg8: 0, UInt8: 0>
==> 000000e4: <Ret>: <Reg8: 21>
==> 000000e6: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000e9: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000000ed: <Throw>: <Reg8: 0>
==> 000000ef: <JStrictEqual>: <Addr8: 37, Reg8: 3, Reg8: 5>  # Address: 00000114
==> 000000f3: <JStrictEqual>: <Addr8: 14, Reg8: 3, Reg8: 4>  # Address: 00000101
==> 000000f7: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 000000fb: <LoadFromEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 5>
==> 000000ff: <Throw>: <Reg8: 21>
==> 00000101: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000104: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000108: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000010e: <PutOwnBySlotIdx>: <Reg8: 21, Reg8: 0, UInt8: 0>
==> 00000112: <Ret>: <Reg8: 21>
==> 00000114: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000117: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000011b: <Throw>: <Reg8: 0>
==> 0000011d: <JStrictEqual>: <Addr8: 27, Reg8: 3, Reg8: 5>  # Address: 00000138
==> 00000121: <JStrictNotEqual>: <Addr8: 118, Reg8: 3, Reg8: 4>  # Address: 00000197
==> 00000125: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000128: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000012c: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000132: <PutOwnBySlotIdx>: <Reg8: 21, Reg8: 0, UInt8: 0>
==> 00000136: <Ret>: <Reg8: 21>
==> 00000138: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000013b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000013f: <Throw>: <Reg8: 0>
==> 00000141: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 00000145: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 2>
==> 00000149: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 3>
==> 0000014d: <Mov>: <Reg8: 6, Reg8: 23>
==> 00000150: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 20>
==> 00000154: <StoreToEnvironment>: <Reg8: 21, UInt8: 5, Reg8: 23>
==> 00000158: <GetEnvironment>: <Reg8: 22, Reg8: 22, UInt8: 1>
==> 0000015c: <LoadFromEnvironment>: <Reg8: 22, Reg8: 22, UInt8: 21>
==> 00000160: <GetById>: <Reg8: 22, Reg8: 22, UInt8: 3, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 00000166: <LoadFromEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 4>
==> 0000016a: <Call2>: <Reg8: 22, Reg8: 22, Reg8: 18, Reg8: 21>
==> 0000016f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 9>
==> 00000173: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000176: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 0000017a: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000180: <PutOwnBySlotIdx>: <Reg8: 21, Reg8: 22, UInt8: 0>
==> 00000184: <Ret>: <Reg8: 21>
==> 00000186: <JStrictEqualLong>: <Addr32: 306, Reg8: 3, Reg8: 5>  # Address: 000002b8
==> 0000018d: <JStrictEqualLong>: <Addr32: 280, Reg8: 3, Reg8: 4>  # Address: 000002a5
==> 00000194: <JmpTrue>: <Addr8: 121, Reg8: 0>  # Address: 0000020d
==> 00000197: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 1>
==> 0000019b: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 2>
==> 0000019f: <GetEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 1>
==> 000001a3: <LoadFromEnvironment>: <Reg8: 24, Reg8: 21, UInt8: 33>
==> 000001a7: <LoadFromEnvironment>: <Reg8: 21, Reg8: 22, UInt8: 0>
==> 000001ab: <GetByIdShort>: <Reg8: 23, Reg8: 21, UInt8: 4, string_id: 106>  # String: 'path' (Identifier)
==> 000001b0: <TryGetById>: <Reg8: 21, Reg8: 16, UInt8: 1, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 000001b6: <GetByIdShort>: <Reg8: 21, Reg8: 21, UInt8: 2, string_id: 31>  # String: 'concat' (Identifier)
==> 000001bb: <Call4>: <Reg8: 21, Reg8: 21, Reg8: 12, Reg8: 24, Reg8: 13, Reg8: 23>
==> 000001c2: <StoreToEnvironment>: <Reg8: 22, UInt8: 3, Reg8: 21>
==> 000001c6: <LoadFromEnvironment>: <Reg8: 21, Reg8: 22, UInt8: 1>
==> 000001ca: <Add>: <Reg8: 21, Reg8: 21, Reg8: 11>
==> 000001ce: <StoreToEnvironment>: <Reg8: 22, UInt8: 4, Reg8: 21>
==> 000001d2: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 000001d6: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 2>
==> 000001da: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 000001de: <GetEnvironment>: <Reg8: 22, Reg8: 22, UInt8: 1>
==> 000001e2: <LoadFromEnvironment>: <Reg8: 22, Reg8: 22, UInt8: 21>
==> 000001e6: <GetById>: <Reg8: 22, Reg8: 22, UInt8: 5, string_id: 63634>  # String: 'queueExportTask' (Identifier)
==> 000001ec: <CreateClosure>: <Reg8: 21, Reg8: 21, function_id: 39830>  # Function: [#39830  of 32 bytes]: 1 params @ offset 0x0093110b
==> 000001f1: <Call2>: <Reg8: 22, Reg8: 22, Reg8: 18, Reg8: 21>
==> 000001f6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 10>
==> 000001fa: <Mov>: <Reg8: 2, Reg8: 5>
==> 000001fd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 00000201: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000207: <PutOwnBySlotIdx>: <Reg8: 21, Reg8: 22, UInt8: 0>
==> 0000020b: <Ret>: <Reg8: 21>
==> 0000020d: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 2>
==> 00000211: <LoadFromEnvironment>: <Reg8: 22, Reg8: 21, UInt8: 7>
==> 00000215: <JmpTrue>: <Addr8: 90, Reg8: 22>  # Address: 0000026f
==> 00000218: <LoadFromEnvironment>: <Reg8: 22, Reg8: 21, UInt8: 1>
==> 0000021c: <JStrictEqual>: <Addr8: 83, Reg8: 22, Reg8: 14>  # Address: 0000026f
==> 00000220: <LoadFromEnvironment>: <Reg8: 22, Reg8: 21, UInt8: 1>
==> 00000224: <GetEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 1>
==> 00000228: <LoadFromEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 18>
==> 0000022c: <GetById>: <Reg8: 21, Reg8: 21, UInt8: 6, string_id: 54292>  # String: 'PARQUET_FORMAT' (Identifier)
==> 00000232: <JStrictEqual>: <Addr8: 61, Reg8: 22, Reg8: 21>  # Address: 0000026f
==> 00000236: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 0000023a: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 2>
==> 0000023e: <LoadFromEnvironment>: <Reg8: 23, Reg8: 22, UInt8: 9>
==> 00000242: <GetByIdShort>: <Reg8: 22, Reg8: 23, UInt8: 0, string_id: 216>  # String: 'push' (Identifier)
==> 00000247: <LoadFromEnvironment>: <Reg8: 24, Reg8: 21, UInt8: 1>
==> 0000024b: <TryGetById>: <Reg8: 21, Reg8: 16, UInt8: 1, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 00000251: <GetByIdShort>: <Reg8: 21, Reg8: 21, UInt8: 2, string_id: 31>  # String: 'concat' (Identifier)
==> 00000256: <Call2>: <Reg8: 21, Reg8: 21, Reg8: 15, Reg8: 24>
==> 0000025b: <Call2>: <Reg8: 21, Reg8: 22, Reg8: 23, Reg8: 21>
==> 00000260: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000263: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000267: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000026d: <Ret>: <Reg8: 21>
==> 0000026f: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 00000273: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 2>
==> 00000277: <GetEnvironment>: <Reg8: 22, Reg8: 22, UInt8: 1>
==> 0000027b: <LoadFromEnvironment>: <Reg8: 22, Reg8: 22, UInt8: 21>
==> 0000027f: <GetById>: <Reg8: 22, Reg8: 22, UInt8: 3, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 00000285: <LoadFromEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 1>
==> 00000289: <Call2>: <Reg8: 22, Reg8: 22, Reg8: 18, Reg8: 21>
==> 0000028e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 00000292: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000295: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 00000299: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000029f: <PutOwnBySlotIdx>: <Reg8: 21, Reg8: 22, UInt8: 0>
==> 000002a3: <Ret>: <Reg8: 21>
==> 000002a5: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002a8: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000002ac: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000002b2: <PutOwnBySlotIdx>: <Reg8: 21, Reg8: 0, UInt8: 0>
==> 000002b6: <Ret>: <Reg8: 21>
==> 000002b8: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002bb: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000002bf: <Throw>: <Reg8: 0>
==> 000002c1: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 19>
==> 000002c5: <CreateEnvironment>: <Reg8: 21, Reg8: 19, UInt32: 6>
==> 000002cc: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 21>
==> 000002d0: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 0>
==> 000002d4: <StoreToEnvironment>: <Reg8: 21, UInt8: 0, Reg8: 22>
==> 000002d8: <StoreNPToEnvironment>: <Reg8: 21, UInt8: 1, Reg8: 18>
==> 000002dc: <StoreNPToEnvironment>: <Reg8: 21, UInt8: 2, Reg8: 18>
==> 000002e0: <StoreNPToEnvironment>: <Reg8: 21, UInt8: 3, Reg8: 18>
==> 000002e4: <StoreNPToEnvironment>: <Reg8: 21, UInt8: 4, Reg8: 18>
==> 000002e8: <LoadFromEnvironment>: <Reg8: 28, Reg8: 17, UInt8: 35>
==> 000002ec: <GetByIdShort>: <Reg8: 34, Reg8: 22, UInt8: 4, string_id: 106>  # String: 'path' (Identifier)
==> 000002f1: <GetByIdShort>: <Reg8: 33, Reg8: 22, UInt8: 7, string_id: 202>  # String: 'title' (Identifier)
==> 000002f6: <GetById>: <Reg8: 32, Reg8: 22, UInt8: 8, string_id: 40800>  # String: 'date' (Identifier)
==> 000002fc: <LoadFromEnvironment>: <Reg8: 31, Reg8: 19, UInt8: 5>
==> 00000300: <LoadFromEnvironment>: <Reg8: 30, Reg8: 19, UInt8: 8>
==> 00000304: <LoadFromEnvironment>: <Reg8: 29, Reg8: 19, UInt8: 3>
==> 00000308: <LoadConstZero>: <Reg8: 35>
==> 0000030a: <Call>: <Reg8: 23, Reg8: 28, UInt8: 7>
==> 0000030e: <LoadFromEnvironment>: <Reg8: 22, Reg8: 19, UInt8: 1>
==> 00000312: <Add>: <Reg8: 23, Reg8: 23, Reg8: 22>
==> 00000316: <StoreToEnvironment>: <Reg8: 21, UInt8: 1, Reg8: 23>
==> 0000031a: <LoadFromEnvironment>: <Reg8: 21, Reg8: 17, UInt8: 12>
==> 0000031e: <GetByIdShort>: <Reg8: 21, Reg8: 21, UInt8: 9, string_id: 88>  # String: 'default' (Identifier)
==> 00000323: <GetById>: <Reg8: 22, Reg8: 21, UInt8: 10, string_id: 42476>  # String: 'fs' (Identifier)
==> 00000329: <GetById>: <Reg8: 21, Reg8: 22, UInt8: 11, string_id: 42050>  # String: 'exists' (Identifier)
==> 0000032f: <Call2>: <Reg8: 22, Reg8: 21, Reg8: 22, Reg8: 23>
==> 00000334: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 5>
==> 00000338: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000033b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 0000033f: <NewObjectWithBuffer>: <Reg8: 21, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000345: <PutOwnBySlotIdx>: <Reg8: 21, Reg8: 22, UInt8: 0>
==> 00000349: <Ret>: <Reg8: 21>
==> 0000034b: <Catch>: <Reg8: 21>
==> 0000034d: <Mov>: <Reg8: 6, Reg8: 21>
==> 00000350: <StoreToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 21>
==> 00000354: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 4>
==> 00000358: <JStrictEqual>: <Addr8: 13, Reg8: 20, Reg8: 21>  # Address: 00000365
==> 0000035c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 4>
==> 00000360: <JmpLong>: <Addr32: -781>  # Address: 00000053
==> 00000365: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000368: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000036c: <Throw>: <Reg8: 6>
==> 0000036e: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 0000038a
==> 00000372: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 0000037e
==> 00000376: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000037c: <Ret>: <Reg8: 3>
==> 0000037e: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000384: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 00000388: <Ret>: <Reg8: 3>
==> 0000038a: <Throw>: <Reg8: 0>
==> 0000038c: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 0000038f: <Mov>: <Reg8: 2, Reg8: 0>
==> 00000392: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 0>
==> 00000396: <LoadConstString>: <Reg8: 34, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 0000039a: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #39830

Parser record: => [Function #39830  of 32 bytes]: 1 params @ offset 0x0093110b

CreateClosure/CreateGenerator function references:
- line 1679774: function #39957 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 39957>  # Function: [#39957 ?anon_0_ of 24 bytes]: 1 params @ offset 0x009358b5

~~~text
=> [Async function #39830 "" of 32 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0093110b

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 39957>  # Function: [#39957 ?anon_0_ of 24 bytes]: 1 params @ offset 0x009358b5
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 1>


===============

~~~

### Function #39957

Parser record: => [Function #39957 ?anon_0_ of 24 bytes]: 1 params @ offset 0x009358b5

CreateClosure/CreateGenerator function references:
- line 1685894: function #39997 — ==> 00000011: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39997>  # Function: [#39997 ?anon_0_ of 3211 bytes]: 1 params @ offset 0x00936a8b

~~~text
=> [Generator function #39957 "?anon_0_" of 24 bytes]: 1 params, frame size=2, strict=1, exc handler=0, debug info=0  @ offset 0x009358b5

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 14>
==> 00000003: <LoadConstZero>: <Reg8: 0>
==> 00000005: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 0>
==> 00000009: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 0>
==> 0000000d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 0>
==> 00000011: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39997>  # Function: [#39997 ?anon_0_ of 3211 bytes]: 1 params @ offset 0x00936a8b
==> 00000016: <Ret>: <Reg8: 1>


===============

~~~

### Function #39997

Parser record: => [Function #39997 ?anon_0_ of 3211 bytes]: 1 params @ offset 0x00936a8b

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #39997 "?anon_0_" of 3211 bytes]: 1 params, frame size=68, strict=1, exc handler=1, debug info=0  @ offset 0x00936a8b
  [Exception handlers: [start=0xb4, end=0xed, target=0xc1e] [start=0xf9, end=0x125, target=0xc1e] [start=0x131, end=0x149, target=0xc1e] [start=0x151, end=0x158, target=0xc1e] [start=0x164, end=0x17c, target=0xc1e] [start=0x18c, end=0x193, target=0xc1e] [start=0x19f, end=0x1e5, target=0xc1e] [start=0x1f1, end=0x21f, target=0xc1e] [start=0x22b, end=0x257, target=0xc1e] [start=0x267, end=0x26e, target=0xc1e] [start=0x27a, end=0x292, target=0xc1e] [start=0x2a2, end=0x2a9, target=0xc1e] [start=0x2b5, end=0x3bb, target=0xc1e] [start=0x3c7, end=0x3f5, target=0xc1e] [start=0x401, end=0x44d, target=0xc1e] [start=0x459, end=0x487, target=0xc1e] [start=0x493, end=0x566, target=0xc1e] [start=0x572, end=0x587, target=0xc1e] [start=0x593, end=0x5d5, target=0xc1e] [start=0x5e1, end=0x68d, target=0xc1e] [start=0x699, end=0x6e2, target=0xc1e] [start=0x6ea, end=0x6f1, target=0xc1e] [start=0x6fd, end=0x725, target=0xc1e] [start=0x731, end=0x759, target=0xc1e] [start=0x765, end=0x78d, target=0xc1e] [start=0x799, end=0x7c1, target=0xc1e] [start=0x7cd, end=0x7f9, target=0xc1e] [start=0x805, end=0x87c, target=0xc1e] [start=0x888, end=0x8d1, target=0xc1e] [start=0x8d9, end=0x8e0, target=0xc1e] [start=0x8ec, end=0x9af, target=0xc1e] [start=0x9bb, end=0xa0c, target=0xc1e] [start=0xa18, end=0xa3e, target=0xc1e] [start=0xa4a, end=0xa87, target=0xc1e] [start=0xa93, end=0xac5, target=0xc1e] [start=0xad1, end=0xaf2, target=0xc1e] [start=0xafe, end=0xb30, target=0xc1e] [start=0xb3c, end=0xb5e, target=0xc1e] [start=0xb6a, end=0xb71, target=0xc1e] [start=0xb7d, end=0xbd3, target=0xc1e] [start=0xbdf, end=0xbfa, target=0xc1e] [start=0xc02, end=0xc09, target=0xc1e] [start=0xc15, end=0xc1e, target=0xc1e] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 13>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 3180, Reg8: 0, Reg8: 4>  # Address: 00000c79
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 48, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstUInt8>: <Reg8: 47, UInt8: 9>
==> 00000023: <LoadConstUInt8>: <Reg8: 46, UInt8: 11>
==> 00000026: <LoadConstUInt8>: <Reg8: 45, UInt8: 16>
==> 00000029: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000002c: <LoadConstZero>: <Reg8: 44>
==> 0000002e: <GetParentEnvironment>: <Reg8: 43, UInt8: 1>
==> 00000031: <LoadConstUndefined>: <Reg8: 42>
==> 00000033: <GetEnvironment>: <Reg8: 41, Reg8: 43, UInt8: 2>
==> 00000037: <LoadConstUInt8>: <Reg8: 40, UInt8: 4>
==> 0000003a: <LoadConstUInt8>: <Reg8: 39, UInt8: 5>
==> 0000003d: <LoadConstUInt8>: <Reg8: 38, UInt8: 6>
==> 00000040: <LoadConstUInt8>: <Reg8: 37, UInt8: 7>
==> 00000043: <LoadConstUInt8>: <Reg8: 36, UInt8: 8>
==> 00000046: <LoadConstUInt8>: <Reg8: 35, UInt8: 21>
==> 00000049: <LoadConstNull>: <Reg8: 34>
==> 0000004b: <LoadConstUInt8>: <Reg8: 33, UInt8: 22>
==> 0000004e: <LoadConstString>: <Reg8: 32, string_id: 44633>  # String: '.sqlite' (Identifier)
==> 00000052: <LoadConstString>: <Reg8: 31, string_id: 44688>  # String: '.csv' (Identifier)
==> 00000056: <LoadConstString>: <Reg8: 30, string_id: 6743>  # String: '.kml' (String)
==> 0000005a: <LoadConstString>: <Reg8: 29, string_id: 6741>  # String: '.xlsx' (String)
==> 0000005e: <LoadConstString>: <Reg8: 28, string_id: 44711>  # String: '.json' (Identifier)
==> 00000062: <LoadConstString>: <Reg8: 27, string_id: 44636>  # String: '.zip' (Identifier)
==> 00000066: <LoadConstString>: <Reg8: 26, string_id: 17574>  # String: 'logger.lowStorageSpace' (String)
==> 0000006a: <LoadConstString>: <Reg8: 25, string_id: 17478>  # String: 'logger.lowStorageMessage' (String)
==> 0000006e: <LoadConstDouble>: <Reg8: 24, Double: 1.5>
==> 00000078: <LoadConstString>: <Reg8: 23, string_id: 1123>  # String: '.dir.tmp' (String)
==> 0000007c: <LoadConstUInt8>: <Reg8: 22, UInt8: 12>
==> 0000007f: <LoadConstUInt8>: <Reg8: 21, UInt8: 10>
==> 00000082: <GetGlobalObject>: <Reg8: 20>
==> 00000084: <LoadConstString>: <Reg8: 19, string_id: 559>  # String: '\n\n' (String)
==> 00000088: <LoadConstString>: <Reg8: 18, string_id: 40566>  # String: '' (Identifier)
==> 0000008c: <LoadConstUInt8>: <Reg8: 17, UInt8: 17>
==> 0000008f: <LoadConstString>: <Reg8: 16, string_id: 9996>  # String: 'detailsScreen.alerts.failedToExport.title' (String)
==> 00000093: <LoadConstString>: <Reg8: 15, string_id: 22854>  # String: 'detailsScreen.alerts.failedToExport.message' (String)
==> 00000097: <LoadConstUInt8>: <Reg8: 14, UInt8: 14>
==> 0000009a: <LoadConstUInt8>: <Reg8: 13, UInt8: 13>
==> 0000009d: <LoadConstUInt8>: <Reg8: 12, UInt8: 15>
==> 000000a0: <LoadConstUInt8>: <Reg8: 11, UInt8: 20>
==> 000000a3: <LoadConstString>: <Reg8: 10, string_id: 1174>  # String: ': ' (String)
==> 000000a7: <LoadConstUInt8>: <Reg8: 9, UInt8: 18>
==> 000000aa: <LoadConstUInt8>: <Reg8: 8, UInt8: 19>
==> 000000ad: <JStrictEqualLong>: <Addr32: 2990, Reg8: 48, Reg8: 7>  # Address: 00000c5b
==> 000000b4: <Mov>: <Reg8: 2, Reg8: 4>
==> 000000b7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 4>
==> 000000bb: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 12>
==> 000000bf: <UIntSwitchImm>: <Reg8: 48, UInt32: 3020, Addr32: 2848, UInt32: 0, UInt32: 21>  # Address: 00000bdf
==> 000000d1: <JStrictEqual>: <Addr8: 40, Reg8: 3, Reg8: 5>  # Address: 000000f9
==> 000000d5: <JStrictEqual>: <Addr8: 17, Reg8: 3, Reg8: 4>  # Address: 000000e6
==> 000000d9: <LoadFromEnvironment>: <Reg8: 51, Reg8: 1, UInt8: 8>
==> 000000dd: <StoreToEnvironment>: <Reg8: 51, UInt8: 2, Reg8: 0>
==> 000000e1: <JmpLong>: <Addr32: 2189>  # Address: 0000096e
==> 000000e6: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000e9: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000000ed: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000f3: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 000000f7: <Ret>: <Reg8: 48>
==> 000000f9: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000fc: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000100: <Throw>: <Reg8: 0>
==> 00000102: <JStrictEqual>: <Addr8: 47, Reg8: 3, Reg8: 5>  # Address: 00000131
==> 00000106: <JStrictEqual>: <Addr8: 24, Reg8: 3, Reg8: 4>  # Address: 0000011e
==> 0000010a: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 0000010e: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 4>
==> 00000112: <StoreToEnvironment>: <Reg8: 48, UInt8: 2, Reg8: 49>
==> 00000116: <Mov>: <Reg8: 51, Reg8: 48>
==> 00000119: <JmpLong>: <Addr32: 2133>  # Address: 0000096e
==> 0000011e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000121: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000125: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000012b: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 0000012f: <Ret>: <Reg8: 48>
==> 00000131: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000134: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000138: <Throw>: <Reg8: 0>
==> 0000013a: <JStrictEqual>: <Addr8: 42, Reg8: 3, Reg8: 5>  # Address: 00000164
==> 0000013e: <JStrictEqual>: <Addr8: 19, Reg8: 3, Reg8: 4>  # Address: 00000151
==> 00000142: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000145: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000149: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000014f: <Ret>: <Reg8: 48>
==> 00000151: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000154: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000158: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000015e: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 00000162: <Ret>: <Reg8: 48>
==> 00000164: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000167: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 0000016b: <Throw>: <Reg8: 0>
==> 0000016d: <JStrictEqual>: <Addr8: 50, Reg8: 3, Reg8: 5>  # Address: 0000019f
==> 00000171: <JStrictEqual>: <Addr8: 27, Reg8: 3, Reg8: 4>  # Address: 0000018c
==> 00000175: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000178: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 0000017c: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 4>
==> 00000180: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000186: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 0000018a: <Ret>: <Reg8: 48>
==> 0000018c: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000018f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000193: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000199: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 0000019d: <Ret>: <Reg8: 48>
==> 0000019f: <Mov>: <Reg8: 2, Reg8: 7>
==> 000001a2: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000001a6: <Throw>: <Reg8: 0>
==> 000001a8: <JStrictEqualLong>: <Addr32: 131, Reg8: 3, Reg8: 5>  # Address: 0000022b
==> 000001af: <StoreToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 0>
==> 000001b3: <JStrictEqual>: <Addr8: 62, Reg8: 3, Reg8: 4>  # Address: 000001f1
==> 000001b7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 44>
==> 000001bb: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 000001bf: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 000001c3: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 000001c7: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 21>
==> 000001cb: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 0, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 000001d1: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 000001d5: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 42, Reg8: 48>
==> 000001da: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 8>
==> 000001de: <Mov>: <Reg8: 2, Reg8: 5>
==> 000001e1: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 000001e5: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000001eb: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 000001ef: <Ret>: <Reg8: 48>
==> 000001f1: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 44>
==> 000001f5: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 000001f9: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 000001fd: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 00000201: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 21>
==> 00000205: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 0, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 0000020b: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 0000020f: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 42, Reg8: 48>
==> 00000214: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 9>
==> 00000218: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000021b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 0000021f: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000225: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000229: <Ret>: <Reg8: 48>
==> 0000022b: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000022e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000232: <Throw>: <Reg8: 0>
==> 00000234: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 11>
==> 00000238: <Mov>: <Reg8: 6, Reg8: 48>
==> 0000023b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 4>
==> 0000023f: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 1>
==> 00000243: <IteratorClose>: <Reg8: 49, UInt8: 1>
==> 00000246: <Throw>: <Reg8: 48>
==> 00000248: <JStrictEqual>: <Addr8: 50, Reg8: 3, Reg8: 5>  # Address: 0000027a
==> 0000024c: <JStrictEqual>: <Addr8: 27, Reg8: 3, Reg8: 4>  # Address: 00000267
==> 00000250: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000253: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000257: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 5>
==> 0000025b: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000261: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000265: <Ret>: <Reg8: 48>
==> 00000267: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000026a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 0000026e: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000274: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 00000278: <Ret>: <Reg8: 48>
==> 0000027a: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000027d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000281: <Throw>: <Reg8: 0>
==> 00000283: <JStrictEqual>: <Addr8: 50, Reg8: 3, Reg8: 5>  # Address: 000002b5
==> 00000287: <JStrictEqual>: <Addr8: 27, Reg8: 3, Reg8: 4>  # Address: 000002a2
==> 0000028b: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000028e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000292: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 6>
==> 00000296: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000029c: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 000002a0: <Ret>: <Reg8: 48>
==> 000002a2: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002a5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000002a9: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000002af: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 000002b3: <Ret>: <Reg8: 48>
==> 000002b5: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002b8: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000002bc: <Throw>: <Reg8: 0>
==> 000002be: <JStrictEqualLong>: <Addr32: 323, Reg8: 3, Reg8: 5>  # Address: 00000401
==> 000002c5: <StoreToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 000002c9: <JStrictEqualLong>: <Addr32: 254, Reg8: 3, Reg8: 4>  # Address: 000003c7
==> 000002d0: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 000002d4: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 5>
==> 000002d8: <GetById>: <Reg8: 48, Reg8: 48, UInt8: 1, string_id: 56495>  # String: 'keptAsCsv' (Identifier)
==> 000002de: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 48>
==> 000002e2: <Mov>: <Reg8: 49, Reg8: 48>
==> 000002e5: <IteratorBegin>: <Reg8: 48, Reg8: 49>
==> 000002e8: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 49>
==> 000002ec: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 48>
==> 000002f0: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 2>
==> 000002f4: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 1>
==> 000002f8: <IteratorNext>: <Reg8: 50, Reg8: 48, Reg8: 49>
==> 000002fc: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 48>
==> 00000300: <JStrictEqualLong>: <Addr32: 141, Reg8: 48, Reg8: 42>  # Address: 0000038d
==> 00000307: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 9>
==> 0000030b: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 0000030f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 00000313: <StoreToEnvironment>: <Reg8: 49, UInt8: 6, Reg8: 50>
==> 00000317: <GetEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 1>
==> 0000031b: <LoadFromEnvironment>: <Reg8: 50, Reg8: 48, UInt8: 10>
==> 0000031f: <GetByIdShort>: <Reg8: 49, Reg8: 50, UInt8: 2, string_id: 216>  # String: 'push' (Identifier)
==> 00000324: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 0>
==> 00000328: <GetByIdShort>: <Reg8: 48, Reg8: 48, UInt8: 3, string_id: 51>  # String: 'length' (Identifier)
==> 0000032d: <JGreater>: <Addr8: 14, Reg8: 48, Reg8: 5>  # Address: 0000033b
==> 00000331: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 00000335: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 6>
==> 00000339: <Jmp>: <Addr8: 70>  # Address: 0000037f
==> 0000033b: <LoadFromEnvironment>: <Reg8: 52, Reg8: 1, UInt8: 8>
==> 0000033f: <LoadFromEnvironment>: <Reg8: 52, Reg8: 52, UInt8: 0>
==> 00000343: <GetByIdShort>: <Reg8: 52, Reg8: 52, UInt8: 4, string_id: 202>  # String: 'title' (Identifier)
==> 00000348: <StoreToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 52>
==> 0000034c: <JNotEqual>: <Addr8: 21, Reg8: 52, Reg8: 34>  # Address: 00000361
==> 00000350: <LoadFromEnvironment>: <Reg8: 52, Reg8: 1, UInt8: 8>
==> 00000354: <LoadFromEnvironment>: <Reg8: 52, Reg8: 52, UInt8: 0>
==> 00000358: <GetByIdShort>: <Reg8: 52, Reg8: 52, UInt8: 5, string_id: 106>  # String: 'path' (Identifier)
==> 0000035d: <StoreToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 52>
==> 00000361: <LoadFromEnvironment>: <Reg8: 52, Reg8: 1, UInt8: 9>
==> 00000365: <LoadFromEnvironment>: <Reg8: 54, Reg8: 1, UInt8: 3>
==> 00000369: <LoadFromEnvironment>: <Reg8: 53, Reg8: 52, UInt8: 6>
==> 0000036d: <TryGetById>: <Reg8: 52, Reg8: 20, UInt8: 6, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 00000373: <GetByIdShort>: <Reg8: 52, Reg8: 52, UInt8: 7, string_id: 31>  # String: 'concat' (Identifier)
==> 00000378: <Call4>: <Reg8: 48, Reg8: 52, Reg8: 18, Reg8: 54, Reg8: 10, Reg8: 53>
==> 0000037f: <Call2>: <Reg8: 48, Reg8: 49, Reg8: 50, Reg8: 48>
==> 00000384: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 4>
==> 00000388: <JmpLong>: <Addr32: -152>  # Address: 000002f0
==> 0000038d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 44>
==> 00000391: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 00000395: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 00000399: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 0000039d: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 21>
==> 000003a1: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 0, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 000003a7: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 000003ab: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 42, Reg8: 48>
==> 000003b0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 11>
==> 000003b4: <Mov>: <Reg8: 2, Reg8: 5>
==> 000003b7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 000003bb: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000003c1: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 000003c5: <Ret>: <Reg8: 48>
==> 000003c7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 44>
==> 000003cb: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 000003cf: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 000003d3: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 000003d7: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 21>
==> 000003db: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 0, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 000003e1: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 000003e5: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 42, Reg8: 48>
==> 000003ea: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 12>
==> 000003ee: <Mov>: <Reg8: 2, Reg8: 5>
==> 000003f1: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 000003f5: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000003fb: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 000003ff: <Ret>: <Reg8: 48>
==> 00000401: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000404: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000408: <Throw>: <Reg8: 0>
==> 0000040a: <JStrictEqualLong>: <Addr32: 137, Reg8: 3, Reg8: 5>  # Address: 00000493
==> 00000411: <StoreToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 0>
==> 00000415: <JStrictEqual>: <Addr8: 68, Reg8: 3, Reg8: 4>  # Address: 00000459
==> 00000419: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 9>
==> 0000041d: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 00000421: <StoreToEnvironment>: <Reg8: 49, UInt8: 5, Reg8: 0>
==> 00000425: <GetEnvironment>: <Reg8: 50, Reg8: 48, UInt8: 2>
==> 00000429: <LoadFromEnvironment>: <Reg8: 50, Reg8: 50, UInt8: 15>
==> 0000042d: <GetById>: <Reg8: 50, Reg8: 50, UInt8: 8, string_id: 42499>  # String: 'zip' (Identifier)
==> 00000433: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 4>
==> 00000437: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 0000043b: <Call4>: <Reg8: 49, Reg8: 50, Reg8: 42, Reg8: 49, Reg8: 48, Reg8: 44>
==> 00000442: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 13>
==> 00000446: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000449: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 0000044d: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000453: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000457: <Ret>: <Reg8: 48>
==> 00000459: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 44>
==> 0000045d: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 00000461: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 00000465: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 00000469: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 21>
==> 0000046d: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 0, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 00000473: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 00000477: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 42, Reg8: 48>
==> 0000047c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 14>
==> 00000480: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000483: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000487: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000048d: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000491: <Ret>: <Reg8: 48>
==> 00000493: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000496: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 0000049a: <Throw>: <Reg8: 0>
==> 0000049c: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 000004a0: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 000004a4: <LoadFromEnvironment>: <Reg8: 50, Reg8: 1, UInt8: 11>
==> 000004a8: <Mov>: <Reg8: 6, Reg8: 50>
==> 000004ab: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 5>
==> 000004af: <StoreToEnvironment>: <Reg8: 48, UInt8: 7, Reg8: 50>
==> 000004b3: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 000004b7: <LoadFromEnvironment>: <Reg8: 53, Reg8: 49, UInt8: 4>
==> 000004bb: <GetById>: <Reg8: 52, Reg8: 53, UInt8: 9, string_id: 42214>  # String: 'captureException' (Identifier)
==> 000004c1: <LoadFromEnvironment>: <Reg8: 50, Reg8: 48, UInt8: 7>
==> 000004c5: <Call2>: <Reg8: 50, Reg8: 52, Reg8: 53, Reg8: 50>
==> 000004ca: <LoadFromEnvironment>: <Reg8: 50, Reg8: 49, UInt8: 10>
==> 000004ce: <GetByIdShort>: <Reg8: 53, Reg8: 50, UInt8: 10, string_id: 0>  # String: 'Alert' (Identifier)
==> 000004d3: <GetByIdShort>: <Reg8: 52, Reg8: 53, UInt8: 11, string_id: 73>  # String: 'alert' (Identifier)
==> 000004d8: <LoadFromEnvironment>: <Reg8: 50, Reg8: 49, UInt8: 28>
==> 000004dc: <GetByIdShort>: <Reg8: 54, Reg8: 50, UInt8: 12, string_id: 166>  # String: 'i18n' (Identifier)
==> 000004e1: <GetByIdShort>: <Reg8: 50, Reg8: 54, UInt8: 13, string_id: 2>  # String: 't' (Identifier)
==> 000004e6: <Call2>: <Reg8: 50, Reg8: 50, Reg8: 54, Reg8: 16>
==> 000004eb: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 28>
==> 000004ef: <GetByIdShort>: <Reg8: 54, Reg8: 49, UInt8: 12, string_id: 166>  # String: 'i18n' (Identifier)
==> 000004f4: <GetByIdShort>: <Reg8: 49, Reg8: 54, UInt8: 13, string_id: 2>  # String: 't' (Identifier)
==> 000004f9: <Call2>: <Reg8: 55, Reg8: 49, Reg8: 54, Reg8: 15>
==> 000004fe: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 7>
==> 00000502: <Eq>: <Reg8: 54, Reg8: 49, Reg8: 34>
==> 00000506: <LoadConstUndefined>: <Reg8: 48>
==> 00000508: <JmpTrue>: <Addr8: 8, Reg8: 54>  # Address: 00000510
==> 0000050b: <GetByIdShort>: <Reg8: 48, Reg8: 49, UInt8: 14, string_id: 43>  # String: 'message' (Identifier)
==> 00000510: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 48>
==> 00000514: <JNotEqual>: <Addr8: 16, Reg8: 48, Reg8: 34>  # Address: 00000524
==> 00000518: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 0000051c: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 7>
==> 00000520: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 48>
==> 00000524: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 00000528: <LoadFromEnvironment>: <Reg8: 54, Reg8: 1, UInt8: 0>
==> 0000052c: <TryGetById>: <Reg8: 49, Reg8: 20, UInt8: 6, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 00000532: <GetByIdShort>: <Reg8: 49, Reg8: 49, UInt8: 7, string_id: 31>  # String: 'concat' (Identifier)
==> 00000537: <Call4>: <Reg8: 49, Reg8: 49, Reg8: 18, Reg8: 55, Reg8: 19, Reg8: 54>
==> 0000053e: <Call3>: <Reg8: 49, Reg8: 52, Reg8: 53, Reg8: 50, Reg8: 49>
==> 00000544: <GetEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 2>
==> 00000548: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 21>
==> 0000054c: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 0, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 00000552: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 00000556: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 42, Reg8: 48>
==> 0000055b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 17>
==> 0000055f: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000562: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000566: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000056c: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000570: <Ret>: <Reg8: 48>
==> 00000572: <JStrictEqual>: <Addr8: 33, Reg8: 3, Reg8: 5>  # Address: 00000593
==> 00000576: <JStrictEqual>: <Addr8: 10, Reg8: 3, Reg8: 4>  # Address: 00000580
==> 0000057a: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 7>
==> 0000057e: <Throw>: <Reg8: 48>
==> 00000580: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000583: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000587: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000058d: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 00000591: <Ret>: <Reg8: 48>
==> 00000593: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000596: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 0000059a: <Throw>: <Reg8: 0>
==> 0000059c: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 000005a0: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 000005a4: <LoadFromEnvironment>: <Reg8: 50, Reg8: 1, UInt8: 11>
==> 000005a8: <Mov>: <Reg8: 6, Reg8: 50>
==> 000005ab: <StoreToEnvironment>: <Reg8: 1, UInt8: 7, Reg8: 50>
==> 000005af: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 44>
==> 000005b3: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 000005b7: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 21>
==> 000005bb: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 0, string_id: 62853>  # String: 'safeUnlink' (Identifier)
==> 000005c1: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 000005c5: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 42, Reg8: 48>
==> 000005ca: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 21>
==> 000005ce: <Mov>: <Reg8: 2, Reg8: 5>
==> 000005d1: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 000005d5: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000005db: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 000005df: <Ret>: <Reg8: 48>
==> 000005e1: <JStrictEqualLong>: <Addr32: 284, Reg8: 3, Reg8: 5>  # Address: 000006fd
==> 000005e8: <JStrictEqualLong>: <Addr32: 258, Reg8: 3, Reg8: 4>  # Address: 000006ea
==> 000005ef: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 000005f3: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 000005f7: <StoreToEnvironment>: <Reg8: 48, UInt8: 2, Reg8: 0>
==> 000005fb: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 000005ff: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 27>
==> 00000603: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 15, string_id: 58844>  # String: 'Paths' (Identifier)
==> 00000609: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 16, string_id: 61575>  # String: 'availableDiskSpace' (Identifier)
==> 0000060f: <StoreToEnvironment>: <Reg8: 48, UInt8: 3, Reg8: 49>
==> 00000613: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 3>
==> 00000617: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 2>
==> 0000061b: <Mul>: <Reg8: 48, Reg8: 48, Reg8: 4>
==> 0000061f: <JLess>: <Addr8: 122, Reg8: 49, Reg8: 48>  # Address: 00000699
==> 00000623: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 00000627: <LoadFromEnvironment>: <Reg8: 53, Reg8: 1, UInt8: 8>
==> 0000062b: <LoadFromEnvironment>: <Reg8: 49, Reg8: 53, UInt8: 1>
==> 0000062f: <Add>: <Reg8: 49, Reg8: 49, Reg8: 23>
==> 00000633: <StoreToEnvironment>: <Reg8: 48, UInt8: 4, Reg8: 49>
==> 00000637: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 4>
==> 0000063b: <GetEnvironment>: <Reg8: 49, Reg8: 53, UInt8: 2>
==> 0000063f: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 11>
==> 00000643: <GetById>: <Reg8: 52, Reg8: 49, UInt8: 17, string_id: 53296>  # String: 'exportRecording' (Identifier)
==> 00000649: <LoadFromEnvironment>: <Reg8: 50, Reg8: 53, UInt8: 3>
==> 0000064d: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 4>
==> 00000651: <NewObjectWithBufferLong>: <Reg8: 48, UInt32: 6192, UInt32: 187462>  # Object: {'format': 'parquet', 'parquetCompressionLevel': null, 'parquetCompact': null}
==> 0000065b: <GetEnvironment>: <Reg8: 53, Reg8: 53, UInt8: 1>
==> 0000065f: <LoadFromEnvironment>: <Reg8: 54, Reg8: 53, UInt8: 3>
==> 00000663: <GetById>: <Reg8: 54, Reg8: 54, UInt8: 18, string_id: 62759>  # String: 'parquetCompressionLevel' (Identifier)
==> 00000669: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 54, UInt8: 1>
==> 0000066d: <LoadFromEnvironment>: <Reg8: 53, Reg8: 53, UInt8: 3>
==> 00000671: <GetById>: <Reg8: 53, Reg8: 53, UInt8: 19, string_id: 62727>  # String: 'parquetCompact' (Identifier)
==> 00000677: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 53, UInt8: 2>
==> 0000067b: <Call4>: <Reg8: 49, Reg8: 52, Reg8: 42, Reg8: 50, Reg8: 49, Reg8: 48>
==> 00000682: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 22>
==> 00000686: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000689: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 0000068d: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000693: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000697: <Ret>: <Reg8: 48>
==> 00000699: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 0000069d: <GetEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 2>
==> 000006a1: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 10>
==> 000006a5: <GetByIdShort>: <Reg8: 52, Reg8: 49, UInt8: 10, string_id: 0>  # String: 'Alert' (Identifier)
==> 000006aa: <GetByIdShort>: <Reg8: 50, Reg8: 52, UInt8: 11, string_id: 73>  # String: 'alert' (Identifier)
==> 000006af: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 28>
==> 000006b3: <GetByIdShort>: <Reg8: 53, Reg8: 49, UInt8: 12, string_id: 166>  # String: 'i18n' (Identifier)
==> 000006b8: <GetByIdShort>: <Reg8: 49, Reg8: 53, UInt8: 13, string_id: 2>  # String: 't' (Identifier)
==> 000006bd: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 53, Reg8: 26>
==> 000006c2: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 28>
==> 000006c6: <GetByIdShort>: <Reg8: 53, Reg8: 48, UInt8: 12, string_id: 166>  # String: 'i18n' (Identifier)
==> 000006cb: <GetByIdShort>: <Reg8: 48, Reg8: 53, UInt8: 13, string_id: 2>  # String: 't' (Identifier)
==> 000006d0: <Call2>: <Reg8: 48, Reg8: 48, Reg8: 53, Reg8: 25>
==> 000006d5: <Call3>: <Reg8: 48, Reg8: 50, Reg8: 52, Reg8: 49, Reg8: 48>
==> 000006db: <Mov>: <Reg8: 2, Reg8: 7>
==> 000006de: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000006e2: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000006e8: <Ret>: <Reg8: 48>
==> 000006ea: <Mov>: <Reg8: 2, Reg8: 7>
==> 000006ed: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000006f1: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000006f7: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 000006fb: <Ret>: <Reg8: 48>
==> 000006fd: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000700: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000704: <Throw>: <Reg8: 0>
==> 00000706: <JStrictEqual>: <Addr8: 43, Reg8: 3, Reg8: 5>  # Address: 00000731
==> 0000070a: <JStrictEqual>: <Addr8: 20, Reg8: 3, Reg8: 4>  # Address: 0000071e
==> 0000070e: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 00000712: <StoreToEnvironment>: <Reg8: 48, UInt8: 2, Reg8: 0>
==> 00000716: <Mov>: <Reg8: 51, Reg8: 48>
==> 00000719: <JmpLong>: <Addr32: 597>  # Address: 0000096e
==> 0000071e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000721: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000725: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000072b: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 0000072f: <Ret>: <Reg8: 48>
==> 00000731: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000734: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000738: <Throw>: <Reg8: 0>
==> 0000073a: <JStrictEqual>: <Addr8: 43, Reg8: 3, Reg8: 5>  # Address: 00000765
==> 0000073e: <JStrictEqual>: <Addr8: 20, Reg8: 3, Reg8: 4>  # Address: 00000752
==> 00000742: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 00000746: <StoreToEnvironment>: <Reg8: 48, UInt8: 2, Reg8: 0>
==> 0000074a: <Mov>: <Reg8: 51, Reg8: 48>
==> 0000074d: <JmpLong>: <Addr32: 545>  # Address: 0000096e
==> 00000752: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000755: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000759: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000075f: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 00000763: <Ret>: <Reg8: 48>
==> 00000765: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000768: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 0000076c: <Throw>: <Reg8: 0>
==> 0000076e: <JStrictEqual>: <Addr8: 43, Reg8: 3, Reg8: 5>  # Address: 00000799
==> 00000772: <JStrictEqual>: <Addr8: 20, Reg8: 3, Reg8: 4>  # Address: 00000786
==> 00000776: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 0000077a: <StoreToEnvironment>: <Reg8: 48, UInt8: 2, Reg8: 0>
==> 0000077e: <Mov>: <Reg8: 51, Reg8: 48>
==> 00000781: <JmpLong>: <Addr32: 493>  # Address: 0000096e
==> 00000786: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000789: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 0000078d: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000793: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 00000797: <Ret>: <Reg8: 48>
==> 00000799: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000079c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000007a0: <Throw>: <Reg8: 0>
==> 000007a2: <JStrictEqual>: <Addr8: 43, Reg8: 3, Reg8: 5>  # Address: 000007cd
==> 000007a6: <JStrictEqual>: <Addr8: 20, Reg8: 3, Reg8: 4>  # Address: 000007ba
==> 000007aa: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 000007ae: <StoreToEnvironment>: <Reg8: 48, UInt8: 2, Reg8: 0>
==> 000007b2: <Mov>: <Reg8: 51, Reg8: 48>
==> 000007b5: <JmpLong>: <Addr32: 441>  # Address: 0000096e
==> 000007ba: <Mov>: <Reg8: 2, Reg8: 7>
==> 000007bd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000007c1: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000007c7: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 000007cb: <Ret>: <Reg8: 48>
==> 000007cd: <Mov>: <Reg8: 2, Reg8: 7>
==> 000007d0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000007d4: <Throw>: <Reg8: 0>
==> 000007d6: <JStrictEqual>: <Addr8: 47, Reg8: 3, Reg8: 5>  # Address: 00000805
==> 000007da: <JStrictEqual>: <Addr8: 24, Reg8: 3, Reg8: 4>  # Address: 000007f2
==> 000007de: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 000007e2: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 4>
==> 000007e6: <StoreToEnvironment>: <Reg8: 48, UInt8: 2, Reg8: 49>
==> 000007ea: <Mov>: <Reg8: 51, Reg8: 48>
==> 000007ed: <JmpLong>: <Addr32: 385>  # Address: 0000096e
==> 000007f2: <Mov>: <Reg8: 2, Reg8: 7>
==> 000007f5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000007f9: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000007ff: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 00000803: <Ret>: <Reg8: 48>
==> 00000805: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000808: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 0000080c: <Throw>: <Reg8: 0>
==> 0000080e: <JStrictEqualLong>: <Addr32: 222, Reg8: 3, Reg8: 5>  # Address: 000008ec
==> 00000815: <JStrictEqualLong>: <Addr32: 196, Reg8: 3, Reg8: 4>  # Address: 000008d9
==> 0000081c: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 9>
==> 00000820: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 00000824: <StoreToEnvironment>: <Reg8: 48, UInt8: 0, Reg8: 0>
==> 00000828: <GetEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 2>
==> 0000082c: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 27>
==> 00000830: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 15, string_id: 58844>  # String: 'Paths' (Identifier)
==> 00000836: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 16, string_id: 61575>  # String: 'availableDiskSpace' (Identifier)
==> 0000083c: <StoreToEnvironment>: <Reg8: 48, UInt8: 1, Reg8: 49>
==> 00000840: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 1>
==> 00000844: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 0>
==> 00000848: <Mul>: <Reg8: 48, Reg8: 48, Reg8: 24>
==> 0000084c: <JLess>: <Addr8: 60, Reg8: 49, Reg8: 48>  # Address: 00000888
==> 00000850: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 00000854: <GetEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 2>
==> 00000858: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 15>
==> 0000085c: <GetById>: <Reg8: 50, Reg8: 49, UInt8: 8, string_id: 42499>  # String: 'zip' (Identifier)
==> 00000862: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 3>
==> 00000866: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 4>
==> 0000086a: <Call4>: <Reg8: 49, Reg8: 50, Reg8: 42, Reg8: 49, Reg8: 48, Reg8: 4>
==> 00000871: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 00000875: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000878: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 0000087c: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000882: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000886: <Ret>: <Reg8: 48>
==> 00000888: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 0000088c: <GetEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 2>
==> 00000890: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 10>
==> 00000894: <GetByIdShort>: <Reg8: 52, Reg8: 49, UInt8: 10, string_id: 0>  # String: 'Alert' (Identifier)
==> 00000899: <GetByIdShort>: <Reg8: 50, Reg8: 52, UInt8: 11, string_id: 73>  # String: 'alert' (Identifier)
==> 0000089e: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 28>
==> 000008a2: <GetByIdShort>: <Reg8: 53, Reg8: 49, UInt8: 12, string_id: 166>  # String: 'i18n' (Identifier)
==> 000008a7: <GetByIdShort>: <Reg8: 49, Reg8: 53, UInt8: 13, string_id: 2>  # String: 't' (Identifier)
==> 000008ac: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 53, Reg8: 26>
==> 000008b1: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 28>
==> 000008b5: <GetByIdShort>: <Reg8: 53, Reg8: 48, UInt8: 12, string_id: 166>  # String: 'i18n' (Identifier)
==> 000008ba: <GetByIdShort>: <Reg8: 48, Reg8: 53, UInt8: 13, string_id: 2>  # String: 't' (Identifier)
==> 000008bf: <Call2>: <Reg8: 48, Reg8: 48, Reg8: 53, Reg8: 25>
==> 000008c4: <Call3>: <Reg8: 48, Reg8: 50, Reg8: 52, Reg8: 49, Reg8: 48>
==> 000008ca: <Mov>: <Reg8: 2, Reg8: 7>
==> 000008cd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000008d1: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000008d7: <Ret>: <Reg8: 48>
==> 000008d9: <Mov>: <Reg8: 2, Reg8: 7>
==> 000008dc: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000008e0: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000008e6: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 000008ea: <Ret>: <Reg8: 48>
==> 000008ec: <Mov>: <Reg8: 2, Reg8: 7>
==> 000008ef: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 000008f3: <Throw>: <Reg8: 0>
==> 000008f5: <JStrictEqualLong>: <Addr32: 648, Reg8: 3, Reg8: 5>  # Address: 00000b7d
==> 000008fc: <JStrictEqualLong>: <Addr32: 622, Reg8: 3, Reg8: 4>  # Address: 00000b6a
==> 00000903: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 8>
==> 00000907: <GetEnvironment>: <Reg8: 53, Reg8: 48, UInt8: 1>
==> 0000090b: <LoadFromEnvironment>: <Reg8: 49, Reg8: 53, UInt8: 1>
==> 0000090f: <JStrictEqualLong>: <Addr32: 557, Reg8: 49, Reg8: 27>  # Address: 00000b3c
==> 00000916: <LoadFromEnvironment>: <Reg8: 49, Reg8: 53, UInt8: 1>
==> 0000091a: <JStrictEqualLong>: <Addr32: 484, Reg8: 49, Reg8: 28>  # Address: 00000afe
==> 00000921: <LoadFromEnvironment>: <Reg8: 49, Reg8: 53, UInt8: 1>
==> 00000925: <JStrictEqualLong>: <Addr32: 428, Reg8: 49, Reg8: 29>  # Address: 00000ad1
==> 0000092c: <LoadFromEnvironment>: <Reg8: 49, Reg8: 53, UInt8: 1>
==> 00000930: <JStrictEqualLong>: <Addr32: 355, Reg8: 49, Reg8: 30>  # Address: 00000a93
==> 00000937: <LoadFromEnvironment>: <Reg8: 49, Reg8: 53, UInt8: 1>
==> 0000093b: <JStrictEqualLong>: <Addr32: 271, Reg8: 49, Reg8: 31>  # Address: 00000a4a
==> 00000942: <LoadFromEnvironment>: <Reg8: 50, Reg8: 53, UInt8: 1>
==> 00000946: <GetEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 2>
==> 0000094a: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 18>
==> 0000094e: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 20, string_id: 54292>  # String: 'PARQUET_FORMAT' (Identifier)
==> 00000954: <JStrictEqualLong>: <Addr32: 196, Reg8: 50, Reg8: 49>  # Address: 00000a18
==> 0000095b: <LoadFromEnvironment>: <Reg8: 50, Reg8: 1, UInt8: 8>
==> 0000095f: <GetEnvironment>: <Reg8: 49, Reg8: 50, UInt8: 1>
==> 00000963: <LoadFromEnvironment>: <Reg8: 52, Reg8: 49, UInt8: 1>
==> 00000967: <Mov>: <Reg8: 51, Reg8: 50>
==> 0000096a: <JStrictEqual>: <Addr8: 81, Reg8: 52, Reg8: 32>  # Address: 000009bb
==> 0000096e: <LoadFromEnvironment>: <Reg8: 54, Reg8: 51, UInt8: 2>
==> 00000972: <LoadFromEnvironment>: <Reg8: 52, Reg8: 51, UInt8: 4>
==> 00000976: <JStrictNotEqualLong>: <Addr32: 637, Reg8: 54, Reg8: 52>  # Address: 00000bf3
==> 0000097d: <GetEnvironment>: <Reg8: 52, Reg8: 51, UInt8: 2>
==> 00000981: <LoadFromEnvironment>: <Reg8: 52, Reg8: 52, UInt8: 12>
==> 00000985: <GetByIdShort>: <Reg8: 52, Reg8: 52, UInt8: 21, string_id: 88>  # String: 'default' (Identifier)
==> 0000098a: <GetById>: <Reg8: 55, Reg8: 52, UInt8: 22, string_id: 42476>  # String: 'fs' (Identifier)
==> 00000990: <GetById>: <Reg8: 54, Reg8: 55, UInt8: 23, string_id: 52168>  # String: 'mv' (Identifier)
==> 00000996: <LoadFromEnvironment>: <Reg8: 52, Reg8: 51, UInt8: 4>
==> 0000099a: <LoadFromEnvironment>: <Reg8: 51, Reg8: 51, UInt8: 1>
==> 0000099e: <Call3>: <Reg8: 52, Reg8: 54, Reg8: 55, Reg8: 52, Reg8: 51>
==> 000009a4: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 33>
==> 000009a8: <Mov>: <Reg8: 2, Reg8: 5>
==> 000009ab: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 000009af: <NewObjectWithBuffer>: <Reg8: 51, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000009b5: <PutOwnBySlotIdx>: <Reg8: 51, Reg8: 52, UInt8: 0>
==> 000009b9: <Ret>: <Reg8: 51>
==> 000009bb: <GetEnvironment>: <Reg8: 51, Reg8: 50, UInt8: 2>
==> 000009bf: <LoadFromEnvironment>: <Reg8: 54, Reg8: 51, UInt8: 41>
==> 000009c3: <LoadFromEnvironment>: <Reg8: 52, Reg8: 50, UInt8: 3>
==> 000009c7: <LoadFromEnvironment>: <Reg8: 51, Reg8: 50, UInt8: 4>
==> 000009cb: <LoadFromEnvironment>: <Reg8: 50, Reg8: 50, UInt8: 0>
==> 000009cf: <GetByIdShort>: <Reg8: 50, Reg8: 50, UInt8: 24, string_id: 234>  # String: 'tags' (Identifier)
==> 000009d4: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 0>
==> 000009d8: <GetByIdShort>: <Reg8: 55, Reg8: 49, UInt8: 3, string_id: 51>  # String: 'length' (Identifier)
==> 000009dd: <LoadConstNull>: <Reg8: 49>
==> 000009df: <JStrictNotEqual>: <Addr8: 16, Reg8: 55, Reg8: 5>  # Address: 000009ef
==> 000009e3: <LoadFromEnvironment>: <Reg8: 55, Reg8: 1, UInt8: 8>
==> 000009e7: <GetEnvironment>: <Reg8: 55, Reg8: 55, UInt8: 1>
==> 000009eb: <LoadFromEnvironment>: <Reg8: 49, Reg8: 55, UInt8: 4>
==> 000009ef: <LoadConstUndefined>: <Reg8: 60>
==> 000009f1: <Mov>: <Reg8: 59, Reg8: 52>
==> 000009f4: <Mov>: <Reg8: 58, Reg8: 51>
==> 000009f7: <Mov>: <Reg8: 57, Reg8: 50>
==> 000009fa: <Mov>: <Reg8: 56, Reg8: 49>
==> 000009fd: <Call>: <Reg8: 50, Reg8: 54, UInt8: 5>
==> 00000a01: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 35>
==> 00000a05: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000a08: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000a0c: <NewObjectWithBuffer>: <Reg8: 49, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000a12: <PutOwnBySlotIdx>: <Reg8: 49, Reg8: 50, UInt8: 0>
==> 00000a16: <Ret>: <Reg8: 49>
==> 00000a18: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 00000a1c: <GetEnvironment>: <Reg8: 50, Reg8: 49, UInt8: 2>
==> 00000a20: <LoadFromEnvironment>: <Reg8: 50, Reg8: 50, UInt8: 21>
==> 00000a24: <GetById>: <Reg8: 50, Reg8: 50, UInt8: 25, string_id: 58214>  # String: 'getFolderSize' (Identifier)
==> 00000a2a: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 3>
==> 00000a2e: <Call2>: <Reg8: 50, Reg8: 50, Reg8: 42, Reg8: 49>
==> 00000a33: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 36>
==> 00000a37: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000a3a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000a3e: <NewObjectWithBuffer>: <Reg8: 49, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000a44: <PutOwnBySlotIdx>: <Reg8: 49, Reg8: 50, UInt8: 0>
==> 00000a48: <Ret>: <Reg8: 49>
==> 00000a4a: <GetEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 2>
==> 00000a4e: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 11>
==> 00000a52: <GetById>: <Reg8: 52, Reg8: 49, UInt8: 17, string_id: 53296>  # String: 'exportRecording' (Identifier)
==> 00000a58: <LoadFromEnvironment>: <Reg8: 51, Reg8: 48, UInt8: 3>
==> 00000a5c: <LoadFromEnvironment>: <Reg8: 50, Reg8: 48, UInt8: 4>
==> 00000a60: <NewObjectWithBufferLong>: <Reg8: 49, UInt32: 6191, UInt32: 187459>  # Object: {'format': 'csv'}
==> 00000a6a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 53, UInt8: 3>
==> 00000a6e: <Mov>: <Reg8: 59, Reg8: 49>
==> 00000a71: <CallBuiltin>: <Reg8: 53, UInt8: 46, UInt8: 3>  # Built-in function: [#46 copyDataProperties]
==> 00000a75: <Call4>: <Reg8: 50, Reg8: 52, Reg8: 42, Reg8: 51, Reg8: 50, Reg8: 49>
==> 00000a7c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 37>
==> 00000a80: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000a83: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000a87: <NewObjectWithBuffer>: <Reg8: 49, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000a8d: <PutOwnBySlotIdx>: <Reg8: 49, Reg8: 50, UInt8: 0>
==> 00000a91: <Ret>: <Reg8: 49>
==> 00000a93: <GetEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 2>
==> 00000a97: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 11>
==> 00000a9b: <GetById>: <Reg8: 52, Reg8: 49, UInt8: 17, string_id: 53296>  # String: 'exportRecording' (Identifier)
==> 00000aa1: <LoadFromEnvironment>: <Reg8: 51, Reg8: 48, UInt8: 3>
==> 00000aa5: <LoadFromEnvironment>: <Reg8: 50, Reg8: 48, UInt8: 4>
==> 00000aa9: <NewObjectWithBufferLong>: <Reg8: 49, UInt32: 6191, UInt32: 145383>  # Object: {'format': 'kml'}
==> 00000ab3: <Call4>: <Reg8: 50, Reg8: 52, Reg8: 42, Reg8: 51, Reg8: 50, Reg8: 49>
==> 00000aba: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 38>
==> 00000abe: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000ac1: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000ac5: <NewObjectWithBuffer>: <Reg8: 49, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000acb: <PutOwnBySlotIdx>: <Reg8: 49, Reg8: 50, UInt8: 0>
==> 00000acf: <Ret>: <Reg8: 49>
==> 00000ad1: <GetEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 2>
==> 00000ad5: <LoadFromEnvironment>: <Reg8: 51, Reg8: 49, UInt8: 44>
==> 00000ad9: <LoadFromEnvironment>: <Reg8: 50, Reg8: 48, UInt8: 3>
==> 00000add: <LoadFromEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 4>
==> 00000ae1: <Call3>: <Reg8: 50, Reg8: 51, Reg8: 42, Reg8: 50, Reg8: 49>
==> 00000ae7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 39>
==> 00000aeb: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000aee: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000af2: <NewObjectWithBuffer>: <Reg8: 49, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000af8: <PutOwnBySlotIdx>: <Reg8: 49, Reg8: 50, UInt8: 0>
==> 00000afc: <Ret>: <Reg8: 49>
==> 00000afe: <GetEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 2>
==> 00000b02: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 11>
==> 00000b06: <GetById>: <Reg8: 52, Reg8: 49, UInt8: 17, string_id: 53296>  # String: 'exportRecording' (Identifier)
==> 00000b0c: <LoadFromEnvironment>: <Reg8: 51, Reg8: 48, UInt8: 3>
==> 00000b10: <LoadFromEnvironment>: <Reg8: 50, Reg8: 48, UInt8: 4>
==> 00000b14: <NewObjectWithBufferLong>: <Reg8: 49, UInt32: 6191, UInt32: 187456>  # Object: {'format': 'json'}
==> 00000b1e: <Call4>: <Reg8: 50, Reg8: 52, Reg8: 42, Reg8: 51, Reg8: 50, Reg8: 49>
==> 00000b25: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 40>
==> 00000b29: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000b2c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000b30: <NewObjectWithBuffer>: <Reg8: 49, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000b36: <PutOwnBySlotIdx>: <Reg8: 49, Reg8: 50, UInt8: 0>
==> 00000b3a: <Ret>: <Reg8: 49>
==> 00000b3c: <GetEnvironment>: <Reg8: 49, Reg8: 48, UInt8: 2>
==> 00000b40: <LoadFromEnvironment>: <Reg8: 49, Reg8: 49, UInt8: 21>
==> 00000b44: <GetById>: <Reg8: 49, Reg8: 49, UInt8: 25, string_id: 58214>  # String: 'getFolderSize' (Identifier)
==> 00000b4a: <LoadFromEnvironment>: <Reg8: 48, Reg8: 48, UInt8: 3>
==> 00000b4e: <Call2>: <Reg8: 49, Reg8: 49, Reg8: 42, Reg8: 48>
==> 00000b53: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 4>
==> 00000b57: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000b5a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000b5e: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000b64: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000b68: <Ret>: <Reg8: 48>
==> 00000b6a: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000b6d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000b71: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000b77: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 00000b7b: <Ret>: <Reg8: 48>
==> 00000b7d: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000b80: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000b84: <Throw>: <Reg8: 0>
==> 00000b86: <StoreToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 43>
==> 00000b8a: <CreateTopLevelEnvironment>: <Reg8: 48, UInt32: 8>
==> 00000b90: <StoreToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 48>
==> 00000b94: <StoreNPToEnvironment>: <Reg8: 48, UInt8: 0, Reg8: 42>
==> 00000b98: <StoreNPToEnvironment>: <Reg8: 48, UInt8: 1, Reg8: 42>
==> 00000b9c: <StoreNPToEnvironment>: <Reg8: 48, UInt8: 2, Reg8: 42>
==> 00000ba0: <StoreNPToEnvironment>: <Reg8: 48, UInt8: 3, Reg8: 42>
==> 00000ba4: <StoreNPToEnvironment>: <Reg8: 48, UInt8: 4, Reg8: 42>
==> 00000ba8: <StoreNPToEnvironment>: <Reg8: 48, UInt8: 5, Reg8: 42>
==> 00000bac: <StoreNPToEnvironment>: <Reg8: 48, UInt8: 6, Reg8: 42>
==> 00000bb0: <LoadFromEnvironment>: <Reg8: 48, Reg8: 41, UInt8: 21>
==> 00000bb4: <GetById>: <Reg8: 50, Reg8: 48, UInt8: 26, string_id: 55891>  # String: 'writeTagsCsv' (Identifier)
==> 00000bba: <LoadFromEnvironment>: <Reg8: 49, Reg8: 43, UInt8: 0>
==> 00000bbe: <LoadFromEnvironment>: <Reg8: 48, Reg8: 43, UInt8: 3>
==> 00000bc2: <Call3>: <Reg8: 49, Reg8: 50, Reg8: 42, Reg8: 49, Reg8: 48>
==> 00000bc8: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 5>
==> 00000bcc: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000bcf: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 5>
==> 00000bd3: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000bd9: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 49, UInt8: 0>
==> 00000bdd: <Ret>: <Reg8: 48>
==> 00000bdf: <JStrictEqual>: <Addr8: 54, Reg8: 3, Reg8: 5>  # Address: 00000c15
==> 00000be3: <JStrictEqual>: <Addr8: 31, Reg8: 3, Reg8: 4>  # Address: 00000c02
==> 00000be7: <LoadFromEnvironment>: <Reg8: 49, Reg8: 1, UInt8: 8>
==> 00000beb: <LoadFromEnvironment>: <Reg8: 48, Reg8: 49, UInt8: 1>
==> 00000bef: <StoreToEnvironment>: <Reg8: 49, UInt8: 2, Reg8: 48>
==> 00000bf3: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000bf6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000bfa: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000c00: <Ret>: <Reg8: 48>
==> 00000c02: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000c05: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000c09: <NewObjectWithBuffer>: <Reg8: 48, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000c0f: <PutOwnBySlotIdx>: <Reg8: 48, Reg8: 0, UInt8: 0>
==> 00000c13: <Ret>: <Reg8: 48>
==> 00000c15: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000c18: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000c1c: <Throw>: <Reg8: 0>
==> 00000c1e: <Catch>: <Reg8: 48>
==> 00000c20: <Mov>: <Reg8: 6, Reg8: 48>
==> 00000c23: <StoreToEnvironment>: <Reg8: 1, UInt8: 11, Reg8: 48>
==> 00000c27: <LoadFromEnvironment>: <Reg8: 48, Reg8: 1, UInt8: 10>
==> 00000c2b: <JStrictEqual>: <Addr8: 39, Reg8: 44, Reg8: 48>  # Address: 00000c52
==> 00000c2f: <JStrictEqual>: <Addr8: 26, Reg8: 5, Reg8: 48>  # Address: 00000c49
==> 00000c33: <JStrictEqual>: <Addr8: 13, Reg8: 4, Reg8: 48>  # Address: 00000c40
==> 00000c37: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 45>
==> 00000c3b: <JmpLong>: <Addr32: -2951>  # Address: 000000b4
==> 00000c40: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 46>
==> 00000c44: <JmpLong>: <Addr32: -2960>  # Address: 000000b4
==> 00000c49: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 47>
==> 00000c4d: <JmpLong>: <Addr32: -2969>  # Address: 000000b4
==> 00000c52: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000c55: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 7>
==> 00000c59: <Throw>: <Reg8: 6>
==> 00000c5b: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 00000c77
==> 00000c5f: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 00000c6b
==> 00000c63: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000c69: <Ret>: <Reg8: 3>
==> 00000c6b: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000c71: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 00000c75: <Ret>: <Reg8: 3>
==> 00000c77: <Throw>: <Reg8: 0>
==> 00000c79: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 00000c7c: <Mov>: <Reg8: 2, Reg8: 0>
==> 00000c7f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 0>
==> 00000c83: <LoadConstString>: <Reg8: 59, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 00000c87: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

## Pseudo-source source windows

### prepareExport declaration

Source line 1060945

~~~text
 1060935:                             r0 = throwTypeError(r22);
 1060936:                         }
 1060937:                     };
 1060938:                     return r1;
 1060939:                 };
 1060940:                 r1 = this;
 1060941:                 r1 = r3.bind(r0)(r2, r1, r4);
 1060942:                 return r1;
 1060943:             };
 1060944:             var _closure0_slot36 = r10;
 1060945:             r9 = async function(a0, a1, a2, a3, a4, a5) { // Original name: prepareExport, environment: r2
 1060946:                 r0 = undefined;
 1060947:                 r1 = undefined;
 1060948:                 r1 = arguments;
 1060949:                 r4 = r1;
 1060950:                 r3 = makeAsyncIterator;
 1060951:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060952:                     r2 = a0;
 1060953:                     var _closure1_slot0 = r2;
 1060954:                     r2 = a1;
 1060955:                     var _closure1_slot1 = r2;
 1060956:                     r2 = a2;
 1060957:                     var _closure1_slot2 = r2;
 1060958:                     r2 = a3;
 1060959:                     var _closure1_slot3 = r2;
 1060960:                     r2 = a4;
 1060961:                     var _closure1_slot4 = r2;
 1060962:                     r2 = a5;
 1060963:                     var _closure1_slot5 = r2;
 1060964:                     r0 = 0;
 1060965:                     var _closure1_slot8 = r0;
 1060966:                     var _closure1_slot9 = r0;
 1060967:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060968:                         _fun34916: for(var _fun34916_ip = 0; ; ) switch(_fun34916_ip) {
 1060969: case 0:
 1060970:                             r0 = _closure1_slot9;
 1060971:                             r2 = r0;
 1060972:                             r4 = 2;
 1060973:                             if(!(r0 !== r4)) { _fun34916_ip = 737; continue _fun34916 }
 1060974: case 20:
 1060975:                             r0 = a1;
 1060976:                             r3 = a0;
 1060977:                             r5 = r2;
 1060978:                             r6 = 3;
 1060979:                             if(!(r5 !== r6)) { _fun34916_ip = 704; continue _fun34916 }
 1060980: case 39: // try_start_0
 1060981:                             r2 = r4;
 1060982:                             _closure1_slot9 = r4;
 1060983:                             r5 = _closure1_slot8;
 1060984:                             r7 = 0;
 1060985:                             if(!(r7 !== r5)) { _fun34916_ip = 283; continue _fun34916 }
 1060986: case 59:
 1060987:                             r5 = 1;
 1060988:                             if(!(r3 !== r5)) { _fun34916_ip = 274; continue _fun34916 }
 1060989: case 69:
 1060990:                             if(!(r3 !== r4)) { _fun34916_ip = 255; continue _fun34916 }
 1060991: case 76:
 1060992:                             r5 = _closure1_slot6;
 1060993:                             r8 = _closure1_slot7;
 1060994:                             r8 = _env_r8_slot5;
 1060995:                             r9 = r8.deactivateKeepAwake;
 1060996:                             r8 = 'export';
 1060997:                             r10 = undefined;
 1060998:                             r8 = r9.bind(r10)(r8);
 1060999:                             r9 = _env_r5_slot4;
 1061000:                             r8 = false;
 1061001:                             r8 = r9.bind(r10)(r8);
 1061002:                             r5 = _env_r5_slot10;
 1061003:                             r5 = r5.length;
 1061004:                             if(!(r5 > r7)) { _fun34916_ip = 228; continue _fun34916 }
 1061005: case 129:
 1061006:                             r5 = _closure1_slot6;
 1061007:                             r7 = _closure1_slot7;
 1061008:                             r8 = _env_r7_slot10;
 1061009:                             r9 = r8.Alert;
 1061010:                             r8 = r9.alert;
 1061011:                             r10 = _env_r7_slot28;
 1061012:                             r12 = r10.i18n;
 1061013:                             r11 = r12.t;
 1061014:                             r7 = 'detailsScreen.alerts.keptAsCsv.title';
 1061015:                             r7 = r11.bind(r12)(r7);
 1061016:                             r12 = r10.i18n;
 1061017:                             r11 = r12.t;
 1061018:                             r10 = {'files': null};
 1061019:                             r14 = _env_r5_slot10;
 1061020:                             r13 = r14.join;
 1061021:                             r5 = '\n';
 1061022:                             r5 = r13.bind(r14)(r5);
 1061023:                             r10[0] = r5;
 1061024:                             r5 = 'detailsScreen.alerts.keptAsCsv.message';
 1061025:                             r5 = r11.bind(r12)(r5, r10);
 1061026:                             r5 = r8.bind(r9)(r7, r5);
 1061027: case 228:
 1061028:                             r5 = _closure1_slot6;
 1061029:                             r7 = _env_r5_slot9;
 1061030:                             r2 = r6;
 1061031:                             _closure1_slot9 = r6;
 1061032: case 243: // try_end0
 1061033:                             r5 = {'value': null, 'done': true};
 1061034:                             r5[0] = r7;
 1061035:                             return r5;
 1061036: case 255: // try_start_1
 1061037:                             r2 = r6;
 1061038:                             _closure1_slot9 = r6;
 1061039: case 262: // try_end1
 1061040:                             r5 = {'value': null, 'done': true};
 1061041:                             r5[0] = r0;
 1061042:                             return r5;
 1061043: case 274: // try_start_2
 1061044:                             r2 = r6;
 1061045:                             _closure1_slot9 = r6;
 1061046:                             throw r0;
 1061047: case 283:
 1061048:                             r5 = 1;
 1061049:                             if(!(r3 !== r5)) { _fun34916_ip = 684; continue _fun34916 }
 1061050: case 293:
 1061051:                             if(!(r3 !== r4)) { _fun34916_ip = 665; continue _fun34916 }
 1061052: case 300:
 1061053:                             var _closure1_slot7 = r8;
 1061054:                             var _closure1_slot6 = r7;
~~~

### nested prepareExport generator

Source line 1060951

~~~text
 1060941:                 r1 = r3.bind(r0)(r2, r1, r4);
 1060942:                 return r1;
 1060943:             };
 1060944:             var _closure0_slot36 = r10;
 1060945:             r9 = async function(a0, a1, a2, a3, a4, a5) { // Original name: prepareExport, environment: r2
 1060946:                 r0 = undefined;
 1060947:                 r1 = undefined;
 1060948:                 r1 = arguments;
 1060949:                 r4 = r1;
 1060950:                 r3 = makeAsyncIterator;
 1060951:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060952:                     r2 = a0;
 1060953:                     var _closure1_slot0 = r2;
 1060954:                     r2 = a1;
 1060955:                     var _closure1_slot1 = r2;
 1060956:                     r2 = a2;
 1060957:                     var _closure1_slot2 = r2;
 1060958:                     r2 = a3;
 1060959:                     var _closure1_slot3 = r2;
 1060960:                     r2 = a4;
 1060961:                     var _closure1_slot4 = r2;
 1060962:                     r2 = a5;
 1060963:                     var _closure1_slot5 = r2;
 1060964:                     r0 = 0;
 1060965:                     var _closure1_slot8 = r0;
 1060966:                     var _closure1_slot9 = r0;
 1060967:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060968:                         _fun34916: for(var _fun34916_ip = 0; ; ) switch(_fun34916_ip) {
 1060969: case 0:
 1060970:                             r0 = _closure1_slot9;
 1060971:                             r2 = r0;
 1060972:                             r4 = 2;
 1060973:                             if(!(r0 !== r4)) { _fun34916_ip = 737; continue _fun34916 }
 1060974: case 20:
 1060975:                             r0 = a1;
 1060976:                             r3 = a0;
 1060977:                             r5 = r2;
 1060978:                             r6 = 3;
 1060979:                             if(!(r5 !== r6)) { _fun34916_ip = 704; continue _fun34916 }
 1060980: case 39: // try_start_0
 1060981:                             r2 = r4;
 1060982:                             _closure1_slot9 = r4;
 1060983:                             r5 = _closure1_slot8;
 1060984:                             r7 = 0;
 1060985:                             if(!(r7 !== r5)) { _fun34916_ip = 283; continue _fun34916 }
 1060986: case 59:
 1060987:                             r5 = 1;
 1060988:                             if(!(r3 !== r5)) { _fun34916_ip = 274; continue _fun34916 }
 1060989: case 69:
 1060990:                             if(!(r3 !== r4)) { _fun34916_ip = 255; continue _fun34916 }
 1060991: case 76:
 1060992:                             r5 = _closure1_slot6;
 1060993:                             r8 = _closure1_slot7;
 1060994:                             r8 = _env_r8_slot5;
 1060995:                             r9 = r8.deactivateKeepAwake;
 1060996:                             r8 = 'export';
 1060997:                             r10 = undefined;
 1060998:                             r8 = r9.bind(r10)(r8);
 1060999:                             r9 = _env_r5_slot4;
 1061000:                             r8 = false;
 1061001:                             r8 = r9.bind(r10)(r8);
 1061002:                             r5 = _env_r5_slot10;
 1061003:                             r5 = r5.length;
 1061004:                             if(!(r5 > r7)) { _fun34916_ip = 228; continue _fun34916 }
 1061005: case 129:
 1061006:                             r5 = _closure1_slot6;
 1061007:                             r7 = _closure1_slot7;
 1061008:                             r8 = _env_r7_slot10;
 1061009:                             r9 = r8.Alert;
 1061010:                             r8 = r9.alert;
 1061011:                             r10 = _env_r7_slot28;
 1061012:                             r12 = r10.i18n;
 1061013:                             r11 = r12.t;
 1061014:                             r7 = 'detailsScreen.alerts.keptAsCsv.title';
 1061015:                             r7 = r11.bind(r12)(r7);
 1061016:                             r12 = r10.i18n;
 1061017:                             r11 = r12.t;
 1061018:                             r10 = {'files': null};
 1061019:                             r14 = _env_r5_slot10;
 1061020:                             r13 = r14.join;
 1061021:                             r5 = '\n';
 1061022:                             r5 = r13.bind(r14)(r5);
 1061023:                             r10[0] = r5;
 1061024:                             r5 = 'detailsScreen.alerts.keptAsCsv.message';
 1061025:                             r5 = r11.bind(r12)(r5, r10);
 1061026:                             r5 = r8.bind(r9)(r7, r5);
 1061027: case 228:
 1061028:                             r5 = _closure1_slot6;
 1061029:                             r7 = _env_r5_slot9;
 1061030:                             r2 = r6;
 1061031:                             _closure1_slot9 = r6;
 1061032: case 243: // try_end0
 1061033:                             r5 = {'value': null, 'done': true};
 1061034:                             r5[0] = r7;
 1061035:                             return r5;
 1061036: case 255: // try_start_1
 1061037:                             r2 = r6;
 1061038:                             _closure1_slot9 = r6;
 1061039: case 262: // try_end1
 1061040:                             r5 = {'value': null, 'done': true};
 1061041:                             r5[0] = r0;
 1061042:                             return r5;
 1061043: case 274: // try_start_2
 1061044:                             r2 = r6;
 1061045:                             _closure1_slot9 = r6;
 1061046:                             throw r0;
 1061047: case 283:
 1061048:                             r5 = 1;
 1061049:                             if(!(r3 !== r5)) { _fun34916_ip = 684; continue _fun34916 }
 1061050: case 293:
 1061051:                             if(!(r3 !== r4)) { _fun34916_ip = 665; continue _fun34916 }
 1061052: case 300:
 1061053:                             var _closure1_slot7 = r8;
 1061054:                             var _closure1_slot6 = r7;
 1061055:                             r11 = _closure1_slot0;
 1061056:                             var _closure1_slot0 = r11;
 1061057:                             r19 = _closure1_slot1;
 1061058:                             var _closure1_slot1 = r19;
 1061059:                             r18 = _closure1_slot2;
 1061060:                             var _closure1_slot2 = r18;
~~~

Source line 1060967

~~~text
 1060957:                     var _closure1_slot2 = r2;
 1060958:                     r2 = a3;
 1060959:                     var _closure1_slot3 = r2;
 1060960:                     r2 = a4;
 1060961:                     var _closure1_slot4 = r2;
 1060962:                     r2 = a5;
 1060963:                     var _closure1_slot5 = r2;
 1060964:                     r0 = 0;
 1060965:                     var _closure1_slot8 = r0;
 1060966:                     var _closure1_slot9 = r0;
 1060967:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060968:                         _fun34916: for(var _fun34916_ip = 0; ; ) switch(_fun34916_ip) {
 1060969: case 0:
 1060970:                             r0 = _closure1_slot9;
 1060971:                             r2 = r0;
 1060972:                             r4 = 2;
 1060973:                             if(!(r0 !== r4)) { _fun34916_ip = 737; continue _fun34916 }
 1060974: case 20:
 1060975:                             r0 = a1;
 1060976:                             r3 = a0;
 1060977:                             r5 = r2;
 1060978:                             r6 = 3;
 1060979:                             if(!(r5 !== r6)) { _fun34916_ip = 704; continue _fun34916 }
 1060980: case 39: // try_start_0
 1060981:                             r2 = r4;
 1060982:                             _closure1_slot9 = r4;
 1060983:                             r5 = _closure1_slot8;
 1060984:                             r7 = 0;
 1060985:                             if(!(r7 !== r5)) { _fun34916_ip = 283; continue _fun34916 }
 1060986: case 59:
 1060987:                             r5 = 1;
 1060988:                             if(!(r3 !== r5)) { _fun34916_ip = 274; continue _fun34916 }
 1060989: case 69:
 1060990:                             if(!(r3 !== r4)) { _fun34916_ip = 255; continue _fun34916 }
 1060991: case 76:
 1060992:                             r5 = _closure1_slot6;
 1060993:                             r8 = _closure1_slot7;
 1060994:                             r8 = _env_r8_slot5;
 1060995:                             r9 = r8.deactivateKeepAwake;
 1060996:                             r8 = 'export';
 1060997:                             r10 = undefined;
 1060998:                             r8 = r9.bind(r10)(r8);
 1060999:                             r9 = _env_r5_slot4;
 1061000:                             r8 = false;
 1061001:                             r8 = r9.bind(r10)(r8);
 1061002:                             r5 = _env_r5_slot10;
 1061003:                             r5 = r5.length;
 1061004:                             if(!(r5 > r7)) { _fun34916_ip = 228; continue _fun34916 }
 1061005: case 129:
 1061006:                             r5 = _closure1_slot6;
 1061007:                             r7 = _closure1_slot7;
 1061008:                             r8 = _env_r7_slot10;
 1061009:                             r9 = r8.Alert;
 1061010:                             r8 = r9.alert;
 1061011:                             r10 = _env_r7_slot28;
 1061012:                             r12 = r10.i18n;
 1061013:                             r11 = r12.t;
 1061014:                             r7 = 'detailsScreen.alerts.keptAsCsv.title';
 1061015:                             r7 = r11.bind(r12)(r7);
 1061016:                             r12 = r10.i18n;
 1061017:                             r11 = r12.t;
 1061018:                             r10 = {'files': null};
 1061019:                             r14 = _env_r5_slot10;
 1061020:                             r13 = r14.join;
 1061021:                             r5 = '\n';
 1061022:                             r5 = r13.bind(r14)(r5);
 1061023:                             r10[0] = r5;
 1061024:                             r5 = 'detailsScreen.alerts.keptAsCsv.message';
 1061025:                             r5 = r11.bind(r12)(r5, r10);
 1061026:                             r5 = r8.bind(r9)(r7, r5);
 1061027: case 228:
 1061028:                             r5 = _closure1_slot6;
 1061029:                             r7 = _env_r5_slot9;
 1061030:                             r2 = r6;
 1061031:                             _closure1_slot9 = r6;
 1061032: case 243: // try_end0
 1061033:                             r5 = {'value': null, 'done': true};
 1061034:                             r5[0] = r7;
 1061035:                             return r5;
 1061036: case 255: // try_start_1
 1061037:                             r2 = r6;
 1061038:                             _closure1_slot9 = r6;
 1061039: case 262: // try_end1
 1061040:                             r5 = {'value': null, 'done': true};
 1061041:                             r5[0] = r0;
 1061042:                             return r5;
 1061043: case 274: // try_start_2
 1061044:                             r2 = r6;
 1061045:                             _closure1_slot9 = r6;
 1061046:                             throw r0;
 1061047: case 283:
 1061048:                             r5 = 1;
 1061049:                             if(!(r3 !== r5)) { _fun34916_ip = 684; continue _fun34916 }
 1061050: case 293:
 1061051:                             if(!(r3 !== r4)) { _fun34916_ip = 665; continue _fun34916 }
 1061052: case 300:
 1061053:                             var _closure1_slot7 = r8;
 1061054:                             var _closure1_slot6 = r7;
 1061055:                             r11 = _closure1_slot0;
 1061056:                             var _closure1_slot0 = r11;
 1061057:                             r19 = _closure1_slot1;
 1061058:                             var _closure1_slot1 = r19;
 1061059:                             r18 = _closure1_slot2;
 1061060:                             var _closure1_slot2 = r18;
 1061061:                             r17 = _closure1_slot3;
 1061062:                             var _closure1_slot3 = r17;
 1061063:                             r10 = _closure1_slot4;
 1061064:                             var _closure1_slot4 = r10;
 1061065:                             r13 = _closure1_slot5;
 1061066:                             r9 = undefined;
 1061067:                             var _closure1_slot5 = r9;
 1061068:                             var _closure1_slot6 = r9;
 1061069:                             var _closure1_slot7 = r9;
 1061070:                             var _closure1_slot8 = r9;
 1061071:                             var _closure1_slot9 = r9;
 1061072:                             var _closure1_slot10 = r9;
 1061073:                             r16 = _closure0_slot4;
 1061074:                             r15 = r16.captureMessage;
 1061075:                             r14 = {'level': 'info', 'extra': null};
 1061076:                             r12 = {'deviceId': null, 'customerId': null, 'exportType': null, 'exportName': null, 'agg': null, 'numRecordings': null, 'numRecordingsShared': null};
~~~

### recording source and temp suffix

Source line 226286

~~~text
  226276:                     var _closure1_slot23 = r0;
  226277:                     var _closure1_slot24 = r0;
  226278:                     var _closure1_slot25 = r0;
  226279:                     var _closure1_slot26 = r0;
  226280:                     var _closure1_slot27 = r0;
  226281:                     var _closure1_slot28 = r0;
  226282:                     var _closure1_slot29 = r0;
  226283:                     var _closure1_slot30 = r0;
  226284:                     var _closure1_slot31 = r0;
  226285:                     var _closure1_slot32 = r0;
  226286:                     var _closure1_slot33 = r0;
  226287:                     var _closure1_slot34 = r0;
  226288:                     var _closure1_slot35 = r0;
  226289:                     var _closure1_slot36 = r0;
  226290:                     var _closure1_slot37 = r0;
  226291:                     r6 = _closure0_slot1;
  226292:                     r4 = r6.useContext;
  226293:                     r11 = _closure0_slot11;
  226294:                     r2 = r11.NavigationStateContext;
  226295:                     r4 = r4.bind(r6)(r2);
  226296:                     r2 = _closure0_slot18;
  226297:                     r2 = r2.useNavigationIndependentTree;
  226298:                     r2 = r2.bind(r0)();
  226299:                     r4 = r4.isDefault;
  226300:                     if(r4) { _fun6880_ip = 290; continue _fun6880 }
  226301: case 258:
  226302:                     if(r2) { _fun6880_ip = 290; continue _fun6880 }
  226303: case 261:
  226304:                     r2 = global;
  226305:                     r5 = r2.Error;
  226306:                     r4 = Object.create(r5.prototype);
  226307:                     r39 = "Looks like you have nested a 'NavigationContainer' inside another. Normally you need only one container at the root of the app, so this was probably an error. If this was intentional, wrap the container in 'NavigationIndependentTree' explicitly. Note that this will make the child navigators disconnected from the parent and you won't be able to navigate between them.";
  226308:                     r40 = r4;
  226309:                     r2 = new r41[r5](r40, r39);
  226310:                     r2 = r2 instanceof Object ? r2 : r4;
  226311:                     throw r2;
  226312: case 290:
  226313:                     r28 = a1;
  226314:                     r2 = _closure0_slot20;
  226315:                     r4 = r2.useSyncState;
  226316:                     r2 = function() { // Environment: r3
  226317:                         _fun23874: for(var _fun23874_ip = 0; ; ) switch(_fun23874_ip) {
  226318: case 0:
  226319:                             r3 = _closure0_slot22;
  226320:                             r6 = _closure1_slot0;
  226321:                             r0 = null;
  226322:                             r1 = r6 == r0;
  226323:                             r5 = undefined;
  226324:                             if(r1) { _fun23874_ip = 28; continue _fun23874 }
  226325: case 25:
  226326:                             r5 = r6;
  226327: case 28:
  226328:                             if(!(typeof r3 !== 'object')) { _fun23874_ip = 44; continue _fun23874 }
  226329: case 36:
  226330:                             r9 = 'Trying to call a non-function';
  226331:                             r3 = throwTypeError(r10);
  226332: case 44:
  226333:                             r2 = undefined;
  226334:                             if(!(r5 !== r2)) { _fun23874_ip = 127; continue _fun23874 }
  226335: case 50:
  226336:                             r3 = r5.key;
  226337:                             r3 = r5.routeNames;
  226338:                             r9 = {};
  226339:                             r7 = Object.assign(Object.create(r0), {'key': 0, 'routeNames': 0});
  226340:                             r8 = r5;
  226341:                             r8 = copyDataProperties(r10, r9, r8);
  226342:                             r3 = {};
  226343:                             r9 = r3;
  226344:                             r6 = copyDataProperties(r10, r9);
  226345:                             r0 = true;
  226346:                             r3['stale'] = r0;
  226347:                             r6 = r5.routes;
  226348:                             r5 = r6.map;
  226349:                             r4 = function(a0) { // Environment: r4
  226350:                                 _fun23873: for(var _fun23873_ip = 0; ; ) switch(_fun23873_ip) {
  226351: case 0:
  226352:                                     r1 = a0;
  226353:                                     r2 = r1.state;
  226354:                                     r3 = undefined;
  226355:                                     if(!(r2 !== r3)) { _fun23873_ip = 150; continue _fun23873 }
  226356: case 17:
  226357:                                     r2 = {};
  226358:                                     r10 = r2;
  226359:                                     r9 = r1;
  226360:                                     r4 = copyDataProperties(r11, r10);
  226361:                                     r4 = _closure0_slot22;
  226362:                                     r6 = r1.state;
  226363:                                     if(!(typeof r4 !== 'object')) { _fun23873_ip = 57; continue _fun23873 }
  226364: case 49:
  226365:                                     r10 = 'Trying to call a non-function';
  226366:                                     r4 = throwTypeError(r11);
  226367: case 57:
  226368:                                     r3 = undefined;
  226369:                                     if(!(r6 !== r3)) { _fun23873_ip = 142; continue _fun23873 }
  226370: case 63:
  226371:                                     r4 = r6.key;
  226372:                                     r4 = r6.routeNames;
  226373:                                     r10 = {};
  226374:                                     r0 = null;
  226375:                                     r8 = Object.assign(Object.create(r0), {'key': 0, 'routeNames': 0});
  226376:                                     r9 = r6;
  226377:                                     r9 = copyDataProperties(r11, r10, r9);
  226378:                                     r4 = {};
  226379:                                     r10 = r4;
  226380:                                     r7 = copyDataProperties(r11, r10);
  226381:                                     r0 = true;
  226382:                                     r4['stale'] = r0;
  226383:                                     r7 = r6.routes;
  226384:                                     r6 = r7.map;
  226385:                                     r5 = /* fn#23873 recursive */;
  226386:                                     r5 = r6.bind(r7)(r5);
  226387:                                     r4['routes'] = r5;
  226388:                                     r3 = r4;
  226389: case 142:
  226390:                                     r2['state'] = r3;
  226391:                                     return r2;
  226392: case 150:
  226393:                                     return r1;
  226394:                                 }
  226395:                             };
~~~

Source line 226918

~~~text
  226908:                         r0[6] = r2;
  226909:                         r2 = _closure1_slot7;
  226910:                         r0[7] = r2;
  226911:                         r1 = _closure1_slot17;
  226912:                         r0[8] = r1;
  226913:                         return r0;
  226914:                     };
  226915:                     r12 = r15.bind(r6)(r5, r12);
  226916:                     r5 = r6.useRef;
  226917:                     r5 = r5.bind(r6)(r1);
  226918:                     _closure1_slot33 = r5;
  226919:                     r18 = r6.useCallback;
  226920:                     r15 = new Array(0);
  226921:                     r5 = function() { // Environment: r3
  226922:                         r0 = _closure1_slot33;
  226923:                         r0 = r0.current;
  226924:                         return r0;
  226925:                     };
  226926:                     r5 = r18.bind(r6)(r5, r15);
  226927:                     _closure1_slot34 = r5;
  226928:                     r18 = r6.useMemo;
  226929:                     r15 = new Array(6);
  226930:                     r15[0] = r7;
  226931:                     r15[1] = r24;
  226932:                     r15[2] = r22;
  226933:                     r15[3] = r21;
  226934:                     r15[4] = r19;
  226935:                     r15[5] = r5;
  226936:                     r5 = function() { // Environment: r3
  226937:                         r0 = {'state': null, 'getState': null, 'setState': null, 'getKey': null, 'setKey': null, 'getIsInitial': null};
  226938:                         r2 = _closure1_slot3;
  226939:                         r0[0] = r2;
  226940:                         r2 = _closure1_slot4;
  226941:                         r0[1] = r2;
  226942:                         r2 = _closure1_slot5;
  226943:                         r0[2] = r2;
  226944:                         r2 = _closure1_slot10;
  226945:                         r0[3] = r2;
  226946:                         r2 = _closure1_slot11;
  226947:                         r0[4] = r2;
  226948:                         r1 = _closure1_slot34;
  226949:                         r0[5] = r1;
  226950:                         return r0;
  226951:                     };
  226952:                     r15 = r18.bind(r6)(r5, r15);
  226953:                     r5 = r6.useRef;
  226954:                     r5 = r5.bind(r6)(r16);
  226955:                     _closure1_slot35 = r5;
  226956:                     r5 = r6.useRef;
  226957:                     r5 = r5.bind(r6)(r13);
  226958:                     _closure1_slot36 = r5;
  226959:                     r13 = r6.useEffect;
  226960:                     r5 = function() { // Environment: r3
  226961:                         r2 = _closure1_slot33;
  226962:                         r0 = false;
  226963:                         r2['current'] = r0;
  226964:                         r3 = _closure1_slot36;
  226965:                         r2 = _closure1_slot1;
  226966:                         r3['current'] = r2;
  226967:                         r2 = _closure1_slot35;
  226968:                         r1 = _closure1_slot2;
  226969:                         r2['current'] = r1;
  226970:                         r0 = undefined;
  226971:                         return r0;
  226972:                     };
  226973:                     r5 = r13.bind(r6)(r5);
  226974:                     r5 = r6.useRef;
  226975:                     r1 = false;
  226976:                     r5 = r5.bind(r6)(r1);
  226977:                     _closure1_slot37 = r5;
  226978:                     r13 = r6.useEffect;
  226979:                     r5 = new Array(3);
  226980:                     r5[0] = r7;
  226981:                     r5[1] = r4;
  226982:                     r5[2] = r9;
  226983:                     r4 = function() { // Environment: r3
  226984:                         _fun23895: for(var _fun23895_ip = 0; ; ) switch(_fun23895_ip) {
  226985: case 0:
  226986:                             r2 = _closure1_slot37;
  226987:                             r3 = r2.current;
  226988:                             if(r3) { _fun23895_ip = 75; continue _fun23895 }
  226989: case 15:
  226990:                             r3 = _closure1_slot23;
  226991:                             r0 = undefined;
  226992:                             r3 = r3.bind(r0)();
  226993:                             if(!r3) { _fun23895_ip = 75; continue _fun23895 }
  226994: case 28:
  226995:                             r0 = true;
  226996:                             r2['current'] = r0;
  226997:                             r3 = _closure1_slot35;
  226998:                             r2 = r3.current;
  226999:                             r0 = null;
  227000:                             if(!(r2 != r0)) { _fun23895_ip = 55; continue _fun23895 }
  227001: case 51:
  227002:                             r2 = r2.bind(r3)();
  227003: case 55:
  227004:                             r3 = _closure1_slot24;
  227005:                             r2 = r3.emit;
  227006:                             r1 = {'type': 'ready'};
  227007:                             r1 = r2.bind(r3)(r1);
  227008: case 75:
  227009:                             r0 = undefined;
  227010:                             return r0;
  227011:                         }
  227012:                     };
  227013:                     r4 = r13.bind(r6)(r4, r5);
  227014:                     r5 = r6.useEffect;
  227015:                     r4 = new Array(3);
  227016:                     r4[0] = r10;
  227017:                     r4[1] = r9;
  227018:                     r4[2] = r7;
  227019:                     r3 = function() { // Environment: r3
  227020:                         _fun23896: for(var _fun23896_ip = 0; ; ) switch(_fun23896_ip) {
  227021: case 0:
  227022:                             r1 = _closure1_slot31;
  227023:                             r6 = _closure1_slot3;
  227024:                             r1['current'] = r6;
  227025:                             r4 = _closure1_slot24;
  227026:                             r3 = r4.emit;
  227027:                             r1 = {'type': 'state', 'data': null};
~~~

Source line 226922

~~~text
  226912:                         r0[8] = r1;
  226913:                         return r0;
  226914:                     };
  226915:                     r12 = r15.bind(r6)(r5, r12);
  226916:                     r5 = r6.useRef;
  226917:                     r5 = r5.bind(r6)(r1);
  226918:                     _closure1_slot33 = r5;
  226919:                     r18 = r6.useCallback;
  226920:                     r15 = new Array(0);
  226921:                     r5 = function() { // Environment: r3
  226922:                         r0 = _closure1_slot33;
  226923:                         r0 = r0.current;
  226924:                         return r0;
  226925:                     };
  226926:                     r5 = r18.bind(r6)(r5, r15);
  226927:                     _closure1_slot34 = r5;
  226928:                     r18 = r6.useMemo;
  226929:                     r15 = new Array(6);
  226930:                     r15[0] = r7;
  226931:                     r15[1] = r24;
  226932:                     r15[2] = r22;
  226933:                     r15[3] = r21;
  226934:                     r15[4] = r19;
  226935:                     r15[5] = r5;
  226936:                     r5 = function() { // Environment: r3
  226937:                         r0 = {'state': null, 'getState': null, 'setState': null, 'getKey': null, 'setKey': null, 'getIsInitial': null};
  226938:                         r2 = _closure1_slot3;
  226939:                         r0[0] = r2;
  226940:                         r2 = _closure1_slot4;
  226941:                         r0[1] = r2;
  226942:                         r2 = _closure1_slot5;
  226943:                         r0[2] = r2;
  226944:                         r2 = _closure1_slot10;
  226945:                         r0[3] = r2;
  226946:                         r2 = _closure1_slot11;
  226947:                         r0[4] = r2;
  226948:                         r1 = _closure1_slot34;
  226949:                         r0[5] = r1;
  226950:                         return r0;
  226951:                     };
  226952:                     r15 = r18.bind(r6)(r5, r15);
  226953:                     r5 = r6.useRef;
  226954:                     r5 = r5.bind(r6)(r16);
  226955:                     _closure1_slot35 = r5;
  226956:                     r5 = r6.useRef;
  226957:                     r5 = r5.bind(r6)(r13);
  226958:                     _closure1_slot36 = r5;
  226959:                     r13 = r6.useEffect;
  226960:                     r5 = function() { // Environment: r3
  226961:                         r2 = _closure1_slot33;
  226962:                         r0 = false;
  226963:                         r2['current'] = r0;
  226964:                         r3 = _closure1_slot36;
  226965:                         r2 = _closure1_slot1;
  226966:                         r3['current'] = r2;
  226967:                         r2 = _closure1_slot35;
  226968:                         r1 = _closure1_slot2;
  226969:                         r2['current'] = r1;
  226970:                         r0 = undefined;
  226971:                         return r0;
  226972:                     };
  226973:                     r5 = r13.bind(r6)(r5);
  226974:                     r5 = r6.useRef;
  226975:                     r1 = false;
  226976:                     r5 = r5.bind(r6)(r1);
  226977:                     _closure1_slot37 = r5;
  226978:                     r13 = r6.useEffect;
  226979:                     r5 = new Array(3);
  226980:                     r5[0] = r7;
  226981:                     r5[1] = r4;
  226982:                     r5[2] = r9;
  226983:                     r4 = function() { // Environment: r3
  226984:                         _fun23895: for(var _fun23895_ip = 0; ; ) switch(_fun23895_ip) {
  226985: case 0:
  226986:                             r2 = _closure1_slot37;
  226987:                             r3 = r2.current;
  226988:                             if(r3) { _fun23895_ip = 75; continue _fun23895 }
  226989: case 15:
  226990:                             r3 = _closure1_slot23;
  226991:                             r0 = undefined;
  226992:                             r3 = r3.bind(r0)();
  226993:                             if(!r3) { _fun23895_ip = 75; continue _fun23895 }
  226994: case 28:
  226995:                             r0 = true;
  226996:                             r2['current'] = r0;
  226997:                             r3 = _closure1_slot35;
  226998:                             r2 = r3.current;
  226999:                             r0 = null;
  227000:                             if(!(r2 != r0)) { _fun23895_ip = 55; continue _fun23895 }
  227001: case 51:
  227002:                             r2 = r2.bind(r3)();
  227003: case 55:
  227004:                             r3 = _closure1_slot24;
  227005:                             r2 = r3.emit;
  227006:                             r1 = {'type': 'ready'};
  227007:                             r1 = r2.bind(r3)(r1);
  227008: case 75:
  227009:                             r0 = undefined;
  227010:                             return r0;
  227011:                         }
  227012:                     };
  227013:                     r4 = r13.bind(r6)(r4, r5);
  227014:                     r5 = r6.useEffect;
  227015:                     r4 = new Array(3);
  227016:                     r4[0] = r10;
  227017:                     r4[1] = r9;
  227018:                     r4[2] = r7;
  227019:                     r3 = function() { // Environment: r3
  227020:                         _fun23896: for(var _fun23896_ip = 0; ; ) switch(_fun23896_ip) {
  227021: case 0:
  227022:                             r1 = _closure1_slot31;
  227023:                             r6 = _closure1_slot3;
  227024:                             r1['current'] = r6;
  227025:                             r4 = _closure1_slot24;
  227026:                             r3 = r4.emit;
  227027:                             r1 = {'type': 'state', 'data': null};
  227028:                             r5 = {'state': null};
  227029:                             r5[0] = r6;
  227030:                             r1[1] = r5;
  227031:                             r1 = r3.bind(r4)(r1);
~~~

Source line 226961

~~~text
  226951:                     };
  226952:                     r15 = r18.bind(r6)(r5, r15);
  226953:                     r5 = r6.useRef;
  226954:                     r5 = r5.bind(r6)(r16);
  226955:                     _closure1_slot35 = r5;
  226956:                     r5 = r6.useRef;
  226957:                     r5 = r5.bind(r6)(r13);
  226958:                     _closure1_slot36 = r5;
  226959:                     r13 = r6.useEffect;
  226960:                     r5 = function() { // Environment: r3
  226961:                         r2 = _closure1_slot33;
  226962:                         r0 = false;
  226963:                         r2['current'] = r0;
  226964:                         r3 = _closure1_slot36;
  226965:                         r2 = _closure1_slot1;
  226966:                         r3['current'] = r2;
  226967:                         r2 = _closure1_slot35;
  226968:                         r1 = _closure1_slot2;
  226969:                         r2['current'] = r1;
  226970:                         r0 = undefined;
  226971:                         return r0;
  226972:                     };
  226973:                     r5 = r13.bind(r6)(r5);
  226974:                     r5 = r6.useRef;
  226975:                     r1 = false;
  226976:                     r5 = r5.bind(r6)(r1);
  226977:                     _closure1_slot37 = r5;
  226978:                     r13 = r6.useEffect;
  226979:                     r5 = new Array(3);
  226980:                     r5[0] = r7;
  226981:                     r5[1] = r4;
  226982:                     r5[2] = r9;
  226983:                     r4 = function() { // Environment: r3
  226984:                         _fun23895: for(var _fun23895_ip = 0; ; ) switch(_fun23895_ip) {
  226985: case 0:
  226986:                             r2 = _closure1_slot37;
  226987:                             r3 = r2.current;
  226988:                             if(r3) { _fun23895_ip = 75; continue _fun23895 }
  226989: case 15:
  226990:                             r3 = _closure1_slot23;
  226991:                             r0 = undefined;
  226992:                             r3 = r3.bind(r0)();
  226993:                             if(!r3) { _fun23895_ip = 75; continue _fun23895 }
  226994: case 28:
  226995:                             r0 = true;
  226996:                             r2['current'] = r0;
  226997:                             r3 = _closure1_slot35;
  226998:                             r2 = r3.current;
  226999:                             r0 = null;
  227000:                             if(!(r2 != r0)) { _fun23895_ip = 55; continue _fun23895 }
  227001: case 51:
  227002:                             r2 = r2.bind(r3)();
  227003: case 55:
  227004:                             r3 = _closure1_slot24;
  227005:                             r2 = r3.emit;
  227006:                             r1 = {'type': 'ready'};
  227007:                             r1 = r2.bind(r3)(r1);
  227008: case 75:
  227009:                             r0 = undefined;
  227010:                             return r0;
  227011:                         }
  227012:                     };
  227013:                     r4 = r13.bind(r6)(r4, r5);
  227014:                     r5 = r6.useEffect;
  227015:                     r4 = new Array(3);
  227016:                     r4[0] = r10;
  227017:                     r4[1] = r9;
  227018:                     r4[2] = r7;
  227019:                     r3 = function() { // Environment: r3
  227020:                         _fun23896: for(var _fun23896_ip = 0; ; ) switch(_fun23896_ip) {
  227021: case 0:
  227022:                             r1 = _closure1_slot31;
  227023:                             r6 = _closure1_slot3;
  227024:                             r1['current'] = r6;
  227025:                             r4 = _closure1_slot24;
  227026:                             r3 = r4.emit;
  227027:                             r1 = {'type': 'state', 'data': null};
  227028:                             r5 = {'state': null};
  227029:                             r5[0] = r6;
  227030:                             r1[1] = r5;
  227031:                             r1 = r3.bind(r4)(r1);
  227032:                             r1 = _closure1_slot8;
  227033:                             r3 = r1.current;
  227034:                             if(r3) { _fun23896_ip = 99; continue _fun23896 }
  227035: case 67:
  227036:                             r4 = _closure1_slot36;
  227037:                             r3 = r4.current;
  227038:                             if(!r3) { _fun23896_ip = 99; continue _fun23896 }
  227039: case 79:
  227040:                             r2 = _closure1_slot21;
  227041:                             r0 = undefined;
  227042:                             r3 = r2.bind(r0)();
  227043:                             r2 = r4.current;
  227044:                             r2 = r2.bind(r4)(r3);
  227045: case 99:
  227046:                             r0 = false;
  227047:                             r1['current'] = r0;
  227048:                             r0 = undefined;
  227049:                             return r0;
  227050:                         }
  227051:                     };
  227052:                     r3 = r5.bind(r6)(r3, r4);
  227053:                     r3 = r2.default;
  227054:                     r2 = function(a0) {
  227055:                         r0 = undefined;
  227056:                         return r0;
  227057:                     };
  227058:                     r2 = r3.bind(r0)(r2);
  227059:                     r30 = _closure0_slot21;
  227060:                     r4 = r30.jsx;
  227061:                     r3 = _closure0_slot10;
  227062:                     r3 = r3.NavigationIndependentTreeContext;
  227063:                     r3 = r3.Provider;
  227064:                     r7 = r30.jsx;
  227065:                     r5 = _closure0_slot9;
  227066:                     r5 = r5.NavigationContainerRefContext;
  227067:                     r6 = r5.Provider;
  227068:                     r5 = {'value': null, 'children': null};
  227069:                     r5[0] = r8;
  227070:                     r10 = r30.jsx;
~~~

Source line 247852

~~~text
  247842:                     r35 = r33().value;
  247843:                     r33 = r27;
  247844:                     r33 = r33 === r1;
  247845:                     r19 = undefined;
  247846:                     r31 = r33;
  247847:                     if(r33) { _fun7051_ip = 1096; continue _fun7051 }
  247848: case 1090:
  247849:                     r19 = r35;
  247850:                     r31 = r33;
  247851: case 1096:
  247852:                     var _closure1_slot33 = r19;
  247853:                     if(r31) { _fun7051_ip = 1106; continue _fun7051 }
  247854: case 1103:
  247855:                     r27.return();
  247856: case 1106:
  247857:                     r31 = r20.UNSTABLE_routeNamesChangeBehavior;
  247858:                     r27 = 'lastUnhandled';
  247859:                     if(!(r31 === r27)) { _fun7051_ip = 1132; continue _fun7051 }
  247860: case 1120:
  247861:                     if(!r26) { _fun7051_ip = 1132; continue _fun7051 }
  247862: case 1123:
  247863:                     if(!(r28 !== r26)) { _fun7051_ip = 1132; continue _fun7051 }
  247864: case 1127:
  247865:                     r26 = r19.bind(r1)(r26);
  247866: case 1132:
  247867:                     r10 = r10.bind(r1)(r9);
  247868:                     if(!r10) { _fun7051_ip = 1143; continue _fun7051 }
  247869: case 1140:
  247870:                     r4 = r9;
  247871: case 1143:
  247872:                     var _closure1_slot34 = r4;
  247873:                     var _closure1_slot35 = r4;
  247874:                     var _closure1_slot36 = r32;
  247875:                     if(!(r28 != r11)) { _fun7051_ip = 1180; continue _fun7051 }
  247876: case 1159:
  247877:                     r5 = r5.bind(r1)(r28);
  247878:                     if(r5) { _fun7051_ip = 1180; continue _fun7051 }
  247879: case 1167:
  247880:                     r5 = r19.bind(r1)(r1);
  247881:                     r9 = r4;
  247882:                     _fun7051_ip = 1369; continue _fun7051;
  247883: case 1180:
  247884:                     r10 = r28 == r11;
  247885:                     r5 = undefined;
  247886:                     if(r10) { _fun7051_ip = 1210; continue _fun7051 }
  247887: case 1189:
  247888:                     r31 = r28.routes;
  247889:                     r26 = r31.every;
  247890:                     r10 = function(a0) { // Environment: r2
  247891:                         r2 = _closure1_slot12;
  247892:                         r1 = r2.includes;
  247893:                         r0 = a0;
  247894:                         r0 = r0.name;
  247895:                         r0 = r1.bind(r2)(r0);
  247896:                         return r0;
  247897:                     };
  247898:                     r5 = r26.bind(r31)(r10);
  247899: case 1210:
  247900:                     if(!r5) { _fun7051_ip = 1246; continue _fun7051 }
  247901: case 1213:
  247902:                     r10 = r4 == r11;
  247903:                     r5 = undefined;
  247904:                     if(r10) { _fun7051_ip = 1243; continue _fun7051 }
  247905: case 1222:
  247906:                     r31 = r4.routes;
  247907:                     r26 = r31.every;
  247908:                     r10 = function(a0) { // Environment: r2
  247909:                         r3 = _closure1_slot12;
  247910:                         r2 = r3.includes;
  247911:                         r1 = a0;
  247912:                         r1 = r1.name;
  247913:                         r1 = r2.bind(r3)(r1);
  247914:                         r0 = !r1;
  247915:                         return r0;
  247916:                     };
  247917:                     r5 = r26.bind(r31)(r10);
  247918: case 1243:
  247919:                     if(r5) { _fun7051_ip = 1326; continue _fun7051 }
  247920: case 1246:
  247921:                     r5 = _closure0_slot7;
  247922:                     r10 = r5.isArrayEqual;
  247923:                     r5 = r4.routeNames;
  247924:                     r5 = r10.bind(r1)(r5, r25);
  247925:                     if(!r5) { _fun7051_ip = 1283; continue _fun7051 }
  247926: case 1271:
  247927:                     r5 = r18.length;
  247928:                     r9 = r4;
  247929:                     if(!(r5 !== r30)) { _fun7051_ip = 1369; continue _fun7051 }
  247930: case 1283:
  247931:                     r10 = r8.getStateForRouteNamesChange;
  247932:                     r5 = {'routeNames': null, 'routeParamList': null, 'routeGetIdList': null, 'routeKeyChanges': null};
  247933:                     r5[0] = r25;
  247934:                     r5[1] = r24;
  247935:                     r5[2] = r23;
  247936:                     r5[3] = r18;
  247937:                     r5 = r10.bind(r8)(r4, r5);
  247938:                     _closure1_slot35 = r5;
  247939:                     r9 = r5;
  247940:                     _fun7051_ip = 1369; continue _fun7051;
  247941: case 1326:
  247942:                     r5 = true;
  247943:                     _closure1_slot36 = r5;
  247944:                     r10 = r8.getRehydratedState;
  247945:                     r5 = {'routeNames': null, 'routeParamList': null, 'routeGetIdList': null};
  247946:                     r5[0] = r25;
  247947:                     r5[1] = r24;
  247948:                     r5[2] = r23;
  247949:                     r5 = r10.bind(r8)(r28, r5);
  247950:                     _closure1_slot35 = r5;
  247951:                     r9 = r5;
  247952: case 1369:
  247953:                     r10 = r22 == r11;
  247954:                     r5 = undefined;
  247955:                     if(r10) { _fun7051_ip = 1383; continue _fun7051 }
  247956: case 1378:
  247957:                     r5 = r22.params;
  247958: case 1383:
  247959:                     r18 = r5 === r6;
  247960:                     var _closure1_slot37 = r18;
  247961:                     r5 = r22 == r11;
~~~

Source line 248168

~~~text
  248158:                             r0 = _closure1_slot38;
  248159:                             if(!r0) { _fun24060_ip = 41; continue _fun24060 }
  248160: case 10:
  248161:                             r4 = _closure1_slot29;
  248162:                             r3 = _closure1_slot35;
  248163:                             r0 = undefined;
  248164:                             r3 = r4.bind(r0)(r3);
  248165:                             r1 = _closure1_slot36;
  248166:                             if(!r1) { _fun24060_ip = 41; continue _fun24060 }
  248167: case 32:
  248168:                             r2 = _closure1_slot33;
  248169:                             r2 = r2.bind(r0)(r0);
  248170: case 41:
  248171:                             r0 = undefined;
  248172:                             return r0;
  248173:                         }
  248174:                     };
  248175:                     r4 = r5.bind(r1)(r4);
  248176:                     _closure1_slot34 = r6;
  248177:                     r5 = r21.useEffect;
  248178:                     r4 = function() { // Environment: r2
  248179:                         r2 = _closure1_slot28;
  248180:                         r1 = _closure1_slot34;
  248181:                         r2['current'] = r1;
  248182:                         r0 = undefined;
  248183:                         return r0;
  248184:                     };
  248185:                     r4 = r5.bind(r21)(r4);
  248186:                     r4 = r21.useRef;
  248187:                     r4 = r4.bind(r21)(r11);
  248188:                     var _closure1_slot39 = r4;
  248189:                     r9 = r21.useEffect;
  248190:                     r5 = new Array(0);
  248191:                     r4 = function() { // Environment: r2
  248192:                         _fun24062: for(var _fun24062_ip = 0; ; ) switch(_fun24062_ip) {
  248193: case 0:
  248194:                             r2 = _closure1_slot27;
  248195:                             r0 = false;
  248196:                             r2['current'] = r0;
  248197:                             r3 = _closure1_slot23;
  248198:                             r2 = _closure1_slot2;
  248199:                             r0 = undefined;
  248200:                             r2 = r3.bind(r0)(r2);
  248201:                             r2 = _closure1_slot25;
  248202:                             r2 = r2.bind(r0)();
  248203:                             if(!r2) { _fun24062_ip = 52; continue _fun24062 }
  248204: case 41:
  248205:                             r2 = _closure1_slot26;
  248206:                             r2 = r2.bind(r0)();
  248207:                             if(!r2) { _fun24062_ip = 84; continue _fun24062 }
  248208: case 52:
  248209:                             r3 = _closure1_slot39;
  248210:                             r4 = r3.current;
  248211:                             r2 = _closure1_slot34;
  248212:                             if(!(r4 !== r2)) { _fun24062_ip = 84; continue _fun24062 }
  248213: case 69:
  248214:                             r4 = _closure1_slot29;
  248215:                             r4 = r4.bind(r0)(r2);
  248216:                             r3['current'] = r2;
  248217: case 84:
  248218:                             r1 = function() { // Environment: r1
  248219:                                 _fun31738: for(var _fun31738_ip = 0; ; ) switch(_fun31738_ip) {
  248220: case 0:
  248221:                                     r3 = _closure1_slot21;
  248222:                                     r0 = undefined;
  248223:                                     r3 = r3.bind(r0)();
  248224:                                     if(!(r3 !== r0)) { _fun31738_ip = 54; continue _fun31738 }
  248225: case 17:
  248226:                                     r3 = _closure1_slot24;
  248227:                                     r4 = r3.bind(r0)();
  248228:                                     r3 = _closure1_slot2;
  248229:                                     if(!(r4 === r3)) { _fun31738_ip = 54; continue _fun31738 }
  248230: case 33:
  248231:                                     r3 = _closure1_slot22;
  248232:                                     r3 = r3.bind(r0)(r0);
  248233:                                     r3 = _closure1_slot27;
  248234:                                     r1 = true;
  248235:                                     r3['current'] = r1;
  248236: case 54:
  248237:                                     r2 = _closure1_slot39;
  248238:                                     r1 = null;
  248239:                                     r2['current'] = r1;
  248240:                                     return r0;
  248241:                                 }
  248242:                             };
  248243:                             return r1;
  248244:                         }
  248245:                     };
  248246:                     r4 = r9.bind(r21)(r4, r5);
  248247:                     r5 = r3.default;
  248248:                     r4 = function() { // Environment: r2
  248249:                         _fun24063: for(var _fun24063_ip = 0; ; ) switch(_fun24063_ip) {
  248250: case 0:
  248251:                             r1 = _closure1_slot21;
  248252:                             r0 = undefined;
  248253:                             r1 = r1.bind(r0)();
  248254:                             r2 = _closure0_slot5;
  248255:                             r2 = r2.deepFreeze;
  248256:                             r4 = _closure1_slot18;
  248257:                             r4 = r4.bind(r0)(r1);
  248258:                             if(r4) { _fun24063_ip = 42; continue _fun24063 }
  248259: case 38:
  248260:                             r1 = _closure1_slot30;
  248261: case 42:
  248262:                             r1 = r2.bind(r0)(r1);
  248263:                             return r1;
  248264:                         }
  248265:                     };
  248266:                     r13 = r5.bind(r1)(r4);
  248267:                     r4 = _closure0_slot20;
  248268:                     r5 = r4.useEventEmitter;
  248269:                     r4 = function(a0) { // Environment: r2
  248270:                         _fun24064: for(var _fun24064_ip = 0; ; ) switch(_fun24064_ip) {
  248271: case 0:
  248272:                             r4 = a0;
  248273:                             var _closure2_slot0 = r4;
  248274:                             r8 = new Array(0);
  248275:                             r5 = r4.target;
  248276:                             r4 = _closure1_slot34;
  248277:                             r7 = r4.routes;
~~~

Source line 248649

~~~text
  248639:                             if(!(typeof r6 === 'boolean')) { _fun24066_ip = 262; continue _fun24066 }
  248640: case 252:
  248641:                             r6 = r4.payload;
  248642:                             r5 = r6.path;
  248643: case 262:
  248644:                             r6 = {'routes': null};
  248645:                             r7[2] = r5;
  248646:                             r5 = new Array(1);
  248647:                             r5[0] = r7;
  248648:                             r6[0] = r5;
  248649:                             r5 = _closure1_slot33;
  248650:                             r5 = r5.bind(r0)(r6);
  248651: case 293:
  248652:                             r3 = _closure1_slot41;
  248653:                             r0 = null;
  248654:                             if(!(r3 != r0)) { _fun24066_ip = 310; continue _fun24066 }
  248655: case 303:
  248656:                             r0 = undefined;
  248657:                             r3 = r3.bind(r0)(r4);
  248658: case 310:
  248659:                             r0 = undefined;
  248660:                             return r0;
  248661:                         }
  248662:                     };
  248663:                     r5 = r4.bind(r1)(r3);
  248664:                     r3 = _closure0_slot26;
  248665:                     r4 = r3.useNavigationHelpers;
  248666:                     r3 = {'id': null, 'onAction': null, 'onUnhandledAction': null, 'getState': null, 'state': null, 'emitter': null, 'router': null};
  248667:                     r20 = r20.id;
  248668:                     r3[0] = r20;
  248669:                     r3[1] = r14;
  248670:                     r3[2] = r5;
  248671:                     r3[3] = r13;
  248672:                     r3[4] = r6;
  248673:                     r3[5] = r7;
  248674:                     r3[6] = r8;
  248675:                     r5 = r4.bind(r1)(r3);
  248676:                     var _closure1_slot42 = r5;
  248677:                     r3 = _closure0_slot21;
  248678:                     r4 = r3.useFocusedListenersChildrenAdapter;
  248679:                     r3 = {'navigation': null, 'focusedListeners': null};
  248680:                     r3[0] = r5;
  248681:                     r19 = r19.focus;
  248682:                     r3[1] = r19;
  248683:                     r3 = r4.bind(r1)(r3);
  248684:                     r3 = _closure0_slot29;
  248685:                     r4 = r3.useOnGetState;
  248686:                     r3 = {'getState': null, 'getStateListeners': null};
  248687:                     r3[0] = r13;
  248688:                     r18 = r18.getState;
  248689:                     r3[1] = r18;
  248690:                     r3 = r4.bind(r1)(r3);
  248691:                     r3 = _closure0_slot19;
  248692:                     r4 = r3.useDescriptors;
  248693:                     r3 = {'state': null, 'screens': null, 'navigation': null, 'screenOptions': null, 'screenLayout': null, 'onAction': null, 'getState': null, 'setState': null, 'onRouteFocus': null, 'addListener': null, 'addKeyedListener': null, 'router': null, 'emitter': null};
  248694:                     r3[0] = r6;
  248695:                     r3[1] = r17;
  248696:                     r3[2] = r5;
  248697:                     r3[3] = r16;
  248698:                     r3[4] = r15;
  248699:                     r3[5] = r14;
  248700:                     r3[6] = r13;
  248701:                     r3[7] = r12;
  248702:                     r3[8] = r11;
  248703:                     r3[9] = r10;
  248704:                     r3[10] = r9;
  248705:                     r3[11] = r8;
  248706:                     r3[12] = r7;
  248707:                     r3 = r4.bind(r1)(r3);
  248708:                     r4 = r3.describe;
  248709:                     r3 = r3.descriptors;
  248710:                     var _closure1_slot43 = r3;
  248711:                     r7 = _closure0_slot18;
  248712:                     r8 = r7.useCurrentRender;
  248713:                     r7 = {'state': null, 'navigation': null, 'descriptors': null};
  248714:                     r7[0] = r6;
  248715:                     r7[1] = r5;
  248716:                     r7[2] = r3;
  248717:                     r7 = r8.bind(r1)(r7);
  248718:                     r2 = function(a0) { // Original name: render, environment: r2
  248719:                         _fun24067: for(var _fun24067_ip = 0; ; ) switch(_fun24067_ip) {
  248720: case 0:
  248721:                             r3 = a0;
  248722:                             r2 = _closure1_slot6;
  248723:                             r0 = null;
  248724:                             r16 = r3;
  248725:                             if(!(r2 != r0)) { _fun24067_ip = 60; continue _fun24067 }
  248726: case 19:
  248727:                             r1 = {'state': null, 'descriptors': null, 'navigation': null, 'children': null};
  248728:                             r4 = _closure1_slot34;
  248729:                             r1[0] = r4;
  248730:                             r4 = _closure1_slot43;
  248731:                             r1[1] = r4;
  248732:                             r4 = _closure1_slot42;
  248733:                             r1[2] = r4;
  248734:                             r1[3] = r3;
  248735:                             r0 = undefined;
  248736:                             r16 = r2.bind(r0)(r1);
  248737: case 60:
  248738:                             r14 = _closure0_slot33;
  248739:                             r3 = r14.jsx;
  248740:                             r1 = _closure0_slot10;
  248741:                             r1 = r1.NavigationMetaContext;
  248742:                             r2 = r1.Provider;
  248743:                             r1 = {'value': undefined, 'children': null};
  248744:                             r6 = r14.jsx;
  248745:                             r4 = _closure0_slot9;
  248746:                             r4 = r4.NavigationHelpersContext;
  248747:                             r5 = r4.Provider;
  248748:                             r4 = {'value': null, 'children': null};
  248749:                             r10 = _closure1_slot42;
  248750:                             r4[0] = r10;
  248751:                             r9 = r14.jsx;
  248752:                             r7 = _closure0_slot27;
  248753:                             r8 = r7.NavigationStateListenerProvider;
  248754:                             r7 = {'state': null, 'getState': null, 'children': null};
  248755:                             r15 = _closure1_slot34;
  248756:                             r7[0] = r15;
  248757:                             r10 = r10.getState;
  248758:                             r7[1] = r10;
~~~

Source line 377132

~~~text
  377122:                                         var _closure2_slot2 = r17;
  377123:                                         var _closure2_slot3 = r17;
  377124:                                         var _closure2_slot4 = r17;
  377125:                                         var _closure2_slot5 = r17;
  377126:                                         var _closure2_slot6 = r17;
  377127:                                         var _closure2_slot7 = r17;
  377128:                                         var _closure2_slot8 = r17;
  377129:                                         r19 = r19.enableScreenshot;
  377130:                                         if(!r19) { _fun38336_ip = 385; continue _fun38336 }
  377131: case 377:
  377132:                                         r22 = _closure1_slot33;
  377133:                                         r19 = r22.bind(r18)();
  377134: case 385:
  377135:                                         _closure2_slot1 = r19;
  377136:                                         _closure3_slot3 = r5;
  377137:                                         r19 = _closure2_slot1;
  377138:                                         if(r19) { _fun38336_ip = 441; continue _fun38336 }
  377139: case 404:
  377140:                                         r22 = _closure2_slot0;
  377141:                                         r20 = _closure2_slot1;
  377142:                                         r22 = r22.bind(r17)(r14, r20);
  377143:                                         _closure3_slot4 = r7;
  377144:                                         r2 = r5;
  377145:                                         _closure3_slot5 = r5;
  377146: case 429: // try_end2
  377147:                                         r20 = {'value': null, 'done': false};
  377148:                                         r20[0] = r22;
  377149:                                         return r20;
  377150: case 441: // try_start_3
  377151:                                         r21 = r19.bind(r17)();
  377152: case 445:
  377153:                                         r19 = _closure3_slot1;
  377154:                                         r20 = _closure3_slot2;
  377155:                                         var _closure1_slot4 = r21;
  377156:                                         r21 = _closure1_slot4;
  377157:                                         r21 = r21.bind(r17)();
  377158:                                         _closure1_slot2 = r21;
  377159:                                         r20 = _closure1_slot0;
  377160:                                         r20 = r20.addIntegration;
  377161:                                         r19 = _closure1_slot2;
  377162:                                         r19 = r20.bind(r17)(r19);
  377163:                                         r19 = _closure3_slot1;
  377164:                                         _closure3_slot3 = r4;
  377165:                                         r20 = _closure1_slot1;
  377166:                                         r19 = undefined;
  377167:                                         if(!r20) { _fun38336_ip = 568; continue _fun38336 }
  377168: case 509:
  377169:                                         r21 = _closure3_slot2;
  377170:                                         r20 = _closure2_slot2;
  377171:                                         if(r20) { _fun38336_ip = 561; continue _fun38336 }
  377172: case 524:
  377173:                                         r22 = _closure2_slot0;
  377174:                                         r21 = _env_r21_slot1;
  377175:                                         r22 = r22.bind(r17)(r16, r21);
  377176:                                         _closure3_slot4 = r15;
  377177:                                         r2 = r5;
  377178:                                         _closure3_slot5 = r5;
  377179: case 549: // try_end3
  377180:                                         r21 = {'value': null, 'done': false};
  377181:                                         r21[0] = r22;
  377182:                                         return r21;
  377183: case 561: // try_start_4
  377184:                                         r6 = r20.bind(r17)();
  377185: case 565:
  377186:                                         r19 = r6;
  377187: case 568:
  377188:                                         r6 = _closure3_slot1;
  377189:                                         _env_r6_slot5 = r19;
  377190:                                         r19 = _env_r6_slot5;
  377191:                                         if(!r19) { _fun38336_ip = 622; continue _fun38336 }
  377192: case 583:
  377193:                                         r19 = _closure3_slot2;
  377194:                                         r20 = _env_r6_slot5;
  377195:                                         r20 = r20.bind(r17)();
  377196:                                         _env_r6_slot3 = r20;
  377197:                                         r19 = _closure1_slot0;
  377198:                                         r19 = r19.addIntegration;
  377199:                                         r6 = _env_r6_slot3;
  377200:                                         r6 = r19.bind(r17)(r6);
  377201: case 622:
  377202:                                         _closure3_slot3 = r18;
  377203: case 626:
  377204:                                         r6 = _closure3_slot1;
  377205:                                         r22 = _closure3_slot2;
  377206:                                         r19 = {'ERROR_EMPTY_MESSAGE': null, 'ERROR_NO_CLIENT': null, 'ERROR_TIMEOUT': null, 'ERROR_FORBIDDEN': null, 'ERROR_GENERIC': null};
  377207:                                         r20 = _env_r6_slot0;
  377208:                                         r20 = r20.errorEmptyMessageText;
  377209:                                         r19[0] = r20;
  377210:                                         r20 = _env_r6_slot0;
  377211:                                         r20 = r20.errorNoClientText;
  377212:                                         r19[1] = r20;
  377213:                                         r20 = _env_r6_slot0;
  377214:                                         r20 = r20.errorTimeoutText;
  377215:                                         r19[2] = r20;
  377216:                                         r20 = _env_r6_slot0;
  377217:                                         r20 = r20.errorForbiddenText;
  377218:                                         r19[3] = r20;
  377219:                                         r20 = _env_r6_slot0;
  377220:                                         r20 = r20.errorGenericText;
  377221:                                         r19[4] = r20;
  377222:                                         _env_r6_slot6 = r19;
  377223:                                         r19 = function(a0, a1) { // Original name: wrappedSendFeedback
  377224:                                             r3 = _env_r1_slot31;
  377225:                                             r2 = {'includeReplay': true};
  377226:                                             r4 = a1;
  377227:                                             r5 = r2;
  377228:                                             r1 = copyDataProperties(r6, r5);
  377229:                                             r1 = _env_r1_slot6;
  377230:                                             r2['errorMessages'] = r1;
  377231:                                             r0 = undefined;
  377232:                                             r1 = a0;
  377233:                                             r1 = r3.bind(r0)(r1, r2);
  377234:                                             return r1;
  377235:                                         };
  377236:                                         _env_r6_slot7 = r19;
  377237:                                         r21 = _env_r6_slot2;
  377238:                                         r20 = r21.createDialog;
  377239:                                         r19 = {'options': null, 'screenshotIntegration': null, 'sendFeedback': null, 'shadow': null};
  377240:                                         r23 = {};
  377241:                                         r25 = _env_r6_slot0;
~~~

Source line 417465

~~~text
  417455:                     var _closure1_slot24 = r0;
  417456:                     var _closure1_slot25 = r0;
  417457:                     var _closure1_slot26 = r0;
  417458:                     var _closure1_slot27 = r0;
  417459:                     var _closure1_slot28 = r0;
  417460:                     var _closure1_slot29 = r0;
  417461:                     var _closure1_slot30 = r0;
  417462:                     r11 = undefined;
  417463:                     var _closure1_slot31 = r0;
  417464:                     var _closure1_slot32 = r0;
  417465:                     var _closure1_slot33 = r0;
  417466:                     var _closure1_slot34 = r0;
  417467:                     var _closure1_slot35 = r0;
  417468:                     var _closure1_slot36 = r0;
  417469:                     var _closure1_slot37 = r0;
  417470:                     var _closure1_slot38 = r0;
  417471:                     var _closure1_slot39 = r0;
  417472:                     var _closure1_slot40 = r0;
  417473:                     var _closure1_slot41 = r0;
  417474:                     r13 = undefined;
  417475:                     var _closure1_slot42 = r0;
  417476:                     var _closure1_slot43 = r0;
  417477:                     var _closure1_slot44 = r0;
  417478:                     var _closure1_slot45 = r0;
  417479:                     r5 = undefined;
  417480:                     var _closure1_slot46 = r0;
  417481:                     var _closure1_slot47 = r0;
  417482:                     r3 = undefined;
  417483:                     var _closure1_slot48 = r0;
  417484:                     r17 = r1.emit;
  417485:                     _closure1_slot0 = r17;
  417486:                     r4 = r1.checkoutEveryNms;
  417487:                     _closure1_slot1 = r4;
  417488:                     r4 = r1.checkoutEveryNth;
  417489:                     _closure1_slot2 = r4;
  417490:                     r34 = r1.blockClass;
  417491:                     if(!(r34 === r0)) { _fun11275_ip = 261; continue _fun11275 }
  417492: case 257:
  417493:                     r34 = 'rr-block';
  417494: case 261:
  417495:                     _closure1_slot3 = r34;
  417496:                     r33 = r1.blockSelector;
  417497:                     if(!(r33 === r0)) { _fun11275_ip = 277; continue _fun11275 }
  417498: case 275:
  417499:                     r33 = null;
  417500: case 277:
  417501:                     _closure1_slot4 = r33;
  417502:                     r32 = r1.unblockSelector;
  417503:                     if(!(r32 === r0)) { _fun11275_ip = 293; continue _fun11275 }
  417504: case 291:
  417505:                     r32 = null;
  417506: case 293:
  417507:                     _closure1_slot5 = r32;
  417508:                     r4 = r1.ignoreClass;
  417509:                     if(!(r4 === r0)) { _fun11275_ip = 311; continue _fun11275 }
  417510: case 307:
  417511:                     r4 = 'rr-ignore';
  417512: case 311:
  417513:                     _closure1_slot6 = r4;
  417514:                     r4 = r1.ignoreSelector;
  417515:                     if(!(r4 === r0)) { _fun11275_ip = 327; continue _fun11275 }
  417516: case 325:
  417517:                     r4 = null;
  417518: case 327:
  417519:                     _closure1_slot7 = r4;
  417520:                     r31 = r1.maskAllText;
  417521:                     if(!(r31 === r0)) { _fun11275_ip = 343; continue _fun11275 }
  417522: case 341:
  417523:                     r31 = false;
  417524: case 343:
  417525:                     _closure1_slot8 = r31;
  417526:                     r30 = r1.maskTextClass;
  417527:                     if(!(r30 === r0)) { _fun11275_ip = 361; continue _fun11275 }
  417528: case 357:
  417529:                     r30 = 'rr-mask';
  417530: case 361:
  417531:                     _closure1_slot9 = r30;
  417532:                     r29 = r1.unmaskTextClass;
  417533:                     if(!(r29 === r0)) { _fun11275_ip = 377; continue _fun11275 }
  417534: case 375:
  417535:                     r29 = null;
  417536: case 377:
  417537:                     _closure1_slot10 = r29;
  417538:                     r28 = r1.maskTextSelector;
  417539:                     if(!(r28 === r0)) { _fun11275_ip = 393; continue _fun11275 }
  417540: case 391:
  417541:                     r28 = null;
  417542: case 393:
  417543:                     _closure1_slot11 = r28;
  417544:                     r27 = r1.unmaskTextSelector;
  417545:                     if(!(r27 === r0)) { _fun11275_ip = 409; continue _fun11275 }
  417546: case 407:
  417547:                     r27 = null;
  417548: case 409:
  417549:                     _closure1_slot12 = r27;
  417550:                     r26 = r1.inlineStylesheet;
  417551:                     if(!(r26 === r0)) { _fun11275_ip = 425; continue _fun11275 }
  417552: case 423:
  417553:                     r26 = true;
  417554: case 425:
  417555:                     _closure1_slot13 = r26;
  417556:                     r6 = r1.maskAllInputs;
  417557:                     r25 = r1.maskInputOptions;
  417558:                     r7 = r1.slimDOMOptions;
  417559:                     r23 = r1.maskAttributeFn;
  417560:                     _closure1_slot14 = r23;
  417561:                     r21 = r1.maskInputFn;
  417562:                     _closure1_slot15 = r21;
  417563:                     r22 = r1.maskTextFn;
  417564:                     _closure1_slot16 = r22;
  417565:                     r38 = r1.maxCanvasSize;
  417566:                     if(!(r38 === r0)) { _fun11275_ip = 489; continue _fun11275 }
  417567: case 487:
  417568:                     r38 = null;
  417569: case 489:
  417570:                     r4 = r1.packFn;
  417571:                     _closure1_slot17 = r4;
  417572:                     r18 = r1.sampling;
  417573:                     if(!(r18 === r0)) { _fun11275_ip = 511; continue _fun11275 }
  417574: case 509:
~~~

Source line 417758

~~~text
  417748: case 985:
  417749:                     _fun11275_ip = 1016; continue _fun11275;
  417750: case 987:
  417751:                     r1 = {'script': true, 'comment': true, 'headFavicon': true, 'headWhitespace': true, 'headMetaSocial': true, 'headMetaRobots': true, 'headMetaHttpEquiv': true, 'headMetaVerification': true, 'headMetaAuthorship': null, 'headMetaDescKeywords': null};
  417752:                     r6 = 'all';
  417753:                     r6 = r7 === r6;
  417754:                     r1[8] = r6;
  417755:                     r1[9] = r6;
  417756:                     r17 = r1;
  417757: case 1016:
  417758:                     _closure1_slot33 = r17;
  417759:                     r1 = _closure0_slot94;
  417760:                     r1 = r1.bind(r0)();
  417761:                     _closure1_slot35 = r10;
  417762:                     r1 = function(a0) { // Original name: eventProcessor, environment: r2
  417763:                         _fun24850: for(var _fun24850_ip = 0; ; ) switch(_fun24850_ip) {
  417764: case 0:
  417765:                             r0 = a0;
  417766:                             r3 = undefined;
  417767:                             r5 = undefined;
  417768:                             r6 = _closure1_slot26;
  417769:                             if(r6) { _fun24850_ip = 21; continue _fun24850 }
  417770: case 17:
  417771:                             r6 = new Array(0);
  417772: case 21:
  417773:                             r2 = r6;
  417774:                             r4 = r2[Symbol.iterator];
  417775:                             r2 = r4().next;
  417776: case 27:
  417777:                             r6 = r2;
  417778:                             r6 = r6().value;
  417779:                             r7 = r4;
  417780:                             if(!(r7 !== r3)) { _fun24850_ip = 79; continue _fun24850 }
  417781: case 41: // try_start_0
  417782:                             r5 = r6;
  417783:                             r6 = r6.eventProcessor;
  417784:                             if(!r6) { _fun24850_ip = 70; continue _fun24850 }
  417785: case 53:
  417786:                             r8 = r5;
  417787:                             r7 = r8.eventProcessor;
  417788:                             r6 = r0;
  417789:                             r0 = r7.bind(r8)(r6);
  417790: case 70:
  417791:                             _fun24850_ip = 27; continue _fun24850;
  417792: case 72: // try_end0 // catch_target0
  417793:                             CatchBlockStart(arg_register=2);
  417794:                             r4.return();
  417795:                             throw r2;
  417796: case 79:
  417797:                             r2 = _closure1_slot17;
  417798:                             if(!r2) { _fun24850_ip = 101; continue _fun24850 }
  417799: case 86:
  417800:                             r1 = _closure1_slot31;
  417801:                             if(r1) { _fun24850_ip = 101; continue _fun24850 }
  417802: case 93:
  417803:                             r1 = r0;
  417804:                             r0 = r2.bind(r3)(r1);
  417805: case 101:
  417806:                             return r0;
  417807:                         }
  417808:                     };
  417809:                     _closure1_slot36 = r1;
  417810:                     r1 = function(a0, a1) { // Original name: wrappedEmit, environment: r2
  417811:                         _fun24851: for(var _fun24851_ip = 0; ; ) switch(_fun24851_ip) {
  417812: case 0:
  417813:                             r5 = a0;
  417814:                             r4 = _closure0_slot88;
  417815:                             r2 = undefined;
  417816:                             r4 = r4.bind(r2)();
  417817:                             r5['timestamp'] = r4;
  417818:                             r8 = _closure0_slot120;
  417819:                             r9 = r8[r0];
  417820:                             r1 = null;
  417821:                             r3 = r9 == r1;
  417822:                             r4 = undefined;
  417823:                             if(r3) { _fun24851_ip = 51; continue _fun24851 }
  417824: case 41:
  417825:                             r7 = r9.isFrozen;
  417826:                             r4 = r7.bind(r9)();
  417827: case 51:
  417828:                             if(!r4) { _fun24851_ip = 127; continue _fun24851 }
  417829: case 54:
  417830:                             r9 = r5.type;
  417831:                             r4 = _closure0_slot102;
  417832:                             r7 = r4.FullSnapshot;
  417833:                             if(!(r9 !== r7)) { _fun24851_ip = 127; continue _fun24851 }
  417834: case 73:
  417835:                             r7 = r5.type;
  417836:                             r4 = r4.IncrementalSnapshot;
  417837:                             if(!(r7 === r4)) { _fun24851_ip = 112; continue _fun24851 }
  417838: case 88:
  417839:                             r4 = r5.data;
  417840:                             r7 = r4.source;
  417841:                             r4 = _closure0_slot103;
  417842:                             r4 = r4.Mutation;
  417843:                             if(!(r7 !== r4)) { _fun24851_ip = 127; continue _fun24851 }
  417844: case 112:
  417845:                             r7 = r8.forEach;
  417846:                             r4 = function(a0) {
  417847:                                 r1 = a0;
  417848:                                 r0 = r1.unfreeze;
  417849:                                 r0 = r0.bind(r1)();
  417850:                                 return r0;
  417851:                             };
  417852:                             r4 = r7.bind(r8)(r4);
  417853: case 127:
  417854:                             r9 = a1;
  417855:                             r3 = _closure1_slot30;
  417856:                             if(r3) { _fun24851_ip = 228; continue _fun24851 }
  417857: case 140:
  417858:                             r3 = _closure1_slot31;
  417859:                             if(!r3) { _fun24851_ip = 253; continue _fun24851 }
  417860: case 147:
  417861:                             r11 = {'type': 'rrweb', 'event': null, 'origin': null, 'isCheckout': null};
  417862:                             r7 = _closure1_slot36;
  417863:                             r0 = 0;
  417864:                             r7 = r7.bind(r0)(r5);
  417865:                             r11[1] = r7;
  417866:                             r7 = global;
  417867:                             r8 = r7.window;
~~~

### ZIP wrapper declaration

Source line 1077971

~~~text
 1077961:                 r17 = r3;
 1077962:                 r16 = r7;
 1077963:                 r15 = r9;
 1077964:                 r14 = r8;
 1077965:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1077966: case 401:
 1077967:                 return r2;
 1077968:             }
 1077969:         };
 1077970:         var _closure0_slot12 = r3;
 1077971:         r3 = function(a0, a1) { // Original name: zip, environment: r4
 1077972:             _fun18497: for(var _fun18497_ip = 0; ; ) switch(_fun18497_ip) {
 1077973: case 0:
 1077974:                 r7 = arguments[2];
 1077975:                 r1 = undefined;
 1077976:                 if(!(r7 === r1)) { _fun18497_ip = 16; continue _fun18497 }
 1077977: case 12:
 1077978:                 r7 = _closure0_slot5;
 1077979: case 16:
 1077980:                 r2 = _closure0_slot1;
 1077981:                 if(r2) { _fun18497_ip = 134; continue _fun18497 }
 1077982: case 23:
 1077983:                 r2 = _closure0_slot0;
 1077984:                 r6 = r2.TurboModuleRegistry;
 1077985:                 r5 = r6.get;
 1077986:                 r4 = 'RNZipArchive';
 1077987:                 r4 = r5.bind(r6)(r4);
 1077988:                 _closure0_slot1 = r4;
 1077989:                 if(r4) { _fun18497_ip = 73; continue _fun18497 }
 1077990: case 54:
 1077991:                 r5 = r2.NativeModules;
 1077992:                 r5 = r5.RNZipArchive;
 1077993:                 _closure0_slot1 = r5;
 1077994:                 r4 = r5;
 1077995: case 73:
 1077996:                 if(r4) { _fun18497_ip = 105; continue _fun18497 }
 1077997: case 76:
 1077998:                 r4 = global;
 1077999:                 r6 = r4.Error;
 1078000:                 r5 = Object.create(r6.prototype);
 1078001:                 r14 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078002:                 r15 = r5;
 1078003:                 r4 = new r16[r6](r15, r14);
 1078004:                 r4 = r4 instanceof Object ? r4 : r5;
 1078005:                 throw r4;
 1078006: case 105:
 1078007:                 r5 = r2.NativeEventEmitter;
 1078008:                 r14 = _closure0_slot1;
 1078009:                 r4 = Object.create(r5.prototype);
 1078010:                 r15 = r4;
 1078011:                 r2 = new r16[r5](r15, r14);
 1078012:                 r2 = r2 instanceof Object ? r2 : r4;
 1078013:                 _closure0_slot2 = r2;
 1078014: case 134:
 1078015:                 r8 = a0;
 1078016:                 r9 = a1;
 1078017:                 r6 = _closure0_slot1;
 1078018:                 r2 = global;
 1078019:                 r4 = r2.Array;
 1078020:                 r2 = r4.isArray;
 1078021:                 r2 = r2.bind(r4)(r8);
 1078022:                 if(r2) { _fun18497_ip = 278; continue _fun18497 }
 1078023: case 165:
 1078024:                 r5 = r6.zipFolder;
 1078025:                 r2 = _closure0_slot3;
 1078026:                 if(!(typeof r2 !== 'object')) { _fun18497_ip = 191; continue _fun18497 }
 1078027: case 183:
 1078028:                 r14 = 'Trying to call a non-function';
 1078029:                 r4 = throwTypeError(r15);
 1078030: case 191:
 1078031:                 r4 = r8.startsWith;
 1078032:                 r10 = 'file://';
 1078033:                 r11 = r4.bind(r8)(r10);
 1078034:                 r4 = r8;
 1078035:                 if(!r11) { _fun18497_ip = 224; continue _fun18497 }
 1078036: case 211:
 1078037:                 r11 = r8.slice;
 1078038:                 r0 = 7;
 1078039:                 r4 = r11.bind(r8)(r0);
 1078040: case 224:
 1078041:                 if(!(typeof r2 !== 'object')) { _fun18497_ip = 240; continue _fun18497 }
 1078042: case 232:
 1078043:                 r14 = 'Trying to call a non-function';
 1078044:                 r2 = throwTypeError(r15);
 1078045: case 240:
 1078046:                 r2 = r9.startsWith;
 1078047:                 r10 = r2.bind(r9)(r10);
 1078048:                 r2 = r9;
 1078049:                 if(!r10) { _fun18497_ip = 269; continue _fun18497 }
 1078050: case 256:
 1078051:                 r10 = r9.slice;
 1078052:                 r0 = 7;
 1078053:                 r2 = r10.bind(r9)(r0);
 1078054: case 269:
 1078055:                 r2 = r5.bind(r6)(r4, r2, r7);
 1078056:                 _fun18497_ip = 354; continue _fun18497;
 1078057: case 278:
 1078058:                 r5 = r6.zipFiles;
 1078059:                 r4 = r8.map;
 1078060:                 r3 = _closure0_slot3;
 1078061:                 r4 = r4.bind(r8)(r3);
 1078062:                 if(!(typeof r3 !== 'object')) { _fun18497_ip = 314; continue _fun18497 }
 1078063: case 306:
 1078064:                 r14 = 'Trying to call a non-function';
 1078065:                 r3 = throwTypeError(r15);
 1078066: case 314:
 1078067:                 r8 = r9.startsWith;
 1078068:                 r3 = 'file://';
 1078069:                 r8 = r8.bind(r9)(r3);
 1078070:                 r3 = r9;
 1078071:                 if(!r8) { _fun18497_ip = 347; continue _fun18497 }
 1078072: case 334:
 1078073:                 r8 = r9.slice;
 1078074:                 r0 = 7;
 1078075:                 r3 = r8.bind(r9)(r0);
 1078076: case 347:
 1078077:                 r2 = r5.bind(r6)(r4, r3, r7);
 1078078: case 354:
 1078079:                 return r2;
 1078080:             }
~~~

### queue task declaration

Source line 682056

~~~text
  682046:     r3 = r8.bind(r2)(r3, r7, r6);
  682047:     r8 = r0.__d;
  682048:     r7 = 1853;
  682049:     r6 = [1854, 1815, 1859, 616, 1876, 1572, 1033, 53, 295, 1563, 615, 1319, 1882, 1717, 1943, 1944, 1718, 1969, 1987, 2008, 2015, 2402, 764, 2403, 230, 1810];
  682050:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  682051:         _fun1860: for(var _fun1860_ip = 0; ; ) switch(_fun1860_ip) {
  682052: case 0:
  682053:             r8 = a1;
  682054:             r6 = a5;
  682055:             r7 = a6;
  682056:             r3 = async function() { // Original name: processQueue, environment: r4
  682057:                 r0 = undefined;
  682058:                 r2 = undefined;
  682059:                 r2 = arguments;
  682060:                 r4 = r2;
  682061:                 r3 = makeAsyncIterator;
  682062:                 r2 = function* () { // Original name: ?anon_0_processQueue, environment: r2
  682063:                     r0 = 0;
  682064:                     var _closure1_slot4 = r0;
  682065:                     var _closure1_slot5 = r0;
  682066:                     var _closure1_slot3 = r0;
  682067:                     r1 = function* () { // Original name: ?anon_0_processQueue, environment: r1
  682068:                         _fun32877: for(var _fun32877_ip = 0; ; ) switch(_fun32877_ip) {
  682069: case 0:
  682070:                             r0 = _closure1_slot5;
  682071:                             r2 = r0;
  682072:                             r4 = 2;
  682073:                             if(!(r0 !== r4)) { _fun32877_ip = 474; continue _fun32877 }
  682074: case 20:
  682075:                             r0 = arguments[1];
  682076:                             r3 = arguments[0];
  682077:                             r13 = r2;
  682078:                             r7 = 3;
  682079:                             r5 = 1;
  682080:                             r12 = 0;
  682081:                             r11 = undefined;
  682082:                             r10 = false;
  682083:                             r9 = true;
  682084:                             if(!(r13 !== r7)) { _fun32877_ip = 444; continue _fun32877 }
  682085: case 53: // try_start_0
  682086:                             r2 = r4;
  682087:                             _closure1_slot5 = r4;
  682088:                             r13 = _closure1_slot4;
  682089:                             if(!(r12 !== r13)) { _fun32877_ip = 182; continue _fun32877 }
  682090: case 68:
  682091:                             if(!(r5 !== r13)) { _fun32877_ip = 139; continue _fun32877 }
  682092: case 72:
  682093:                             if(!(r3 !== r5)) { _fun32877_ip = 130; continue _fun32877 }
  682094: case 76:
  682095:                             if(!(r3 !== r4)) { _fun32877_ip = 107; continue _fun32877 }
  682096: case 80:
  682097:                             r13 = _closure1_slot0;
  682098:                             _env_r13_slot3 = r0;
  682099:                             r14 = _env_r13_slot1;
  682100:                             r13 = _env_r13_slot3;
  682101:                             r13 = r14.bind(r11)(r13);
  682102:                             _closure1_slot3 = r12;
  682103:                             _fun32877_ip = 163; continue _fun32877;
  682104: case 107:
  682105:                             _closure1_slot3 = r12;
  682106:                             r2 = r7;
  682107:                             _closure1_slot5 = r7;
  682108: case 118: // try_end0
  682109:                             r13 = {'value': null, 'done': true};
  682110:                             r13[0] = r0;
  682111:                             return r13;
  682112: case 130: // try_start_1
  682113:                             r2 = r7;
  682114:                             _closure1_slot5 = r7;
  682115:                             throw r0;
  682116: case 139:
  682117:                             r13 = _closure1_slot0;
  682118:                             r14 = _closure1_slot2;
  682119:                             r6 = r14;
  682120:                             _closure1_slot3 = r12;
  682121:                             r13 = _env_r13_slot2;
  682122:                             r13 = r13.bind(r11)(r14);
  682123: case 163:
  682124:                             r13 = _closure1_slot1;
  682125:                             r13 = _env_r13_slot26;
  682126:                             r13 = r13.length;
  682127:                             if(!(!(r13 > r12))) { _fun32877_ip = 276; continue _fun32877 }
  682128: case 180:
  682129:                             _fun32877_ip = 253; continue _fun32877;
  682130: case 182:
  682131:                             if(!(r3 !== r5)) { _fun32877_ip = 400; continue _fun32877 }
  682132: case 189:
  682133:                             if(!(r3 !== r4)) { _fun32877_ip = 381; continue _fun32877 }
  682134: case 196:
  682135:                             var _closure1_slot1 = r8;
  682136:                             var _closure1_slot0 = r13;
  682137:                             var _closure2_slot0 = r11;
  682138:                             var _closure2_slot1 = r11;
  682139:                             var _closure2_slot2 = r11;
  682140:                             var _closure2_slot3 = r11;
  682141:                             r13 = _closure0_slot27;
  682142:                             if(r13) { _fun32877_ip = 366; continue _fun32877 }
  682143: case 236:
  682144:                             _closure0_slot27 = r9;
  682145:                             r13 = _closure0_slot26;
  682146:                             r13 = r13.length;
  682147:                             if(!(!(r13 > r12))) { _fun32877_ip = 276; continue _fun32877 }
  682148: case 253:
  682149:                             r13 = _closure1_slot1;
  682150:                             var _closure2_slot27 = r10;
  682151:                             r2 = r7;
  682152:                             _closure1_slot5 = r7;
  682153: case 268: // try_end1
  682154:                             r13 = {'value': undefined, 'done': true};
  682155:                             return r13;
  682156: case 276: // try_start_2
  682157:                             r14 = _closure1_slot0;
  682158:                             r13 = _closure1_slot1;
  682159:                             r15 = _closure2_slot26;
  682160:                             r13 = r15.shift;
  682161:                             r13 = r13.bind(r15)();
  682162:                             r15 = r13.task;
  682163:                             _env_r14_slot0 = r15;
  682164:                             r15 = r13.resolve;
  682165:                             _env_r14_slot1 = r15;
~~~

Source line 685160

~~~text
  685150:             r19 = r20.defineProperty;
  685151:             r18 = {'enumerable': true, 'get': null};
  685152:             r17 = function() { // Original name: get, environment: r4
  685153:                 r0 = _closure0_slot24;
  685154:                 r0 = r0.formatSpeed;
  685155:                 return r0;
  685156:             };
  685157:             r18[1] = r17;
  685158:             r17 = 'formatSpeed';
  685159:             r17 = r19.bind(r20)(r6, r17, r18);
  685160:             r17 = function(a0) { // Original name: queueExportTask, environment: r4
  685161:                 r1 = a0;
  685162:                 var _closure1_slot0 = r1;
  685163:                 r1 = global;
  685164:                 r2 = r1.Promise;
  685165:                 r1 = Object.create(r2.prototype);
  685166:                 r3 = function(a0, a1) { // Environment: r0
  685167:                     r4 = _closure0_slot26;
  685168:                     r3 = r4.push;
  685169:                     r2 = {'task': null, 'resolve': null, 'reject': null};
  685170:                     r5 = _closure1_slot0;
  685171:                     r2[0] = r5;
  685172:                     r5 = a0;
  685173:                     r2[1] = r5;
  685174:                     r5 = a1;
  685175:                     r2[2] = r5;
  685176:                     r2 = r3.bind(r4)(r2);
  685177:                     r1 = _closure0_slot28;
  685178:                     r0 = undefined;
  685179:                     r1 = r1.bind(r0)();
  685180:                     return r0;
  685181:                 };
  685182:                 r4 = r1;
  685183:                 r0 = new r5[r2](r4, r3);
  685184:                 r0 = r0 instanceof Object ? r0 : r1;
  685185:                 return r0;
  685186:             };
  685187:             r6['queueExportTask'] = r17;
  685188:             r20 = r3.Object;
  685189:             r19 = r20.defineProperty;
  685190:             r18 = {'enumerable': true, 'get': null};
  685191:             r17 = function() { // Original name: get, environment: r4
  685192:                 r0 = _closure0_slot29;
  685193:                 return r0;
  685194:             };
  685195:             r18[1] = r17;
  685196:             r17 = 'MAX_TAG_LENGTH';
  685197:             r17 = r19.bind(r20)(r6, r17, r18);
  685198:             r17 = function(a0) { // Original name: checkReserved
  685199:                 _fun15494: for(var _fun15494_ip = 0; ; ) switch(_fun15494_ip) {
  685200: case 0:
  685201:                     r3 = a0;
  685202:                     r2 = r3.startsWith;
  685203:                     r1 = 'studyName:';
  685204:                     r1 = r2.bind(r3)(r1);
  685205:                     if(r1) { _fun15494_ip = 28; continue _fun15494 }
  685206: case 20:
  685207:                     r2 = 'To Upload';
  685208:                     r1 = r3 === r2;
  685209: case 28:
  685210:                     if(r1) { _fun15494_ip = 39; continue _fun15494 }
  685211: case 31:
  685212:                     r2 = 'Uploaded';
  685213:                     r1 = r3 === r2;
  685214: case 39:
  685215:                     if(r1) { _fun15494_ip = 50; continue _fun15494 }
  685216: case 42:
  685217:                     r2 = 'Story';
  685218:                     r1 = r3 === r2;
  685219: case 50:
  685220:                     if(r1) { _fun15494_ip = 61; continue _fun15494 }
  685221: case 53:
  685222:                     r2 = 'Stream';
  685223:                     r1 = r3 === r2;
  685224: case 61:
  685225:                     if(r1) { _fun15494_ip = 72; continue _fun15494 }
  685226: case 64:
  685227:                     r2 = 'Result';
  685228:                     r1 = r3 === r2;
  685229: case 72:
  685230:                     return r1;
  685231:                 }
  685232:             };
  685233:             r6['checkReserved'] = r17;
  685234:             r17 = async function(a0, a1) { // Original name: writeTagsCsv, environment: r4
  685235:                 r0 = undefined;
  685236:                 r1 = undefined;
  685237:                 r1 = arguments;
  685238:                 r4 = r1;
  685239:                 r3 = makeAsyncIterator;
  685240:                 r2 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685241:                     r2 = a0;
  685242:                     var _closure1_slot0 = r2;
  685243:                     r2 = a1;
  685244:                     var _closure1_slot1 = r2;
  685245:                     r0 = 0;
  685246:                     var _closure1_slot4 = r0;
  685247:                     var _closure1_slot3 = r0;
  685248:                     r1 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685249:                         _fun32878: for(var _fun32878_ip = 0; ; ) switch(_fun32878_ip) {
  685250: case 0:
  685251:                             r0 = _closure1_slot3;
  685252:                             r2 = r0;
  685253:                             r4 = 2;
  685254:                             if(!(r0 !== r4)) { _fun32878_ip = 367; continue _fun32878 }
  685255: case 20:
  685256:                             r0 = a1;
  685257:                             r3 = a0;
  685258:                             r5 = r2;
  685259:                             r6 = 3;
  685260:                             if(!(r5 !== r6)) { _fun32878_ip = 334; continue _fun32878 }
  685261: case 39: // try_start_0
  685262:                             r2 = r4;
  685263:                             _closure1_slot3 = r4;
  685264:                             r5 = _closure1_slot4;
  685265:                             r8 = 0;
  685266:                             if(!(r8 !== r5)) { _fun32878_ip = 95; continue _fun32878 }
  685267: case 56:
  685268:                             r5 = 1;
  685269:                             if(!(r3 !== r5)) { _fun32878_ip = 86; continue _fun32878 }
~~~

## Interpretation boundary

- Source-folder base, recording.path, temporary ZIP destination, final filename, equality guards and fs.mv arguments must be followed as separate values. Similar suffixes do not prove alias identity.
- A bare .zip.tmp argument is relative unless a prior string concatenation or native path-normalization step makes it absolute. Do not assign a directory base without evidence.
- RNZipArchive.zip strips a leading file:// prefix but does not itself prepend DocumentDirectoryPath to a relative destination.
- The native worker constructs java.io.File from the destination string it receives. The native trace contains no visible DocumentDirectoryPath join in processZip/zipFolder.
- Static bytecode cannot reveal the process working directory used to resolve a relative Java File path on the original device. That last base-directory question requires a runtime observation.

