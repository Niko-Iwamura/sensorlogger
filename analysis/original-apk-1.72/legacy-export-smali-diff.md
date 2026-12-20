# Legacy export Smali comparison — Sensor Logger 1.71 vs 1.72

Generated from fully decoded base APK Smali trees.
Normalization removes .source and .line metadata only; executable instructions, method descriptors, constants and branch structure are retained.

1.71 decoded classes: 15570
1.72 decoded classes: 15571
1.71 export trace class paths: 26

| 1.71 trace class path | Descriptor | 1.72 result |
|---|---|---|
| smali/bm1.smali | Lbm1; | identical (after debug-metadata normalization) |
| smali/c41.smali | Lc41; | identical (after debug-metadata normalization) |
| smali/cm1.smali | Lcm1; | identical (after debug-metadata normalization) |
| smali/com/facebook/react/bridge/ReadableMap.smali | Lcom/facebook/react/bridge/ReadableMap; | identical (after debug-metadata normalization) |
| smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali | Lcom/reactlibrary/ReactNativeBackgroundSensorsModule; | executable/class body differs |
| smali/fm0.smali | Lfm0; | identical (after debug-metadata normalization) |
| smali/g64.smali | Lg64; | identical (after debug-metadata normalization) |
| smali/ikb.smali | Likb; | executable/class body differs |
| smali/j17.smali | Lj17; | executable/class body differs |
| smali/jkb.smali | Ljkb; | identical (after debug-metadata normalization) |
| smali/mj3.smali | Lmj3; | identical (after debug-metadata normalization) |
| smali/s89.smali | Ls89; | identical (after debug-metadata normalization) |
| smali/xe0.smali | Lxe0; | identical (after debug-metadata normalization) |
| smali/z37.smali | Lz37; | identical (after debug-metadata normalization) |
| smali_classes2/b41.smali | Lb41; | identical (after debug-metadata normalization) |
| smali_classes2/bhb.smali | Lbhb; | identical (after debug-metadata normalization) |
| smali_classes2/d41.smali | Ld41; | identical (after debug-metadata normalization) |
| smali_classes2/e23.smali | Le23; | executable/class body differs |
| smali_classes2/h41.smali | Lh41; | identical (after debug-metadata normalization) |
| smali_classes2/nz7.smali | Lnz7; | identical (after debug-metadata normalization) |
| smali_classes2/om.smali | Lom; | identical (after debug-metadata normalization) |
| smali_classes2/pj8.smali | Lpj8; | identical (after debug-metadata normalization) |
| smali_classes2/py1.smali | Lpy1; | identical (after debug-metadata normalization) |
| smali_classes2/qj8.smali | Lqj8; | identical (after debug-metadata normalization) |
| smali_classes2/wl.smali | Lwl; | identical (after debug-metadata normalization) |
| smali_classes2/xj8.smali | Lxj8; | identical (after debug-metadata normalization) |
| 1.72-only ParquetExporter | Lcom/reactlibrary/ParquetExporter; | 1.72-only addition |

## Summary

- Identical: 22
- Changed: 4
- Missing by descriptor: 0
- 1.72-only additions included: 1

## Executable diffs

Only changed classes are included below. A missing descriptor is not automatically proof of deletion; R8 may have moved or renamed the class.

### smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali

~~~diff
--- 1.71/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali
+++ 1.72/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali
@@ -215,6 +215,8 @@
 
 .field private static final MIC_PERMISSION_REQUEST_CODE:I = 0x1ea3
 
+.field public static final MODULE_NAME:Ljava/lang/String; = "ReactNativeBackgroundSensors"
+
 
 # instance fields
 .field private volatile audioRecorder:Landroid/media/MediaRecorder;
@@ -943,7 +945,7 @@
     .locals 0
 
     :try_start_0
-    invoke-static {p2, p0, p1}, Likb;->a(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
+    invoke-static {p2, p0, p1}, Likb;->a(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
 
     move-result-object p0
 
~~~

### smali/ikb.smali

~~~diff
--- 1.71/smali/ikb.smali
+++ 1.72/smali/ikb.smali
@@ -3,7 +3,7 @@
 
 
 # direct methods
-.method public static a(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
+.method public static a(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
     .locals 24
 
     move-object/from16 v0, p0
@@ -30,29 +30,19 @@
 
     move-result v5
 
-    const v6, 0x18206
-
-    const-string v7, ".csv"
-
-    const-string v8, ","
-
-    const-string v9, "manifest.csv"
-
-    const/16 v10, 0x2000
-
-    const/4 v11, 0x0
-
-    const/4 v12, 0x1
-
-    if-eq v5, v6, :cond_12
-
-    const v0, 0x19f4a
-
-    if-eq v5, v0, :cond_7
-
-    const v0, 0x31ece8
-
-    if-eq v5, v0, :cond_1
+    const-string v6, ".csv"
+
+    const-string v7, ","
+
+    const-string v8, "manifest.csv"
+
+    const/16 v9, 0x2000
+
+    const/4 v10, 0x0
+
+    const/4 v11, 0x1
+
+    sparse-switch v5, :sswitch_data_0
 
     :cond_0
     :goto_0
@@ -60,34 +50,34 @@
 
     goto/16 :goto_18
 
+    :sswitch_0
+    const-string v0, "json"
+
+    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
+
+    move-result v0
+
+    if-nez v0, :cond_1
+
+    goto :goto_0
+
     :cond_1
-    const-string v0, "json"
-
-    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
-
-    move-result v0
+    new-instance v0, Ljava/io/File;
+
+    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
+
+    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;
+
+    move-result-object v0
 
     if-nez v0, :cond_2
-
-    goto :goto_0
-
-    :cond_2
-    new-instance v0, Ljava/io/File;
-
-    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
-
-    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;
-
-    move-result-object v0
-
-    if-nez v0, :cond_3
 
     :goto_1
     const/4 v4, 0x0
 
     goto/16 :goto_17
 
-    :cond_3
+    :cond_2
     :try_start_0
     new-instance v1, Ljava/io/File;
 
@@ -97,32 +87,32 @@
 
     new-instance v5, Ljava/io/OutputStreamWriter;
 
-    new-instance v6, Ljava/io/FileOutputStream;
-
-    invoke-direct {v6, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
-
-    invoke-direct {v5, v6, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
+    new-instance v7, Ljava/io/FileOutputStream;
+
+    invoke-direct {v7, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
+
+    invoke-direct {v5, v7, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
 
     new-instance v1, Ljava/io/BufferedWriter;
 
-    invoke-direct {v1, v5, v10}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
+    invoke-direct {v1, v5, v9}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
 
     const-string v3, "["
 
     invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V
 
-    move v3, v11
+    move v3, v10
 
     move v5, v3
 
     :goto_2
-    array-length v6, v0
+    array-length v7, v0
     :try_end_0
     .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
 
-    if-ge v5, v6, :cond_6
-
-    add-int/lit8 v6, v5, 0x1
+    if-ge v5, v7, :cond_5
+
+    add-int/lit8 v7, v5, 0x1
 
     :try_start_1
     aget-object v5, v0, v5
@@ -135,56 +125,56 @@
 
     invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;
 
-    move-result-object v8
-
-    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
-
-    invoke-static {v8, v7, v11}, Lxj8;->k(Ljava/lang/String;Ljava/lang/String;Z)Z
-
-    move-result v8
-
-    if-nez v8, :cond_4
-
-    move v8, v11
+    move-result-object v9
+
+    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
+
+    invoke-static {v9, v6, v10}, Lxj8;->k(Ljava/lang/String;Ljava/lang/String;Z)Z
+
+    move-result v9
+
+    if-nez v9, :cond_3
+
+    move v9, v10
 
     goto :goto_3
 
+    :cond_3
+    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;
+
+    move-result-object v9
+
+    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
+
+    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
+
+    invoke-virtual {v9, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
+
+    move-result-object v9
+
+    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
+
+    invoke-virtual {v9, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
+
+    move-result v9
+
+    xor-int/2addr v9, v11
+
+    :goto_3
+    if-eqz v9, :cond_4
+
+    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
+
+    move-result-object v5
+
+    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
+
+    invoke-static {v5, v1, v3}, Ljkb;->b(Ljava/lang/String;Ljava/io/BufferedWriter;Z)Z
+
+    move-result v3
+
     :cond_4
-    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;
-
-    move-result-object v8
-
-    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
-
-    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
-
-    invoke-virtual {v8, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
-
-    move-result-object v8
-
-    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
-
-    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
-
-    move-result v8
-
-    xor-int/2addr v8, v12
-
-    :goto_3
-    if-eqz v8, :cond_5
-
-    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
-
-    move-result-object v5
-
-    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
-
-    invoke-static {v5, v1, v3}, Ljkb;->b(Ljava/lang/String;Ljava/io/BufferedWriter;Z)Z
-
-    move-result v3
-
-    :cond_5
-    move v5, v6
+    move v5, v7
 
     goto :goto_2
 
@@ -206,7 +196,7 @@
 
     throw v1
 
-    :cond_6
+    :cond_5
     const-string v0, "]"
 
     invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V
@@ -224,42 +214,42 @@
 
     goto :goto_1
 
+    :sswitch_1
+    const-string v0, "kml"
+
+    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
+
+    move-result v0
+
+    if-nez v0, :cond_6
+
+    goto/16 :goto_0
+
+    :cond_6
+    new-instance v0, Ljava/io/File;
+
+    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
+
+    new-instance v1, Lbm1;
+
+    invoke-direct {v1}, Ljava/lang/Object;-><init>()V
+
+    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;
+
+    move-result-object v0
+
+    if-eqz v0, :cond_7
+
+    array-length v1, v0
+
+    if-nez v1, :cond_8
+
     :cond_7
-    const-string v0, "kml"
-
-    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
-
-    move-result v0
-
-    if-nez v0, :cond_8
-
-    goto/16 :goto_0
+    const/16 v16, 0x0
+
+    goto/16 :goto_b
 
     :cond_8
-    new-instance v0, Ljava/io/File;
-
-    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
-
-    new-instance v1, Lbm1;
-
-    invoke-direct {v1}, Ljava/lang/Object;-><init>()V
-
-    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;
-
-    move-result-object v0
-
-    if-eqz v0, :cond_9
-
-    array-length v1, v0
-
-    if-nez v1, :cond_a
-
-    :cond_9
-    const/16 v16, 0x0
-
-    goto/16 :goto_b
-
-    :cond_a
     :try_start_3
     new-instance v1, Ljava/io/File;
 
@@ -277,20 +267,20 @@
 
     new-instance v1, Ljava/io/BufferedWriter;
 
-    invoke-direct {v1, v5, v10}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
+    invoke-direct {v1, v5, v9}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
 
     const-string v3, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<kml xmlns=\"http://www.opengis.net/kml/2.2\">\n  <Document>\n    <name>Sensor Logger</name>\n    <Folder>\n      <name>Route</name>\n"
 
     invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V
 
-    move v3, v11
+    move v3, v10
 
     :goto_5
     array-length v5, v0
     :try_end_3
     .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
 
-    if-ge v3, v5, :cond_11
+    if-ge v3, v5, :cond_f
 
     add-int/lit8 v5, v3, 0x1
 
@@ -313,33 +303,33 @@
 
     const/4 v6, -0x1
 
-    move v7, v6
-
-    move v9, v7
-
-    move v10, v9
-
-    move v12, v10
+    move v8, v6
+
+    move v9, v8
+
+    move v11, v9
+
+    move v12, v11
 
     :goto_6
     invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
 
     move-result-object v13
 
-    if-nez v13, :cond_b
+    if-nez v13, :cond_9
 
     move v3, v5
 
     goto :goto_5
 
-    :cond_b
+    :cond_9
     invoke-static {v13}, Lpj8;->D(Ljava/lang/CharSequence;)Z
 
     move-result v14
 
-    if-nez v14, :cond_f
-
-    filled-new-array {v8}, [Ljava/lang/String;
+    if-nez v14, :cond_d
+
+    filled-new-array {v7}, [Ljava/lang/String;
 
     move-result-object v14
 
@@ -349,13 +339,13 @@
 
     move-result-object v13
 
-    if-ne v7, v6, :cond_c
-
-    const-string v7, "latitude"
-
-    invoke-interface {v13, v7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I
-
-    move-result v7
+    if-ne v8, v6, :cond_a
+
+    const-string v8, "latitude"
+
+    invoke-interface {v13, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I
+
+    move-result v8
 
     const-string v9, "longitude"
 
@@ -363,11 +353,11 @@
 
     move-result v9
 
-    const-string v10, "time"
-
-    invoke-interface {v13, v10}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I
-
-    move-result v10
+    const-string v11, "time"
+
+    invoke-interface {v13, v11}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I
+
+    move-result v11
 
     const-string v12, "altitude"
 
@@ -384,23 +374,23 @@
 
     goto/16 :goto_a
 
-    :cond_c
-    filled-new-array {v9, v10, v12}, [I
+    :cond_a
+    filled-new-array {v9, v11, v12}, [I
 
     move-result-object v14
     :try_end_5
     .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
 
-    move v4, v7
-
-    move v15, v11
+    move v4, v8
+
+    move v15, v10
 
     const/16 v16, 0x0
 
     :goto_7
     const/4 v6, 0x3
 
-    if-ge v15, v6, :cond_d
+    if-ge v15, v6, :cond_b
 
     :try_start_6
     aget v6, v14, v15
@@ -413,25 +403,25 @@
 
     goto :goto_7
 
-    :cond_d
-    if-ltz v4, :cond_10
+    :cond_b
+    if-ltz v4, :cond_e
 
     invoke-interface {v13}, Ljava/util/List;->size()I
 
     move-result v6
 
-    if-lt v4, v6, :cond_e
+    if-lt v4, v6, :cond_c
 
     goto :goto_8
 
-    :cond_e
-    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;
+    :cond_c
+    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;
 
     move-result-object v4
 
     check-cast v4, Ljava/lang/String;
 
-    invoke-interface {v13, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;
+    invoke-interface {v13, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;
 
     move-result-object v6
 
@@ -451,15 +441,15 @@
 
     const-string v15, "      <Placemark>\n            |        <TimeStamp>\n            |          <when>"
 
-    const-string v11, "</when>\n            |        </TimeStamp>\n            |        <Point>\n            |          <altitudeMode>absolute</altitudeMode>\n            |          <coordinates>"
-
-    invoke-static {v15, v4, v11, v14, v8}, Lfm0;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;
+    const-string v10, "</when>\n            |        </TimeStamp>\n            |        <Point>\n            |          <altitudeMode>absolute</altitudeMode>\n            |          <coordinates>"
+
+    invoke-static {v15, v4, v10, v14, v7}, Lfm0;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;
 
     move-result-object v4
 
     invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
 
-    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
+    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
 
     invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
 
@@ -484,14 +474,14 @@
 
     goto :goto_a
 
-    :cond_f
+    :cond_d
     const/16 v16, 0x0
 
-    :cond_10
+    :cond_e
     :goto_8
     const/4 v6, -0x1
 
-    const/4 v11, 0x0
+    const/4 v10, 0x0
 
     goto/16 :goto_6
 
@@ -510,7 +500,7 @@
 
     throw v1
 
-    :cond_11
+    :cond_f
     const/16 v16, 0x0
 
     const-string v0, "    </Folder>\n  </Document>\n</kml>"
@@ -534,7 +524,7 @@
 
     goto/16 :goto_17
 
-    :cond_12
+    :sswitch_2
     const/16 v16, 0x0
 
     const-string v4, "csv"
@@ -543,11 +533,11 @@
 
     move-result v3
 
-    if-nez v3, :cond_13
+    if-nez v3, :cond_10
 
     goto/16 :goto_18
 
-    :cond_13
+    :cond_10
     const-string v3, "\n"
 
     new-instance v4, Ljava/io/File;
@@ -558,11 +548,11 @@
 
     move-result-object v1
 
-    if-nez v1, :cond_14
+    if-nez v1, :cond_11
 
     goto :goto_b
 
-    :cond_14
+    :cond_11
     const-string v4, "resamplingInterval"
 
     invoke-interface {v0, v4}, Lcom/facebook/react/bridge/ReadableMap;->getDouble(Ljava/lang/String;)D
@@ -604,34 +594,34 @@
 
     sget-object v5, Lqx0;->a:Ljava/nio/charset/Charset;
 
-    new-instance v6, Ljava/io/OutputStreamWriter;
-
-    new-instance v11, Ljava/io/FileOutputStream;
-
-    invoke-direct {v11, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
-
-    invoke-direct {v6, v11, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
+    new-instance v10, Ljava/io/OutputStreamWriter;
+
+    new-instance v12, Ljava/io/FileOutputStream;
+
+    invoke-direct {v12, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
+
+    invoke-direct {v10, v12, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
 
     new-instance v0, Ljava/io/BufferedWriter;
 
-    invoke-direct {v0, v6, v10}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
+    invoke-direct {v0, v10, v9}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
 
     new-instance v5, Ljava/util/ArrayList;
 
     invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V
 
-    array-length v6, v1
+    array-length v9, v1
 
     const/4 v10, 0x0
 
     :goto_c
-    if-ge v10, v6, :cond_17
-
-    aget-object v11, v1, v10
-
-    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
-
-    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;
+    if-ge v10, v9, :cond_14
+
+    aget-object v12, v1, v10
+
+    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
+
+    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;
 
     move-result-object v13
 
@@ -639,16 +629,16 @@
 
     const/4 v14, 0x0
 
-    invoke-static {v13, v7, v14}, Lxj8;->k(Ljava/lang/String;Ljava/lang/String;Z)Z
+    invoke-static {v13, v6, v14}, Lxj8;->k(Ljava/lang/String;Ljava/lang/String;Z)Z
 
     move-result v13
 
-    if-nez v13, :cond_15
+    if-nez v13, :cond_12
 
     goto :goto_d
 
-    :cond_15
-    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;
+    :cond_12
+    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;
 
     move-result-object v13
 
@@ -668,7 +658,7 @@
 
     move-result v15
 
-    if-nez v15, :cond_16
+    if-nez v15, :cond_13
 
     const-string v15, "tags.csv"
 
@@ -676,15 +666,15 @@
 
     move-result v15
 
-    if-nez v15, :cond_16
-
-    invoke-virtual {v13, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
+    if-nez v15, :cond_13
+
+    invoke-virtual {v13, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
 
     move-result v13
 
-    if-nez v13, :cond_16
-
-    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
+    if-nez v13, :cond_13
+
+    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
 
     goto :goto_d
 
@@ -693,13 +683,13 @@
 
     goto/16 :goto_16
 
-    :cond_16
+    :cond_13
     :goto_d
     add-int/lit8 v10, v10, 0x1
 
     goto :goto_c
 
-    :cond_17
+    :cond_14
     const/4 v14, 0x0
 
     new-instance v1, Ljava/util/ArrayList;
@@ -708,9 +698,9 @@
 
     invoke-static {v5, v6}, Ld41;->A(Ljava/lang/Iterable;I)I
 
-    move-result v7
-
-    invoke-direct {v1, v7}, Ljava/util/ArrayList;-><init>(I)V
+    move-result v8
+
+    invoke-direct {v1, v8}, Ljava/util/ArrayList;-><init>(I)V
 
     invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
 
@@ -719,19 +709,19 @@
     :goto_e
     invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z
 
-    move-result v7
-
-    if-eqz v7, :cond_18
+    move-result v8
+
+    if-eqz v8, :cond_15
 
     invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;
 
-    move-result-object v7
-
-    check-cast v7, Ljava/io/File;
+    move-result-object v8
+
+    check-cast v8, Ljava/io/File;
 
     new-instance v18, Lcm1;
 
-    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
+    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
 
     move-result-object v19
 
@@ -745,13 +735,13 @@
 
     invoke-direct/range {v18 .. v23}, Lcm1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
 
-    move-object/from16 v7, v18
-
-    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
+    move-object/from16 v8, v18
+
+    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
 
     goto :goto_e
 
-    :cond_18
+    :cond_15
     new-instance v5, Ljava/util/ArrayList;
 
     invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V
@@ -760,61 +750,61 @@
 
     move-result-object v1
 
-    :cond_19
+    :cond_16
     :goto_f
     invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
 
-    move-result v7
-
-    if-eqz v7, :cond_1b
+    move-result v8
+
+    if-eqz v8, :cond_18
 
     invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
 
-    move-result-object v7
-
-    move-object v9, v7
+    move-result-object v8
+
+    move-object v9, v8
 
     check-cast v9, Lcm1;
 
     iget-object v9, v9, Lcm1;->g:Ljava/lang/String;
 
-    if-nez v9, :cond_1a
-
-    move v9, v12
+    if-nez v9, :cond_17
+
+    move v9, v11
 
     goto :goto_10
 
-    :cond_1a
+    :cond_17
     move v9, v14
 
     :goto_10
-    if-nez v9, :cond_19
-
-    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
+    if-nez v9, :cond_16
+
+    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
 
     goto :goto_f
 
-    :cond_1b
+    :cond_18
     new-instance v1, Ljava/util/ArrayList;
 
     invoke-static {v5, v6}, Ld41;->A(Ljava/lang/Iterable;I)I
 
-    move-result v7
-
-    invoke-direct {v1, v7}, Ljava/util/ArrayList;-><init>(I)V
+    move-result v8
+
+    invoke-direct {v1, v8}, Ljava/util/ArrayList;-><init>(I)V
 
     invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
 
-    move-result-object v7
+    move-result-object v8
 
     :goto_11
-    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z
+    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z
 
     move-result v9
 
-    if-eqz v9, :cond_1c
-
-    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;
+    if-eqz v9, :cond_19
+
+    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;
 
     move-result-object v9
 
@@ -826,7 +816,7 @@
 
     goto :goto_11
 
-    :cond_1c
+    :cond_19
     invoke-static {v1}, Ld41;->B(Ljava/lang/Iterable;)Ljava/util/ArrayList;
 
     move-result-object v17
@@ -845,19 +835,19 @@
 
     move-result-object v1
 
-    new-instance v7, Ljava/lang/StringBuilder;
-
-    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
+    new-instance v8, Ljava/lang/StringBuilder;
+
+    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
 
     const-string v9, "seconds_elapsed,"
 
-    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
-
-    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
-
-    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
-
-    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
+    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
+
+    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
+
+    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
+
+    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
 
     move-result-object v1
 
@@ -868,25 +858,25 @@
     :goto_12
     invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z
 
-    move-result v7
-
-    if-eqz v7, :cond_1d
+    move-result v8
+
+    if-eqz v8, :cond_1a
 
     goto/16 :goto_15
 
-    :cond_1d
+    :cond_1a
     invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
 
-    move-result-object v7
-
-    :cond_1e
-    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z
+    move-result-object v8
+
+    :cond_1b
+    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z
 
     move-result v9
 
-    if-eqz v9, :cond_21
-
-    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;
+    if-eqz v9, :cond_1e
+
+    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;
 
     move-result-object v9
 
@@ -894,17 +884,17 @@
 
     iget-object v9, v9, Lcm1;->g:Ljava/lang/String;
 
-    if-nez v9, :cond_1f
-
-    move v9, v12
+    if-nez v9, :cond_1c
+
+    move v9, v11
 
     goto :goto_13
 
-    :cond_1f
+    :cond_1c
     move v9, v14
 
     :goto_13
-    if-nez v9, :cond_1e
+    if-nez v9, :cond_1b
 
     invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
 
@@ -916,13 +906,13 @@
 
     invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
 
-    new-instance v7, Ljava/util/ArrayList;
+    new-instance v8, Ljava/util/ArrayList;
 
     invoke-static {v5, v6}, Ld41;->A(Ljava/lang/Iterable;I)I
 
     move-result v9
 
-    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V
+    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V
 
     invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
 
@@ -933,7 +923,7 @@
 
     move-result v10
 
-    if-eqz v10, :cond_20
+    if-eqz v10, :cond_1d
 
     invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;
 
@@ -945,11 +935,11 @@
 
     move-result-object v10
 
-    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
+    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
 
     goto :goto_14
 
-    :cond_20
+    :cond_1d
     invoke-virtual {v1, v4}, Ljava/math/BigDecimal;->subtract(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;
 
     move-result-object v9
@@ -966,11 +956,11 @@
 
     const/16 v20, 0x0
 
-    move-object/from16 v17, v7
+    move-object/from16 v17, v8
 
     invoke-static/range {v17 .. v22}, Lb41;->c0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;I)Ljava/lang/String;
 
-    move-result-object v7
+    move-result-object v8
 
     new-instance v10, Ljava/lang/StringBuilder;
 
@@ -978,21 +968,21 @@
 
     invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
 
+    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
+
     invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
 
-    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
-
     invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
 
     invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
 
-    move-result-object v7
-
-    invoke-virtual {v0, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V
+    move-result-object v8
+
+    invoke-virtual {v0, v8}, Ljava/io/Writer;->write(Ljava/lang/String;)V
 
     goto :goto_12
 
-    :cond_21
+    :cond_1e
     :goto_15
     invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
     :try_end_7
@@ -1008,8 +998,36 @@
     :goto_17
     return-object v4
 
+    :sswitch_3
+    const/16 v16, 0x0
+
+    const-string v4, "parquet"
+
+    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
+
+    move-result v3
+
+    if-nez v3, :cond_1f
+
+    goto :goto_18
+
+    :cond_1f
+    invoke-static/range {p0 .. p2}, Lcom/reactlibrary/ParquetExporter;->a(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/react/bridge/WritableMap;
+
+    move-result-object v0
+
+    return-object v0
+
     :goto_18
     return-object v16
+
+    :sswitch_data_0
+    .sparse-switch
+        -0x2f44660c -> :sswitch_3
+        0x18206 -> :sswitch_2
+        0x19f4a -> :sswitch_1
+        0x31ece8 -> :sswitch_0
+    .end sparse-switch
 .end method
 
 .method public static b(Landroid/view/View;Landroid/view/MotionEvent;Z)Landroid/widget/HorizontalScrollView;
~~~

### smali/j17.smali

~~~diff
--- 1.71/smali/j17.smali
+++ 1.72/smali/j17.smali
@@ -2749,11 +2749,11 @@
     invoke-static {p0, p1}, Ldab;->c(Landroid/view/View;Landroid/view/MotionEvent;)V
 
     :cond_3
-    sget-object p1, Lcw7;->b:Lcw7;
+    sget-object p1, Ldw7;->b:Ldw7;
 
     const/4 v0, 0x0
 
-    invoke-static {p0, p1, v0, v0, v1}, Lp57;->c(Landroid/view/ViewGroup;Lcw7;FFZ)V
+    invoke-static {p0, p1, v0, v0, v1}, Lp57;->c(Landroid/view/ViewGroup;Ldw7;FFZ)V
 
     iput-boolean v2, p0, Lj17;->n:Z
 
@@ -3060,11 +3060,11 @@
 
     if-nez v1, :cond_1
 
-    sget-object v1, Lcw7;->d:Lcw7;
+    sget-object v1, Ldw7;->d:Ldw7;
 
     const/4 v2, 0x0
 
-    invoke-static {p0, v1, v2, v2, v0}, Lp57;->c(Landroid/view/ViewGroup;Lcw7;FFZ)V
+    invoke-static {p0, v1, v2, v2, v0}, Lp57;->c(Landroid/view/ViewGroup;Ldw7;FFZ)V
 
     const/4 v0, 0x1
 
@@ -3127,11 +3127,11 @@
 
     invoke-static {p0, p4, v0}, Lp57;->o(Landroid/view/ViewGroup;II)V
 
-    sget-object p4, Lcw7;->d:Lcw7;
+    sget-object p4, Ldw7;->d:Ldw7;
 
     const/4 v0, 0x0
 
-    invoke-static {p0, p4, p1, p3, v0}, Lp57;->c(Landroid/view/ViewGroup;Lcw7;FFZ)V
+    invoke-static {p0, p4, p1, p3, v0}, Lp57;->c(Landroid/view/ViewGroup;Ldw7;FFZ)V
 
     iget-object p0, p0, Lj17;->h:Lsr9;
 
@@ -3234,9 +3234,9 @@
 
     iget v0, v0, Luq7;->b:F
 
-    sget-object v4, Lcw7;->c:Lcw7;
-
-    invoke-static {p0, v4, v3, v0, v1}, Lp57;->c(Landroid/view/ViewGroup;Lcw7;FFZ)V
+    sget-object v4, Ldw7;->c:Ldw7;
+
+    invoke-static {p0, v4, v3, v0, v1}, Lp57;->c(Landroid/view/ViewGroup;Ldw7;FFZ)V
 
     sget-object v4, Lvda;->a:Ly37;
 
~~~

### smali_classes2/e23.smali

~~~diff
--- 1.71/smali_classes2/e23.smali
+++ 1.72/smali_classes2/e23.smali
@@ -492,7 +492,7 @@
     :pswitch_3
     check-cast p0, Ln98;
 
-    check-cast p1, Liy7;
+    check-cast p1, Ljy7;
 
     check-cast p2, Lzd3;
 
@@ -650,7 +650,7 @@
     :pswitch_5
     check-cast p0, Lq36;
 
-    check-cast p1, Liy7;
+    check-cast p1, Ljy7;
 
     check-cast p2, Lzd3;
 
~~~

