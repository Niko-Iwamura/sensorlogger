# Sensor Logger Android 1.72 — Expo DocumentPicker native asset-size trace

**Target:** original Android APK 1.72 base APK
**Method:** apktool DEX/Smali decode of the checked-in original APK archive; this report is based on the bundled native implementation, not current upstream Expo source.
**Boundary:** no device picker session was run; provider-specific metadata may still vary at runtime.

## Extracted classes

- Package directories: 1
- Smali classes copied: 3

- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali: .class public final Lexpo/modules/documentpicker/DocumentInfo;
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali: .class public final Lexpo/modules/documentpicker/DocumentPickerOptions;
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali: .class public final Lexpo/modules/documentpicker/DocumentPickerResult;

## Native methods

- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;J)V
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public static synthetic copy$default(Lexpo/modules/documentpicker/DocumentInfo;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;JILjava/lang/Object;)Lexpo/modules/documentpicker/DocumentInfo;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public static synthetic getLastModified$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public static synthetic getMimeType$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public static synthetic getName$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public static synthetic getSize$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public static synthetic getUri$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final component1()Landroid/net/Uri;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final component2()Ljava/lang/String;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final component3()Ljava/lang/String;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final component4()Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final component5()J
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final copy(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;J)Lexpo/modules/documentpicker/DocumentInfo;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public equals(Ljava/lang/Object;)Z
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public getIntrospectionData()Lb06;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final getLastModified()J
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final getMimeType()Ljava/lang/String;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final getName()Ljava/lang/String;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final getSize()Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public final getUri()Landroid/net/Uri;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public hashCode()I
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali — public toString()Ljava/lang/String;
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public constructor <init>(ZLjava/util/List;Z)V
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public static synthetic copy$default(Lexpo/modules/documentpicker/DocumentPickerOptions;ZLjava/util/List;ZILjava/lang/Object;)Lexpo/modules/documentpicker/DocumentPickerOptions;
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public static synthetic getCopyToCacheDirectory$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public static synthetic getMultiple$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public static synthetic getType$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public final component1()Z
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public final component2()Ljava/util/List;
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public final component3()Z
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public final copy(ZLjava/util/List;Z)Lexpo/modules/documentpicker/DocumentPickerOptions;
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public equals(Ljava/lang/Object;)Z
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public final getCopyToCacheDirectory()Z
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public getIntrospectionData()Lb06;
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public final getMultiple()Z
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public final getType()Ljava/util/List;
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public hashCode()I
- smali_classes2/expo/modules/documentpicker/DocumentPickerOptions.smali — public toString()Ljava/lang/String;
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public constructor <init>()V
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public constructor <init>(ZLjava/util/List;)V
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public synthetic constructor <init>(ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public static synthetic copy$default(Lexpo/modules/documentpicker/DocumentPickerResult;ZLjava/util/List;ILjava/lang/Object;)Lexpo/modules/documentpicker/DocumentPickerResult;
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public static synthetic getAssets$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public static synthetic getCanceled$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public final component1()Z
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public final component2()Ljava/util/List;
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public final copy(ZLjava/util/List;)Lexpo/modules/documentpicker/DocumentPickerResult;
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public equals(Ljava/lang/Object;)Z
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public final getAssets()Ljava/util/List;
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public final getCanceled()Z
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public getIntrospectionData()Lb06;
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public hashCode()I
- smali_classes2/expo/modules/documentpicker/DocumentPickerResult.smali — public toString()Ljava/lang/String;

## Asset-size and cursor-related source references

Matching source lines: 15

- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:25: "size",
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:62: "getSize",
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:63: "getSize$annotations",
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:87: .field public size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:124: iput-object p4, p0, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:784: iget-object p4, p0, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:1418: .method public static synthetic getSize$annotations()V
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:1599: iget-object p0, p0, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:2403: iget-object v1, p0, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:2407: iget-object v3, p1, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:2676: .method public final getSize()Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:2680: iget-object p0, p0, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:2814: iget-object v2, p0, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:2940: iget-object v3, p0, Lexpo/modules/documentpicker/DocumentInfo;->size:Ljava/lang/Long;
- smali_classes2/expo/modules/documentpicker/DocumentInfo.smali:2994: const-string v0, ", size="

## Interpretation requirements

Do not conclude that every picker result has a positive numeric size merely because the JS wrapper reads asset.size. Confirm whether the native module:

1. Queries ContentResolver / OpenableColumns.SIZE, and how it handles a missing column or null cursor.
2. Emits the size key unconditionally, emits null, or omits the key when metadata is unavailable.
3. Converts the cursor value to a JavaScript number or string.
4. Uses a separate file-length fallback for local/content URIs.

The RouteEditor comparison is against the captured closure state slot 24, whose initial value and point-label writes are established in ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md. This native trace determines whether normal Android picker metadata usually supplies a value that reaches that comparison; actual providers can still vary.

**Static result:** extracted the exact Expo DocumentPicker native code bundled in APK 1.72. Whether an individual Android content provider exposes a usable size remains provider/runtime dependent.
