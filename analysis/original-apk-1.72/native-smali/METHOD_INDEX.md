# Sensor Logger Android 1.72 — native Smali source index

Generated from the original 1.72 base APK using apktool.
These are DEX/Smali disassembly files, not original Java/Kotlin source.
The files are retained for source verification; the human-readable contracts remain in the adjacent analysis reports.

## smali/ba.smali
- .class public final synthetic Lba;
- methods:
  - `public synthetic constructor <init>(I)V`
  - `public synthetic constructor <init>(ILjava/lang/Object;)V`
  - `public synthetic constructor <init>(Lxx;I)V`
  - `public synthetic constructor <init>(Lxx;Ljava/lang/Object;I)V`
  - `private final a()V`
  - `private final b()V`
  - `private final c()V`
  - `public final run()V`

## smali/com/ReactNativeBlobUtil/ReactNativeBlobUtil.smali
- .class public Lcom/ReactNativeBlobUtil/ReactNativeBlobUtil;
- methods:
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public actionViewIntent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public addCompleteDownload(Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public addListener(Ljava/lang/String;)V`
  - `public cancelRequest(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public closeStream(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public copyToInternal(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public copyToMediaStore(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public cp(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public createFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public createFileASCII(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Promise;)V`
  - `public createMediaFile(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public df(Lcom/facebook/react/bridge/Callback;)V`
  - `public emitExpiredEvent(Lcom/facebook/react/bridge/Callback;)V`
  - `public enableProgressReport(Ljava/lang/String;DD)V`
  - `public enableUploadProgressReport(Ljava/lang/String;DD)V`
  - `public excludeFromBackupKey(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public exists(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public fetchBlob(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public fetchBlobForm(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Callback;)V`
  - `public getBlob(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public getContentIntent(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public getEnvironmentDirs(Lcom/facebook/react/bridge/Callback;)V`
  - `public getName()Ljava/lang/String;`
  - `public getSDCardApplicationDir(Lcom/facebook/react/bridge/Promise;)V`
  - `public getSDCardDir(Lcom/facebook/react/bridge/Promise;)V`
  - `public getTypedExportedConstants()Ljava/util/Map;`
  - `public hash(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public ls(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public lstat(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public mkdir(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public mv(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public pathForAppGroup(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public presentOpenInMenu(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public presentOptionsMenu(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public presentPreview(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public readFile(Ljava/lang/String;Ljava/lang/String;ZLcom/facebook/react/bridge/Promise;)V`
  - `public readStream(Ljava/lang/String;Ljava/lang/String;DDLjava/lang/String;)V`
  - `public removeListeners(D)V`
  - `public removeSession(Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Callback;)V`
  - `public scanFile(Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Callback;)V`
  - `public slice(Ljava/lang/String;Ljava/lang/String;DDLcom/facebook/react/bridge/Promise;)V`
  - `public stat(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public syncPathAppGroup(Ljava/lang/String;)Ljava/lang/String;`
  - `public unlink(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public writeArrayChunk(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Callback;)V`
  - `public writeChunk(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public writeFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLcom/facebook/react/bridge/Promise;)V`
  - `public writeFileArray(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;ZLcom/facebook/react/bridge/Promise;)V`
  - `public writeStream(Ljava/lang/String;Ljava/lang/String;ZLcom/facebook/react/bridge/Callback;)V`
  - `public writeToMediaFile(Ljava/lang/String;Ljava/lang/String;ZLcom/facebook/react/bridge/Promise;)V`

## smali/com/ReactNativeBlobUtil/Utils/FileProvider.smali
- .class public Lcom/ReactNativeBlobUtil/Utils/FileProvider;
- methods:
  - `public constructor <init>()V`

## smali/com/mrousavy/camera/react/CameraDevicesManager.smali
- .class public final Lcom/mrousavy/camera/react/CameraDevicesManager;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public static final synthetic access$getCameraManager$p(Lcom/mrousavy/camera/react/CameraDevicesManager;)Landroid/hardware/camera2/CameraManager;`
  - `public static final synthetic access$getCameraProvider$p(Lcom/mrousavy/camera/react/CameraDevicesManager;)Lwi6;`
  - `public static final synthetic access$getExecutor$p(Lcom/mrousavy/camera/react/CameraDevicesManager;)Ljava/util/concurrent/ExecutorService;`
  - `public static final synthetic access$getReactContext$p(Lcom/mrousavy/camera/react/CameraDevicesManager;)Lcom/facebook/react/bridge/ReactApplicationContext;`
  - `public static final synthetic access$setCameraProvider$p(Lcom/mrousavy/camera/react/CameraDevicesManager;Lwi6;)V`
  - `public static final synthetic access$setExtensionsManager$p(Lcom/mrousavy/camera/react/CameraDevicesManager;Landroidx/camera/extensions/a;)V`
  - `private final getDevicesJson()Lcom/facebook/react/bridge/ReadableArray;`
  - `public final addListener(Ljava/lang/String;)V`
  - `public getConstants()Ljava/util/Map;`
  - `public getName()Ljava/lang/String;`
  - `public initialize()V`
  - `public invalidate()V`
  - `public final removeListeners(I)V`
  - `public final sendAvailableDevicesChangedEvent()V`

## smali/com/mrousavy/camera/react/CameraViewManager.smali
- .class public final Lcom/mrousavy/camera/react/CameraViewManager;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>()V`
  - `public bridge synthetic createViewInstance(Loy8;)Landroid/view/View;`
  - `public createViewInstance(Loy8;)Lms0;`
  - `public getExportedCustomDirectEventTypeConstants()Ljava/util/Map;`
  - `public getName()Ljava/lang/String;`
  - `public bridge synthetic onAfterUpdateTransaction(Landroid/view/View;)V`
  - `public onAfterUpdateTransaction(Lms0;)V`
  - `public bridge synthetic onDropViewInstance(Landroid/view/View;)V`
  - `public onDropViewInstance(Lms0;)V`
  - `public bridge synthetic removeAllViews(Landroid/view/View;)V`
  - `public final setAndroidPreviewViewType(Lms0;Ljava/lang/String;)V`
  - `public final setAudio(Lms0;Z)V`
  - `public final setCameraId(Lms0;Ljava/lang/String;)V`
  - `public final setCodeScanner(Lms0;Lcom/facebook/react/bridge/ReadableMap;)V`
  - `public final setEnableDepthData(Lms0;Z)V`
  - `public final setEnableFrameProcessor(Lms0;Z)V`
  - `public final setEnableLocation(Lms0;Z)V`
  - `public final setEnablePortraitEffectsMatteDelivery(Lms0;Z)V`
  - `public final setEnableZoomGesture(Lms0;Z)V`
  - `public final setExposure(Lms0;D)V`
  - `public final setFormat(Lms0;Lcom/facebook/react/bridge/ReadableMap;)V`
  - `public final setIsActive(Lms0;Z)V`
  - `public final setIsMirrored(Lms0;Z)V`
  - `public final setJpegQuality(Lms0;I)V`
  - `public final setLowLightBoost(Lms0;Z)V`
  - `public final setMaxFps(Lms0;I)V`
  - `public final setMinFps(Lms0;I)V`
  - `public final setOrientation(Lms0;Ljava/lang/String;)V`
  - `public final setPhoto(Lms0;Z)V`
  - `public final setPhotoHdr(Lms0;Z)V`
  - `public final setPhotoQualityBalance(Lms0;Ljava/lang/String;)V`
  - `public final setPixelFormat(Lms0;Ljava/lang/String;)V`
  - `public final setPreview(Lms0;Z)V`
  - `public final setResizeMode(Lms0;Ljava/lang/String;)V`
  - `public final setTorch(Lms0;Ljava/lang/String;)V`
  - `public final setVideo(Lms0;Z)V`
  - `public final setVideoBitRateMultiplier(Lms0;D)V`
  - `public final setVideoBitRateOverride(Lms0;D)V`
  - `public final setVideoHdr(Lms0;Z)V`
  - `public final setVideoStabilizationMode(Lms0;Ljava/lang/String;)V`
  - `public final setZoom(Lms0;D)V`

## smali/com/mrousavy/camera/react/CameraViewModule.smali
- .class public final Lcom/mrousavy/camera/react/CameraViewModule;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public static synthetic a(ILcom/facebook/react/bridge/Promise;I[Ljava/lang/String;[I)Z`
  - `public static final synthetic access$findCameraView(Lcom/mrousavy/camera/react/CameraViewModule;ILff1;)Ljava/lang/Object;`
  - `public static final synthetic access$getReactApplicationContext(Lcom/mrousavy/camera/react/CameraViewModule;)Lcom/facebook/react/bridge/ReactApplicationContext;`
  - `public static final synthetic access$getSharedRequestCode$cp()I`
  - `public static final synthetic access$setSharedRequestCode$cp(I)V`
  - `private final canRequestPermission(Ljava/lang/String;)Z`
  - `private final findCameraView(ILff1;)Ljava/lang/Object;`
  - `private final getPermission(Ljava/lang/String;)Lg86;`
  - `private final requestPermission(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `private static final requestPermission$lambda$1(ILcom/facebook/react/bridge/Promise;I[Ljava/lang/String;[I)Z`
  - `public final cancelRecording(ILcom/facebook/react/bridge/Promise;)V`
  - `public final focus(ILcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public final getCameraPermissionStatus()Ljava/lang/String;`
  - `public final getLocationPermissionStatus()Ljava/lang/String;`
  - `public final getMicrophonePermissionStatus()Ljava/lang/String;`
  - `public getName()Ljava/lang/String;`
  - `public final installFrameProcessorBindings()Z`
  - `public invalidate()V`
  - `public final pauseRecording(ILcom/facebook/react/bridge/Promise;)V`
  - `public final requestCameraPermission(Lcom/facebook/react/bridge/Promise;)V`
  - `public final requestLocationPermission(Lcom/facebook/react/bridge/Promise;)V`
  - `public final requestMicrophonePermission(Lcom/facebook/react/bridge/Promise;)V`
  - `public final resumeRecording(ILcom/facebook/react/bridge/Promise;)V`
  - `public final startRecording(ILcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Callback;)V`
  - `public final stopRecording(ILcom/facebook/react/bridge/Promise;)V`
  - `public final takePhoto(ILcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public final takeSnapshot(ILcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`

## smali/com/reactlibrary/BackgroundService.smali
- .class public final Lcom/reactlibrary/BackgroundService;
- methods:
  - `public constructor <init>()V`
  - `public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;`
  - `public final onDestroy()V`
  - `public final onStartCommand(Landroid/content/Intent;II)I`
  - `public final onTaskRemoved(Landroid/content/Intent;)V`

## smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali
- .class public final Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public static synthetic a(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public static final synthetic access$getHandler$p(Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;)Landroid/os/Handler;`
  - `public static final synthetic access$getReactApplicationContext(Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;)Lcom/facebook/react/bridge/ReactApplicationContext;`
  - `public static final synthetic access$getRunnables$p(Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;)Ljava/util/Map;`
  - `public static synthetic b(Ljava/util/List;Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;Landroid/net/Uri;)V`
  - `private final batteryHealthToString(I)Ljava/lang/String;`
  - `private final buildAudioRecorderStatus()Lcom/facebook/react/bridge/WritableMap;`
  - `public static synthetic c(Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;I[Ljava/lang/String;[I)Z`
  - `private final copyLocalDirectory(Landroid/content/ContentResolver;Ljava/io/File;Landroid/net/Uri;Ljava/lang/String;)V`
  - `private final copySingleFile(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V`
  - `private final copyUriOrFile(Landroid/content/ContentResolver;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V`
  - `public static synthetic d(Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;Landroid/media/MediaRecorder;Landroid/media/MediaRecorder;II)V`
  - `public static synthetic e(Landroid/media/MediaRecorder;II)V`
  - `private final exitReasonToString(I)Ljava/lang/String;`
  - `private static final exportRecording$lambda$4(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `private final fromTreeUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;`
  - `private final getAudioRecorderDurationMillis()J`
  - `private final getAudioRecorderLevels()I`
  - `private final hasAudioPermission()Z`
  - `private final hasLocationPerms(Lcom/facebook/react/bridge/ReactContext;)Z`
  - `private static final micPermissionListener$lambda$1(Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;I[Ljava/lang/String;[I)Z`
  - `private static final onActivityResult$lambda$8(Ljava/util/List;Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;Landroid/net/Uri;)V`
  - `private final prefixLengthToNetmask(S)Ljava/lang/String;`
  - `private static final prepareAudioRecorder$lambda$17(Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;Landroid/media/MediaRecorder;Landroid/media/MediaRecorder;II)V`
  - `private static final prepareAudioRecorder$lambda$18(Landroid/media/MediaRecorder;II)V`
  - `private final removeAudioRecorder()V`
  - `private final resolveLocalFile(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;`
  - `public final addListener(Ljava/lang/String;)V`
  - `public final adjustFrequency(Lcom/facebook/react/bridge/ReadableArray;)V`
  - `public final clearInterval(I)V`
  - `public final exportRecording(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public final getAudioRecordingStatus(Lcom/facebook/react/bridge/Promise;)V`
  - `public final getBatteryTemperature(Lcom/facebook/react/bridge/Promise;)V`
  - `public final getDidPause()Z`
  - `public final getLastExitReasons(Lcom/facebook/react/bridge/Promise;)V`
  - `public final getMicrophonePermissions(Lcom/facebook/react/bridge/Promise;)V`
  - `public getName()Ljava/lang/String;`
  - `public final getNetworkInterfaces(Lcom/facebook/react/bridge/Promise;)V`
  - `public final getSensorInfo(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public final getSensors(Lcom/facebook/react/bridge/Promise;)V`
  - `public final hasLocationPermission(Lcom/facebook/react/bridge/Promise;)V`
  - `public final hasOverlayPermission(Lcom/facebook/react/bridge/Promise;)V`
  - `public initialize()V`
  - `public final isIgnoringBatteryOptimizations(Lcom/facebook/react/bridge/Promise;)V`
  - `public onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)V`
  - `public onHostDestroy()V`
  - `public onHostPause()V`
  - `public onHostResume()V`
  - `public onNewIntent(Landroid/content/Intent;)V`
  - `public onUserLeaveHint(Landroid/app/Activity;)V`
  - `public final open(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Promise;)V`
  - `public final pauseAudioRecording(Lcom/facebook/react/bridge/Promise;)V`
  - `public final prepareAudioRecorder(Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public final quitApp()V`
  - `public final removeListeners(I)V`
  - `public final requestLocationPermission(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public final requestMicrophonePermissions(Lcom/facebook/react/bridge/Promise;)V`
  - `public final requestOverlayPermission(Lcom/facebook/react/bridge/Promise;)V`
  - `public final setAudioMode(Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public final setDidPause(Z)V`
  - `public final setInterval(II)V`
  - `public final setProximityLock(Z)V`
  - `public final startAudioRecording(Lcom/facebook/react/bridge/Promise;)V`
  - `public final startRecording(Lcom/facebook/react/bridge/ReadableArray;D)V`
  - `public final startRecordingBackground(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;ID)V`
  - `public final stopAudioRecording(ZLcom/facebook/react/bridge/Promise;)V`
  - `public final stopRecording()V`
  - `public final stopRecordingBackground()V`
  - `public final unloadAudioRecorder(ZLcom/facebook/react/bridge/Promise;)V`

## smali/com/reactlibrary/rnwifi/RNWifiModule.smali
- .class public Lcom/reactlibrary/rnwifi/RNWifiModule;
- methods:
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public static synthetic a(Lcom/reactlibrary/rnwifi/RNWifiModule;Lcom/facebook/react/bridge/Promise;)V`
  - `private assertLocationPermissionGranted(Lcom/facebook/react/bridge/Promise;)Z`
  - `public static synthetic b(Lcom/reactlibrary/rnwifi/RNWifiModule;Ljava/lang/String;Ljava/lang/String;ZILcom/facebook/react/bridge/Promise;)V`
  - `public static synthetic c(Lcom/reactlibrary/rnwifi/RNWifiModule;Lcom/facebook/react/bridge/Promise;)V`
  - `private connectAndroidQ(Ljava/lang/String;Ljava/lang/String;ZILcom/facebook/react/bridge/Promise;)V`
  - `private connectPreAndroidQ(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `private connectToWifiDirectly(Ljava/lang/String;Ljava/lang/String;ZILcom/facebook/react/bridge/Promise;)V`
  - `public static synthetic d(Lcom/reactlibrary/rnwifi/RNWifiModule;Ljava/lang/String;Ljava/lang/String;ZLcom/facebook/react/bridge/Promise;)V`
  - `public static synthetic e(Lcom/facebook/react/bridge/Promise;)V`
  - `public static bridge synthetic f(Lcom/reactlibrary/rnwifi/RNWifiModule;Landroid/net/Network;)V`
  - `private formatWithBackslashes(Ljava/lang/String;)Ljava/lang/String;`
  - `public static bridge synthetic g(Lcom/reactlibrary/rnwifi/RNWifiModule;Ljava/lang/String;)Z`
  - `private getConnectionStatus()Z`
  - `private getWifiSSID()Ljava/lang/String;`
  - `public static bridge synthetic h(Lcom/reactlibrary/rnwifi/RNWifiModule;Landroid/net/Network;Landroid/net/ConnectivityManager;)V`
  - `private isAndroidTenOrLater()Z`
  - `private isNullOrEmpty(Ljava/lang/String;)Z`
  - `private static synthetic lambda$connectAndroidQ$4(Lcom/facebook/react/bridge/Promise;)V`
  - `private synthetic lambda$connectToProtectedSSID$0(Ljava/lang/String;Ljava/lang/String;ZLcom/facebook/react/bridge/Promise;)V`
  - `private synthetic lambda$connectToProtectedWifiSSID$1(Ljava/lang/String;Ljava/lang/String;ZILcom/facebook/react/bridge/Promise;)V`
  - `private synthetic lambda$disconnect$2(Lcom/facebook/react/bridge/Promise;)V`
  - `private synthetic lambda$removeWifiNetwork$3(Lcom/facebook/react/bridge/Promise;)V`
  - `private static longToIP(I)Ljava/lang/String;`
  - `private pollForValidSSID(ILjava/lang/String;)Z`
  - `private removeWifiNetwork(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;Ljava/lang/Runnable;I)V`
  - `private selectNetwork(Landroid/net/Network;Landroid/net/ConnectivityManager;)Z`
  - `private stuffWifiConfigurationWithWPA2(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V`
  - `private stuffWifiConfigurationWithoutEncryption(Landroid/net/wifi/WifiConfiguration;)V`
  - `public connectToProtectedSSID(Ljava/lang/String;Ljava/lang/String;ZZLcom/facebook/react/bridge/Promise;)V`
  - `public connectToProtectedWifiSSID(Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public connectionStatus(Lcom/facebook/react/bridge/Promise;)V`
  - `public disconnect(Lcom/facebook/react/bridge/Promise;)V`
  - `public forceWifiUsage(ZLcom/facebook/react/bridge/Promise;)V`
  - `public forceWifiUsageWithOptions(ZLcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Promise;)V`
  - `public getBSSID(Lcom/facebook/react/bridge/Promise;)V`
  - `public getCurrentSignalStrength(Lcom/facebook/react/bridge/Promise;)V`
  - `public getCurrentWifiSSID(Lcom/facebook/react/bridge/Promise;)V`
  - `public getFrequency(Lcom/facebook/react/bridge/Promise;)V`
  - `public getIP(Lcom/facebook/react/bridge/Promise;)V`
  - `public getName()Ljava/lang/String;`
  - `public isEnabled(Lcom/facebook/react/bridge/Promise;)V`
  - `public isRemoveWifiNetwork(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public loadWifiList(Lcom/facebook/react/bridge/Promise;)V`
  - `public openWifiSettings()V`
  - `public reScanAndLoadWifiList(Lcom/facebook/react/bridge/Promise;)V`
  - `public setEnabled(Z)V`
  - `public suggestWifiNetwork(Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Promise;)V`

## smali/com/reactnativecommunity/netinfo/NativeRNCNetInfoSpec.smali
- .class public abstract Lcom/reactnativecommunity/netinfo/NativeRNCNetInfoSpec;
- methods:
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public abstract addListener(Ljava/lang/String;)V`
  - `public abstract configure(Lcom/facebook/react/bridge/ReadableMap;)V`
  - `public abstract getCurrentState(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public getName()Ljava/lang/String;`
  - `public abstract removeListeners(D)V`

## smali/com/reactnativecommunity/netinfo/NetInfoModule.smali
- .class public Lcom/reactnativecommunity/netinfo/NetInfoModule;
- methods:
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public addListener(Ljava/lang/String;)V`
  - `public configure(Lcom/facebook/react/bridge/ReadableMap;)V`
  - `public getCurrentState(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V`
  - `public getName()Ljava/lang/String;`
  - `public initialize()V`
  - `public onCatalystInstanceDestroy()V`
  - `public removeListeners(D)V`

## smali/iz7.smali
- .class public final synthetic Liz7;
- methods:
  - `public synthetic constructor <init>(I)V`
  - `public final onLocationChanged(Landroid/location/Location;)V`

## smali/jz7.smali
- .class public final Ljz7;
- methods:
  - `public final b(Lcom/google/android/gms/location/LocationResult;)V`

## smali/kx4.smali
- .class public final Lkx4;
- methods:
  - `public constructor <init>(IJ)V`
  - `public constructor <init>(J)V`
  - `public final a()Lcom/google/android/gms/location/LocationRequest;`
  - `public final b(J)V`
  - `public final c(J)V`
  - `public final d(J)V`

## smali/kz7.smali
- .class public final Lkz7;
- methods:
  - `public final onAccuracyChanged(Landroid/hardware/Sensor;I)V`
  - `public final onSensorChanged(Landroid/hardware/SensorEvent;)V`

## smali/l37.smali
- .class public abstract Ll37;
- methods:
  - `public static a(Ljava/io/File;)V`
  - `public static b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;`
  - `public static c()Ljava/util/HashMap;`
  - `public static d(Lcom/facebook/react/bridge/ReactApplicationContext;)Ljava/util/HashMap;`
  - `public static e(Ljava/lang/String;)Ljava/lang/String;`
  - `public static f(Ljava/lang/String;)Ljava/io/InputStream;`
  - `public static g(Ljava/io/InputStream;)[B`
  - `public static h(Ljava/lang/String;)Lcom/facebook/react/bridge/WritableMap;`

## smali/lz7.smali
- .class public final Llz7;
- methods:
  - `public static a(I)Landroid/hardware/Sensor;`
  - `public static c()I`
  - `public static d(Landroid/location/Location;Ljava/lang/String;)V`
  - `public static e(Ljava/util/List;)V`
  - `public static f(DILjava/lang/String;Landroid/location/LocationListener;)V`
  - `public static g(Ljava/lang/String;)Landroid/hardware/Sensor;`
  - `public static h(Ljava/lang/String;Lcom/facebook/react/bridge/WritableMap;)V`
  - `public static i(Lcom/facebook/react/bridge/ReadableArray;)V`
  - `public static j(JLjava/lang/String;)Z`
  - `public static k()V`
  - `public final b()Landroid/os/Handler;`
  - `public final l()V`

## smali/mz7.smali
- .class public abstract Lmz7;
- methods:
  - `static constructor <clinit>()V`

## smali/si7.smali
- .class public final Lsi7;
- methods:
  - `public synthetic constructor <init>()V`
  - `public synthetic constructor <init>(ILjava/lang/Object;)V`
  - `public a()Lf28;`
  - `public final run()V`

## smali/ss0.smali
- .class public final Lss0;
- methods:
  - `public constructor <init>(Lcom/rnziparchive/RNZipArchiveModule;Ljava/lang/String;Lcom/facebook/react/bridge/Promise;Ljava/lang/String;)V`
  - `public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)V`
  - `public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V`
  - `public constructor <init>(Ljava/net/MulticastSocket;Lib9;Ljava/net/InetSocketAddress;[B)V`
  - `public final run()V`

## smali/sy5.smali
- .class public final Lsy5;
- methods:
  - `public varargs constructor <init>(Landroid/view/Display;[Lry5;)V`
  - `public final onAccuracyChanged(Landroid/hardware/Sensor;I)V`
  - `public final onSensorChanged(Landroid/hardware/SensorEvent;)V`

## smali/x37.smali
- .class public abstract Lx37;
- methods:
  - `public static a(Ljava/lang/String;)V`
  - `public static b(Lsv5;Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/util/ArrayList;Z)Lrv5;`
  - `public static c(Landroid/content/Context;Ljava/security/cert/CertificateFactory;Ljava/lang/String;)Ljava/security/cert/Certificate;`
  - `public static d(Ljava/lang/String;)Ljava/lang/String;`
  - `public static e(Ljava/lang/String;Ljava/lang/String;)[B`

## smali/xa8.smali
- .class public final Lxa8;
- methods:
  - `public constructor <init>(Landroid/content/Context;)V`
  - `public final a()V`
  - `public getCameraMotionListener()Lar0;`
  - `public getVideoFrameMetadataListener()Lkl9;`
  - `public getVideoSurface()Landroid/view/Surface;`
  - `public final onDetachedFromWindow()V`
  - `public final onPause()V`
  - `public final onResume()V`
  - `public setDefaultStereoMode(I)V`
  - `public setUseSensorRotation(Z)V`

## smali_classes2/b41.smali
- .class public abstract Lb41;
- methods:
  - `public static A0(Ljava/util/Collection;)Ljava/util/ArrayList;`
  - `public static final B0(Ljava/lang/Iterable;)Ljava/util/List;`
  - `public static C0(Ljava/lang/Iterable;)Ljava/util/Set;`
  - `public static D0(Ljava/lang/Iterable;)Ljava/util/Set;`
  - `public static E0(Ljava/util/List;)Lwl;`
  - `public static F0(Ljava/util/List;Ljava/util/List;)Ljava/util/ArrayList;`
  - `public static final J(ILjava/util/List;)I`
  - `public static final K(ILjava/util/List;)I`
  - `public static L(Ljava/util/List;)Lem7;`
  - `public static M(Ljava/lang/Iterable;)Lxl;`
  - `public static N(Ljava/util/ArrayList;)D`
  - `public static O(Ljava/lang/Iterable;Ljava/lang/Object;)Z`
  - `public static P(Ljava/lang/Iterable;)Ljava/util/List;`
  - `public static Q(ILjava/util/List;)Ljava/util/List;`
  - `public static R(Ljava/util/List;)Ljava/util/List;`
  - `public static S(Ljava/lang/Iterable;I)Ljava/lang/Object;`
  - `public static T(Ljava/util/List;)Ljava/util/List;`
  - `public static U(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V`
  - `public static V(Ljava/lang/Iterable;)Ljava/lang/Object;`
  - `public static W(Ljava/util/List;)Ljava/lang/Object;`
  - `public static X(Ljava/lang/Iterable;)Ljava/lang/Object;`
  - `public static Y(Ljava/util/List;)Ljava/lang/Object;`
  - `public static Z(ILjava/util/List;)Ljava/lang/Object;`
  - `public static final a0(Ljava/lang/Iterable;Ljava/lang/Appendable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)V`
  - `public static synthetic b0(Ljava/lang/Iterable;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;I)V`
  - `public static c0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;I)Ljava/lang/String;`
  - `public static d0(Ljava/lang/Iterable;)Ljava/lang/Object;`
  - `public static e0(Ljava/util/List;)Ljava/lang/Object;`
  - `public static f0(Ljava/util/List;)Ljava/lang/Object;`
  - `public static g0(Ljava/util/Collection;)Ljava/lang/Comparable;`
  - `public static h0(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/ArrayList;`
  - `public static i0(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/util/ArrayList;`
  - `public static j0(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/ArrayList;`
  - `public static k0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;`
  - `public static l0(Ljava/util/List;)Ljava/util/List;`
  - `public static m0(Ljava/lang/Iterable;)Ljava/lang/Object;`
  - `public static n0(Ljava/util/List;)Ljava/lang/Object;`
  - `public static o0(Ljava/lang/Iterable;)Ljava/lang/Object;`
  - `public static p0(Ljava/util/List;)Ljava/lang/Object;`
  - `public static q0(Ljava/util/List;Lv44;)Ljava/util/List;`
  - `public static r0(Ljava/util/Collection;)Ljava/util/List;`
  - `public static s0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;`
  - `public static t0(Ljava/lang/Iterable;)F`
  - `public static u0(ILjava/util/List;)Ljava/util/List;`
  - `public static v0(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V`
  - `public static w0(Ljava/util/ArrayList;)[F`
  - `public static x0(Ljava/util/AbstractList;)[I`
  - `public static y0(Ljava/lang/Iterable;)Ljava/util/List;`
  - `public static z0(Ljava/util/ArrayList;)[J`

## smali_classes2/com/reactlibrary/SenBootReceiver.smali
- .class public final Lcom/reactlibrary/SenBootReceiver;
- methods:
  - `public constructor <init>()V`
  - `public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V`

## smali_classes2/d23.smali
- .class public abstract Ld23;
- methods:
  - `public static h(Ljava/io/File;Ljava/io/File;)Z`
  - `public static i(Ljava/io/File;Ljava/io/File;I)V`
  - `public static j(Ljava/io/File;)Z`
  - `public static k(Ljava/io/File;)Ljava/lang/String;`
  - `public static final l(Ldy2;)Ldy2;`
  - `public static m(Ljava/io/File;)[B`
  - `public static n(Ljava/io/File;)Ljava/lang/String;`
  - `public static o(Ljava/io/File;)Ljava/io/File;`
  - `public static final p(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;`
  - `public static q(Ljava/io/File;Ljava/lang/String;)V`
  - `public static final r(Ljava/io/FileOutputStream;Ljava/lang/String;Ljava/nio/charset/Charset;)V`

## smali_classes2/dv1.smali
- .class public final Ldv1;
- methods:
  - `public constructor <init>(Lit/innove/e;I)V`
  - `public final run()V`

## smali_classes2/expo/modules/audio/AndroidAudioEncoder.smali
- .class public final enum Lexpo/modules/audio/AndroidAudioEncoder;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/audio/AndroidAudioEncoder;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/audio/AndroidAudioEncoder;`
  - `public static values()[Lexpo/modules/audio/AndroidAudioEncoder;`
  - `public final getValue()Ljava/lang/String;`
  - `public final toMediaEncoding()I`

## smali_classes2/expo/modules/audio/AndroidOutputFormat.smali
- .class public final enum Lexpo/modules/audio/AndroidOutputFormat;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/audio/AndroidOutputFormat;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/audio/AndroidOutputFormat;`
  - `public static values()[Lexpo/modules/audio/AndroidOutputFormat;`
  - `public final getValue()Ljava/lang/String;`
  - `public final toMediaOutputFormat()I`

## smali_classes2/expo/modules/audio/AudioLockScreenOptions.smali
- .class public final Lexpo/modules/audio/AudioLockScreenOptions;
- methods:
  - `public constructor <init>(ZZZZLjava/lang/Boolean;DD)V`
  - `public synthetic constructor <init>(ZZZZLjava/lang/Boolean;DDILkotlin/jvm/internal/DefaultConstructorMarker;)V`
  - `public static synthetic getSeekBackwardIntervalSeconds$annotations()V`
  - `public static synthetic getSeekForwardIntervalSeconds$annotations()V`
  - `public static synthetic getShowNextTrack$annotations()V`
  - `public static synthetic getShowPreviousTrack$annotations()V`
  - `public static synthetic getShowSeekBackward$annotations()V`
  - `public static synthetic getShowSeekForward$annotations()V`
  - `public static synthetic isLiveStream$annotations()V`
  - `public getIntrospectionData()Lb06;`
  - `public final getSeekBackwardIntervalSeconds()D`
  - `public final getSeekForwardIntervalSeconds()D`
  - `public final getShowNextTrack()Z`
  - `public final getShowPreviousTrack()Z`
  - `public final getShowSeekBackward()Z`
  - `public final getShowSeekForward()Z`
  - `public final isLiveStream()Ljava/lang/Boolean;`

## smali_classes2/expo/modules/audio/AudioMode.smali
- .class public final Lexpo/modules/audio/AudioMode;
- methods:
  - `public constructor <init>(ZLjava/lang/Boolean;Lexpo/modules/audio/InterruptionMode;ZZ)V`
  - `public synthetic constructor <init>(ZLjava/lang/Boolean;Lexpo/modules/audio/InterruptionMode;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V`
  - `public static synthetic getAllowsBackgroundRecording$annotations()V`
  - `public static synthetic getInterruptionMode$annotations()V`
  - `public static synthetic getPlaysInSilentMode$annotations()V`
  - `public static synthetic getShouldPlayInBackground$annotations()V`
  - `public static synthetic getShouldRouteThroughEarpiece$annotations()V`
  - `public final getAllowsBackgroundRecording()Z`
  - `public final getInterruptionMode()Lexpo/modules/audio/InterruptionMode;`
  - `public getIntrospectionData()Lb06;`
  - `public final getPlaysInSilentMode()Z`
  - `public final getShouldPlayInBackground()Z`
  - `public final getShouldRouteThroughEarpiece()Ljava/lang/Boolean;`

## smali_classes2/expo/modules/audio/AudioPlayer.smali
- .class public final Lexpo/modules/audio/AudioPlayer;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;Lnj;Lhd5;DJ)V`
  - `public final E()Lrr;`
  - `public final E0()V`
  - `public final G(Z)V`
  - `public final L0(IZ)V`
  - `public final M0(Lna6;)V`
  - `public final O0()V`
  - `public final f()Z`
  - `public final j()Ljava/util/Map;`
  - `public final v(Lexpo/modules/audio/AudioLockScreenOptions;)V`
  - `public final z(Lexpo/modules/audio/Metadata;)V`

## smali_classes2/expo/modules/audio/AudioPlaylist.smali
- .class public final Lexpo/modules/audio/AudioPlaylist;
- methods:
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;Lnj;Ljava/util/List;DLjb5;)V`
  - `public final E()Lrr;`
  - `public final G(Z)V`
  - `public final J0()V`
  - `public final K0()V`
  - `public final M0(Lna6;)V`
  - `public final O0()V`
  - `public final R0()V`
  - `public final S0()Lexpo/modules/audio/LoopMode;`
  - `public final T0()I`
  - `public final U0(Lexpo/modules/audio/LoopMode;)V`
  - `public final f()Z`
  - `public final j()Ljava/util/Map;`
  - `public final v(Lexpo/modules/audio/AudioLockScreenOptions;)V`
  - `public final z(Lexpo/modules/audio/Metadata;)V`

## smali_classes2/expo/modules/audio/AudioRecorder.smali
- .class public final Lexpo/modules/audio/AudioRecorder;
- methods:
  - `public constructor <init>(Landroid/content/Context;Lnj;Lexpo/modules/audio/RecordingOptions;)V`
  - `public final E0()V`
  - `public final F0()Ljava/lang/String;`
  - `public final G0()J`
  - `public final H0(Landroid/media/AudioManager;)Landroid/os/Bundle;`
  - `public final I0()V`
  - `public final J0(Lexpo/modules/audio/RecordingOptions;Lhf1;)Ljava/lang/Object;`
  - `public final K0()V`
  - `public final L0(Ljava/lang/Double;Ljava/lang/Double;)V`
  - `public final M0()V`
  - `public final N0(Landroid/media/MediaRecorder;Lexpo/modules/audio/RecordingOptions;Ljava/lang/String;)V`
  - `public final O0()Landroid/os/Bundle;`
  - `public final onError(Landroid/media/MediaRecorder;II)V`
  - `public final onInfo(Landroid/media/MediaRecorder;II)V`

## smali_classes2/expo/modules/audio/AudioSource.smali
- .class public final Lexpo/modules/audio/AudioSource;
- methods:
  - `public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V`
  - `public synthetic constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V`
  - `public static synthetic getHeaders$annotations()V`
  - `public static synthetic getName$annotations()V`
  - `public static synthetic getUri$annotations()V`
  - `public final getHeaders()Ljava/util/Map;`
  - `public getIntrospectionData()Lb06;`
  - `public final getName()Ljava/lang/String;`
  - `public final getUri()Ljava/lang/String;`

## smali_classes2/expo/modules/audio/AudioStream.smali
- .class public final Lexpo/modules/audio/AudioStream;
- methods:
  - `public constructor <init>(Lnj;Lexpo/modules/audio/AudioStreamOptions;)V`
  - `public final E0()V`
  - `public final F0()V`

## smali_classes2/expo/modules/audio/AudioStreamEncoding.smali
- .class public final enum Lexpo/modules/audio/AudioStreamEncoding;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/audio/AudioStreamEncoding;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/audio/AudioStreamEncoding;`
  - `public static values()[Lexpo/modules/audio/AudioStreamEncoding;`
  - `public final getValue()Ljava/lang/String;`

## smali_classes2/expo/modules/audio/AudioStreamFileFormat.smali
- .class public final enum Lexpo/modules/audio/AudioStreamFileFormat;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/audio/AudioStreamFileFormat;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/audio/AudioStreamFileFormat;`
  - `public static values()[Lexpo/modules/audio/AudioStreamFileFormat;`
  - `public final getFileExtension()Ljava/lang/String;`
  - `public final getValue()Ljava/lang/String;`

## smali_classes2/expo/modules/audio/AudioStreamFileRecordingOptions.smali
- .class public final Lexpo/modules/audio/AudioStreamFileRecordingOptions;
- methods:
  - `public constructor <init>()V`
  - `public static synthetic getDirectory$annotations()V`
  - `public static synthetic getFormat$annotations()V`
  - `public static synthetic getUri$annotations()V`
  - `public final getDirectory()Lexpo/modules/audio/RecordingDirectory;`
  - `public final getFormat()Lexpo/modules/audio/AudioStreamFileFormat;`
  - `public getIntrospectionData()Lb06;`
  - `public final getUri()Ljava/net/URL;`
  - `public final setDirectory(Lexpo/modules/audio/RecordingDirectory;)V`
  - `public final setFormat(Lexpo/modules/audio/AudioStreamFileFormat;)V`
  - `public final setUri(Ljava/net/URL;)V`

## smali_classes2/expo/modules/audio/AudioStreamFileRecordingResult.smali
- .class public final Lexpo/modules/audio/AudioStreamFileRecordingResult;
- methods:
  - `public constructor <init>()V`
  - `public static synthetic getChannels$annotations()V`
  - `public static synthetic getDuration$annotations()V`
  - `public static synthetic getEncoding$annotations()V`
  - `public static synthetic getSampleRate$annotations()V`
  - `public static synthetic getSize$annotations()V`
  - `public static synthetic getUri$annotations()V`
  - `public final getChannels()I`
  - `public final getDuration()D`
  - `public final getEncoding()Lexpo/modules/audio/AudioStreamEncoding;`
  - `public getIntrospectionData()Lb06;`
  - `public final getSampleRate()I`
  - `public final getSize()J`
  - `public final getUri()Ljava/net/URL;`
  - `public final setChannels(I)V`
  - `public final setDuration(D)V`
  - `public final setEncoding(Lexpo/modules/audio/AudioStreamEncoding;)V`
  - `public final setSampleRate(I)V`
  - `public final setSize(J)V`
  - `public final setUri(Ljava/net/URL;)V`

## smali_classes2/expo/modules/audio/AudioStreamFileRecordingStartResult.smali
- .class public final Lexpo/modules/audio/AudioStreamFileRecordingStartResult;
- methods:
  - `public constructor <init>()V`
  - `public static synthetic getUri$annotations()V`
  - `public getIntrospectionData()Lb06;`
  - `public final getUri()Ljava/net/URL;`
  - `public final setUri(Ljava/net/URL;)V`

## smali_classes2/expo/modules/audio/AudioStreamOptions.smali
- .class public final Lexpo/modules/audio/AudioStreamOptions;
- methods:
  - `public constructor <init>()V`
  - `public static synthetic getChannels$annotations()V`
  - `public static synthetic getEncoding$annotations()V`
  - `public static synthetic getSampleRate$annotations()V`
  - `public final getChannels()I`
  - `public final getEncoding()Lexpo/modules/audio/AudioStreamEncoding;`
  - `public getIntrospectionData()Lb06;`
  - `public final getSampleRate()I`
  - `public final setChannels(I)V`
  - `public final setEncoding(Lexpo/modules/audio/AudioStreamEncoding;)V`
  - `public final setSampleRate(I)V`

## smali_classes2/expo/modules/audio/BaseAudioPlayer.smali
- .class public abstract Lexpo/modules/audio/BaseAudioPlayer;
- methods:
  - `public constructor <init>(Lhp2;Lnj;DLjava/lang/String;)V`
  - `public E0()V`
  - `public final G0()D`
  - `public final H0()D`
  - `public final I0()Z`
  - `public J0()V`
  - `public K0()V`
  - `public L0(IZ)V`
  - `public M0(Lna6;)V`
  - `public final N0()V`
  - `public O0()V`
  - `public final P0(Ljava/util/Map;)V`
  - `public final Q0()V`

## smali_classes2/expo/modules/audio/InterruptionMode.smali
- .class public final enum Lexpo/modules/audio/InterruptionMode;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/audio/InterruptionMode;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/audio/InterruptionMode;`
  - `public static values()[Lexpo/modules/audio/InterruptionMode;`
  - `public final getValue()Ljava/lang/String;`
  - `public final toAudioFocusGain()Ljava/lang/Integer;`

## smali_classes2/expo/modules/audio/LoopMode.smali
- .class public final enum Lexpo/modules/audio/LoopMode;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/audio/LoopMode;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/audio/LoopMode;`
  - `public static values()[Lexpo/modules/audio/LoopMode;`
  - `public final getValue()Ljava/lang/String;`

## smali_classes2/expo/modules/audio/Metadata.smali
- .class public final Lexpo/modules/audio/Metadata;
- methods:
  - `public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V`
  - `public static synthetic getAlbumTitle$annotations()V`
  - `public static synthetic getArtist$annotations()V`
  - `public static synthetic getArtworkUrl$annotations()V`
  - `public static synthetic getTitle$annotations()V`
  - `public final getAlbumTitle()Ljava/lang/String;`
  - `public final getArtist()Ljava/lang/String;`
  - `public final getArtworkUrl()Ljava/net/URL;`
  - `public getIntrospectionData()Lb06;`
  - `public final getTitle()Ljava/lang/String;`

## smali_classes2/expo/modules/audio/RecordOptions.smali
- .class public final Lexpo/modules/audio/RecordOptions;
- methods:
  - `public constructor <init>(Ljava/lang/Double;Ljava/lang/Double;)V`
  - `public static synthetic getAtTime$annotations()V`
  - `public static synthetic getForDuration$annotations()V`
  - `public final getAtTime()Ljava/lang/Double;`
  - `public final getForDuration()Ljava/lang/Double;`
  - `public getIntrospectionData()Lb06;`

## smali_classes2/expo/modules/audio/RecordingDirectory.smali
- .class public final enum Lexpo/modules/audio/RecordingDirectory;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/audio/RecordingDirectory;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/audio/RecordingDirectory;`
  - `public static values()[Lexpo/modules/audio/RecordingDirectory;`
  - `public final getValue()Ljava/lang/String;`

## smali_classes2/expo/modules/audio/RecordingOptions.smali
- .class public final Lexpo/modules/audio/RecordingOptions;
- methods:
  - `public constructor <init>(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Lexpo/modules/audio/AndroidOutputFormat;Lexpo/modules/audio/AndroidAudioEncoder;Ljava/lang/Integer;ZLexpo/modules/audio/RecordingSource;Lexpo/modules/audio/RecordingDirectory;Ljava/lang/String;)V`
  - `public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Lexpo/modules/audio/AndroidOutputFormat;Lexpo/modules/audio/AndroidAudioEncoder;Ljava/lang/Integer;ZLexpo/modules/audio/RecordingSource;Lexpo/modules/audio/RecordingDirectory;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V`
  - `public static synthetic copy$default(Lexpo/modules/audio/RecordingOptions;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Lexpo/modules/audio/AndroidOutputFormat;Lexpo/modules/audio/AndroidAudioEncoder;Ljava/lang/Integer;ZLexpo/modules/audio/RecordingSource;Lexpo/modules/audio/RecordingDirectory;Ljava/lang/String;ILjava/lang/Object;)Lexpo/modules/audio/RecordingOptions;`
  - `public static synthetic getAudioEncoder$annotations()V`
  - `public static synthetic getAudioSource$annotations()V`
  - `public static synthetic getBitRate$annotations()V`
  - `public static synthetic getDirectory$annotations()V`
  - `public static synthetic getExtension$annotations()V`
  - `public static synthetic getFileName$annotations()V`
  - `public static synthetic getMaxFileSize$annotations()V`
  - `public static synthetic getNumberOfChannels$annotations()V`
  - `public static synthetic getOutputFormat$annotations()V`
  - `public static synthetic getSampleRate$annotations()V`
  - `public static synthetic isMeteringEnabled$annotations()V`
  - `public final component1()Ljava/lang/String;`
  - `public final component10()Lexpo/modules/audio/RecordingDirectory;`
  - `public final component11()Ljava/lang/String;`
  - `public final component2()Ljava/lang/Double;`
  - `public final component3()Ljava/lang/Double;`
  - `public final component4()Ljava/lang/Double;`
  - `public final component5()Lexpo/modules/audio/AndroidOutputFormat;`
  - `public final component6()Lexpo/modules/audio/AndroidAudioEncoder;`
  - `public final component7()Ljava/lang/Integer;`
  - `public final component8()Z`
  - `public final component9()Lexpo/modules/audio/RecordingSource;`
  - `public final copy(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Lexpo/modules/audio/AndroidOutputFormat;Lexpo/modules/audio/AndroidAudioEncoder;Ljava/lang/Integer;ZLexpo/modules/audio/RecordingSource;Lexpo/modules/audio/RecordingDirectory;Ljava/lang/String;)Lexpo/modules/audio/RecordingOptions;`
  - `public equals(Ljava/lang/Object;)Z`
  - `public final getAudioEncoder()Lexpo/modules/audio/AndroidAudioEncoder;`
  - `public final getAudioSource()Lexpo/modules/audio/RecordingSource;`
  - `public final getBitRate()Ljava/lang/Double;`
  - `public final getDirectory()Lexpo/modules/audio/RecordingDirectory;`
  - `public final getExtension()Ljava/lang/String;`
  - `public final getFileName()Ljava/lang/String;`
  - `public getIntrospectionData()Lb06;`
  - `public final getMaxFileSize()Ljava/lang/Integer;`
  - `public final getNumberOfChannels()Ljava/lang/Double;`
  - `public final getOutputFormat()Lexpo/modules/audio/AndroidOutputFormat;`
  - `public final getSampleRate()Ljava/lang/Double;`
  - `public hashCode()I`
  - `public final isMeteringEnabled()Z`
  - `public toString()Ljava/lang/String;`

## smali_classes2/expo/modules/audio/RecordingSource.smali
- .class public final enum Lexpo/modules/audio/RecordingSource;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/audio/RecordingSource;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/audio/RecordingSource;`
  - `public static values()[Lexpo/modules/audio/RecordingSource;`
  - `public final getValue()Ljava/lang/String;`
  - `public final toAudioSource()I`

## smali_classes2/expo/modules/audio/a.smali
- .class public final Lexpo/modules/audio/a;
- methods:
  - `public synthetic constructor <init>(Lexpo/modules/audio/BaseAudioPlayer;ZLexpo/modules/audio/Metadata;Lexpo/modules/audio/AudioLockScreenOptions;I)V`
  - `public final invoke()Ljava/lang/Object;`

## smali_classes2/expo/modules/audio/b.smali
- .class public final Lexpo/modules/audio/b;
- methods:
  - `public synthetic constructor <init>(Lexpo/modules/audio/BaseAudioPlayer;Lexpo/modules/audio/Metadata;I)V`
  - `public final invoke()Ljava/lang/Object;`

## smali_classes2/expo/modules/audio/service/AudioRecordingService.smali
- .class public final Lexpo/modules/audio/service/AudioRecordingService;
- methods:
  - `public constructor <init>()V`
  - `public final a()V`
  - `public final b(Lexpo/modules/audio/AudioRecorder;)V`
  - `public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;`
  - `public final onCreate()V`
  - `public final onDestroy()V`
  - `public final onStartCommand(Landroid/content/Intent;II)I`

## smali_classes2/expo/modules/battery/BatteryModule$BatteryState.smali
- .class public final enum Lexpo/modules/battery/BatteryModule$BatteryState;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/battery/BatteryModule$BatteryState;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;II)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/battery/BatteryModule$BatteryState;`
  - `public static values()[Lexpo/modules/battery/BatteryModule$BatteryState;`
  - `public final getValue()I`

## smali_classes2/expo/modules/battery/BatteryModule.smali
- .class public final Lexpo/modules/battery/BatteryModule;
- methods:
  - `public constructor <init>()V`
  - `public static final a(Lexpo/modules/battery/BatteryModule;Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public static final b(Lexpo/modules/battery/BatteryModule;Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public final c()Lcom/facebook/react/bridge/ReactApplicationContext;`
  - `public final definition()Lcj5;`

## smali_classes2/expo/modules/battery/a.smali
- .class public final Lexpo/modules/battery/a;
- methods:
  - `public constructor <init>(Le23;)V`
  - `public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V`

## smali_classes2/expo/modules/battery/b.smali
- .class public abstract Lexpo/modules/battery/b;
- methods:
  - `public static final a(II)Lexpo/modules/battery/BatteryModule$BatteryState;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType.smali
- .class public final enum Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;I)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;`
  - `public static values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$ActivityType;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence.smali
- .class public final enum Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;I)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;`
  - `public static values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$Confidence;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus.smali
- .class public final enum Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;I)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;`
  - `public static values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$PermissionStatus;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus.smali
- .class public final enum Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;I)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;`
  - `public static values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TrackingStatus;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$TransitionType.smali
- .class public final enum Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TransitionType;
- methods:
  - `private static final synthetic $values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TransitionType;`
  - `static constructor <clinit>()V`
  - `private constructor <init>(Ljava/lang/String;I)V`
  - `public static getEntries()Lkotlin/enums/EnumEntries;`
  - `public static valueOf(Ljava/lang/String;)Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TransitionType;`
  - `public static values()[Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$TransitionType;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$1$4.smali
- .class final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$1$4;
- methods:
  - `public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public bridge synthetic invoke()Ljava/lang/Object;`
  - `public final invoke()Ljava/util/Map;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$AsyncFunctionWithoutArgs$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$AsyncFunctionWithoutArgs$1;
- methods:
  - `public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;`
  - `public final invoke([Ljava/lang/Object;)Ljava/lang/Object;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Coroutine$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Coroutine$1;
- methods:
  - `public constructor <init>(Lff1;Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public final invoke(Lfh1;[Ljava/lang/Object;Lff1;)Ljava/lang/Object;`
  - `public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;`
  - `public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Coroutine$2.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Coroutine$2;
- methods:
  - `public constructor <init>(Lff1;Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public final invoke(Lfh1;[Ljava/lang/Object;Lff1;)Ljava/lang/Object;`
  - `public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;`
  - `public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$1;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>()V`
  - `public bridge synthetic invoke()Ljava/lang/Object;`
  - `public final invoke()Lri4;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$2.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$2;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>()V`
  - `public bridge synthetic invoke()Ljava/lang/Object;`
  - `public final invoke()Lri4;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$3.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$3;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>()V`
  - `public bridge synthetic invoke()Ljava/lang/Object;`
  - `public final invoke()Lri4;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$4.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$4;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>()V`
  - `public bridge synthetic invoke()Ljava/lang/Object;`
  - `public final invoke()Lri4;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$5.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$5;
- methods:
  - `public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;`
  - `public final invoke([Ljava/lang/Object;)Ljava/lang/Object;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnActivityEntersForeground$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnActivityEntersForeground$1;
- methods:
  - `public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public bridge synthetic invoke()Ljava/lang/Object;`
  - `public final invoke()V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnCreate$1;
- methods:
  - `public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public bridge synthetic invoke()Ljava/lang/Object;`
  - `public final invoke()V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnDestroy$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$definition$lambda$8$$inlined$OnDestroy$1;
- methods:
  - `public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public bridge synthetic invoke()Ljava/lang/Object;`
  - `public final invoke()V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$registerReceiver$1;
- methods:
  - `public constructor <init>(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public onReceive(Landroid/content/Context;Landroid/content/Intent;)V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$1.smali
- .class final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$1;
- methods:
  - `public constructor <init>(Lff1;)V`
  - `public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;`
  - `public final invoke(Ljava/lang/Void;)V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$2.smali
- .class final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$startActivityMonitoring$2$2;
- methods:
  - `public constructor <init>(Lff1;)V`
  - `public final onFailure(Ljava/lang/Exception;)V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$stopActivityMonitoring$2$1.smali
- .class final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$stopActivityMonitoring$2$1;
- methods:
  - `public constructor <init>(Lff1;)V`
  - `public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;`
  - `public final invoke(Ljava/lang/Void;)V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule$stopActivityMonitoring$2$2.smali
- .class final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule$stopActivityMonitoring$2$2;
- methods:
  - `public constructor <init>(Lff1;)V`
  - `public final onFailure(Ljava/lang/Exception;)V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModule.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;
- methods:
  - `public constructor <init>()V`
  - `public static synthetic a(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)Landroid/app/PendingIntent;`
  - `public static final synthetic access$checkPermissions(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)I`
  - `public static final synthetic access$getReceiver$p(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)Landroid/content/BroadcastReceiver;`
  - `public static final synthetic access$registerReceiver(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `public static final synthetic access$setContext$p(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;Landroid/content/Context;)V`
  - `public static final synthetic access$startActivityMonitoring(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;Lff1;)Ljava/lang/Object;`
  - `public static final synthetic access$stopActivityMonitoring(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;Lff1;)Ljava/lang/Object;`
  - `public static final synthetic access$unregisterReceiver(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)V`
  - `private final checkPermissions()I`
  - `private final getPendingIntent()Landroid/app/PendingIntent;`
  - `private static final pendingIntent_delegate$lambda$0(Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;)Landroid/app/PendingIntent;`
  - `private final registerReceiver()V`
  - `private final startActivityMonitoring(Lff1;)Ljava/lang/Object;`
  - `private final stopActivityMonitoring(Lff1;)Ljava/lang/Object;`
  - `private final unregisterReceiver()V`
  - `public definition()Lcj5;`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModuleKt$sam$com_google_android_gms_tasks_OnSuccessListener$0.smali
- .class final synthetic Lexpo/modules/motionactivitytracker/MotionActivityTrackerModuleKt$sam$com_google_android_gms_tasks_OnSuccessListener$0;
- methods:
  - `public constructor <init>(Lkotlin/jvm/functions/Function1;)V`
  - `public final synthetic onSuccess(Ljava/lang/Object;)V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerModuleKt.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerModuleKt;
- methods:

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityTrackerView.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityTrackerView;
- methods:
  - `public constructor <init>(Landroid/content/Context;Lnj;)V`

## smali_classes2/expo/modules/motionactivitytracker/MotionActivityUpdatesReceiver.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionActivityUpdatesReceiver;
- methods:
  - `public constructor <init>()V`
  - `public onReceive(Landroid/content/Context;Landroid/content/Intent;)V`

## smali_classes2/expo/modules/motionactivitytracker/MotionEventStore$enforceCaps$$inlined$sortedBy$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionEventStore$enforceCaps$$inlined$sortedBy$1;
- methods:
  - `public constructor <init>()V`
  - `public final compare(Ljava/lang/Object;Ljava/lang/Object;)I`

## smali_classes2/expo/modules/motionactivitytracker/MotionEventStore$nextWritable$$inlined$sortedBy$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionEventStore$nextWritable$$inlined$sortedBy$1;
- methods:
  - `public constructor <init>()V`
  - `public final compare(Ljava/lang/Object;Ljava/lang/Object;)I`

## smali_classes2/expo/modules/motionactivitytracker/MotionEventStore$readAllAndClear$$inlined$sortedBy$1.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionEventStore$readAllAndClear$$inlined$sortedBy$1;
- methods:
  - `public constructor <init>()V`
  - `public final compare(Ljava/lang/Object;Ljava/lang/Object;)I`

## smali_classes2/expo/modules/motionactivitytracker/MotionEventStore.smali
- .class public final Lexpo/modules/motionactivitytracker/MotionEventStore;
- methods:
  - `static constructor <clinit>()V`
  - `private constructor <init>()V`
  - `private final enforceCaps(Ljava/io/File;)V`
  - `private final nextWritable(Ljava/io/File;)Ljava/io/File;`
  - `public final append(Landroid/content/Context;Ljava/util/Map;)V`
  - `public final readAllAndClear(Landroid/content/Context;)Ljava/util/List;`

## smali_classes2/expo/modules/motionactivitytracker/R.smali
- .class public final Lexpo/modules/motionactivitytracker/R;
- methods:
  - `private constructor <init>()V`

## smali_classes2/it/innove/BleManager.smali
- .class Lit/innove/BleManager;
- methods:
  - `static constructor <clinit>()V`
  - `public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V`
  - `public static bridge synthetic a(Lit/innove/BleManager;)Lj90;`
  - `public static bridge synthetic b(Lit/innove/BleManager;)Lcom/facebook/react/bridge/Callback;`
  - `public static bytesToHex([B)Ljava/lang/String;`
  - `public static bytesToWritableArray([B)Lcom/facebook/react/bridge/WritableArray;`
  - `public static bridge synthetic c(Lit/innove/BleManager;)Z`
  - `private clearPeripherals()V`
  - `public static bridge synthetic d(Lit/innove/BleManager;)Lj90;`
  - `private disconnectPeripherals()V`
  - `public static bridge synthetic e(Lit/innove/BleManager;)V`
  - `public static bridge synthetic f(Lit/innove/BleManager;)V`
  - `public static bridge synthetic g(Lit/innove/BleManager;)V`
  - `private getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;`
  - `private getBluetoothManager()Landroid/bluetooth/BluetoothManager;`
  - `public static bridge synthetic h(Lit/innove/BleManager;)V`
  - `public static bridge synthetic i(Lit/innove/BleManager;)V`
  - `private static synthetic lambda$invalidate$0([Ljava/lang/Object;)V`
  - `private retrieveOrCreatePeripheral(Ljava/lang/String;)Lit/innove/h;`
  - `public addListener(Ljava/lang/String;)V`
  - `public checkState(Lcom/facebook/react/bridge/Callback;)V`
  - `public companionScan(Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Callback;)V`
  - `public connect(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Callback;)V`
  - `public createBond(Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public disconnect(Ljava/lang/String;ZLcom/facebook/react/bridge/Callback;)V`
  - `public enableBluetooth(Lcom/facebook/react/bridge/Callback;)V`
  - `public getAssociatedPeripherals(Lcom/facebook/react/bridge/Callback;)V`
  - `public getBondedPeripherals(Lcom/facebook/react/bridge/Callback;)V`
  - `public getCompanionDeviceManager()Ljava/lang/Object;`
  - `public getConnectedPeripherals(Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Callback;)V`
  - `public getDiscoveredPeripherals(Lcom/facebook/react/bridge/Callback;)V`
  - `public getMaximumWriteValueLengthForWithResponse(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public getMaximumWriteValueLengthForWithoutResponse(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public getName()Ljava/lang/String;`
  - `public getPeripheral(Landroid/bluetooth/BluetoothDevice;)Lit/innove/h;`
  - `public getReactContext()Lcom/facebook/react/bridge/ReactApplicationContext;`
  - `public invalidate()V`
  - `public isPeripheralConnected(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public isScanning(Lcom/facebook/react/bridge/Callback;)V`
  - `public read(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public readDescriptor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public readRSSI(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public refreshCache(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public removeAssociatedPeripheral(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public removeBond(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public removeListeners(D)V`
  - `public removePeripheral(Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public requestConnectionPriority(Ljava/lang/String;DLcom/facebook/react/bridge/Callback;)V`
  - `public requestMTU(Ljava/lang/String;DLcom/facebook/react/bridge/Callback;)V`
  - `public retrieveServices(Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Callback;)V`
  - `public savePeripheral(Landroid/bluetooth/BluetoothDevice;)Lit/innove/h;`
  - `public savePeripheral(Lit/innove/h;)Lit/innove/h;`
  - `public scan(Lcom/facebook/react/bridge/ReadableArray;DZLcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Callback;)V`
  - `public setName(Ljava/lang/String;)V`
  - `public start(Lcom/facebook/react/bridge/ReadableMap;Lcom/facebook/react/bridge/Callback;)V`
  - `public startNotification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public startNotificationWithBuffer(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLcom/facebook/react/bridge/Callback;)V`
  - `public stopNotification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/Callback;)V`
  - `public stopScan(Lcom/facebook/react/bridge/Callback;)V`
  - `public supportsCompanion(Lcom/facebook/react/bridge/Callback;)V`
  - `public write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;DLcom/facebook/react/bridge/Callback;)V`
  - `public writeDescriptor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;Lcom/facebook/react/bridge/Callback;)V`
  - `public writeWithoutResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;DDLcom/facebook/react/bridge/Callback;)V`
