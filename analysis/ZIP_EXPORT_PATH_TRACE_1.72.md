# Sensor Logger Android 1.72 — ZIP export path trace

Inputs: checked-in 1.72 Hermes pseudo-source, raw HBC disassembly, and HBC parser output.
The pseudo-source is reconstructed output, not original JavaScript. Raw HBC instruction operands are the primary evidence for call/closure flow.

## Verified seed function map

- Function #15492: => [Function #15492 processQueue of 32 bytes]: 1 params @ offset 0x00604b7f
- Function #15493: => [Function #15493 queueExportTask of 40 bytes]: 2 params @ offset 0x00604b9f
- Function #18360: => [Function #18360 makePath of 165 bytes]: 7 params @ offset 0x0063cf25
- Function #18362: => [Function #18362 prepareExport of 32 bytes]: 7 params @ offset 0x0063cfea
- Function #18497: => [Function #18497 zip of 356 bytes]: 3 params @ offset 0x0063fc68
- Function #2467: => [Function #2467  of 1730 bytes]: 8 params @ offset 0x004cc296
- Function #28269: => [Function #28269 ?anon_2_prepareExport of 62 bytes]: 7 params @ offset 0x0079b929
- Function #34916: => [Function #34916 ?anon_2_prepareExport of 755 bytes]: 7 params @ offset 0x00876158
- Function #35690: => [Function #35690 ?anon_2_uploadItem of 1109 bytes]: 8 params @ offset 0x008a488f
- Function #37753: => [Function #37753  of 32 bytes]: 2 params @ offset 0x008f06c2
- Function #39000: => [Function #39000 ?anon_0_ of 31 bytes]: 2 params @ offset 0x0091953f
- Function #39578: => [Function #39578 ?anon_0_ of 926 bytes]: 2 params @ offset 0x00927f7b
- Function #39611: => [Function #39611 ?anon_0_prepareZip of 27 bytes]: 2 params @ offset 0x0092a278
- Function #39830: => [Function #39830  of 32 bytes]: 1 params @ offset 0x0093110b
- Function #39851: => [Function #39851 ?anon_0_prepareZip of 398 bytes]: 2 params @ offset 0x00932744
- Function #39957: => [Function #39957 ?anon_0_ of 24 bytes]: 1 params @ offset 0x009358b5
- Function #39960: => [Function #39960  of 4 bytes]: 1 params @ offset 0x003fff86
- Function #39997: => [Function #39997 ?anon_0_ of 3211 bytes]: 1 params @ offset 0x00936a8b

## Raw creators of seed functions

This census scans the full HBC listing for CreateClosure/CreateGenerator references to the selected seed functions and records the enclosing function identity.

### Creators of function #15492

References: 1

#### Raw line 164336 — parent #1860

Parent header: => [Function #1860 "" of 2038 bytes]: 8 params, frame size=32, strict=1, exc handler=0, debug info=0  @ offset 0x0049cef4


~~~text

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 4, UInt8: 57>
==> 00000003: <LoadParam>: <Reg8: 8, UInt8: 2>
==> 00000006: <LoadParam>: <Reg8: 6, UInt8: 6>
==> 00000009: <LoadParam>: <Reg8: 7, UInt8: 7>
==> 0000000c: <CreateClosure>: <Reg8: 3, Reg8: 4, function_id: 15492>  # Function: [#15492 processQueue of 32 bytes]: 1 params @ offset 0x00604b7f
~~~

### Creators of function #15493

References: 1

#### Raw line 164390 — parent #1860

Parent header: => [Function #1860 "" of 2038 bytes]: 8 params, frame size=32, strict=1, exc handler=0, debug info=0  @ offset 0x0049cef4


~~~text
==> 000000e0: <TryGetById>: <Reg8: 20, Reg8: 3, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 000000e6: <GetByIdShort>: <Reg8: 19, Reg8: 20, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 000000eb: <NewObjectWithBuffer>: <Reg8: 18, UInt16: 27, UInt16: 46561>  # Object: {'enumerable': true, 'get': null}
==> 000000f1: <CreateClosure>: <Reg8: 17, Reg8: 4, function_id: 15554>  # Function: [#15554 get of 15 bytes]: 1 params @ offset 0x00607ed7
==> 000000f6: <PutOwnBySlotIdx>: <Reg8: 18, Reg8: 17, UInt8: 1>
==> 000000fa: <LoadConstString>: <Reg8: 17, string_id: 55681>  # String: 'formatSpeed' (Identifier)
==> 000000fe: <Call4>: <Reg8: 17, Reg8: 19, Reg8: 20, Reg8: 6, Reg8: 17, Reg8: 18>
==> 00000105: <CreateClosure>: <Reg8: 17, Reg8: 4, function_id: 15493>  # Function: [#15493 queueExportTask of 40 bytes]: 2 params @ offset 0x00604b9f
~~~

### Creators of function #18360

References: 1

#### Raw line 213044 — parent #2467

Parent header: => [Function #2467 "" of 1730 bytes]: 8 params, frame size=27, strict=1, exc handler=0, debug info=0  @ offset 0x004cc296


~~~text

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 2, UInt8: 52>
==> 00000003: <LoadParam>: <Reg8: 4, UInt8: 2>
==> 00000006: <LoadParam>: <Reg8: 5, UInt8: 6>
==> 00000009: <LoadParam>: <Reg8: 3, UInt8: 7>
==> 0000000c: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 18359>  # Function: [#18359 TouchIcon of 402 bytes]: 2 params @ offset 0x0063cd93
==> 00000011: <StoreToEnvironment>: <Reg8: 2, UInt8: 34, Reg8: 11>
==> 00000015: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18360>  # Function: [#18360 makePath of 165 bytes]: 7 params @ offset 0x0063cf25
~~~

### Creators of function #18362

References: 1

#### Raw line 213048 — parent #2467

Parent header: => [Function #2467 "" of 1730 bytes]: 8 params, frame size=27, strict=1, exc handler=0, debug info=0  @ offset 0x004cc296


~~~text
==> 00000009: <LoadParam>: <Reg8: 3, UInt8: 7>
==> 0000000c: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 18359>  # Function: [#18359 TouchIcon of 402 bytes]: 2 params @ offset 0x0063cd93
==> 00000011: <StoreToEnvironment>: <Reg8: 2, UInt8: 34, Reg8: 11>
==> 00000015: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18360>  # Function: [#18360 makePath of 165 bytes]: 7 params @ offset 0x0063cf25
==> 0000001a: <StoreToEnvironment>: <Reg8: 2, UInt8: 35, Reg8: 1>
==> 0000001e: <CreateClosure>: <Reg8: 10, Reg8: 2, function_id: 18361>  # Function: [#18361 sharePaths of 32 bytes]: 8 params @ offset 0x0063cfca
==> 00000023: <StoreToEnvironment>: <Reg8: 2, UInt8: 36, Reg8: 10>
==> 00000027: <CreateClosure>: <Reg8: 9, Reg8: 2, function_id: 18362>  # Function: [#18362 prepareExport of 32 bytes]: 7 params @ offset 0x0063cfea
~~~

### Creators of function #18497

References: 1

#### Raw line 215048 — parent #2488

Parent header: => [Function #2488 "" of 675 bytes]: 8 params, frame size=21, strict=1, exc handler=0, debug info=0  @ offset 0x004ce15c


~~~text
==> 0000025e: <StoreToEnvironment>: <Reg8: 4, UInt8: 9, Reg8: 3>
==> 00000262: <CreateClosure>: <Reg8: 3, Reg8: 4, function_id: 18494>  # Function: [#18494 isPasswordProtected of 211 bytes]: 2 params @ offset 0x0063f90b
==> 00000267: <StoreToEnvironment>: <Reg8: 4, UInt8: 10, Reg8: 3>
==> 0000026b: <CreateClosure>: <Reg8: 3, Reg8: 4, function_id: 18495>  # Function: [#18495 unzipWithPassword of 247 bytes]: 4 params @ offset 0x0063f9de
==> 00000270: <StoreToEnvironment>: <Reg8: 4, UInt8: 11, Reg8: 3>
==> 00000274: <CreateClosure>: <Reg8: 3, Reg8: 4, function_id: 18496>  # Function: [#18496 zipWithPassword of 403 bytes]: 4 params @ offset 0x0063fad5
==> 00000279: <StoreToEnvironment>: <Reg8: 4, UInt8: 12, Reg8: 3>
==> 0000027d: <CreateClosure>: <Reg8: 3, Reg8: 4, function_id: 18497>  # Function: [#18497 zip of 356 bytes]: 3 params @ offset 0x0063fc68
~~~

### Creators of function #2467

References: 1

#### Raw line 12458 — parent #0

Parent header: => [Function #0 "global" of 98470 bytes]: 1 params, frame size=21, strict=0, exc handler=1, debug info=0  @ offset 0x003e7a1c


~~~text
==> 00012b35: <LoadConstInt>: <Reg8: 7, Imm32: 2459>
==> 00012b3b: <NewArrayWithBuffer>: <Reg8: 6, UInt16: 4, UInt16: 4, UInt16: 10740>  # Array: [53, 295, 615, 230]
==> 00012b43: <CreateClosure>: <Reg8: 3, Reg8: 2, function_id: 2466>  # Function: [#2466  of 402 bytes]: 8 params @ offset 0x004cc104
==> 00012b48: <Call4>: <Reg8: 3, Reg8: 8, Reg8: 2, Reg8: 3, Reg8: 7, Reg8: 6>
==> 00012b4f: <TryGetById>: <Reg8: 8, Reg8: 0, UInt8: 13, string_id: 62>  # String: '__d' (Identifier)
==> 00012b55: <LoadConstInt>: <Reg8: 7, Imm32: 2460>
==> 00012b5b: <NewArrayWithBuffer>: <Reg8: 6, UInt16: 31, UInt16: 31, UInt16: 32838>  # Array: [614, 1854, 1815, 2461, 1033, 2464, 2467, 1572, 2469, 53, 295, 1315, 1718, 2470, 2458, 2481, 615, 2459, 1563, 1717, 1882, 1853, 2403, 2482, 1814, 2442, 2441, 1969, 1319, 1809, 230]
==> 00012b63: <CreateClosure>: <Reg8: 3, Reg8: 2, function_id: 2467>  # Function: [#2467  of 1730 bytes]: 8 params @ offset 0x004cc296
~~~

### Creators of function #28269

References: 1

#### Raw line 719123 — parent #18362

Parent header: => [Async function #18362 "prepareExport" of 32 bytes]: 7 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063cfea


~~~text

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28269>  # Function: [#28269 ?anon_2_prepareExport of 62 bytes]: 7 params @ offset 0x0079b929
~~~

### Creators of function #34916

References: 1

#### Raw line 1162361 — parent #28269

Parent header: => [Generator function #28269 "?anon_2_prepareExport" of 62 bytes]: 7 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x0079b929


~~~text
==> 0000001f: <LoadParam>: <Reg8: 2, UInt8: 5>
==> 00000022: <StoreToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 2>
==> 00000026: <LoadParam>: <Reg8: 2, UInt8: 6>
==> 00000029: <StoreToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 2>
==> 0000002d: <LoadConstZero>: <Reg8: 0>
==> 0000002f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 0>
==> 00000033: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 0>
==> 00000037: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 34916>  # Function: [#34916 ?anon_2_prepareExport of 755 bytes]: 7 params @ offset 0x00876158
~~~

### Creators of function #35690

References: 1

#### Raw line 1241055 — parent #29891

Parent header: => [Generator function #29891 "?anon_2_uploadItem" of 73 bytes]: 8 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007de0f1


~~~text
==> 00000029: <StoreToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 2>
==> 0000002d: <LoadParam>: <Reg8: 2, UInt8: 7>
==> 00000030: <StoreToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 2>
==> 00000034: <LoadConstZero>: <Reg8: 0>
==> 00000036: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 11, Reg8: 0>
==> 0000003a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 0>
==> 0000003e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 0>
==> 00000042: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 35690>  # Function: [#35690 ?anon_2_uploadItem of 1109 bytes]: 8 params @ offset 0x008a488f
~~~

### Creators of function #37753

References: 1

#### Raw line 1444620 — parent #34916

Parent header: => [Function #34916 "?anon_2_prepareExport" of 755 bytes]: 7 params, frame size=31, strict=1, exc handler=1, debug info=0  @ offset 0x00876158


~~~text
==> 00000254: <StoreToEnvironment>: <Reg8: 7, UInt8: 9, Reg8: 8>
==> 00000258: <NewArray>: <Reg8: 8, UInt16: 0>
==> 0000025c: <StoreToEnvironment>: <Reg8: 7, UInt8: 10, Reg8: 8>
==> 00000260: <GetGlobalObject>: <Reg8: 8>
==> 00000262: <TryGetById>: <Reg8: 9, Reg8: 8, UInt8: 16, string_id: 44>  # String: 'Promise' (Identifier)
==> 00000268: <GetById>: <Reg8: 8, Reg8: 9, UInt8: 17, string_id: 41101>  # String: 'all' (Identifier)
==> 0000026e: <GetByIdShort>: <Reg8: 10, Reg8: 11, UInt8: 18, string_id: 187>  # String: 'map' (Identifier)
==> 00000273: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 37753>  # Function: [#37753  of 32 bytes]: 2 params @ offset 0x008f06c2
~~~

### Creators of function #39000

References: 1

#### Raw line 1593970 — parent #37753

Parent header: => [Async function #37753 "" of 32 bytes]: 2 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x008f06c2


~~~text

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 39000>  # Function: [#39000 ?anon_0_ of 31 bytes]: 2 params @ offset 0x0091953f
~~~

### Creators of function #39578

References: 1

#### Raw line 1647457 — parent #39000

Parent header: => [Generator function #39000 "?anon_0_" of 31 bytes]: 2 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x0091953f


~~~text
==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 7>
==> 00000003: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 2>
==> 0000000a: <LoadConstZero>: <Reg8: 0>
==> 0000000c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 00000010: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 0>
==> 00000014: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 0>
==> 00000018: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39578>  # Function: [#39578 ?anon_0_ of 926 bytes]: 2 params @ offset 0x00927f7b
~~~

### Creators of function #39611

References: 1

#### Raw line 1650068 — parent #39089

Parent header: => [Async function #39089 "prepareZip" of 32 bytes]: 2 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0091b14b


~~~text

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 39611>  # Function: [#39611 ?anon_0_prepareZip of 27 bytes]: 2 params @ offset 0x0092a278
~~~

### Creators of function #39830

References: 1

#### Raw line 1668088 — parent #39578

Parent header: => [Function #39578 "?anon_0_" of 926 bytes]: 2 params, frame size=43, strict=1, exc handler=1, debug info=0  @ offset 0x00927f7b


~~~text
==> 000001ce: <StoreToEnvironment>: <Reg8: 22, UInt8: 4, Reg8: 21>
==> 000001d2: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 000001d6: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 2>
==> 000001da: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 000001de: <GetEnvironment>: <Reg8: 22, Reg8: 22, UInt8: 1>
==> 000001e2: <LoadFromEnvironment>: <Reg8: 22, Reg8: 22, UInt8: 21>
==> 000001e6: <GetById>: <Reg8: 22, Reg8: 22, UInt8: 5, string_id: 63634>  # String: 'queueExportTask' (Identifier)
==> 000001ec: <CreateClosure>: <Reg8: 21, Reg8: 21, function_id: 39830>  # Function: [#39830  of 32 bytes]: 1 params @ offset 0x0093110b
~~~

### Creators of function #39851

References: 1

#### Raw line 1670513 — parent #39611

Parent header: => [Generator function #39611 "?anon_0_prepareZip" of 27 bytes]: 2 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x0092a278


~~~text

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 4>
==> 00000003: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 2>
==> 0000000a: <LoadConstZero>: <Reg8: 0>
==> 0000000c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 0>
==> 00000010: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 0>
==> 00000014: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39851>  # Function: [#39851 ?anon_0_prepareZip of 398 bytes]: 2 params @ offset 0x00932744
~~~

### Creators of function #39957

References: 1

#### Raw line 1679774 — parent #39830

Parent header: => [Async function #39830 "" of 32 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0093110b


~~~text

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 39957>  # Function: [#39957 ?anon_0_ of 24 bytes]: 1 params @ offset 0x009358b5
~~~

### Creators of function #39960

References: 1

#### Raw line 1681451 — parent #39851

Parent header: => [Function #39851 "?anon_0_prepareZip" of 398 bytes]: 2 params, frame size=28, strict=1, exc handler=1, debug info=0  @ offset 0x00932744


~~~text
==> 00000106: <Call2>: <Reg8: 17, Reg8: 9, Reg8: 13, Reg8: 8>
==> 0000010b: <LoadFromEnvironment>: <Reg8: 7, Reg8: 7, UInt8: 14>
==> 0000010f: <GetById>: <Reg8: 8, Reg8: 7, UInt8: 5, string_id: 63199>  # String: 'getAggregationFromState' (Identifier)
==> 00000115: <GetByIdShort>: <Reg8: 7, Reg8: 5, UInt8: 4, string_id: 131>  # String: 'current' (Identifier)
==> 0000011a: <Call2>: <Reg8: 16, Reg8: 8, Reg8: 13, Reg8: 7>
==> 0000011f: <GetByIdShort>: <Reg8: 14, Reg8: 5, UInt8: 4, string_id: 131>  # String: 'current' (Identifier)
==> 00000124: <LoadConstString>: <Reg8: 18, string_id: 44636>  # String: '.zip' (Identifier)
==> 00000128: <CreateClosure>: <Reg8: 15, Reg8: 13, function_id: 39960>  # Function: [#39960  of 4 bytes]: 1 params @ offset 0x003fff86
~~~

### Creators of function #39997

References: 1

#### Raw line 1685894 — parent #39957

Parent header: => [Generator function #39957 "?anon_0_" of 24 bytes]: 1 params, frame size=2, strict=1, exc handler=0, debug info=0  @ offset 0x009358b5


~~~text
Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 14>
==> 00000003: <LoadConstZero>: <Reg8: 0>
==> 00000005: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 0>
==> 00000009: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 0>
==> 0000000d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 0>
==> 00000011: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39997>  # Function: [#39997 ?anon_0_ of 3211 bytes]: 1 params @ offset 0x00936a8b
~~~


## Global HBC prepareExport property-reference census

Found 3 raw references to prepareExport string ID 49793 (the property key exported by module factory #2467) across the full disassembly.
The factory's property export and any dynamic caller access are shown with the enclosing function identity.

### Raw line 213106 — parent #2467

Parent header: => [Function #2467 "" of 1730 bytes]: 8 params, frame size=27, strict=1, exc handler=0, debug info=0  @ offset 0x004cc296


~~~text
==> 0000011a: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 27, UInt16: 46561>  # Object: {'enumerable': true, 'get': null}
==> 00000120: <CreateClosure>: <Reg8: 12, Reg8: 2, function_id: 18380>  # Function: [#18380 get of 9 bytes]: 1 params @ offset 0x0050acc5
==> 00000125: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 12, UInt8: 1>
==> 00000129: <LoadConstString>: <Reg8: 12, string_id: 54576>  # String: 'namingOptions' (Identifier)
==> 0000012d: <Call4>: <Reg8: 12, Reg8: 14, Reg8: 15, Reg8: 5, Reg8: 12, Reg8: 13>
==> 00000134: <PutByIdStrict>: <Reg8: 5, Reg8: 11, UInt8: 0, string_id: 56394>  # String: 'TouchIcon' (Identifier)
==> 0000013a: <PutByIdStrict>: <Reg8: 5, Reg8: 10, UInt8: 1, string_id: 64649>  # String: 'sharePaths' (Identifier)
==> 00000140: <PutByIdStrict>: <Reg8: 5, Reg8: 9, UInt8: 2, string_id: 49793>  # String: 'prepareExport' (Identifier)
~~~

### Raw line 1497455 — parent #35690

Parent header: => [Function #35690 "?anon_2_uploadItem" of 1109 bytes]: 8 params, frame size=45, strict=1, exc handler=1, debug info=0  @ offset 0x008a488f


~~~text
==> 000002f9: <LoadFromEnvironment>: <Reg8: 26, Reg8: 13, UInt8: 21>
==> 000002fd: <JGreaterEqual>: <Addr8: 87, Reg8: 26, Reg8: 7>  # Address: 00000354
==> 00000301: <Call2>: <Reg8: 25, Reg8: 25, Reg8: 16, Reg8: 17>
==> 00000306: <LoadFromEnvironment>: <Reg8: 25, Reg8: 13, UInt8: 21>
==> 0000030a: <Add>: <Reg8: 25, Reg8: 25, Reg8: 5>
==> 0000030e: <StoreNPToEnvironment>: <Reg8: 13, UInt8: 21, Reg8: 25>
==> 00000312: <LoadFromEnvironment>: <Reg8: 25, Reg8: 13, UInt8: 11>
==> 00000316: <GetById>: <Reg8: 26, Reg8: 25, UInt8: 12, string_id: 49793>  # String: 'prepareExport' (Identifier)
~~~

### Raw line 1681436 — parent #39851

Parent header: => [Function #39851 "?anon_0_prepareZip" of 398 bytes]: 2 params, frame size=28, strict=1, exc handler=1, debug info=0  @ offset 0x00932744


~~~text
==> 000000c5: <CreateTopLevelEnvironment>: <Reg8: 7, UInt32: 1>
==> 000000cb: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 7>
==> 000000cf: <LoadFromEnvironment>: <Reg8: 8, Reg8: 1, UInt8: 0>
==> 000000d3: <LoadConstUndefined>: <Reg8: 13>
==> 000000d5: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 0, Reg8: 13>
==> 000000d9: <GetEnvironment>: <Reg8: 7, Reg8: 5, UInt8: 2>
==> 000000dd: <LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 13>
==> 000000e1: <GetById>: <Reg8: 12, Reg8: 9, UInt8: 2, string_id: 49793>  # String: 'prepareExport' (Identifier)
~~~


## Nested function graph

Extracted 36 functions total (seed count 18; bounded descendants up to 36).
Each CreateClosure operand in a selected body is listed under its parent. Descendant functions are included so the per-record worker and queued ZIP task are not guessed from decompiler labels.

### Function #2467

Parser record: => [Function #2467  of 1730 bytes]: 8 params @ offset 0x004cc296

CreateClosure/CreateGenerator function references:
- line 213042: function #18359 — ==> 0000000c: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 18359>  # Function: [#18359 TouchIcon of 402 bytes]: 2 params @ offset 0x0063cd93
- line 213044: function #18360 — ==> 00000015: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18360>  # Function: [#18360 makePath of 165 bytes]: 7 params @ offset 0x0063cf25
- line 213046: function #18361 — ==> 0000001e: <CreateClosure>: <Reg8: 10, Reg8: 2, function_id: 18361>  # Function: [#18361 sharePaths of 32 bytes]: 8 params @ offset 0x0063cfca
- line 213048: function #18362 — ==> 00000027: <CreateClosure>: <Reg8: 9, Reg8: 2, function_id: 18362>  # Function: [#18362 prepareExport of 32 bytes]: 7 params @ offset 0x0063cfea
- line 213050: function #18363 — ==> 00000030: <CreateClosure>: <Reg8: 7, Reg8: 2, function_id: 18363>  # Function: [#18363 exportRecordingToServer of 32 bytes]: 8 params @ offset 0x0063d00a
- line 213052: function #18364 — ==> 00000039: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18364>  # Function: [#18364 doShare of 32 bytes]: 4 params @ offset 0x0063d02a
- line 213054: function #18365 — ==> 00000042: <CreateClosure>: <Reg8: 6, Reg8: 2, function_id: 18365>  # Function: [#18365 readLines2 of 32 bytes]: 4 params @ offset 0x0063d04a
- line 213056: function #18366 — ==> 0000004b: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18366>  # Function: [#18366 sqlite of 32 bytes]: 5 params @ offset 0x0063d06a
- line 213059: function #18367 — ==> 00000056: <CreateClosure>: <Reg8: 1, Reg8: 0, function_id: 18367>  # Function: [#18367 runSqlSync of 19 bytes]: 3 params @ offset 0x0063d08a
- line 213061: function #18368 — ==> 0000005f: <CreateClosure>: <Reg8: 1, Reg8: 0, function_id: 18368>  # Function: [#18368 runSql of 23 bytes]: 4 params @ offset 0x0063d09d
- line 213063: function #18369 — ==> 00000068: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18369>  # Function: [#18369 xlsx of 32 bytes]: 3 params @ offset 0x0063d0b4
- line 213065: function #18371 — ==> 00000071: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18371>  # Function: [#18371 DetailsScreen of 2997 bytes]: 2 params @ offset 0x0063d100
- line 213067: function #18372 — ==> 0000007a: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18372>  # Function: [#18372 RawDataView of 420 bytes]: 2 params @ offset 0x0063dcb5
- line 213069: function #18373 — ==> 00000083: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18373>  # Function: [#18373 AnalysisResources of 198 bytes]: 2 params @ offset 0x0063de59
- line 213071: function #18374 — ==> 0000008c: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18374>  # Function: [#18374 TagView of 102 bytes]: 2 params @ offset 0x0063df1f
- line 213073: function #18375 — ==> 00000095: <CreateClosure>: <Reg8: 8, Reg8: 2, function_id: 18375>  # Function: [#18375 Tag of 186 bytes]: 2 params @ offset 0x0063df85
- line 213075: function #18377 — ==> 0000009e: <CreateClosure>: <Reg8: 8, Reg8: 2, function_id: 18377>  # Function: [#18377 SensorItem of 768 bytes]: 2 params @ offset 0x0063e0f1
- line 213086: function #18378 — ==> 000000d6: <CreateClosure>: <Reg8: 12, Reg8: 2, function_id: 18378>  # Function: [#18378 get of 9 bytes]: 1 params @ offset 0x0050ad43
- line 213093: function #18379 — ==> 000000fb: <CreateClosure>: <Reg8: 12, Reg8: 2, function_id: 18379>  # Function: [#18379 get of 9 bytes]: 1 params @ offset 0x0050acbc
- line 213100: function #18380 — ==> 00000120: <CreateClosure>: <Reg8: 12, Reg8: 2, function_id: 18380>  # Function: [#18380 get of 9 bytes]: 1 params @ offset 0x0050acc5
- line 213109: function #18370 — ==> 00000152: <CreateClosure>: <Reg8: 6, Reg8: 2, function_id: 18370>  # Function: [#18370 deletePaths of 44 bytes]: 3 params @ offset 0x0063d0d4
- line 213112: function #18376 — ==> 00000163: <CreateClosure>: <Reg8: 1, Reg8: 0, function_id: 18376>  # Function: [#18376 fixName of 178 bytes]: 2 params @ offset 0x0063e03f
- line 213156: function #28265 — ==> 00000218: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28265>  # Function: [#28265  of 100 bytes]: 2 params @ offset 0x0079b6cc
- line 213180: function #28265 — ==> 0000027c: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28265>  # Function: [#28265  of 100 bytes]: 2 params @ offset 0x0079b6cc
- line 213201: function #28265 — ==> 000002d3: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28265>  # Function: [#28265  of 100 bytes]: 2 params @ offset 0x0079b6cc
- line 213225: function #28265 — ==> 00000337: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28265>  # Function: [#28265  of 100 bytes]: 2 params @ offset 0x0079b6cc
- line 213328: function #18381 — ==> 000004e6: <CreateClosure>: <Reg8: 3, Reg8: 2, function_id: 18381>  # Function: [#18381 getFormatOptions of 286 bytes]: 1 params @ offset 0x0063e3f1

~~~text
=> [Function #2467 "" of 1730 bytes]: 8 params, frame size=27, strict=1, exc handler=0, debug info=0  @ offset 0x004cc296

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 2, UInt8: 52>
==> 00000003: <LoadParam>: <Reg8: 4, UInt8: 2>
==> 00000006: <LoadParam>: <Reg8: 5, UInt8: 6>
==> 00000009: <LoadParam>: <Reg8: 3, UInt8: 7>
==> 0000000c: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 18359>  # Function: [#18359 TouchIcon of 402 bytes]: 2 params @ offset 0x0063cd93
==> 00000011: <StoreToEnvironment>: <Reg8: 2, UInt8: 34, Reg8: 11>
==> 00000015: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18360>  # Function: [#18360 makePath of 165 bytes]: 7 params @ offset 0x0063cf25
==> 0000001a: <StoreToEnvironment>: <Reg8: 2, UInt8: 35, Reg8: 1>
==> 0000001e: <CreateClosure>: <Reg8: 10, Reg8: 2, function_id: 18361>  # Function: [#18361 sharePaths of 32 bytes]: 8 params @ offset 0x0063cfca
==> 00000023: <StoreToEnvironment>: <Reg8: 2, UInt8: 36, Reg8: 10>
==> 00000027: <CreateClosure>: <Reg8: 9, Reg8: 2, function_id: 18362>  # Function: [#18362 prepareExport of 32 bytes]: 7 params @ offset 0x0063cfea
==> 0000002c: <StoreToEnvironment>: <Reg8: 2, UInt8: 37, Reg8: 9>
==> 00000030: <CreateClosure>: <Reg8: 7, Reg8: 2, function_id: 18363>  # Function: [#18363 exportRecordingToServer of 32 bytes]: 8 params @ offset 0x0063d00a
==> 00000035: <StoreToEnvironment>: <Reg8: 2, UInt8: 38, Reg8: 7>
==> 00000039: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18364>  # Function: [#18364 doShare of 32 bytes]: 4 params @ offset 0x0063d02a
==> 0000003e: <StoreToEnvironment>: <Reg8: 2, UInt8: 39, Reg8: 1>
==> 00000042: <CreateClosure>: <Reg8: 6, Reg8: 2, function_id: 18365>  # Function: [#18365 readLines2 of 32 bytes]: 4 params @ offset 0x0063d04a
==> 00000047: <StoreToEnvironment>: <Reg8: 2, UInt8: 40, Reg8: 6>
==> 0000004b: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18366>  # Function: [#18366 sqlite of 32 bytes]: 5 params @ offset 0x0063d06a
==> 00000050: <StoreToEnvironment>: <Reg8: 2, UInt8: 41, Reg8: 1>
==> 00000054: <LoadConstUndefined>: <Reg8: 0>
==> 00000056: <CreateClosure>: <Reg8: 1, Reg8: 0, function_id: 18367>  # Function: [#18367 runSqlSync of 19 bytes]: 3 params @ offset 0x0063d08a
==> 0000005b: <StoreToEnvironment>: <Reg8: 2, UInt8: 42, Reg8: 1>
==> 0000005f: <CreateClosure>: <Reg8: 1, Reg8: 0, function_id: 18368>  # Function: [#18368 runSql of 23 bytes]: 4 params @ offset 0x0063d09d
==> 00000064: <StoreToEnvironment>: <Reg8: 2, UInt8: 43, Reg8: 1>
==> 00000068: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18369>  # Function: [#18369 xlsx of 32 bytes]: 3 params @ offset 0x0063d0b4
==> 0000006d: <StoreToEnvironment>: <Reg8: 2, UInt8: 44, Reg8: 1>
==> 00000071: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18371>  # Function: [#18371 DetailsScreen of 2997 bytes]: 2 params @ offset 0x0063d100
==> 00000076: <StoreToEnvironment>: <Reg8: 2, UInt8: 46, Reg8: 1>
==> 0000007a: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18372>  # Function: [#18372 RawDataView of 420 bytes]: 2 params @ offset 0x0063dcb5
==> 0000007f: <StoreToEnvironment>: <Reg8: 2, UInt8: 47, Reg8: 1>
==> 00000083: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18373>  # Function: [#18373 AnalysisResources of 198 bytes]: 2 params @ offset 0x0063de59
==> 00000088: <StoreToEnvironment>: <Reg8: 2, UInt8: 48, Reg8: 1>
==> 0000008c: <CreateClosure>: <Reg8: 1, Reg8: 2, function_id: 18374>  # Function: [#18374 TagView of 102 bytes]: 2 params @ offset 0x0063df1f
==> 00000091: <StoreToEnvironment>: <Reg8: 2, UInt8: 49, Reg8: 1>
==> 00000095: <CreateClosure>: <Reg8: 8, Reg8: 2, function_id: 18375>  # Function: [#18375 Tag of 186 bytes]: 2 params @ offset 0x0063df85
==> 0000009a: <StoreToEnvironment>: <Reg8: 2, UInt8: 50, Reg8: 8>
==> 0000009e: <CreateClosure>: <Reg8: 8, Reg8: 2, function_id: 18377>  # Function: [#18377 SensorItem of 768 bytes]: 2 params @ offset 0x0063e0f1
==> 000000a3: <StoreToEnvironment>: <Reg8: 2, UInt8: 51, Reg8: 8>
==> 000000a7: <GetGlobalObject>: <Reg8: 8>
==> 000000a9: <TryGetById>: <Reg8: 15, Reg8: 8, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 000000af: <GetByIdShort>: <Reg8: 14, Reg8: 15, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 000000b4: <LoadConstString>: <Reg8: 13, string_id: 33>  # String: '__esModule' (Identifier)
==> 000000b8: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 26, UInt16: 5021>  # Object: {'value': true}
==> 000000be: <Call4>: <Reg8: 12, Reg8: 14, Reg8: 15, Reg8: 5, Reg8: 13, Reg8: 12>
==> 000000c5: <TryGetById>: <Reg8: 15, Reg8: 8, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 000000cb: <GetByIdShort>: <Reg8: 14, Reg8: 15, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 000000d0: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 27, UInt16: 46561>  # Object: {'enumerable': true, 'get': null}
==> 000000d6: <CreateClosure>: <Reg8: 12, Reg8: 2, function_id: 18378>  # Function: [#18378 get of 9 bytes]: 1 params @ offset 0x0050ad43
==> 000000db: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 12, UInt8: 1>
==> 000000df: <LoadConstString>: <Reg8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 000000e3: <Call4>: <Reg8: 12, Reg8: 14, Reg8: 15, Reg8: 5, Reg8: 12, Reg8: 13>
==> 000000ea: <TryGetById>: <Reg8: 15, Reg8: 8, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 000000f0: <GetByIdShort>: <Reg8: 14, Reg8: 15, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 000000f5: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 27, UInt16: 46561>  # Object: {'enumerable': true, 'get': null}
==> 000000fb: <CreateClosure>: <Reg8: 12, Reg8: 2, function_id: 18379>  # Function: [#18379 get of 9 bytes]: 1 params @ offset 0x0050acbc
==> 00000100: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 12, UInt8: 1>
==> 00000104: <LoadConstString>: <Reg8: 12, string_id: 46475>  # String: 'getFormatOptions' (Identifier)
==> 00000108: <Call4>: <Reg8: 12, Reg8: 14, Reg8: 15, Reg8: 5, Reg8: 12, Reg8: 13>
==> 0000010f: <TryGetById>: <Reg8: 15, Reg8: 8, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 00000115: <GetByIdShort>: <Reg8: 14, Reg8: 15, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 0000011a: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 27, UInt16: 46561>  # Object: {'enumerable': true, 'get': null}
==> 00000120: <CreateClosure>: <Reg8: 12, Reg8: 2, function_id: 18380>  # Function: [#18380 get of 9 bytes]: 1 params @ offset 0x0050acc5
==> 00000125: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 12, UInt8: 1>
==> 00000129: <LoadConstString>: <Reg8: 12, string_id: 54576>  # String: 'namingOptions' (Identifier)
==> 0000012d: <Call4>: <Reg8: 12, Reg8: 14, Reg8: 15, Reg8: 5, Reg8: 12, Reg8: 13>
==> 00000134: <PutByIdStrict>: <Reg8: 5, Reg8: 11, UInt8: 0, string_id: 56394>  # String: 'TouchIcon' (Identifier)
==> 0000013a: <PutByIdStrict>: <Reg8: 5, Reg8: 10, UInt8: 1, string_id: 64649>  # String: 'sharePaths' (Identifier)
==> 00000140: <PutByIdStrict>: <Reg8: 5, Reg8: 9, UInt8: 2, string_id: 49793>  # String: 'prepareExport' (Identifier)
==> 00000146: <PutByIdStrict>: <Reg8: 5, Reg8: 7, UInt8: 3, string_id: 53816>  # String: 'exportRecordingToServer' (Identifier)
==> 0000014c: <PutByIdStrict>: <Reg8: 5, Reg8: 6, UInt8: 4, string_id: 64577>  # String: 'readLines2' (Identifier)
==> 00000152: <CreateClosure>: <Reg8: 6, Reg8: 2, function_id: 18370>  # Function: [#18370 deletePaths of 44 bytes]: 3 params @ offset 0x0063d0d4
==> 00000157: <PutByIdStrict>: <Reg8: 5, Reg8: 6, UInt8: 5, string_id: 52734>  # String: 'deletePaths' (Identifier)
==> 0000015d: <PutByIdStrict>: <Reg8: 5, Reg8: 1, UInt8: 6, string_id: 49765>  # String: 'TagView' (Identifier)
==> 00000163: <CreateClosure>: <Reg8: 1, Reg8: 0, function_id: 18376>  # Function: [#18376 fixName of 178 bytes]: 2 params @ offset 0x0063e03f
==> 00000168: <PutByIdStrict>: <Reg8: 5, Reg8: 1, UInt8: 7, string_id: 63077>  # String: 'fixName' (Identifier)
==> 0000016e: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 0>
==> 00000172: <Call2>: <Reg8: 1, Reg8: 4, Reg8: 0, Reg8: 1>
==> 00000177: <StoreToEnvironment>: <Reg8: 2, UInt8: 0, Reg8: 1>
==> 0000017b: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 1>
==> 0000017f: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 0, Reg8: 1>
==> 00000184: <JmpFalse>: <Addr8: 14, Reg8: 6>  # Address: 00000192
==> 00000187: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 0000018c: <Mov>: <Reg8: 1, Reg8: 6>
==> 0000018f: <JmpTrue>: <Addr8: 16, Reg8: 5>  # Address: 0000019f
==> 00000192: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 00000198: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 6, UInt8: 0>
==> 0000019c: <Mov>: <Reg8: 1, Reg8: 5>
==> 0000019f: <StoreToEnvironment>: <Reg8: 2, UInt8: 1, Reg8: 1>
==> 000001a3: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 2>
==> 000001a7: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 0, Reg8: 1>
==> 000001ac: <JmpFalse>: <Addr8: 14, Reg8: 6>  # Address: 000001ba
==> 000001af: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000001b4: <Mov>: <Reg8: 1, Reg8: 6>
==> 000001b7: <JmpTrue>: <Addr8: 16, Reg8: 5>  # Address: 000001c7
==> 000001ba: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 000001c0: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 6, UInt8: 0>
==> 000001c4: <Mov>: <Reg8: 1, Reg8: 5>
==> 000001c7: <StoreToEnvironment>: <Reg8: 2, UInt8: 2, Reg8: 1>
==> 000001cb: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 3>
==> 000001cf: <Call2>: <Reg8: 1, Reg8: 4, Reg8: 0, Reg8: 1>
==> 000001d4: <StoreToEnvironment>: <Reg8: 2, UInt8: 3, Reg8: 1>
==> 000001d8: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 4>
==> 000001dc: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 0, Reg8: 1>
==> 000001e1: <CreateFunctionEnvironment>: <Reg8: 7, UInt8: 2>
==> 000001e4: <StoreToEnvironment>: <Reg8: 7, UInt8: 0, Reg8: 6>
==> 000001e8: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 0>
==> 000001ec: <JmpFalse>: <Addr8: 14, Reg8: 6>  # Address: 000001fa
==> 000001ef: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000001f4: <Mov>: <Reg8: 1, Reg8: 6>
==> 000001f7: <JmpTrue>: <Addr8: 52, Reg8: 5>  # Address: 0000022b
==> 000001fa: <NewObject>: <Reg8: 5>
==> 000001fc: <StoreToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 5>
==> 00000200: <JmpFalse>: <Addr8: 34, Reg8: 6>  # Address: 00000222
==> 00000203: <TryGetById>: <Reg8: 10, Reg8: 8, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 00000209: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 0000020e: <Call2>: <Reg8: 10, Reg8: 9, Reg8: 10, Reg8: 6>
==> 00000213: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 00000218: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28265>  # Function: [#28265  of 100 bytes]: 2 params @ offset 0x0079b6cc
==> 0000021d: <Call2>: <Reg8: 7, Reg8: 9, Reg8: 10, Reg8: 7>
==> 00000222: <PutByIdStrict>: <Reg8: 5, Reg8: 6, UInt8: 8, string_id: 88>  # String: 'default' (Identifier)
==> 00000228: <Mov>: <Reg8: 1, Reg8: 5>
==> 0000022b: <StoreToEnvironment>: <Reg8: 2, UInt8: 4, Reg8: 1>
==> 0000022f: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 5>
==> 00000233: <Call2>: <Reg8: 1, Reg8: 4, Reg8: 0, Reg8: 1>
==> 00000238: <StoreToEnvironment>: <Reg8: 2, UInt8: 5, Reg8: 1>
==> 0000023c: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 6>
==> 00000240: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 0, Reg8: 1>
==> 00000245: <CreateFunctionEnvironment>: <Reg8: 7, UInt8: 2>
==> 00000248: <StoreToEnvironment>: <Reg8: 7, UInt8: 0, Reg8: 6>
==> 0000024c: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 0>
==> 00000250: <JmpFalse>: <Addr8: 14, Reg8: 6>  # Address: 0000025e
==> 00000253: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 00000258: <Mov>: <Reg8: 1, Reg8: 6>
==> 0000025b: <JmpTrue>: <Addr8: 52, Reg8: 5>  # Address: 0000028f
==> 0000025e: <NewObject>: <Reg8: 5>
==> 00000260: <StoreToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 5>
==> 00000264: <JmpFalse>: <Addr8: 34, Reg8: 6>  # Address: 00000286
==> 00000267: <TryGetById>: <Reg8: 10, Reg8: 8, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 0000026d: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 00000272: <Call2>: <Reg8: 10, Reg8: 9, Reg8: 10, Reg8: 6>
==> 00000277: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 0000027c: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28265>  # Function: [#28265  of 100 bytes]: 2 params @ offset 0x0079b6cc
==> 00000281: <Call2>: <Reg8: 7, Reg8: 9, Reg8: 10, Reg8: 7>
==> 00000286: <PutByIdStrict>: <Reg8: 5, Reg8: 6, UInt8: 8, string_id: 88>  # String: 'default' (Identifier)
==> 0000028c: <Mov>: <Reg8: 1, Reg8: 5>
==> 0000028f: <StoreToEnvironment>: <Reg8: 2, UInt8: 6, Reg8: 1>
==> 00000293: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 7>
==> 00000297: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 0, Reg8: 1>
==> 0000029c: <CreateFunctionEnvironment>: <Reg8: 7, UInt8: 2>
==> 0000029f: <StoreToEnvironment>: <Reg8: 7, UInt8: 0, Reg8: 6>
==> 000002a3: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 0>
==> 000002a7: <JmpFalse>: <Addr8: 14, Reg8: 6>  # Address: 000002b5
==> 000002aa: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000002af: <Mov>: <Reg8: 1, Reg8: 6>
==> 000002b2: <JmpTrue>: <Addr8: 52, Reg8: 5>  # Address: 000002e6
==> 000002b5: <NewObject>: <Reg8: 5>
==> 000002b7: <StoreToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 5>
==> 000002bb: <JmpFalse>: <Addr8: 34, Reg8: 6>  # Address: 000002dd
==> 000002be: <TryGetById>: <Reg8: 10, Reg8: 8, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 000002c4: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 000002c9: <Call2>: <Reg8: 10, Reg8: 9, Reg8: 10, Reg8: 6>
==> 000002ce: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 000002d3: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28265>  # Function: [#28265  of 100 bytes]: 2 params @ offset 0x0079b6cc
==> 000002d8: <Call2>: <Reg8: 7, Reg8: 9, Reg8: 10, Reg8: 7>
==> 000002dd: <PutByIdStrict>: <Reg8: 5, Reg8: 6, UInt8: 8, string_id: 88>  # String: 'default' (Identifier)
==> 000002e3: <Mov>: <Reg8: 1, Reg8: 5>
==> 000002e6: <StoreToEnvironment>: <Reg8: 2, UInt8: 7, Reg8: 1>
==> 000002ea: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 8>
==> 000002ee: <Call2>: <Reg8: 1, Reg8: 4, Reg8: 0, Reg8: 1>
==> 000002f3: <StoreToEnvironment>: <Reg8: 2, UInt8: 8, Reg8: 1>
==> 000002f7: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 9>
==> 000002fb: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 0, Reg8: 1>
==> 00000300: <CreateFunctionEnvironment>: <Reg8: 7, UInt8: 2>
==> 00000303: <StoreToEnvironment>: <Reg8: 7, UInt8: 0, Reg8: 6>
==> 00000307: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 0>
==> 0000030b: <JmpFalse>: <Addr8: 14, Reg8: 6>  # Address: 00000319
==> 0000030e: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 00000313: <Mov>: <Reg8: 1, Reg8: 6>
==> 00000316: <JmpTrue>: <Addr8: 52, Reg8: 5>  # Address: 0000034a
==> 00000319: <NewObject>: <Reg8: 5>
==> 0000031b: <StoreToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 5>
==> 0000031f: <JmpFalse>: <Addr8: 34, Reg8: 6>  # Address: 00000341
==> 00000322: <TryGetById>: <Reg8: 9, Reg8: 8, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 00000328: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 0000032d: <Call2>: <Reg8: 9, Reg8: 8, Reg8: 9, Reg8: 6>
==> 00000332: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 00000337: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28265>  # Function: [#28265  of 100 bytes]: 2 params @ offset 0x0079b6cc
==> 0000033c: <Call2>: <Reg8: 7, Reg8: 8, Reg8: 9, Reg8: 7>
==> 00000341: <PutByIdStrict>: <Reg8: 5, Reg8: 6, UInt8: 8, string_id: 88>  # String: 'default' (Identifier)
==> 00000347: <Mov>: <Reg8: 1, Reg8: 5>
==> 0000034a: <StoreToEnvironment>: <Reg8: 2, UInt8: 9, Reg8: 1>
==> 0000034e: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 10>
==> 00000352: <Call2>: <Reg8: 1, Reg8: 4, Reg8: 0, Reg8: 1>
==> 00000357: <StoreToEnvironment>: <Reg8: 2, UInt8: 10, Reg8: 1>
==> 0000035b: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 11>
==> 0000035f: <Call2>: <Reg8: 1, Reg8: 4, Reg8: 0, Reg8: 1>
==> 00000364: <StoreToEnvironment>: <Reg8: 2, UInt8: 11, Reg8: 1>
==> 00000368: <GetByIndex>: <Reg8: 1, Reg8: 3, UInt8: 12>
==> 0000036c: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 0, Reg8: 1>
==> 00000371: <JmpFalse>: <Addr8: 14, Reg8: 6>  # Address: 0000037f
==> 00000374: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 00000379: <Mov>: <Reg8: 1, Reg8: 6>
==> 0000037c: <JmpTrue>: <Addr8: 16, Reg8: 5>  # Address: 0000038c
==> 0000037f: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 00000385: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 6, UInt8: 0>
==> 00000389: <Mov>: <Reg8: 1, Reg8: 5>
==> 0000038c: <StoreToEnvironment>: <Reg8: 2, UInt8: 12, Reg8: 1>
==> 00000390: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 13>
==> 00000394: <Call2>: <Reg8: 7, Reg8: 4, Reg8: 0, Reg8: 5>
==> 00000399: <JmpFalse>: <Addr8: 14, Reg8: 7>  # Address: 000003a7
==> 0000039c: <GetByIdShort>: <Reg8: 6, Reg8: 7, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000003a1: <Mov>: <Reg8: 5, Reg8: 7>
==> 000003a4: <JmpTrue>: <Addr8: 16, Reg8: 6>  # Address: 000003b4
==> 000003a7: <NewObjectWithBuffer>: <Reg8: 6, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 000003ad: <PutOwnBySlotIdx>: <Reg8: 6, Reg8: 7, UInt8: 0>
==> 000003b1: <Mov>: <Reg8: 5, Reg8: 6>
==> 000003b4: <StoreToEnvironment>: <Reg8: 2, UInt8: 13, Reg8: 5>
==> 000003b8: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 14>
==> 000003bc: <Call2>: <Reg8: 7, Reg8: 4, Reg8: 0, Reg8: 5>
==> 000003c1: <JmpFalse>: <Addr8: 14, Reg8: 7>  # Address: 000003cf
==> 000003c4: <GetByIdShort>: <Reg8: 6, Reg8: 7, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000003c9: <Mov>: <Reg8: 5, Reg8: 7>
==> 000003cc: <JmpTrue>: <Addr8: 16, Reg8: 6>  # Address: 000003dc
==> 000003cf: <NewObjectWithBuffer>: <Reg8: 6, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 000003d5: <PutOwnBySlotIdx>: <Reg8: 6, Reg8: 7, UInt8: 0>
==> 000003d9: <Mov>: <Reg8: 5, Reg8: 6>
==> 000003dc: <StoreToEnvironment>: <Reg8: 2, UInt8: 14, Reg8: 5>
==> 000003e0: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 15>
==> 000003e4: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 000003e9: <StoreToEnvironment>: <Reg8: 2, UInt8: 15, Reg8: 5>
==> 000003ed: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 16>
==> 000003f1: <Call2>: <Reg8: 7, Reg8: 4, Reg8: 0, Reg8: 5>
==> 000003f6: <JmpFalse>: <Addr8: 14, Reg8: 7>  # Address: 00000404
==> 000003f9: <GetByIdShort>: <Reg8: 6, Reg8: 7, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000003fe: <Mov>: <Reg8: 5, Reg8: 7>
==> 00000401: <JmpTrue>: <Addr8: 16, Reg8: 6>  # Address: 00000411
==> 00000404: <NewObjectWithBuffer>: <Reg8: 6, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 0000040a: <PutOwnBySlotIdx>: <Reg8: 6, Reg8: 7, UInt8: 0>
==> 0000040e: <Mov>: <Reg8: 5, Reg8: 6>
==> 00000411: <StoreToEnvironment>: <Reg8: 2, UInt8: 16, Reg8: 5>
==> 00000415: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 17>
==> 00000419: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 0000041e: <StoreToEnvironment>: <Reg8: 2, UInt8: 17, Reg8: 5>
==> 00000422: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 18>
==> 00000426: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 0000042b: <StoreToEnvironment>: <Reg8: 2, UInt8: 18, Reg8: 5>
==> 0000042f: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 19>
==> 00000433: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 00000438: <StoreToEnvironment>: <Reg8: 2, UInt8: 19, Reg8: 5>
==> 0000043c: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 20>
==> 00000440: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 00000445: <StoreToEnvironment>: <Reg8: 2, UInt8: 20, Reg8: 5>
==> 00000449: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 21>
==> 0000044d: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 00000452: <StoreToEnvironment>: <Reg8: 2, UInt8: 21, Reg8: 5>
==> 00000456: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 22>
==> 0000045a: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 0000045f: <StoreToEnvironment>: <Reg8: 2, UInt8: 22, Reg8: 5>
==> 00000463: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 23>
==> 00000467: <Call2>: <Reg8: 7, Reg8: 4, Reg8: 0, Reg8: 5>
==> 0000046c: <JmpFalse>: <Addr8: 14, Reg8: 7>  # Address: 0000047a
==> 0000046f: <GetByIdShort>: <Reg8: 6, Reg8: 7, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 00000474: <Mov>: <Reg8: 5, Reg8: 7>
==> 00000477: <JmpTrue>: <Addr8: 16, Reg8: 6>  # Address: 00000487
==> 0000047a: <NewObjectWithBuffer>: <Reg8: 6, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 00000480: <PutOwnBySlotIdx>: <Reg8: 6, Reg8: 7, UInt8: 0>
==> 00000484: <Mov>: <Reg8: 5, Reg8: 6>
==> 00000487: <StoreToEnvironment>: <Reg8: 2, UInt8: 23, Reg8: 5>
==> 0000048b: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 24>
==> 0000048f: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 00000494: <StoreToEnvironment>: <Reg8: 2, UInt8: 24, Reg8: 5>
==> 00000498: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 25>
==> 0000049c: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 000004a1: <StoreToEnvironment>: <Reg8: 2, UInt8: 25, Reg8: 5>
==> 000004a5: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 26>
==> 000004a9: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 000004ae: <StoreToEnvironment>: <Reg8: 2, UInt8: 26, Reg8: 5>
==> 000004b2: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 27>
==> 000004b6: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 000004bb: <StoreToEnvironment>: <Reg8: 2, UInt8: 27, Reg8: 5>
==> 000004bf: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 28>
==> 000004c3: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 000004c8: <StoreToEnvironment>: <Reg8: 2, UInt8: 28, Reg8: 5>
==> 000004cc: <GetByIndex>: <Reg8: 5, Reg8: 3, UInt8: 29>
==> 000004d0: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 0, Reg8: 5>
==> 000004d5: <StoreToEnvironment>: <Reg8: 2, UInt8: 29, Reg8: 5>
==> 000004d9: <GetByIndex>: <Reg8: 3, Reg8: 3, UInt8: 30>
==> 000004dd: <Call2>: <Reg8: 3, Reg8: 4, Reg8: 0, Reg8: 3>
==> 000004e2: <StoreToEnvironment>: <Reg8: 2, UInt8: 30, Reg8: 3>
==> 000004e6: <CreateClosure>: <Reg8: 3, Reg8: 2, function_id: 18381>  # Function: [#18381 getFormatOptions of 286 bytes]: 1 params @ offset 0x0063e3f1
==> 000004eb: <StoreToEnvironment>: <Reg8: 2, UInt8: 31, Reg8: 3>
==> 000004ef: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44220>  # Object: {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_LOCAL_FORMATTED'}
==> 000004f5: <NewArrayWithBufferLong>: <Reg8: 3, UInt16: 2, UInt16: 2, UInt32: 137013>  # Array: ['RECORDING_NAME', 'DATETIME_LOCAL_FORMATTED']
==> 000004ff: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 3, UInt8: 0>
==> 00000503: <NewArray>: <Reg8: 3, UInt16: 18>
==> 00000507: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 0>
==> 0000050b: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44259>  # Object: {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED'}
==> 00000511: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137018>  # Array: ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED']
==> 0000051b: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 0000051f: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 1>
==> 00000523: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44273>  # Object: {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM'}
==> 00000529: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 3, UInt16: 3, UInt32: 137023>  # Array: ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'DEVICE_ID']
==> 00000533: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 00000537: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 2>
==> 0000053b: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44280>  # Object: {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM'}
==> 00000541: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 3, UInt16: 3, UInt32: 137030>  # Array: ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'PLATFORM']
==> 0000054b: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 0000054f: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 3>
==> 00000553: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44287>  # Object: {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'}
==> 00000559: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137037>  # Array: ['RECORDING_NAME', 'DATETIME_UTC_EPOCH']
==> 00000563: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 00000567: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 4>
==> 0000056b: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 6669>  # Object: {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'}
==> 00000571: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137042>  # Array: ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME']
==> 0000057b: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 0000057f: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 5>
==> 00000583: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44326>  # Object: {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'}
==> 00000589: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137047>  # Array: ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME']
==> 00000593: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 00000597: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 6>
==> 0000059b: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44383>  # Object: {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID'}
==> 000005a1: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 3, UInt16: 3, UInt32: 137052>  # Array: ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'DEVICE_ID']
==> 000005ab: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 000005af: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 7>
==> 000005b3: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44422>  # Object: {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-PLATFORM'}
==> 000005b9: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 3, UInt16: 3, UInt32: 137059>  # Array: ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'PLATFORM']
==> 000005c3: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 000005c7: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 8>
==> 000005cb: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44429>  # Object: {'sequence': null, 'id': 'DATETIME_UTC_EPOCH-RECORDING_NAME'}
==> 000005d1: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137066>  # Array: ['DATETIME_UTC_EPOCH', 'RECORDING_NAME']
==> 000005db: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 000005df: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 9>
==> 000005e3: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44468>  # Object: {'sequence': null, 'id': 'RECORDING_NAME'}
==> 000005e9: <NewArrayWithBuffer>: <Reg8: 5, UInt16: 1, UInt16: 1, UInt16: 44469>  # Array: ['RECORDING_NAME']
==> 000005f1: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 000005f5: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 10>
==> 000005f9: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44475>  # Object: {'sequence': null, 'id': 'RECORDING_NAME-DEVICE_ID'}
==> 000005ff: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137071>  # Array: ['RECORDING_NAME', 'DEVICE_ID']
==> 00000609: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 0000060d: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 11>
==> 00000611: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44527>  # Object: {'sequence': null, 'id': 'DEVICE_ID-RECORDING_NAME'}
==> 00000617: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137076>  # Array: ['DEVICE_ID', 'RECORDING_NAME']
==> 00000621: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 00000625: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 12>
==> 00000629: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44566>  # Object: {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED'}
==> 0000062f: <NewArrayWithBuffer>: <Reg8: 5, UInt16: 1, UInt16: 1, UInt16: 44567>  # Array: ['DATETIME_LOCAL_FORMATTED']
==> 00000637: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 0000063b: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 13>
==> 0000063f: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44612>  # Object: {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED'}
==> 00000645: <NewArrayWithBuffer>: <Reg8: 5, UInt16: 1, UInt16: 1, UInt16: 44613>  # Array: ['DATETIME_UTC_FORMATTED']
==> 0000064d: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 00000651: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 14>
==> 00000655: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44624>  # Object: {'sequence': null, 'id': 'DATETIME_UTC_EPOCH'}
==> 0000065b: <NewArrayWithBuffer>: <Reg8: 5, UInt16: 1, UInt16: 1, UInt16: 44625>  # Array: ['DATETIME_UTC_EPOCH']
==> 00000663: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 00000667: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 15>
==> 0000066b: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44631>  # Object: {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'}
==> 00000671: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137081>  # Array: ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION']
==> 0000067b: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 0000067f: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 16>
==> 00000683: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1024, UInt16: 44638>  # Object: {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'}
==> 00000689: <NewArrayWithBufferLong>: <Reg8: 5, UInt16: 2, UInt16: 2, UInt32: 137086>  # Array: ['RECORDING_NAME', 'AGGREGATION_OPTION']
==> 00000693: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 5, UInt8: 0>
==> 00000697: <DefineOwnInDenseArray>: <Reg8: 3, Reg8: 4, UInt8: 17>
==> 0000069b: <StoreToEnvironment>: <Reg8: 2, UInt8: 32, Reg8: 3>
==> 0000069f: <GetByIdShort>: <Reg8: 1, Reg8: 1, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 000006a4: <GetById>: <Reg8: 1, Reg8: 1, UInt8: 6, string_id: 42476>  # String: 'fs' (Identifier)
==> 000006aa: <GetById>: <Reg8: 1, Reg8: 1, UInt8: 7, string_id: 44903>  # String: 'dirs' (Identifier)
==> 000006b0: <GetById>: <Reg8: 1, Reg8: 1, UInt8: 8, string_id: 50462>  # String: 'DocumentDir' (Identifier)
==> 000006b6: <StoreToEnvironment>: <Reg8: 2, UInt8: 33, Reg8: 1>
==> 000006ba: <NewObject>: <Reg8: 1>
==> 000006bc: <StoreToEnvironment>: <Reg8: 2, UInt8: 45, Reg8: 1>
==> 000006c0: <Ret>: <Reg8: 0>


===============

~~~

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

### Function #18359

Parser record: => [Function #18359 TouchIcon of 402 bytes]: 2 params @ offset 0x0063cd93

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #18359 "TouchIcon" of 402 bytes]: 2 params, frame size=32, strict=1, exc handler=0, debug info=0  @ offset 0x0063cd93

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 18, UInt8: 0>
==> 00000003: <LoadParam>: <Reg8: 4, UInt8: 1>
==> 00000006: <GetById>: <Reg8: 20, Reg8: 4, UInt8: 0, string_id: 61161>  # String: 'iconName' (Identifier)
==> 0000000c: <GetByIdShort>: <Reg8: 8, Reg8: 4, UInt8: 1, string_id: 203>  # String: 'onPress' (Identifier)
==> 00000011: <GetByIdShort>: <Reg8: 16, Reg8: 4, UInt8: 2, string_id: 89>  # String: 'text' (Identifier)
==> 00000016: <GetById>: <Reg8: 10, Reg8: 4, UInt8: 3, string_id: 40950>  # String: 'small' (Identifier)
==> 0000001c: <GetByIdShort>: <Reg8: 11, Reg8: 4, UInt8: 4, string_id: 118>  # String: 'disabled' (Identifier)
==> 00000021: <GetById>: <Reg8: 7, Reg8: 4, UInt8: 5, string_id: 41594>  # String: 'right' (Identifier)
==> 00000027: <GetByIdShort>: <Reg8: 19, Reg8: 4, UInt8: 6, string_id: 70>  # String: 'accentColor' (Identifier)
==> 0000002c: <LoadFromEnvironment>: <Reg8: 15, Reg8: 18, UInt8: 30>
==> 00000030: <GetByIdShort>: <Reg8: 6, Reg8: 15, UInt8: 7, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000035: <LoadFromEnvironment>: <Reg8: 14, Reg8: 18, UInt8: 10>
==> 00000039: <GetByIdShort>: <Reg8: 5, Reg8: 14, UInt8: 8, string_id: 57>  # String: 'TouchableOpacity' (Identifier)
==> 0000003e: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 2908, UInt16: 44029>  # Object: {'onPress': null, 'disabled': null, 'style': null, 'children': null}
==> 00000044: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 8, UInt8: 0>
==> 00000048: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 11, UInt8: 1>
==> 0000004c: <LoadConstUndefined>: <Reg8: 2>
==> 0000004e: <LoadConstUndefined>: <Reg8: 8>
==> 00000050: <JmpFalse>: <Addr8: 7, Reg8: 7>  # Address: 00000057
==> 00000053: <LoadConstString>: <Reg8: 8, string_id: 41323>  # String: 'auto' (Identifier)
==> 00000057: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1039, UInt16: 12859>  # Object: {'marginLeft': null}
==> 0000005d: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 8, UInt8: 0>
==> 00000061: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 7, UInt8: 2>
==> 00000065: <GetByIdShort>: <Reg8: 9, Reg8: 15, UInt8: 9, string_id: 183>  # String: 'jsxs' (Identifier)
==> 0000006a: <GetByIdShort>: <Reg8: 8, Reg8: 14, UInt8: 10, string_id: 60>  # String: 'View' (Identifier)
==> 0000006f: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000075: <NewObjectWithBufferLong>: <Reg8: 12, UInt32: 3239, UInt32: 126692>  # Object: {'alignItems': 'center', 'marginHorizontal': 12}
==> 0000007f: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 12, UInt8: 0>
==> 00000083: <LoadConstString>: <Reg8: 12, string_id: 41346>  # String: 'loading' (Identifier)
==> 00000087: <JStrictEqual>: <Addr8: 84, Reg8: 20, Reg8: 12>  # Address: 000000db
==> 0000008b: <GetByIdShort>: <Reg8: 17, Reg8: 15, UInt8: 7, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000090: <LoadFromEnvironment>: <Reg8: 12, Reg8: 18, UInt8: 2>
==> 00000094: <GetByIdShort>: <Reg8: 13, Reg8: 12, UInt8: 11, string_id: 88>  # String: 'default' (Identifier)
==> 00000099: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 2883, UInt16: 44266>  # Object: {'name': null, 'size': null, 'style': null}
==> 0000009f: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 20, UInt8: 0>
==> 000000a3: <LoadConstUInt8>: <Reg8: 0, UInt8: 36>
==> 000000a6: <JmpFalse>: <Addr8: 6, Reg8: 10>  # Address: 000000ac
==> 000000a9: <LoadConstUInt8>: <Reg8: 0, UInt8: 24>
==> 000000ac: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 0, UInt8: 1>
==> 000000b0: <Mov>: <Reg8: 21, Reg8: 19>
==> 000000b3: <JmpFalse>: <Addr8: 18, Reg8: 11>  # Address: 000000c5
==> 000000b6: <LoadFromEnvironment>: <Reg8: 20, Reg8: 18, UInt8: 16>
==> 000000ba: <GetByIdShort>: <Reg8: 20, Reg8: 20, UInt8: 11, string_id: 88>  # String: 'default' (Identifier)
==> 000000bf: <GetById>: <Reg8: 21, Reg8: 20, UInt8: 12, string_id: 62583>  # String: 'grey5' (Identifier)
==> 000000c5: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 147, UInt16: 12859>  # Object: {'color': null}
==> 000000cb: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 21, UInt8: 0>
==> 000000cf: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 20, UInt8: 2>
==> 000000d3: <Call3>: <Reg8: 12, Reg8: 17, Reg8: 2, Reg8: 13, Reg8: 12>
==> 000000d9: <Jmp>: <Addr8: 42>  # Address: 00000103
==> 000000db: <GetByIdShort>: <Reg8: 17, Reg8: 15, UInt8: 7, string_id: 182>  # String: 'jsx' (Identifier)
==> 000000e0: <GetById>: <Reg8: 13, Reg8: 14, UInt8: 13, string_id: 55097>  # String: 'ActivityIndicator' (Identifier)
==> 000000e6: <LoadConstUInt8>: <Reg8: 0, UInt8: 38>
==> 000000e9: <JmpFalse>: <Addr8: 6, Reg8: 10>  # Address: 000000ef
==> 000000ec: <LoadConstUInt8>: <Reg8: 0, UInt8: 25>
==> 000000ef: <NewObjectWithBuffer>: <Reg8: 10, UInt16: 2938, UInt16: 44166>  # Object: {'size': null, 'color': null}
==> 000000f5: <PutOwnBySlotIdx>: <Reg8: 10, Reg8: 0, UInt8: 0>
==> 000000f9: <PutOwnBySlotIdx>: <Reg8: 10, Reg8: 19, UInt8: 1>
==> 000000fd: <Call3>: <Reg8: 12, Reg8: 17, Reg8: 2, Reg8: 13, Reg8: 10>
==> 00000103: <NewArray>: <Reg8: 10, UInt16: 2>
==> 00000107: <DefineOwnInDenseArray>: <Reg8: 10, Reg8: 12, UInt8: 0>
==> 0000010b: <LoadFromEnvironment>: <Reg8: 12, Reg8: 18, UInt8: 21>
==> 0000010f: <GetById>: <Reg8: 13, Reg8: 12, UInt8: 14, string_id: 46416>  # String: 'renderIf' (Identifier)
==> 00000115: <Mov>: <Reg8: 12, Reg8: 16>
==> 00000118: <JmpFalse>: <Addr8: 14, Reg8: 12>  # Address: 00000126
==> 0000011b: <GetByIdShort>: <Reg8: 17, Reg8: 16, UInt8: 15, string_id: 51>  # String: 'length' (Identifier)
==> 00000120: <LoadConstZero>: <Reg8: 0>
==> 00000122: <Greater>: <Reg8: 12, Reg8: 17, Reg8: 0>
==> 00000126: <GetByIdShort>: <Reg8: 15, Reg8: 15, UInt8: 7, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000012b: <GetByIdShort>: <Reg8: 14, Reg8: 14, UInt8: 16, string_id: 56>  # String: 'Text' (Identifier)
==> 00000130: <JmpFalse>: <Addr8: 18, Reg8: 11>  # Address: 00000142
==> 00000133: <LoadFromEnvironment>: <Reg8: 11, Reg8: 18, UInt8: 16>
==> 00000137: <GetByIdShort>: <Reg8: 11, Reg8: 11, UInt8: 11, string_id: 88>  # String: 'default' (Identifier)
==> 0000013c: <GetById>: <Reg8: 19, Reg8: 11, UInt8: 12, string_id: 62583>  # String: 'grey5' (Identifier)
==> 00000142: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000148: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 3240, UInt16: 44166>  # Object: {'color': null, 'fontFamily': null}
==> 0000014e: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 19, UInt8: 0>
==> 00000152: <LoadFromEnvironment>: <Reg8: 18, Reg8: 18, UInt8: 16>
==> 00000156: <GetByIdShort>: <Reg8: 18, Reg8: 18, UInt8: 11, string_id: 88>  # String: 'default' (Identifier)
==> 0000015b: <GetByIdShort>: <Reg8: 18, Reg8: 18, UInt8: 17, string_id: 220>  # String: 'regularFont' (Identifier)
==> 00000160: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 18, UInt8: 1>
==> 00000164: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 17, UInt8: 0>
==> 00000168: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 16, UInt8: 1>
==> 0000016c: <Call3>: <Reg8: 11, Reg8: 15, Reg8: 2, Reg8: 14, Reg8: 11>
==> 00000172: <Call3>: <Reg8: 11, Reg8: 13, Reg8: 2, Reg8: 12, Reg8: 11>
==> 00000178: <DefineOwnInDenseArray>: <Reg8: 10, Reg8: 11, UInt8: 1>
==> 0000017c: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 10, UInt8: 1>
==> 00000180: <Call3>: <Reg8: 7, Reg8: 9, Reg8: 2, Reg8: 8, Reg8: 7>
==> 00000186: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 7, UInt8: 3>
==> 0000018a: <Call3>: <Reg8: 4, Reg8: 6, Reg8: 2, Reg8: 5, Reg8: 4>
==> 00000190: <Ret>: <Reg8: 4>


===============

~~~

### Function #18360

Parser record: => [Function #18360 makePath of 165 bytes]: 7 params @ offset 0x0063cf25

CreateClosure/CreateGenerator function references:
- line 719066: function #28266 — ==> 00000040: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 28266>  # Function: [#28266  of 425 bytes]: 2 params @ offset 0x0079b730
- line 719070: function #28267 — ==> 00000051: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28267>  # Function: [#28267  of 11 bytes]: 2 params @ offset 0x0079b8d9

~~~text
=> [Function #18360 "makePath" of 165 bytes]: 7 params, frame size=17, strict=1, exc handler=0, debug info=0  @ offset 0x0063cf25

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 5, UInt8: 0>
==> 00000003: <LoadParam>: <Reg8: 6, UInt8: 4>
==> 00000006: <LoadFromEnvironment>: <Reg8: 3, Reg8: 5, UInt8: 33>
==> 0000000a: <LoadConstString>: <Reg8: 2, string_id: 1146>  # String: '/' (String)
==> 0000000e: <Add>: <Reg8: 3, Reg8: 3, Reg8: 2>
==> 00000012: <CreateTopLevelEnvironment>: <Reg8: 2, UInt32: 5>
==> 00000018: <LoadParam>: <Reg8: 4, UInt8: 1>
==> 0000001b: <StoreToEnvironment>: <Reg8: 2, UInt8: 0, Reg8: 4>
==> 0000001f: <LoadParam>: <Reg8: 4, UInt8: 2>
==> 00000022: <StoreToEnvironment>: <Reg8: 2, UInt8: 1, Reg8: 4>
==> 00000026: <LoadParam>: <Reg8: 4, UInt8: 3>
==> 00000029: <StoreToEnvironment>: <Reg8: 2, UInt8: 2, Reg8: 4>
==> 0000002d: <LoadParam>: <Reg8: 4, UInt8: 5>
==> 00000030: <StoreToEnvironment>: <Reg8: 2, UInt8: 3, Reg8: 4>
==> 00000034: <LoadParam>: <Reg8: 4, UInt8: 6>
==> 00000037: <StoreToEnvironment>: <Reg8: 2, UInt8: 4, Reg8: 4>
==> 0000003b: <GetByIdShort>: <Reg8: 4, Reg8: 6, UInt8: 0, string_id: 187>  # String: 'map' (Identifier)
==> 00000040: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 28266>  # Function: [#28266  of 425 bytes]: 2 params @ offset 0x0079b730
==> 00000045: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 6, Reg8: 2>
==> 0000004a: <GetByIdShort>: <Reg8: 4, Reg8: 6, UInt8: 1, string_id: 122>  # String: 'filter' (Identifier)
==> 0000004f: <LoadConstUndefined>: <Reg8: 1>
==> 00000051: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28267>  # Function: [#28267  of 11 bytes]: 2 params @ offset 0x0079b8d9
==> 00000056: <Call2>: <Reg8: 4, Reg8: 4, Reg8: 6, Reg8: 2>
==> 0000005b: <GetByIdShort>: <Reg8: 2, Reg8: 4, UInt8: 2, string_id: 51>  # String: 'length' (Identifier)
==> 00000060: <LoadConstUInt8>: <Reg8: 0, UInt8: 1>
==> 00000063: <JStrictEqual>: <Addr8: 56, Reg8: 2, Reg8: 0>  # Address: 0000009b
==> 00000067: <GetByIdShort>: <Reg8: 2, Reg8: 4, UInt8: 2, string_id: 51>  # String: 'length' (Identifier)
==> 0000006c: <LoadConstZero>: <Reg8: 0>
==> 0000006e: <JStrictEqual>: <Addr8: 20, Reg8: 2, Reg8: 0>  # Address: 00000082
==> 00000072: <GetByIdShort>: <Reg8: 6, Reg8: 4, UInt8: 3, string_id: 181>  # String: 'join' (Identifier)
==> 00000077: <LoadConstString>: <Reg8: 2, string_id: 1565>  # String: '-' (String)
==> 0000007b: <Call2>: <Reg8: 2, Reg8: 6, Reg8: 4, Reg8: 2>
==> 00000080: <Jmp>: <Addr8: 31>  # Address: 0000009f
==> 00000082: <LoadFromEnvironment>: <Reg8: 5, Reg8: 5, UInt8: 28>
==> 00000086: <GetByIdShort>: <Reg8: 7, Reg8: 5, UInt8: 4, string_id: 166>  # String: 'i18n' (Identifier)
==> 0000008b: <GetByIdShort>: <Reg8: 6, Reg8: 7, UInt8: 5, string_id: 2>  # String: 't' (Identifier)
==> 00000090: <LoadConstString>: <Reg8: 5, string_id: 17556>  # String: 'detailsScreen.untitled' (String)
==> 00000094: <Call2>: <Reg8: 2, Reg8: 6, Reg8: 7, Reg8: 5>
==> 00000099: <Jmp>: <Addr8: 6>  # Address: 0000009f
==> 0000009b: <GetByIndex>: <Reg8: 2, Reg8: 4, UInt8: 0>
==> 0000009f: <Add>: <Reg8: 2, Reg8: 3, Reg8: 2>
==> 000000a3: <Ret>: <Reg8: 2>


===============

~~~

### Function #18361

Parser record: => [Function #18361 sharePaths of 32 bytes]: 8 params @ offset 0x0063cfca

CreateClosure/CreateGenerator function references:
- line 719105: function #28268 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28268>  # Function: [#28268 ?anon_0_sharePaths of 69 bytes]: 8 params @ offset 0x0079b8e4

~~~text
=> [Async function #18361 "sharePaths" of 32 bytes]: 8 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063cfca

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28268>  # Function: [#28268 ?anon_0_sharePaths of 69 bytes]: 8 params @ offset 0x0079b8e4
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 1>


===============

~~~

### Function #18362

Parser record: => [Function #18362 prepareExport of 32 bytes]: 7 params @ offset 0x0063cfea

CreateClosure/CreateGenerator function references:
- line 719123: function #28269 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28269>  # Function: [#28269 ?anon_2_prepareExport of 62 bytes]: 7 params @ offset 0x0079b929

~~~text
=> [Async function #18362 "prepareExport" of 32 bytes]: 7 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063cfea

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28269>  # Function: [#28269 ?anon_2_prepareExport of 62 bytes]: 7 params @ offset 0x0079b929
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 1>


===============

~~~

### Function #18363

Parser record: => [Function #18363 exportRecordingToServer of 32 bytes]: 8 params @ offset 0x0063d00a

CreateClosure/CreateGenerator function references:
- line 719141: function #28270 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28270>  # Function: [#28270 ?anon_2_exportRecordingToServer of 69 bytes]: 8 params @ offset 0x0079b967

~~~text
=> [Async function #18363 "exportRecordingToServer" of 32 bytes]: 8 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063d00a

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28270>  # Function: [#28270 ?anon_2_exportRecordingToServer of 69 bytes]: 8 params @ offset 0x0079b967
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 1>


===============

~~~

### Function #18364

Parser record: => [Function #18364 doShare of 32 bytes]: 4 params @ offset 0x0063d02a

CreateClosure/CreateGenerator function references:
- line 719159: function #28271 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 28271>  # Function: [#28271 ?anon_2_doShare of 41 bytes]: 4 params @ offset 0x0079b9ac

~~~text
=> [Async function #18364 "doShare" of 32 bytes]: 4 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063d02a

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 2>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 2>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 2>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 2, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 28271>  # Function: [#28271 ?anon_2_doShare of 41 bytes]: 4 params @ offset 0x0079b9ac
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 2, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 2>


===============

~~~

### Function #18365

Parser record: => [Function #18365 readLines2 of 32 bytes]: 4 params @ offset 0x0063d04a

CreateClosure/CreateGenerator function references:
- line 719177: function #28272 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28272>  # Function: [#28272 ?anon_0_readLines2 of 45 bytes]: 4 params @ offset 0x0079b9d5

~~~text
=> [Async function #18365 "readLines2" of 32 bytes]: 4 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063d04a

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 1>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 1>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 1>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28272>  # Function: [#28272 ?anon_0_readLines2 of 45 bytes]: 4 params @ offset 0x0079b9d5
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 1>


===============

~~~

### Function #18366

Parser record: => [Function #18366 sqlite of 32 bytes]: 5 params @ offset 0x0063d06a

CreateClosure/CreateGenerator function references:
- line 719195: function #28273 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 28273>  # Function: [#28273 ?anon_2_sqlite of 52 bytes]: 5 params @ offset 0x0079ba02

~~~text
=> [Async function #18366 "sqlite" of 32 bytes]: 5 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063d06a

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 2>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 2>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 2>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 2, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 28273>  # Function: [#28273 ?anon_2_sqlite of 52 bytes]: 5 params @ offset 0x0079ba02
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 2, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 2>


===============

~~~

### Function #18367

Parser record: => [Function #18367 runSqlSync of 19 bytes]: 3 params @ offset 0x0063d08a

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #18367 "runSqlSync" of 19 bytes]: 3 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x0063d08a

Bytecode listing:

==> 00000000: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000003: <GetById>: <Reg8: 1, Reg8: 2, UInt8: 0, string_id: 56325>  # String: 'executeRawSync' (Identifier)
==> 00000009: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 0000000c: <Call2>: <Reg8: 0, Reg8: 1, Reg8: 2, Reg8: 0>
==> 00000011: <Ret>: <Reg8: 0>


===============

~~~

### Function #18368

Parser record: => [Function #18368 runSql of 23 bytes]: 4 params @ offset 0x0063d09d

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #18368 "runSql" of 23 bytes]: 4 params, frame size=14, strict=1, exc handler=0, debug info=0  @ offset 0x0063d09d

Bytecode listing:

==> 00000000: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 00000003: <GetById>: <Reg8: 2, Reg8: 3, UInt8: 0, string_id: 53993>  # String: 'executeRaw' (Identifier)
==> 00000009: <LoadParam>: <Reg8: 1, UInt8: 3>
==> 0000000c: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 0000000f: <Call3>: <Reg8: 0, Reg8: 2, Reg8: 3, Reg8: 0, Reg8: 1>
==> 00000015: <Ret>: <Reg8: 0>


===============

~~~

### Function #18369

Parser record: => [Function #18369 xlsx of 32 bytes]: 3 params @ offset 0x0063d0b4

CreateClosure/CreateGenerator function references:
- line 719240: function #28274 — ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 28274>  # Function: [#28274 ?anon_2_xlsx of 34 bytes]: 3 params @ offset 0x0079ba36

~~~text
=> [Async function #18369 "xlsx" of 32 bytes]: 3 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x0063d0b4

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 2>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 2>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 2>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 2, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 28274>  # Function: [#28274 ?anon_2_xlsx of 34 bytes]: 3 params @ offset 0x0079ba36
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 2, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 2>


===============

~~~

### Function #18370

Parser record: => [Function #18370 deletePaths of 44 bytes]: 3 params @ offset 0x0063d0d4

CreateClosure/CreateGenerator function references:
- line 719255: function #28277 — ==> 0000000b: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28277>  # Function: [#28277  of 142 bytes]: 2 params @ offset 0x0079ba7b

~~~text
=> [Function #18370 "deletePaths" of 44 bytes]: 3 params, frame size=15, strict=1, exc handler=0, debug info=0  @ offset 0x0063d0d4

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadParam>: <Reg8: 3, UInt8: 2>
==> 00000006: <GetByIdShort>: <Reg8: 4, Reg8: 3, UInt8: 0, string_id: 157>  # String: 'forEach' (Identifier)
==> 0000000b: <CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 28277>  # Function: [#28277  of 142 bytes]: 2 params @ offset 0x0079ba7b
==> 00000010: <Call2>: <Reg8: 2, Reg8: 4, Reg8: 3, Reg8: 2>
==> 00000015: <LoadFromEnvironment>: <Reg8: 1, Reg8: 1, UInt8: 18>
==> 00000019: <GetById>: <Reg8: 2, Reg8: 1, UInt8: 1, string_id: 58190>  # String: 'removeRecordings' (Identifier)
==> 0000001f: <LoadConstUndefined>: <Reg8: 0>
==> 00000021: <LoadParam>: <Reg8: 1, UInt8: 1>
==> 00000024: <Call3>: <Reg8: 1, Reg8: 2, Reg8: 0, Reg8: 1, Reg8: 3>
==> 0000002a: <Ret>: <Reg8: 1>


===============

~~~

### Function #18371

Parser record: => [Function #18371 DetailsScreen of 2997 bytes]: 2 params @ offset 0x0063d100

CreateClosure/CreateGenerator function references:
- line 719454: function #28278 — ==> 00000274: <CreateClosure>: <Reg8: 12, Reg8: 39, function_id: 28278>  # Function: [#28278  of 87 bytes]: 1 params @ offset 0x0079bb09
- line 719460: function #28279 — ==> 00000290: <CreateClosure>: <Reg8: 12, Reg8: 39, function_id: 28279>  # Function: [#28279  of 15 bytes]: 1 params @ offset 0x0079bb60
- line 719479: function #28280 — ==> 000002e7: <CreateClosure>: <Reg8: 16, Reg8: 39, function_id: 28280>  # Function: [#28280  of 55 bytes]: 1 params @ offset 0x0079bb6f
- line 719520: function #28281 — ==> 00000398: <CreateClosure>: <Reg8: 17, Reg8: 39, function_id: 28281>  # Function: [#28281 hintBarOnPress of 71 bytes]: 1 params @ offset 0x0079bba6
- line 719580: function #28282 — ==> 000004a4: <CreateClosure>: <Reg8: 32, Reg8: 4, function_id: 28282>  # Function: [#28282  of 13 bytes]: 2 params @ offset 0x0079bbed
- line 719597: function #28283 — ==> 000004e3: <CreateClosure>: <Reg8: 32, Reg8: 4, function_id: 28283>  # Function: [#28283  of 13 bytes]: 2 params @ offset 0x0079bbfa
- line 719603: function #28284 — ==> 000004fd: <CreateClosure>: <Reg8: 30, Reg8: 4, function_id: 28284>  # Function: [#28284  of 29 bytes]: 2 params @ offset 0x0079bc07
- line 719664: function #28285 — ==> 000005f8: <CreateClosure>: <Reg8: 30, Reg8: 39, function_id: 28285>  # Function: [#28285  of 86 bytes]: 2 params @ offset 0x0079bc24
- line 719743: function #28286 — ==> 00000746: <CreateClosure>: <Reg8: 21, Reg8: 39, function_id: 28286>  # Function: [#28286 onPress of 92 bytes]: 1 params @ offset 0x0079bc7a
- line 719748: function #28287 — ==> 0000075b: <CreateClosure>: <Reg8: 17, Reg8: 4, function_id: 28287>  # Function: [#28287  of 11 bytes]: 2 params @ offset 0x006f18ec
- line 719781: function #28288 — ==> 000007fd: <CreateClosure>: <Reg8: 28, Reg8: 39, function_id: 28288>  # Function: [#28288 onSubmit of 31 bytes]: 2 params @ offset 0x0079bcd6
- line 719860: function #28289 — ==> 000009a6: <CreateClosure>: <Reg8: 40, Reg8: 39, function_id: 28289>  # Function: [#28289 onPress of 18 bytes]: 1 params @ offset 0x0079bcf5
- line 719873: function #28290 — ==> 000009e7: <CreateClosure>: <Reg8: 43, Reg8: 39, function_id: 28290>  # Function: [#28290 onPress of 39 bytes]: 1 params @ offset 0x0079bd07
- line 719889: function #28291 — ==> 00000a2f: <CreateClosure>: <Reg8: 40, Reg8: 39, function_id: 28291>  # Function: [#28291 onPress of 178 bytes]: 1 params @ offset 0x0079bd2e
- line 719906: function #28292 — ==> 00000a7d: <CreateClosure>: <Reg8: 43, Reg8: 39, function_id: 28292>  # Function: [#28292 onPress of 341 bytes]: 1 params @ offset 0x0079bde0
- line 719930: function #28293 — ==> 00000ae9: <CreateClosure>: <Reg8: 39, Reg8: 39, function_id: 28293>  # Function: [#28293 onPress of 293 bytes]: 1 params @ offset 0x0079bf35

~~~text
=> [Function #18371 "DetailsScreen" of 2997 bytes]: 2 params, frame size=61, strict=1, exc handler=0, debug info=0  @ offset 0x0063d100

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 20, UInt8: 0>
==> 00000003: <CreateFunctionEnvironment>: <Reg8: 39, UInt8: 15>
==> 00000006: <LoadParam>: <Reg8: 13, UInt8: 1>
==> 00000009: <GetById>: <Reg8: 12, Reg8: 13, UInt8: 0, string_id: 41672>  # String: 'route' (Identifier)
==> 0000000f: <GetByIdShort>: <Reg8: 24, Reg8: 13, UInt8: 1, string_id: 195>  # String: 'navigation' (Identifier)
==> 00000014: <StoreToEnvironment>: <Reg8: 39, UInt8: 0, Reg8: 24>
==> 00000018: <LoadConstUndefined>: <Reg8: 4>
==> 0000001a: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 1, Reg8: 4>
==> 0000001e: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 2, Reg8: 4>
==> 00000022: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 3, Reg8: 4>
==> 00000026: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 4, Reg8: 4>
==> 0000002a: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 5, Reg8: 4>
==> 0000002e: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 6, Reg8: 4>
==> 00000032: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 7, Reg8: 4>
==> 00000036: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 8, Reg8: 4>
==> 0000003a: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 9, Reg8: 4>
==> 0000003e: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 10, Reg8: 4>
==> 00000042: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 11, Reg8: 4>
==> 00000046: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 12, Reg8: 4>
==> 0000004a: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 13, Reg8: 4>
==> 0000004e: <StoreNPToEnvironment>: <Reg8: 39, UInt8: 14, Reg8: 4>
==> 00000052: <GetByIdShort>: <Reg8: 12, Reg8: 12, UInt8: 2, string_id: 206>  # String: 'params' (Identifier)
==> 00000057: <GetByIdShort>: <Reg8: 25, Reg8: 12, UInt8: 3, string_id: 106>  # String: 'path' (Identifier)
==> 0000005c: <StoreToEnvironment>: <Reg8: 39, UInt8: 1, Reg8: 25>
==> 00000060: <LoadFromEnvironment>: <Reg8: 14, Reg8: 20, UInt8: 18>
==> 00000064: <GetById>: <Reg8: 12, Reg8: 14, UInt8: 4, string_id: 58814>  # String: 'useStore' (Identifier)
==> 0000006a: <Call1>: <Reg8: 13, Reg8: 12, Reg8: 4>
==> 0000006e: <Mov>: <Reg8: 15, Reg8: 13>
==> 00000071: <IteratorBegin>: <Reg8: 12, Reg8: 15>
==> 00000074: <Mov>: <Reg8: 13, Reg8: 15>
==> 00000077: <IteratorNext>: <Reg8: 13, Reg8: 12, Reg8: 13>
==> 0000007b: <Mov>: <Reg8: 16, Reg8: 12>
==> 0000007e: <StrictEq>: <Reg8: 3, Reg8: 16, Reg8: 4>
==> 00000082: <LoadConstUndefined>: <Reg8: 17>
==> 00000084: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 0000008a
==> 00000087: <Mov>: <Reg8: 17, Reg8: 13>
==> 0000008a: <StoreToEnvironment>: <Reg8: 39, UInt8: 2, Reg8: 17>
==> 0000008e: <LoadConstUndefined>: <Reg8: 13>
==> 00000090: <JmpTrue>: <Addr8: 28, Reg8: 3>  # Address: 000000ac
==> 00000093: <IteratorNext>: <Reg8: 15, Reg8: 12, Reg8: 15>
==> 00000097: <Mov>: <Reg8: 16, Reg8: 12>
==> 0000009a: <StrictEq>: <Reg8: 5, Reg8: 16, Reg8: 4>
==> 0000009e: <LoadConstUndefined>: <Reg8: 13>
==> 000000a0: <Mov>: <Reg8: 3, Reg8: 5>
==> 000000a3: <JmpTrue>: <Addr8: 9, Reg8: 5>  # Address: 000000ac
==> 000000a6: <Mov>: <Reg8: 13, Reg8: 15>
==> 000000a9: <Mov>: <Reg8: 3, Reg8: 5>
==> 000000ac: <StoreToEnvironment>: <Reg8: 39, UInt8: 3, Reg8: 13>
==> 000000b0: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 000000b6
==> 000000b3: <IteratorClose>: <Reg8: 12, UInt8: 0>
==> 000000b6: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 9>
==> 000000ba: <GetByIdShort>: <Reg8: 12, Reg8: 21, UInt8: 5, string_id: 245>  # String: 'useState' (Identifier)
==> 000000bf: <LoadConstFalse>: <Reg8: 6>
==> 000000c1: <Call2>: <Reg8: 15, Reg8: 12, Reg8: 21, Reg8: 6>
==> 000000c6: <Mov>: <Reg8: 13, Reg8: 15>
==> 000000c9: <IteratorBegin>: <Reg8: 12, Reg8: 13>
==> 000000cc: <Mov>: <Reg8: 15, Reg8: 13>
==> 000000cf: <IteratorNext>: <Reg8: 15, Reg8: 12, Reg8: 15>
==> 000000d3: <Mov>: <Reg8: 16, Reg8: 12>
==> 000000d6: <StrictEq>: <Reg8: 3, Reg8: 16, Reg8: 4>
==> 000000da: <LoadConstUndefined>: <Reg8: 29>
==> 000000dc: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 000000e2
==> 000000df: <Mov>: <Reg8: 29, Reg8: 15>
==> 000000e2: <LoadConstUndefined>: <Reg8: 28>
==> 000000e4: <JmpTrue>: <Addr8: 28, Reg8: 3>  # Address: 00000100
==> 000000e7: <IteratorNext>: <Reg8: 13, Reg8: 12, Reg8: 13>
==> 000000eb: <Mov>: <Reg8: 15, Reg8: 12>
==> 000000ee: <StrictEq>: <Reg8: 5, Reg8: 15, Reg8: 4>
==> 000000f2: <LoadConstUndefined>: <Reg8: 28>
==> 000000f4: <Mov>: <Reg8: 3, Reg8: 5>
==> 000000f7: <JmpTrue>: <Addr8: 9, Reg8: 5>  # Address: 00000100
==> 000000fa: <Mov>: <Reg8: 28, Reg8: 13>
==> 000000fd: <Mov>: <Reg8: 3, Reg8: 5>
==> 00000100: <StoreToEnvironment>: <Reg8: 39, UInt8: 4, Reg8: 28>
==> 00000104: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 0000010a
==> 00000107: <IteratorClose>: <Reg8: 12, UInt8: 0>
==> 0000010a: <GetByIdShort>: <Reg8: 12, Reg8: 21, UInt8: 5, string_id: 245>  # String: 'useState' (Identifier)
==> 0000010f: <Call1>: <Reg8: 13, Reg8: 12, Reg8: 21>
==> 00000113: <Mov>: <Reg8: 15, Reg8: 13>
==> 00000116: <IteratorBegin>: <Reg8: 12, Reg8: 15>
==> 00000119: <Mov>: <Reg8: 13, Reg8: 15>
==> 0000011c: <IteratorNext>: <Reg8: 13, Reg8: 12, Reg8: 13>
==> 00000120: <Mov>: <Reg8: 16, Reg8: 12>
==> 00000123: <StrictEq>: <Reg8: 3, Reg8: 16, Reg8: 4>
==> 00000127: <LoadConstUndefined>: <Reg8: 26>
==> 00000129: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 0000012f
==> 0000012c: <Mov>: <Reg8: 26, Reg8: 13>
==> 0000012f: <LoadConstUndefined>: <Reg8: 13>
==> 00000131: <JmpTrue>: <Addr8: 28, Reg8: 3>  # Address: 0000014d
==> 00000134: <IteratorNext>: <Reg8: 15, Reg8: 12, Reg8: 15>
==> 00000138: <Mov>: <Reg8: 16, Reg8: 12>
==> 0000013b: <StrictEq>: <Reg8: 5, Reg8: 16, Reg8: 4>
==> 0000013f: <LoadConstUndefined>: <Reg8: 13>
==> 00000141: <Mov>: <Reg8: 3, Reg8: 5>
==> 00000144: <JmpTrue>: <Addr8: 9, Reg8: 5>  # Address: 0000014d
==> 00000147: <Mov>: <Reg8: 13, Reg8: 15>
==> 0000014a: <Mov>: <Reg8: 3, Reg8: 5>
==> 0000014d: <StoreToEnvironment>: <Reg8: 39, UInt8: 5, Reg8: 13>
==> 00000151: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 00000157
==> 00000154: <IteratorClose>: <Reg8: 12, UInt8: 0>
==> 00000157: <GetByIdShort>: <Reg8: 12, Reg8: 21, UInt8: 5, string_id: 245>  # String: 'useState' (Identifier)
==> 0000015c: <Call2>: <Reg8: 13, Reg8: 12, Reg8: 21, Reg8: 6>
==> 00000161: <Mov>: <Reg8: 15, Reg8: 13>
==> 00000164: <IteratorBegin>: <Reg8: 12, Reg8: 15>
==> 00000167: <Mov>: <Reg8: 13, Reg8: 15>
==> 0000016a: <IteratorNext>: <Reg8: 13, Reg8: 12, Reg8: 13>
==> 0000016e: <Mov>: <Reg8: 16, Reg8: 12>
==> 00000171: <StrictEq>: <Reg8: 3, Reg8: 16, Reg8: 4>
==> 00000175: <LoadConstUndefined>: <Reg8: 35>
==> 00000177: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 0000017d
==> 0000017a: <Mov>: <Reg8: 35, Reg8: 13>
==> 0000017d: <LoadConstUndefined>: <Reg8: 13>
==> 0000017f: <JmpTrue>: <Addr8: 28, Reg8: 3>  # Address: 0000019b
==> 00000182: <IteratorNext>: <Reg8: 15, Reg8: 12, Reg8: 15>
==> 00000186: <Mov>: <Reg8: 16, Reg8: 12>
==> 00000189: <StrictEq>: <Reg8: 5, Reg8: 16, Reg8: 4>
==> 0000018d: <LoadConstUndefined>: <Reg8: 13>
==> 0000018f: <Mov>: <Reg8: 3, Reg8: 5>
==> 00000192: <JmpTrue>: <Addr8: 9, Reg8: 5>  # Address: 0000019b
==> 00000195: <Mov>: <Reg8: 13, Reg8: 15>
==> 00000198: <Mov>: <Reg8: 3, Reg8: 5>
==> 0000019b: <StoreToEnvironment>: <Reg8: 39, UInt8: 6, Reg8: 13>
==> 0000019f: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 000001a5
==> 000001a2: <IteratorClose>: <Reg8: 12, UInt8: 0>
==> 000001a5: <GetByIdShort>: <Reg8: 12, Reg8: 21, UInt8: 5, string_id: 245>  # String: 'useState' (Identifier)
==> 000001aa: <Call2>: <Reg8: 13, Reg8: 12, Reg8: 21, Reg8: 6>
==> 000001af: <Mov>: <Reg8: 15, Reg8: 13>
==> 000001b2: <IteratorBegin>: <Reg8: 12, Reg8: 15>
==> 000001b5: <Mov>: <Reg8: 13, Reg8: 15>
==> 000001b8: <IteratorNext>: <Reg8: 13, Reg8: 12, Reg8: 13>
==> 000001bc: <Mov>: <Reg8: 16, Reg8: 12>
==> 000001bf: <StrictEq>: <Reg8: 3, Reg8: 16, Reg8: 4>
==> 000001c3: <LoadConstUndefined>: <Reg8: 42>
==> 000001c5: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 000001cb
==> 000001c8: <Mov>: <Reg8: 42, Reg8: 13>
==> 000001cb: <LoadConstUndefined>: <Reg8: 13>
==> 000001cd: <JmpTrue>: <Addr8: 28, Reg8: 3>  # Address: 000001e9
==> 000001d0: <IteratorNext>: <Reg8: 15, Reg8: 12, Reg8: 15>
==> 000001d4: <Mov>: <Reg8: 16, Reg8: 12>
==> 000001d7: <StrictEq>: <Reg8: 5, Reg8: 16, Reg8: 4>
==> 000001db: <LoadConstUndefined>: <Reg8: 13>
==> 000001dd: <Mov>: <Reg8: 3, Reg8: 5>
==> 000001e0: <JmpTrue>: <Addr8: 9, Reg8: 5>  # Address: 000001e9
==> 000001e3: <Mov>: <Reg8: 13, Reg8: 15>
==> 000001e6: <Mov>: <Reg8: 3, Reg8: 5>
==> 000001e9: <StoreToEnvironment>: <Reg8: 39, UInt8: 7, Reg8: 13>
==> 000001ed: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 000001f3
==> 000001f0: <IteratorClose>: <Reg8: 12, UInt8: 0>
==> 000001f3: <GetByIdShort>: <Reg8: 12, Reg8: 21, UInt8: 5, string_id: 245>  # String: 'useState' (Identifier)
==> 000001f8: <LoadConstZero>: <Reg8: 1>
==> 000001fa: <Call2>: <Reg8: 13, Reg8: 12, Reg8: 21, Reg8: 1>
==> 000001ff: <Mov>: <Reg8: 15, Reg8: 13>
==> 00000202: <IteratorBegin>: <Reg8: 12, Reg8: 15>
==> 00000205: <Mov>: <Reg8: 13, Reg8: 15>
==> 00000208: <IteratorNext>: <Reg8: 13, Reg8: 12, Reg8: 13>
==> 0000020c: <Mov>: <Reg8: 16, Reg8: 12>
==> 0000020f: <StrictEq>: <Reg8: 3, Reg8: 16, Reg8: 4>
==> 00000213: <LoadConstUndefined>: <Reg8: 44>
==> 00000215: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 0000021b
==> 00000218: <Mov>: <Reg8: 44, Reg8: 13>
==> 0000021b: <LoadConstUndefined>: <Reg8: 13>
==> 0000021d: <JmpTrue>: <Addr8: 28, Reg8: 3>  # Address: 00000239
==> 00000220: <IteratorNext>: <Reg8: 15, Reg8: 12, Reg8: 15>
==> 00000224: <Mov>: <Reg8: 16, Reg8: 12>
==> 00000227: <StrictEq>: <Reg8: 5, Reg8: 16, Reg8: 4>
==> 0000022b: <LoadConstUndefined>: <Reg8: 13>
==> 0000022d: <Mov>: <Reg8: 3, Reg8: 5>
==> 00000230: <JmpTrue>: <Addr8: 9, Reg8: 5>  # Address: 00000239
==> 00000233: <Mov>: <Reg8: 13, Reg8: 15>
==> 00000236: <Mov>: <Reg8: 3, Reg8: 5>
==> 00000239: <StoreToEnvironment>: <Reg8: 39, UInt8: 8, Reg8: 13>
==> 0000023d: <JmpTrue>: <Addr8: 6, Reg8: 3>  # Address: 00000243
==> 00000240: <IteratorClose>: <Reg8: 12, UInt8: 0>
==> 00000243: <GetById>: <Reg8: 12, Reg8: 14, UInt8: 6, string_id: 63190>  # String: 'getAccentColor' (Identifier)
==> 00000249: <Call2>: <Reg8: 23, Reg8: 12, Reg8: 4, Reg8: 17>
==> 0000024e: <GetById>: <Reg8: 12, Reg8: 14, UInt8: 7, string_id: 62667>  # String: 'getCustomerId' (Identifier)
==> 00000254: <Call2>: <Reg8: 38, Reg8: 12, Reg8: 4, Reg8: 17>
==> 00000259: <LoadFromEnvironment>: <Reg8: 12, Reg8: 20, UInt8: 22>
==> 0000025d: <GetById>: <Reg8: 12, Reg8: 12, UInt8: 8, string_id: 56210>  # String: 'useHorizontalSafePadding' (Identifier)
==> 00000263: <Call1>: <Reg8: 22, Reg8: 12, Reg8: 4>
==> 00000267: <GetByIdShort>: <Reg8: 15, Reg8: 21, UInt8: 9, string_id: 241>  # String: 'useCallback' (Identifier)
==> 0000026c: <NewArray>: <Reg8: 13, UInt16: 1>
==> 00000270: <DefineOwnInDenseArray>: <Reg8: 13, Reg8: 25, UInt8: 0>
==> 00000274: <CreateClosure>: <Reg8: 12, Reg8: 39, function_id: 28278>  # Function: [#28278  of 87 bytes]: 1 params @ offset 0x0079bb09
==> 00000279: <Call3>: <Reg8: 16, Reg8: 15, Reg8: 21, Reg8: 12, Reg8: 13>
==> 0000027f: <StoreToEnvironment>: <Reg8: 39, UInt8: 9, Reg8: 16>
==> 00000283: <GetByIdShort>: <Reg8: 15, Reg8: 21, UInt8: 10, string_id: 242>  # String: 'useEffect' (Identifier)
==> 00000288: <NewArray>: <Reg8: 13, UInt16: 1>
==> 0000028c: <DefineOwnInDenseArray>: <Reg8: 13, Reg8: 16, UInt8: 0>
==> 00000290: <CreateClosure>: <Reg8: 12, Reg8: 39, function_id: 28279>  # Function: [#28279  of 15 bytes]: 1 params @ offset 0x0079bb60
==> 00000295: <Call3>: <Reg8: 12, Reg8: 15, Reg8: 21, Reg8: 12, Reg8: 13>
==> 0000029b: <GetById>: <Reg8: 12, Reg8: 14, UInt8: 11, string_id: 51881>  # String: 'getRecording' (Identifier)
==> 000002a1: <Call3>: <Reg8: 13, Reg8: 12, Reg8: 4, Reg8: 17, Reg8: 25>
==> 000002a7: <StoreToEnvironment>: <Reg8: 39, UInt8: 10, Reg8: 13>
==> 000002ab: <LoadConstNull>: <Reg8: 3>
==> 000002ad: <Eq>: <Reg8: 5, Reg8: 13, Reg8: 3>
==> 000002b1: <LoadConstUndefined>: <Reg8: 15>
==> 000002b3: <JmpTrue>: <Addr8: 8, Reg8: 5>  # Address: 000002bb
==> 000002b6: <GetByIdShort>: <Reg8: 15, Reg8: 13, UInt8: 12, string_id: 234>  # String: 'tags' (Identifier)
==> 000002bb: <LoadFromEnvironment>: <Reg8: 12, Reg8: 20, UInt8: 21>
==> 000002bf: <GetById>: <Reg8: 18, Reg8: 12, UInt8: 13, string_id: 58758>  # String: 'useWatchTransferStatus' (Identifier)
==> 000002c5: <Call4>: <Reg8: 18, Reg8: 18, Reg8: 4, Reg8: 25, Reg8: 26, Reg8: 15>
==> 000002cc: <GetById>: <Reg8: 33, Reg8: 18, UInt8: 14, string_id: 60483>  # String: 'transferWarning' (Identifier)
==> 000002d2: <StoreToEnvironment>: <Reg8: 39, UInt8: 11, Reg8: 33>
==> 000002d6: <GetByIdShort>: <Reg8: 19, Reg8: 21, UInt8: 10, string_id: 242>  # String: 'useEffect' (Identifier)
==> 000002db: <NewArray>: <Reg8: 18, UInt16: 2>
==> 000002df: <DefineOwnInDenseArray>: <Reg8: 18, Reg8: 33, UInt8: 0>
==> 000002e3: <DefineOwnInDenseArray>: <Reg8: 18, Reg8: 16, UInt8: 1>
==> 000002e7: <CreateClosure>: <Reg8: 16, Reg8: 39, function_id: 28280>  # Function: [#28280  of 55 bytes]: 1 params @ offset 0x0079bb6f
==> 000002ec: <Call3>: <Reg8: 16, Reg8: 19, Reg8: 21, Reg8: 16, Reg8: 18>
==> 000002f2: <Mov>: <Reg8: 36, Reg8: 15>
==> 000002f5: <JStrictEqualLong>: <Addr32: 2238, Reg8: 13, Reg8: 4>  # Address: 00000bb3
==> 000002fc: <GetByIdShort>: <Reg8: 31, Reg8: 13, UInt8: 15, string_id: 202>  # String: 'title' (Identifier)
==> 00000301: <GetById>: <Reg8: 19, Reg8: 13, UInt8: 16, string_id: 40800>  # String: 'date' (Identifier)
==> 00000307: <GetById>: <Reg8: 15, Reg8: 13, UInt8: 17, string_id: 59081>  # String: 'studyInfo' (Identifier)
==> 0000030d: <Eq>: <Reg8: 5, Reg8: 15, Reg8: 3>
==> 00000311: <LoadConstUndefined>: <Reg8: 16>
==> 00000313: <JmpTrue>: <Addr8: 9, Reg8: 5>  # Address: 0000031c
==> 00000316: <GetById>: <Reg8: 16, Reg8: 15, UInt8: 18, string_id: 58108>  # String: 'studyId' (Identifier)
==> 0000031c: <JmpFalse>: <Addr8: 13, Reg8: 36>  # Address: 00000329
==> 0000031f: <GetById>: <Reg8: 15, Reg8: 36, UInt8: 19, string_id: 40826>  # String: 'sort' (Identifier)
==> 00000325: <Call1>: <Reg8: 15, Reg8: 15, Reg8: 36>
==> 00000329: <GetById>: <Reg8: 15, Reg8: 14, UInt8: 20, string_id: 55461>  # String: 'getStudyById' (Identifier)
==> 0000032f: <Call3>: <Reg8: 15, Reg8: 15, Reg8: 4, Reg8: 17, Reg8: 16>
==> 00000335: <StoreToEnvironment>: <Reg8: 39, UInt8: 12, Reg8: 15>
==> 00000339: <Neq>: <Reg8: 8, Reg8: 16, Reg8: 3>
==> 0000033d: <LoadConstNull>: <Reg8: 18>
==> 0000033f: <LoadConstUndefined>: <Reg8: 16>
==> 00000341: <LoadConstFalse>: <Reg8: 41>
==> 00000343: <LoadConstFalse>: <Reg8: 5>
==> 00000345: <JmpFalseLong>: <Addr32: 809, Reg8: 8>  # Address: 0000066e
==> 0000034b: <JmpTrue>: <Addr8: 77, Reg8: 15>  # Address: 00000398
==> 0000034e: <NewObjectWithBufferLong>: <Reg8: 17, UInt32: 3241, UInt32: 175323>  # Object: {'key': 'study', 'title': null, 'message': null}
==> 00000358: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 28>
==> 0000035c: <GetByIdShort>: <Reg8: 32, Reg8: 21, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000361: <GetByIdShort>: <Reg8: 30, Reg8: 32, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000366: <LoadConstString>: <Reg8: 27, string_id: 17785>  # String: 'detailsScreen.hintBar.partOfStudy' (String)
==> 0000036a: <Call2>: <Reg8: 27, Reg8: 30, Reg8: 32, Reg8: 27>
==> 0000036f: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 27, UInt8: 1>
==> 00000373: <GetByIdShort>: <Reg8: 30, Reg8: 21, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000378: <GetByIdShort>: <Reg8: 27, Reg8: 30, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 0000037d: <LoadConstString>: <Reg8: 21, string_id: 16973>  # String: 'detailsScreen.hintBar.studyNoLongerExists' (String)
==> 00000381: <Call2>: <Reg8: 21, Reg8: 27, Reg8: 30, Reg8: 21>
==> 00000386: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 21, UInt8: 2>
==> 0000038a: <Mov>: <Reg8: 18, Reg8: 17>
==> 0000038d: <LoadConstUndefined>: <Reg8: 16>
==> 0000038f: <LoadConstFalse>: <Reg8: 41>
==> 00000391: <LoadConstFalse>: <Reg8: 5>
==> 00000393: <JmpLong>: <Addr32: 731>  # Address: 0000066e
==> 00000398: <CreateClosure>: <Reg8: 17, Reg8: 39, function_id: 28281>  # Function: [#28281 hintBarOnPress of 71 bytes]: 1 params @ offset 0x0079bba6
==> 0000039d: <GetById>: <Reg8: 27, Reg8: 15, UInt8: 23, string_id: 57805>  # String: 'deliveryMechanism' (Identifier)
==> 000003a3: <LoadConstString>: <Reg8: 21, string_id: 47882>  # String: 'Manual' (Identifier)
==> 000003a7: <JStrictEqualLong>: <Addr32: 616, Reg8: 27, Reg8: 21>  # Address: 0000060f
==> 000003ae: <LoadConstString>: <Reg8: 21, string_id: 10748>  # String: 'Sensor Logger Cloud' (String)
==> 000003b2: <JStrictEqual>: <Addr8: 23, Reg8: 27, Reg8: 21>  # Address: 000003c9
==> 000003b6: <LoadConstString>: <Reg8: 21, string_id: 4460>  # String: 'Bring Your Own Bucket' (String)
==> 000003ba: <LoadConstNull>: <Reg8: 18>
==> 000003bc: <LoadConstUndefined>: <Reg8: 16>
==> 000003be: <LoadConstFalse>: <Reg8: 41>
==> 000003c0: <LoadConstFalse>: <Reg8: 5>
==> 000003c2: <JStrictNotEqualLong>: <Addr32: 684, Reg8: 27, Reg8: 21>  # Address: 0000066e
==> 000003c9: <JmpTrue>: <Addr8: 74, Reg8: 42>  # Address: 00000413
==> 000003cc: <NewObjectWithBufferLong>: <Reg8: 27, UInt32: 3242, UInt32: 175327>  # Object: {'key': 'study', 'title': null, 'message': null, 'onPress': null}
==> 000003d6: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 28>
==> 000003da: <GetByIdShort>: <Reg8: 34, Reg8: 21, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 000003df: <GetByIdShort>: <Reg8: 32, Reg8: 34, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 000003e4: <LoadConstString>: <Reg8: 30, string_id: 17785>  # String: 'detailsScreen.hintBar.partOfStudy' (String)
==> 000003e8: <Call2>: <Reg8: 30, Reg8: 32, Reg8: 34, Reg8: 30>
==> 000003ed: <PutOwnBySlotIdx>: <Reg8: 27, Reg8: 30, UInt8: 1>
==> 000003f1: <GetByIdShort>: <Reg8: 32, Reg8: 21, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 000003f6: <GetByIdShort>: <Reg8: 30, Reg8: 32, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 000003fb: <LoadConstString>: <Reg8: 21, string_id: 12642>  # String: 'detailsScreen.hintBar.uploadToCloud' (String)
==> 000003ff: <Call2>: <Reg8: 21, Reg8: 30, Reg8: 32, Reg8: 21>
==> 00000404: <PutOwnBySlotIdx>: <Reg8: 27, Reg8: 21, UInt8: 2>
==> 00000408: <PutOwnBySlotIdx>: <Reg8: 27, Reg8: 17, UInt8: 3>
==> 0000040c: <LoadConstUndefined>: <Reg8: 21>
==> 0000040e: <JmpLong>: <Addr32: 136>  # Address: 00000496
==> 00000413: <LoadFromEnvironment>: <Reg8: 30, Reg8: 20, UInt8: 30>
==> 00000417: <GetByIdShort>: <Reg8: 34, Reg8: 30, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000041c: <GetById>: <Reg8: 32, Reg8: 12, UInt8: 25, string_id: 58892>  # String: 'HintBar' (Identifier)
==> 00000422: <NewObjectWithBuffer>: <Reg8: 30, UInt16: 3243, UInt16: 44029>  # Object: {'title': null, 'message': null, 'progress': null, 'accentColor': null}
==> 00000428: <LoadFromEnvironment>: <Reg8: 37, Reg8: 20, UInt8: 28>
==> 0000042c: <GetByIdShort>: <Reg8: 46, Reg8: 37, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000431: <GetByIdShort>: <Reg8: 45, Reg8: 46, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000436: <NewObjectWithBuffer>: <Reg8: 43, UInt16: 3244, UInt16: 12859>  # Object: {'progress': null}
==> 0000043c: <LoadConstUInt8>: <Reg8: 0, UInt8: 100>
==> 0000043f: <Mul>: <Reg8: 2, Reg8: 44, Reg8: 0>
==> 00000443: <GetById>: <Reg8: 40, Reg8: 2, UInt8: 26, string_id: 44249>  # String: 'toFixed' (Identifier)
==> 00000449: <Call2>: <Reg8: 40, Reg8: 40, Reg8: 2, Reg8: 1>
==> 0000044e: <PutOwnBySlotIdx>: <Reg8: 43, Reg8: 40, UInt8: 0>
==> 00000452: <LoadConstString>: <Reg8: 40, string_id: 17359>  # String: 'detailsScreen.hintBar.uploadingRecording' (String)
==> 00000456: <Call3>: <Reg8: 40, Reg8: 45, Reg8: 46, Reg8: 40, Reg8: 43>
==> 0000045c: <PutOwnBySlotIdx>: <Reg8: 30, Reg8: 40, UInt8: 0>
==> 00000460: <GetByIdShort>: <Reg8: 43, Reg8: 37, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000465: <GetByIdShort>: <Reg8: 40, Reg8: 43, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 0000046a: <LoadConstString>: <Reg8: 37, string_id: 13172>  # String: 'detailsScreen.hintBar.keepAppOpen' (String)
==> 0000046e: <Call2>: <Reg8: 37, Reg8: 40, Reg8: 43, Reg8: 37>
==> 00000473: <PutOwnBySlotIdx>: <Reg8: 30, Reg8: 37, UInt8: 1>
==> 00000477: <Mul>: <Reg8: 0, Reg8: 44, Reg8: 0>
==> 0000047b: <GetById>: <Reg8: 37, Reg8: 0, UInt8: 26, string_id: 44249>  # String: 'toFixed' (Identifier)
==> 00000481: <Call2>: <Reg8: 37, Reg8: 37, Reg8: 0, Reg8: 1>
==> 00000486: <PutOwnBySlotIdx>: <Reg8: 30, Reg8: 37, UInt8: 2>
==> 0000048a: <PutOwnBySlotIdx>: <Reg8: 30, Reg8: 23, UInt8: 3>
==> 0000048e: <Call3>: <Reg8: 21, Reg8: 34, Reg8: 4, Reg8: 32, Reg8: 30>
==> 00000494: <LoadConstNull>: <Reg8: 27>
==> 00000496: <Eq>: <Reg8: 8, Reg8: 36, Reg8: 3>
==> 0000049a: <LoadConstUndefined>: <Reg8: 30>
==> 0000049c: <JmpTrue>: <Addr8: 18, Reg8: 8>  # Address: 000004ae
==> 0000049f: <GetByIdShort>: <Reg8: 34, Reg8: 36, UInt8: 27, string_id: 66>  # String: 'find' (Identifier)
==> 000004a4: <CreateClosure>: <Reg8: 32, Reg8: 4, function_id: 28282>  # Function: [#28282  of 13 bytes]: 2 params @ offset 0x0079bbed
==> 000004a9: <Call2>: <Reg8: 30, Reg8: 34, Reg8: 36, Reg8: 32>
==> 000004ae: <Neq>: <Reg8: 9, Reg8: 30, Reg8: 3>
==> 000004b2: <JmpFalse>: <Addr8: 7, Reg8: 9>  # Address: 000004b9
==> 000004b5: <LoadConstNull>: <Reg8: 27>
==> 000004b7: <LoadConstNull>: <Reg8: 21>
==> 000004b9: <GetById>: <Reg8: 32, Reg8: 15, UInt8: 28, string_id: 47235>  # String: 'webhookMode' (Identifier)
==> 000004bf: <LoadConstString>: <Reg8: 30, string_id: 10034>  # String: 'Notify & Respond' (String)
==> 000004c3: <Mov>: <Reg8: 18, Reg8: 27>
==> 000004c6: <Mov>: <Reg8: 16, Reg8: 21>
==> 000004c9: <Mov>: <Reg8: 41, Reg8: 9>
==> 000004cc: <LoadConstTrue>: <Reg8: 5>
==> 000004ce: <JStrictNotEqualLong>: <Addr32: 416, Reg8: 32, Reg8: 30>  # Address: 0000066e
==> 000004d5: <Eq>: <Reg8: 7, Reg8: 36, Reg8: 3>
==> 000004d9: <LoadConstUndefined>: <Reg8: 30>
==> 000004db: <JmpTrue>: <Addr8: 18, Reg8: 7>  # Address: 000004ed
==> 000004de: <GetByIdShort>: <Reg8: 34, Reg8: 36, UInt8: 27, string_id: 66>  # String: 'find' (Identifier)
==> 000004e3: <CreateClosure>: <Reg8: 32, Reg8: 4, function_id: 28283>  # Function: [#28283  of 13 bytes]: 2 params @ offset 0x0079bbfa
==> 000004e8: <Call2>: <Reg8: 30, Reg8: 34, Reg8: 36, Reg8: 32>
==> 000004ed: <Neq>: <Reg8: 10, Reg8: 30, Reg8: 3>
==> 000004f1: <Eq>: <Reg8: 7, Reg8: 26, Reg8: 3>
==> 000004f5: <JmpTrue>: <Addr8: 22, Reg8: 7>  # Address: 0000050b
==> 000004f8: <GetByIdShort>: <Reg8: 32, Reg8: 26, UInt8: 27, string_id: 66>  # String: 'find' (Identifier)
==> 000004fd: <CreateClosure>: <Reg8: 30, Reg8: 4, function_id: 28284>  # Function: [#28284  of 29 bytes]: 2 params @ offset 0x0079bc07
==> 00000502: <Call2>: <Reg8: 30, Reg8: 32, Reg8: 26, Reg8: 30>
==> 00000507: <Neq>: <Reg8: 7, Reg8: 30, Reg8: 3>
==> 0000050b: <Mov>: <Reg8: 18, Reg8: 27>
==> 0000050e: <Mov>: <Reg8: 16, Reg8: 21>
==> 00000511: <Mov>: <Reg8: 41, Reg8: 9>
==> 00000514: <LoadConstTrue>: <Reg8: 5>
==> 00000516: <JmpTrueLong>: <Addr32: 344, Reg8: 10>  # Address: 0000066e
==> 0000051c: <Mov>: <Reg8: 18, Reg8: 27>
==> 0000051f: <Mov>: <Reg8: 16, Reg8: 21>
==> 00000522: <Mov>: <Reg8: 41, Reg8: 9>
==> 00000525: <LoadConstTrue>: <Reg8: 5>
==> 00000527: <JmpTrueLong>: <Addr32: 327, Reg8: 7>  # Address: 0000066e
==> 0000052d: <GetById>: <Reg8: 30, Reg8: 13, UInt8: 29, string_id: 44576>  # String: 'uploadId' (Identifier)
==> 00000533: <Neq>: <Reg8: 7, Reg8: 30, Reg8: 3>
==> 00000537: <Mov>: <Reg8: 18, Reg8: 27>
==> 0000053a: <Mov>: <Reg8: 16, Reg8: 21>
==> 0000053d: <Mov>: <Reg8: 41, Reg8: 9>
==> 00000540: <LoadConstTrue>: <Reg8: 5>
==> 00000542: <JmpFalseLong>: <Addr32: 300, Reg8: 7>  # Address: 0000066e
==> 00000548: <LoadFromEnvironment>: <Reg8: 37, Reg8: 20, UInt8: 45>
==> 0000054c: <GetById>: <Reg8: 30, Reg8: 13, UInt8: 29, string_id: 44576>  # String: 'uploadId' (Identifier)
==> 00000552: <GetByVal>: <Reg8: 30, Reg8: 37, Reg8: 30>
==> 00000556: <JEqual>: <Addr8: 59, Reg8: 30, Reg8: 3>  # Address: 00000591
==> 0000055a: <GetGlobalObject>: <Reg8: 30>
==> 0000055c: <TryGetById>: <Reg8: 32, Reg8: 30, UInt8: 30, string_id: 13>  # String: 'Date' (Identifier)
==> 00000562: <GetByIdShort>: <Reg8: 30, Reg8: 32, UInt8: 31, string_id: 98>  # String: 'now' (Identifier)
==> 00000567: <Call1>: <Reg8: 32, Reg8: 30, Reg8: 32>
==> 0000056b: <GetById>: <Reg8: 30, Reg8: 13, UInt8: 29, string_id: 44576>  # String: 'uploadId' (Identifier)
==> 00000571: <GetByVal>: <Reg8: 30, Reg8: 37, Reg8: 30>
==> 00000575: <Sub>: <Reg8: 30, Reg8: 32, Reg8: 30>
==> 00000579: <LoadConstInt>: <Reg8: 0, Imm32: 300000>
==> 0000057f: <Mov>: <Reg8: 18, Reg8: 27>
==> 00000582: <Mov>: <Reg8: 16, Reg8: 21>
==> 00000585: <Mov>: <Reg8: 41, Reg8: 9>
==> 00000588: <LoadConstTrue>: <Reg8: 5>
==> 0000058a: <JLessLong>: <Addr32: 228, Reg8: 30, Reg8: 0>  # Address: 0000066e
==> 00000591: <GetById>: <Reg8: 34, Reg8: 13, UInt8: 29, string_id: 44576>  # String: 'uploadId' (Identifier)
==> 00000597: <GetGlobalObject>: <Reg8: 30>
==> 00000599: <TryGetById>: <Reg8: 40, Reg8: 30, UInt8: 30, string_id: 13>  # String: 'Date' (Identifier)
==> 0000059f: <GetByIdShort>: <Reg8: 32, Reg8: 40, UInt8: 31, string_id: 98>  # String: 'now' (Identifier)
==> 000005a4: <Call1>: <Reg8: 32, Reg8: 32, Reg8: 40>
==> 000005a8: <PutByValStrict>: <Reg8: 37, Reg8: 34, Reg8: 32>
==> 000005ac: <LoadFromEnvironment>: <Reg8: 32, Reg8: 20, UInt8: 19>
==> 000005b0: <GetById>: <Reg8: 37, Reg8: 32, UInt8: 32, string_id: 55052>  # String: 'downloadWebhookFile' (Identifier)
==> 000005b6: <GetById>: <Reg8: 34, Reg8: 15, UInt8: 18, string_id: 58108>  # String: 'studyId' (Identifier)
==> 000005bc: <GetById>: <Reg8: 32, Reg8: 13, UInt8: 29, string_id: 44576>  # String: 'uploadId' (Identifier)
==> 000005c2: <LoadFromEnvironment>: <Reg8: 52, Reg8: 20, UInt8: 33>
==> 000005c6: <TryGetById>: <Reg8: 30, Reg8: 30, UInt8: 33, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 000005cc: <GetByIdShort>: <Reg8: 45, Reg8: 30, UInt8: 34, string_id: 31>  # String: 'concat' (Identifier)
==> 000005d1: <LoadConstString>: <Reg8: 49, string_id: 6864>  # String: '/Result' (String)
==> 000005d5: <LoadConstString>: <Reg8: 51, string_id: 1146>  # String: '/' (String)
==> 000005d9: <LoadConstString>: <Reg8: 53, string_id: 40566>  # String: '' (Identifier)
==> 000005dd: <Mov>: <Reg8: 50, Reg8: 25>
==> 000005e0: <Call>: <Reg8: 49, Reg8: 45, UInt8: 5>
==> 000005e4: <LoadConstUndefined>: <Reg8: 53>
==> 000005e6: <Mov>: <Reg8: 52, Reg8: 38>
==> 000005e9: <Mov>: <Reg8: 51, Reg8: 34>
==> 000005ec: <Mov>: <Reg8: 50, Reg8: 32>
==> 000005ef: <Call>: <Reg8: 34, Reg8: 37, UInt8: 5>
==> 000005f3: <GetByIdShort>: <Reg8: 32, Reg8: 34, UInt8: 35, string_id: 236>  # String: 'then' (Identifier)
==> 000005f8: <CreateClosure>: <Reg8: 30, Reg8: 39, function_id: 28285>  # Function: [#28285  of 86 bytes]: 2 params @ offset 0x0079bc24
==> 000005fd: <Call2>: <Reg8: 30, Reg8: 32, Reg8: 34, Reg8: 30>
==> 00000602: <Mov>: <Reg8: 18, Reg8: 27>
==> 00000605: <Mov>: <Reg8: 16, Reg8: 21>
==> 00000608: <Mov>: <Reg8: 41, Reg8: 9>
==> 0000060b: <LoadConstTrue>: <Reg8: 5>
==> 0000060d: <Jmp>: <Addr8: 97>  # Address: 0000066e
==> 0000060f: <GetById>: <Reg8: 27, Reg8: 15, UInt8: 36, string_id: 57217>  # String: 'uploadInstructions' (Identifier)
==> 00000615: <LoadConstString>: <Reg8: 21, string_id: 21274>  # String: 'Tap here to contact the investigator for instructions on how to upload it.' (String)
==> 00000619: <JmpFalse>: <Addr8: 31, Reg8: 27>  # Address: 00000638
==> 0000061c: <GetByIdShort>: <Reg8: 27, Reg8: 14, UInt8: 37, string_id: 237>  # String: 'trim' (Identifier)
==> 00000621: <GetById>: <Reg8: 15, Reg8: 15, UInt8: 36, string_id: 57217>  # String: 'uploadInstructions' (Identifier)
==> 00000627: <LoadConstUInt8>: <Reg8: 0, UInt8: 200>
==> 0000062a: <Call3>: <Reg8: 27, Reg8: 27, Reg8: 4, Reg8: 15, Reg8: 0>
==> 00000630: <LoadConstString>: <Reg8: 15, string_id: 17184>  # String: "It should be uploaded following the investigator's instructions: " (String)
==> 00000634: <Add>: <Reg8: 21, Reg8: 15, Reg8: 27>
==> 00000638: <NewObjectWithBufferLong>: <Reg8: 15, UInt32: 3242, UInt32: 175327>  # Object: {'key': 'study', 'title': null, 'message': null, 'onPress': null}
==> 00000642: <LoadFromEnvironment>: <Reg8: 27, Reg8: 20, UInt8: 28>
==> 00000646: <GetByIdShort>: <Reg8: 32, Reg8: 27, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 0000064b: <GetByIdShort>: <Reg8: 30, Reg8: 32, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000650: <LoadConstString>: <Reg8: 27, string_id: 17785>  # String: 'detailsScreen.hintBar.partOfStudy' (String)
==> 00000654: <Call2>: <Reg8: 27, Reg8: 30, Reg8: 32, Reg8: 27>
==> 00000659: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 27, UInt8: 1>
==> 0000065d: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 21, UInt8: 2>
==> 00000661: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 17, UInt8: 3>
==> 00000665: <Mov>: <Reg8: 18, Reg8: 15>
==> 00000668: <LoadConstUndefined>: <Reg8: 16>
==> 0000066a: <LoadConstFalse>: <Reg8: 41>
==> 0000066c: <LoadConstFalse>: <Reg8: 5>
==> 0000066e: <Mov>: <Reg8: 46, Reg8: 31>
==> 00000671: <JmpTrue>: <Addr8: 26, Reg8: 46>  # Address: 0000068b
==> 00000674: <LoadFromEnvironment>: <Reg8: 15, Reg8: 20, UInt8: 28>
==> 00000678: <GetByIdShort>: <Reg8: 21, Reg8: 15, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 0000067d: <GetByIdShort>: <Reg8: 17, Reg8: 21, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000682: <LoadConstString>: <Reg8: 15, string_id: 17557>  # String: 'detailsScreen.untitledRecording' (String)
==> 00000686: <Call2>: <Reg8: 46, Reg8: 17, Reg8: 21, Reg8: 15>
==> 0000068b: <StoreToEnvironment>: <Reg8: 39, UInt8: 13, Reg8: 46>
==> 0000068f: <GetById>: <Reg8: 15, Reg8: 14, UInt8: 38, string_id: 48764>  # String: 'toDateString' (Identifier)
==> 00000695: <GetGlobalObject>: <Reg8: 14>
==> 00000697: <TryGetById>: <Reg8: 14, Reg8: 14, UInt8: 30, string_id: 13>  # String: 'Date' (Identifier)
==> 0000069d: <CreateThisForNew>: <Reg8: 17, Reg8: 14, UInt8: 39>
==> 000006a1: <Mov>: <Reg8: 53, Reg8: 17>
==> 000006a4: <Mov>: <Reg8: 52, Reg8: 19>
==> 000006a7: <Construct>: <Reg8: 14, Reg8: 14, UInt8: 2>
==> 000006ab: <LoadConstTrue>: <Reg8: 6>
==> 000006ad: <SelectObject>: <Reg8: 14, Reg8: 17, Reg8: 14>
==> 000006b1: <Call3>: <Reg8: 37, Reg8: 15, Reg8: 4, Reg8: 14, Reg8: 6>
==> 000006b7: <Eq>: <Reg8: 6, Reg8: 13, Reg8: 3>
==> 000006bb: <LoadConstUndefined>: <Reg8: 17>
==> 000006bd: <JmpTrue>: <Addr8: 24, Reg8: 6>  # Address: 000006d5
==> 000006c0: <GetById>: <Reg8: 13, Reg8: 13, UInt8: 40, string_id: 41971>  # String: 'stream' (Identifier)
==> 000006c6: <Eq>: <Reg8: 6, Reg8: 13, Reg8: 3>
==> 000006ca: <LoadConstUndefined>: <Reg8: 17>
==> 000006cc: <JmpTrue>: <Addr8: 9, Reg8: 6>  # Address: 000006d5
==> 000006cf: <GetById>: <Reg8: 17, Reg8: 13, UInt8: 41, string_id: 41479>  # String: 'sessionId' (Identifier)
==> 000006d5: <StoreToEnvironment>: <Reg8: 39, UInt8: 14, Reg8: 17>
==> 000006d9: <JNotEqualLong>: <Addr32: 150, Reg8: 16, Reg8: 3>  # Address: 0000076f
==> 000006e0: <LoadFromEnvironment>: <Reg8: 13, Reg8: 20, UInt8: 30>
==> 000006e4: <GetByIdShort>: <Reg8: 15, Reg8: 13, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 000006e9: <GetById>: <Reg8: 14, Reg8: 12, UInt8: 42, string_id: 58893>  # String: 'HintBarStack' (Identifier)
==> 000006ef: <NewObjectWithBuffer>: <Reg8: 13, UInt16: 3245, UInt16: 44166>  # Object: {'accentColor': null, 'bars': null}
==> 000006f5: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 23, UInt8: 0>
==> 000006f9: <NewArray>: <Reg8: 19, UInt16: 2>
==> 000006fd: <DefineOwnInDenseArray>: <Reg8: 19, Reg8: 18, UInt8: 0>
==> 00000701: <Neq>: <Reg8: 6, Reg8: 17, Reg8: 3>
==> 00000705: <LoadConstNull>: <Reg8: 17>
==> 00000707: <JmpFalse>: <Addr8: 75, Reg8: 6>  # Address: 00000752
==> 0000070a: <NewObjectWithBufferLong>: <Reg8: 18, UInt32: 3254, UInt32: 175371>  # Object: {'key': 'stream', 'icon': 'radio', 'title': null, 'message': null, 'onPress': null}
==> 00000714: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 28>
==> 00000718: <GetByIdShort>: <Reg8: 32, Reg8: 21, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 0000071d: <GetByIdShort>: <Reg8: 30, Reg8: 32, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000722: <LoadConstString>: <Reg8: 27, string_id: 25495>  # String: 'stream.title' (String)
==> 00000726: <Call2>: <Reg8: 27, Reg8: 30, Reg8: 32, Reg8: 27>
==> 0000072b: <PutOwnBySlotIdx>: <Reg8: 18, Reg8: 27, UInt8: 2>
==> 0000072f: <GetByIdShort>: <Reg8: 30, Reg8: 21, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000734: <GetByIdShort>: <Reg8: 27, Reg8: 30, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000739: <LoadConstString>: <Reg8: 21, string_id: 14220>  # String: 'stream.tapToManage' (String)
==> 0000073d: <Call2>: <Reg8: 21, Reg8: 27, Reg8: 30, Reg8: 21>
==> 00000742: <PutOwnBySlotIdx>: <Reg8: 18, Reg8: 21, UInt8: 3>
==> 00000746: <CreateClosure>: <Reg8: 21, Reg8: 39, function_id: 28286>  # Function: [#28286 onPress of 92 bytes]: 1 params @ offset 0x0079bc7a
==> 0000074b: <PutOwnBySlotIdx>: <Reg8: 18, Reg8: 21, UInt8: 4>
==> 0000074f: <Mov>: <Reg8: 17, Reg8: 18>
==> 00000752: <DefineOwnInDenseArray>: <Reg8: 19, Reg8: 17, UInt8: 1>
==> 00000756: <GetByIdShort>: <Reg8: 18, Reg8: 19, UInt8: 43, string_id: 122>  # String: 'filter' (Identifier)
==> 0000075b: <CreateClosure>: <Reg8: 17, Reg8: 4, function_id: 28287>  # Function: [#28287  of 11 bytes]: 2 params @ offset 0x006f18ec
==> 00000760: <Call2>: <Reg8: 17, Reg8: 18, Reg8: 19, Reg8: 17>
==> 00000765: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 17, UInt8: 1>
==> 00000769: <Call3>: <Reg8: 16, Reg8: 15, Reg8: 4, Reg8: 14, Reg8: 13>
==> 0000076f: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 30>
==> 00000773: <GetByIdShort>: <Reg8: 14, Reg8: 21, UInt8: 44, string_id: 183>  # String: 'jsxs' (Identifier)
==> 00000778: <GetById>: <Reg8: 13, Reg8: 21, UInt8: 45, string_id: 42408>  # String: 'Fragment' (Identifier)
==> 0000077e: <NewArray>: <Reg8: 15, UInt16: 2>
==> 00000782: <DefineOwnInDenseArray>: <Reg8: 15, Reg8: 16, UInt8: 0>
==> 00000786: <GetByIdShort>: <Reg8: 18, Reg8: 21, UInt8: 44, string_id: 183>  # String: 'jsxs' (Identifier)
==> 0000078b: <LoadFromEnvironment>: <Reg8: 30, Reg8: 20, UInt8: 10>
==> 0000078f: <GetById>: <Reg8: 17, Reg8: 30, UInt8: 46, string_id: 46579>  # String: 'ScrollView' (Identifier)
==> 00000795: <NewObjectWithBufferLong>: <Reg8: 16, UInt32: 3212, UInt32: 144279>  # Object: {'keyboardShouldPersistTaps': 'always', 'style': null, 'contentContainerStyle': null, 'taps': true, 'children': null}
==> 0000079f: <NewObjectWithBufferLong>: <Reg8: 19, UInt32: 226, UInt32: 127840>  # Object: {'backgroundColor': 'white'}
==> 000007a9: <PutOwnBySlotIdx>: <Reg8: 16, Reg8: 19, UInt8: 1>
==> 000007ad: <NewObjectWithBuffer>: <Reg8: 19, UInt16: 1259, UInt16: 62655>  # Object: {'paddingBottom': 20}
==> 000007b3: <Mov>: <Reg8: 52, Reg8: 19>
==> 000007b6: <Mov>: <Reg8: 51, Reg8: 22>
==> 000007b9: <CallBuiltin>: <Reg8: 22, UInt8: 46, UInt8: 3>  # Built-in function: [#46 copyDataProperties]
==> 000007bd: <PutOwnBySlotIdx>: <Reg8: 16, Reg8: 19, UInt8: 2>
==> 000007c1: <GetByIdShort>: <Reg8: 27, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 000007c6: <LoadFromEnvironment>: <Reg8: 19, Reg8: 20, UInt8: 17>
==> 000007ca: <GetById>: <Reg8: 22, Reg8: 19, UInt8: 47, string_id: 52986>  # String: 'Prompt' (Identifier)
==> 000007d0: <NewObjectWithBuffer>: <Reg8: 19, UInt16: 3214, UInt16: 43658>  # Object: {'title': null, 'defaultValue': null, 'isVisible': null, 'setDialog': null, 'onSubmit': null, 'primaryColor': null}
==> 000007d6: <LoadFromEnvironment>: <Reg8: 38, Reg8: 20, UInt8: 28>
==> 000007da: <GetByIdShort>: <Reg8: 40, Reg8: 38, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 000007df: <GetByIdShort>: <Reg8: 34, Reg8: 40, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 000007e4: <LoadConstString>: <Reg8: 32, string_id: 17363>  # String: 'detailsScreen.renameRecording' (String)
==> 000007e8: <Call2>: <Reg8: 32, Reg8: 34, Reg8: 40, Reg8: 32>
==> 000007ed: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 32, UInt8: 0>
==> 000007f1: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 31, UInt8: 1>
==> 000007f5: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 29, UInt8: 2>
==> 000007f9: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 28, UInt8: 3>
==> 000007fd: <CreateClosure>: <Reg8: 28, Reg8: 39, function_id: 28288>  # Function: [#28288 onSubmit of 31 bytes]: 2 params @ offset 0x0079bcd6
==> 00000802: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 28, UInt8: 4>
==> 00000806: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 23, UInt8: 5>
==> 0000080a: <Call3>: <Reg8: 22, Reg8: 27, Reg8: 4, Reg8: 22, Reg8: 19>
==> 00000810: <NewArray>: <Reg8: 19, UInt16: 3>
==> 00000814: <DefineOwnInDenseArray>: <Reg8: 19, Reg8: 22, UInt8: 0>
==> 00000818: <GetByIdShort>: <Reg8: 28, Reg8: 21, UInt8: 44, string_id: 183>  # String: 'jsxs' (Identifier)
==> 0000081d: <GetByIdShort>: <Reg8: 27, Reg8: 30, UInt8: 48, string_id: 60>  # String: 'View' (Identifier)
==> 00000822: <NewObjectWithBuffer>: <Reg8: 22, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000828: <NewObjectWithBufferLong>: <Reg8: 29, UInt32: 3246, UInt32: 65956>  # Object: {'borderBottomWidth': 1, 'borderBottomColor': null, 'paddingBottom': 15}
==> 00000832: <LoadFromEnvironment>: <Reg8: 43, Reg8: 20, UInt8: 16>
==> 00000836: <GetByIdShort>: <Reg8: 31, Reg8: 43, UInt8: 49, string_id: 88>  # String: 'default' (Identifier)
==> 0000083b: <GetById>: <Reg8: 31, Reg8: 31, UInt8: 50, string_id: 62583>  # String: 'grey5' (Identifier)
==> 00000841: <PutOwnBySlotIdx>: <Reg8: 29, Reg8: 31, UInt8: 1>
==> 00000845: <PutOwnBySlotIdx>: <Reg8: 22, Reg8: 29, UInt8: 0>
==> 00000849: <GetByIdShort>: <Reg8: 32, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000084e: <GetByIdShort>: <Reg8: 31, Reg8: 30, UInt8: 48, string_id: 60>  # String: 'View' (Identifier)
==> 00000853: <NewObjectWithBuffer>: <Reg8: 29, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000859: <NewObjectWithBufferLong>: <Reg8: 34, UInt32: 3247, UInt32: 82459>  # Object: {'justifyContent': 'center', 'alignItems': 'center', 'flex': 1}
==> 00000863: <PutOwnBySlotIdx>: <Reg8: 29, Reg8: 34, UInt8: 0>
==> 00000867: <GetByIdShort>: <Reg8: 45, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000086c: <LoadFromEnvironment>: <Reg8: 34, Reg8: 20, UInt8: 14>
==> 00000870: <GetByIdShort>: <Reg8: 40, Reg8: 34, UInt8: 49, string_id: 88>  # String: 'default' (Identifier)
==> 00000875: <NewObjectWithBufferLong>: <Reg8: 34, UInt32: 3216, UInt32: 77676>  # Object: {'style': null, 'duration': 10000, 'loop': true, 'bounce': true, 'repeatSpacer': 50, 'marqueeDelay': 500, 'children': null}
==> 0000087f: <NewObjectWithBufferLong>: <Reg8: 47, UInt32: 3248, UInt32: 144794>  # Object: {'fontSize': 30, 'color': null, 'paddingTop': 30, 'fontFamily': null}
==> 00000889: <PutOwnBySlotIdx>: <Reg8: 47, Reg8: 23, UInt8: 1>
==> 0000088d: <GetByIdShort>: <Reg8: 48, Reg8: 43, UInt8: 49, string_id: 88>  # String: 'default' (Identifier)
==> 00000892: <GetByIdShort>: <Reg8: 48, Reg8: 48, UInt8: 51, string_id: 93>  # String: 'boldFont' (Identifier)
==> 00000897: <PutOwnBySlotIdx>: <Reg8: 47, Reg8: 48, UInt8: 3>
==> 0000089b: <PutOwnBySlotIdx>: <Reg8: 34, Reg8: 47, UInt8: 0>
==> 0000089f: <PutOwnBySlotIdx>: <Reg8: 34, Reg8: 46, UInt8: 6>
==> 000008a3: <Call3>: <Reg8: 34, Reg8: 45, Reg8: 4, Reg8: 40, Reg8: 34>
==> 000008a9: <PutOwnBySlotIdx>: <Reg8: 29, Reg8: 34, UInt8: 1>
==> 000008ad: <Call3>: <Reg8: 31, Reg8: 32, Reg8: 4, Reg8: 31, Reg8: 29>
==> 000008b3: <NewArray>: <Reg8: 29, UInt16: 6>
==> 000008b7: <DefineOwnInDenseArray>: <Reg8: 29, Reg8: 31, UInt8: 0>
==> 000008bb: <GetByIdShort>: <Reg8: 34, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 000008c0: <GetByIdShort>: <Reg8: 32, Reg8: 30, UInt8: 52, string_id: 56>  # String: 'Text' (Identifier)
==> 000008c5: <NewObjectWithBuffer>: <Reg8: 31, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 000008cb: <NewObjectWithBufferLong>: <Reg8: 40, UInt32: 3249, UInt32: 175334>  # Object: {'fontSize': 20, 'textAlign': 'center', 'color': null, 'marginVertical': 10, 'fontFamily': null}
==> 000008d5: <GetByIdShort>: <Reg8: 45, Reg8: 43, UInt8: 49, string_id: 88>  # String: 'default' (Identifier)
==> 000008da: <GetByIdShort>: <Reg8: 45, Reg8: 45, UInt8: 53, string_id: 164>  # String: 'grey3' (Identifier)
==> 000008df: <PutOwnBySlotIdx>: <Reg8: 40, Reg8: 45, UInt8: 2>
==> 000008e3: <GetByIdShort>: <Reg8: 45, Reg8: 43, UInt8: 49, string_id: 88>  # String: 'default' (Identifier)
==> 000008e8: <GetByIdShort>: <Reg8: 45, Reg8: 45, UInt8: 54, string_id: 220>  # String: 'regularFont' (Identifier)
==> 000008ed: <PutOwnBySlotIdx>: <Reg8: 40, Reg8: 45, UInt8: 4>
==> 000008f1: <PutOwnBySlotIdx>: <Reg8: 31, Reg8: 40, UInt8: 0>
==> 000008f5: <PutOwnBySlotIdx>: <Reg8: 31, Reg8: 37, UInt8: 1>
==> 000008f9: <Call3>: <Reg8: 31, Reg8: 34, Reg8: 4, Reg8: 32, Reg8: 31>
==> 000008ff: <DefineOwnInDenseArray>: <Reg8: 29, Reg8: 31, UInt8: 1>
==> 00000903: <GetById>: <Reg8: 32, Reg8: 12, UInt8: 55, string_id: 46416>  # String: 'renderIf' (Identifier)
==> 00000909: <GetByIdShort>: <Reg8: 37, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000090e: <GetByIdShort>: <Reg8: 34, Reg8: 30, UInt8: 52, string_id: 56>  # String: 'Text' (Identifier)
==> 00000913: <NewObjectWithBuffer>: <Reg8: 31, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000919: <NewObjectWithBufferLong>: <Reg8: 40, UInt32: 3250, UInt32: 166240>  # Object: {'fontSize': 15, 'textAlign': 'center', 'color': null, 'marginHorizontal': 20, 'fontFamily': null}
==> 00000923: <GetByIdShort>: <Reg8: 45, Reg8: 43, UInt8: 49, string_id: 88>  # String: 'default' (Identifier)
==> 00000928: <GetByIdShort>: <Reg8: 45, Reg8: 45, UInt8: 53, string_id: 164>  # String: 'grey3' (Identifier)
==> 0000092d: <PutOwnBySlotIdx>: <Reg8: 40, Reg8: 45, UInt8: 2>
==> 00000931: <GetByIdShort>: <Reg8: 43, Reg8: 43, UInt8: 49, string_id: 88>  # String: 'default' (Identifier)
==> 00000936: <GetByIdShort>: <Reg8: 43, Reg8: 43, UInt8: 54, string_id: 220>  # String: 'regularFont' (Identifier)
==> 0000093b: <PutOwnBySlotIdx>: <Reg8: 40, Reg8: 43, UInt8: 4>
==> 0000093f: <PutOwnBySlotIdx>: <Reg8: 31, Reg8: 40, UInt8: 0>
==> 00000943: <Call3>: <Reg8: 31, Reg8: 37, Reg8: 4, Reg8: 34, Reg8: 31>
==> 00000949: <Call3>: <Reg8: 31, Reg8: 32, Reg8: 4, Reg8: 3, Reg8: 31>
==> 0000094f: <DefineOwnInDenseArray>: <Reg8: 29, Reg8: 31, UInt8: 2>
==> 00000953: <GetByIdShort>: <Reg8: 34, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000958: <LoadFromEnvironment>: <Reg8: 32, Reg8: 20, UInt8: 49>
==> 0000095c: <NewObjectWithBuffer>: <Reg8: 31, UInt16: 3218, UInt16: 12859>  # Object: {'tags': null}
==> 00000962: <PutOwnBySlotIdx>: <Reg8: 31, Reg8: 36, UInt8: 0>
==> 00000966: <Call3>: <Reg8: 31, Reg8: 34, Reg8: 4, Reg8: 32, Reg8: 31>
==> 0000096c: <DefineOwnInDenseArray>: <Reg8: 29, Reg8: 31, UInt8: 3>
==> 00000970: <GetByIdShort>: <Reg8: 32, Reg8: 21, UInt8: 44, string_id: 183>  # String: 'jsxs' (Identifier)
==> 00000975: <GetById>: <Reg8: 31, Reg8: 30, UInt8: 46, string_id: 46579>  # String: 'ScrollView' (Identifier)
==> 0000097b: <NewObjectWithBufferLong>: <Reg8: 30, UInt32: 3251, UInt32: 71538>  # Object: {'horizontal': true, 'showsHorizontalScrollIndicator': false, 'contentContainerStyle': null, 'children': null}
==> 00000985: <NewObjectWithBufferLong>: <Reg8: 34, UInt32: 3252, UInt32: 175349>  # Object: {'flexDirection': 'row', 'justifyContent': 'center', 'flexGrow': 1, 'marginVertical': 10}
==> 0000098f: <PutOwnBySlotIdx>: <Reg8: 30, Reg8: 34, UInt8: 2>
==> 00000993: <GetByIdShort>: <Reg8: 36, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000998: <LoadFromEnvironment>: <Reg8: 37, Reg8: 20, UInt8: 34>
==> 0000099c: <NewObjectWithBufferLong>: <Reg8: 34, UInt32: 3253, UInt32: 175363>  # Object: {'iconName': 'create', 'onPress': null, 'text': null, 'accentColor': null}
==> 000009a6: <CreateClosure>: <Reg8: 40, Reg8: 39, function_id: 28289>  # Function: [#28289 onPress of 18 bytes]: 1 params @ offset 0x0079bcf5
==> 000009ab: <PutOwnBySlotIdx>: <Reg8: 34, Reg8: 40, UInt8: 1>
==> 000009af: <GetByIdShort>: <Reg8: 45, Reg8: 38, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 000009b4: <GetByIdShort>: <Reg8: 43, Reg8: 45, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 000009b9: <LoadConstString>: <Reg8: 40, string_id: 24633>  # String: 'detailsScreen.buttons.rename' (String)
==> 000009bd: <Call2>: <Reg8: 40, Reg8: 43, Reg8: 45, Reg8: 40>
==> 000009c2: <PutOwnBySlotIdx>: <Reg8: 34, Reg8: 40, UInt8: 2>
==> 000009c6: <PutOwnBySlotIdx>: <Reg8: 34, Reg8: 23, UInt8: 3>
==> 000009ca: <Call3>: <Reg8: 36, Reg8: 36, Reg8: 4, Reg8: 37, Reg8: 34>
==> 000009d0: <NewArray>: <Reg8: 34, UInt16: 5>
==> 000009d4: <DefineOwnInDenseArray>: <Reg8: 34, Reg8: 36, UInt8: 0>
==> 000009d8: <GetByIdShort>: <Reg8: 40, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 000009dd: <NewObjectWithBufferLong>: <Reg8: 36, UInt32: 3253, UInt32: 175367>  # Object: {'iconName': 'pricetag', 'onPress': null, 'text': null, 'accentColor': null}
==> 000009e7: <CreateClosure>: <Reg8: 43, Reg8: 39, function_id: 28290>  # Function: [#28290 onPress of 39 bytes]: 1 params @ offset 0x0079bd07
==> 000009ec: <PutOwnBySlotIdx>: <Reg8: 36, Reg8: 43, UInt8: 1>
==> 000009f0: <GetByIdShort>: <Reg8: 46, Reg8: 38, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 000009f5: <GetByIdShort>: <Reg8: 45, Reg8: 46, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 000009fa: <LoadConstString>: <Reg8: 43, string_id: 24544>  # String: 'common.tags' (String)
==> 000009fe: <Call2>: <Reg8: 43, Reg8: 45, Reg8: 46, Reg8: 43>
==> 00000a03: <PutOwnBySlotIdx>: <Reg8: 36, Reg8: 43, UInt8: 2>
==> 00000a07: <PutOwnBySlotIdx>: <Reg8: 36, Reg8: 23, UInt8: 3>
==> 00000a0b: <Call3>: <Reg8: 36, Reg8: 40, Reg8: 4, Reg8: 37, Reg8: 36>
==> 00000a11: <DefineOwnInDenseArray>: <Reg8: 34, Reg8: 36, UInt8: 1>
==> 00000a15: <GetByIdShort>: <Reg8: 36, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000a1a: <LoadConstString>: <Reg8: 40, string_id: 61488>  # String: 'arrow-redo' (Identifier)
==> 00000a1e: <JmpFalse>: <Addr8: 7, Reg8: 35>  # Address: 00000a25
==> 00000a21: <LoadConstString>: <Reg8: 40, string_id: 41346>  # String: 'loading' (Identifier)
==> 00000a25: <NewObjectWithBuffer>: <Reg8: 35, UInt16: 3253, UInt16: 44029>  # Object: {'iconName': null, 'onPress': null, 'text': null, 'accentColor': null}
==> 00000a2b: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 40, UInt8: 0>
==> 00000a2f: <CreateClosure>: <Reg8: 40, Reg8: 39, function_id: 28291>  # Function: [#28291 onPress of 178 bytes]: 1 params @ offset 0x0079bd2e
==> 00000a34: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 40, UInt8: 1>
==> 00000a38: <GetByIdShort>: <Reg8: 45, Reg8: 38, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000a3d: <GetByIdShort>: <Reg8: 43, Reg8: 45, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000a42: <LoadConstString>: <Reg8: 40, string_id: 24538>  # String: 'common.export' (String)
==> 00000a46: <Call2>: <Reg8: 40, Reg8: 43, Reg8: 45, Reg8: 40>
==> 00000a4b: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 40, UInt8: 2>
==> 00000a4f: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 23, UInt8: 3>
==> 00000a53: <Call3>: <Reg8: 35, Reg8: 36, Reg8: 4, Reg8: 37, Reg8: 35>
==> 00000a59: <DefineOwnInDenseArray>: <Reg8: 34, Reg8: 35, UInt8: 2>
==> 00000a5d: <GetById>: <Reg8: 36, Reg8: 12, UInt8: 55, string_id: 46416>  # String: 'renderIf' (Identifier)
==> 00000a63: <GetByIdShort>: <Reg8: 40, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000a68: <LoadConstString>: <Reg8: 43, string_id: 62387>  # String: 'cloud-upload' (Identifier)
==> 00000a6c: <JmpFalse>: <Addr8: 7, Reg8: 42>  # Address: 00000a73
==> 00000a6f: <LoadConstString>: <Reg8: 43, string_id: 41346>  # String: 'loading' (Identifier)
==> 00000a73: <NewObjectWithBuffer>: <Reg8: 35, UInt16: 3255, UInt16: 44368>  # Object: {'iconName': null, 'onPress': null, 'text': null, 'accentColor': null, 'disabled': null}
==> 00000a79: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 43, UInt8: 0>
==> 00000a7d: <CreateClosure>: <Reg8: 43, Reg8: 39, function_id: 28292>  # Function: [#28292 onPress of 341 bytes]: 1 params @ offset 0x0079bde0
==> 00000a82: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 43, UInt8: 1>
==> 00000a86: <JmpTrue>: <Addr8: 24, Reg8: 42>  # Address: 00000a9e
==> 00000a89: <GetByIdShort>: <Reg8: 46, Reg8: 38, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000a8e: <GetByIdShort>: <Reg8: 45, Reg8: 46, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000a93: <LoadConstString>: <Reg8: 43, string_id: 10975>  # String: 'detailsScreen.buttons.upload' (String)
==> 00000a97: <Call2>: <Reg8: 43, Reg8: 45, Reg8: 46, Reg8: 43>
==> 00000a9c: <Jmp>: <Addr8: 28>  # Address: 00000ab8
==> 00000a9e: <LoadConstUInt8>: <Reg8: 0, UInt8: 100>
==> 00000aa1: <Mul>: <Reg8: 0, Reg8: 44, Reg8: 0>
==> 00000aa5: <GetById>: <Reg8: 44, Reg8: 0, UInt8: 26, string_id: 44249>  # String: 'toFixed' (Identifier)
==> 00000aab: <Call2>: <Reg8: 45, Reg8: 44, Reg8: 0, Reg8: 1>
==> 00000ab0: <LoadConstString>: <Reg8: 44, string_id: 41825>  # String: '%' (Identifier)
==> 00000ab4: <Add>: <Reg8: 43, Reg8: 45, Reg8: 44>
==> 00000ab8: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 43, UInt8: 2>
==> 00000abc: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 23, UInt8: 3>
==> 00000ac0: <JmpTrue>: <Addr8: 6, Reg8: 41>  # Address: 00000ac6
==> 00000ac3: <Mov>: <Reg8: 41, Reg8: 42>
==> 00000ac6: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 41, UInt8: 4>
==> 00000aca: <Call3>: <Reg8: 35, Reg8: 40, Reg8: 4, Reg8: 37, Reg8: 35>
==> 00000ad0: <Call3>: <Reg8: 35, Reg8: 36, Reg8: 4, Reg8: 5, Reg8: 35>
==> 00000ad6: <DefineOwnInDenseArray>: <Reg8: 34, Reg8: 35, UInt8: 3>
==> 00000ada: <GetByIdShort>: <Reg8: 36, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000adf: <NewObjectWithBufferLong>: <Reg8: 35, UInt32: 3253, UInt32: 175377>  # Object: {'iconName': 'trash', 'onPress': null, 'text': null, 'accentColor': null}
==> 00000ae9: <CreateClosure>: <Reg8: 39, Reg8: 39, function_id: 28293>  # Function: [#28293 onPress of 293 bytes]: 1 params @ offset 0x0079bf35
==> 00000aee: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 39, UInt8: 1>
==> 00000af2: <GetByIdShort>: <Reg8: 40, Reg8: 38, UInt8: 21, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000af7: <GetByIdShort>: <Reg8: 39, Reg8: 40, UInt8: 22, string_id: 2>  # String: 't' (Identifier)
==> 00000afc: <LoadConstString>: <Reg8: 38, string_id: 24534>  # String: 'common.delete' (String)
==> 00000b00: <Call2>: <Reg8: 38, Reg8: 39, Reg8: 40, Reg8: 38>
==> 00000b05: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 38, UInt8: 2>
==> 00000b09: <PutOwnBySlotIdx>: <Reg8: 35, Reg8: 23, UInt8: 3>
==> 00000b0d: <Call3>: <Reg8: 35, Reg8: 36, Reg8: 4, Reg8: 37, Reg8: 35>
==> 00000b13: <DefineOwnInDenseArray>: <Reg8: 34, Reg8: 35, UInt8: 4>
==> 00000b17: <PutOwnBySlotIdx>: <Reg8: 30, Reg8: 34, UInt8: 3>
==> 00000b1b: <Call3>: <Reg8: 30, Reg8: 32, Reg8: 4, Reg8: 31, Reg8: 30>
==> 00000b21: <DefineOwnInDenseArray>: <Reg8: 29, Reg8: 30, UInt8: 4>
==> 00000b25: <Mov>: <Reg8: 30, Reg8: 33>
==> 00000b28: <JmpFalse>: <Addr8: 48, Reg8: 30>  # Address: 00000b58
==> 00000b2b: <GetByIdShort>: <Reg8: 32, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000b30: <GetById>: <Reg8: 31, Reg8: 12, UInt8: 56, string_id: 51637>  # String: 'CalloutBox' (Identifier)
==> 00000b36: <NewObjectWithBufferLong>: <Reg8: 12, UInt32: 3256, UInt32: 175383>  # Object: {'icon': 'warning', 'text': null, 'style': null}
==> 00000b40: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 33, UInt8: 1>
==> 00000b44: <NewObjectWithBufferLong>: <Reg8: 33, UInt32: 3257, UInt32: 131873>  # Object: {'marginHorizontal': 20, 'marginBottom': 5}
==> 00000b4e: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 33, UInt8: 2>
==> 00000b52: <Call3>: <Reg8: 30, Reg8: 32, Reg8: 4, Reg8: 31, Reg8: 12>
==> 00000b58: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 1807, UInt16: 12859>  # Object: {'children': null}
==> 00000b5e: <DefineOwnInDenseArray>: <Reg8: 29, Reg8: 30, UInt8: 5>
==> 00000b62: <PutOwnBySlotIdx>: <Reg8: 22, Reg8: 29, UInt8: 1>
==> 00000b66: <Call3>: <Reg8: 22, Reg8: 28, Reg8: 4, Reg8: 27, Reg8: 22>
==> 00000b6c: <DefineOwnInDenseArray>: <Reg8: 19, Reg8: 22, UInt8: 1>
==> 00000b70: <GetByIdShort>: <Reg8: 22, Reg8: 21, UInt8: 24, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000b75: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 47>
==> 00000b79: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 3258, UInt16: 44029>  # Object: {'files': null, 'path': null, 'navigation': null, 'accentColor': null}
==> 00000b7f: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 26, UInt8: 0>
==> 00000b83: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 25, UInt8: 1>
==> 00000b87: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 24, UInt8: 2>
==> 00000b8b: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 23, UInt8: 3>
==> 00000b8f: <Call3>: <Reg8: 20, Reg8: 22, Reg8: 4, Reg8: 21, Reg8: 20>
==> 00000b95: <DefineOwnInDenseArray>: <Reg8: 19, Reg8: 20, UInt8: 2>
==> 00000b99: <PutOwnBySlotIdx>: <Reg8: 16, Reg8: 19, UInt8: 4>
==> 00000b9d: <Call3>: <Reg8: 16, Reg8: 18, Reg8: 4, Reg8: 17, Reg8: 16>
==> 00000ba3: <DefineOwnInDenseArray>: <Reg8: 15, Reg8: 16, UInt8: 1>
==> 00000ba7: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 15, UInt8: 0>
==> 00000bab: <Call3>: <Reg8: 12, Reg8: 14, Reg8: 4, Reg8: 13, Reg8: 12>
==> 00000bb1: <Ret>: <Reg8: 12>
==> 00000bb3: <Ret>: <Reg8: 3>


===============

~~~

### Function #18372

Parser record: => [Function #18372 RawDataView of 420 bytes]: 2 params @ offset 0x0063dcb5

CreateClosure/CreateGenerator function references:
- line 719997: function #28294 — ==> 0000003d: <CreateClosure>: <Reg8: 4, Reg8: 1, function_id: 28294>  # Function: [#28294  of 35 bytes]: 2 params @ offset 0x0079c05a
- line 720037: function #28295 — ==> 000000cb: <CreateClosure>: <Reg8: 4, Reg8: 6, function_id: 28295>  # Function: [#28295  of 108 bytes]: 1 params @ offset 0x0079c07d
- line 720043: function #28296 — ==> 000000ea: <CreateClosure>: <Reg8: 6, Reg8: 6, function_id: 28296>  # Function: [#28296  of 98 bytes]: 3 params @ offset 0x0079c0e9

~~~text
=> [Function #18372 "RawDataView" of 420 bytes]: 2 params, frame size=32, strict=1, exc handler=0, debug info=0  @ offset 0x0063dcb5

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 6, UInt8: 4>
==> 00000003: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 00000006: <GetById>: <Reg8: 7, Reg8: 3, UInt8: 0, string_id: 42359>  # String: 'files' (Identifier)
==> 0000000c: <GetByIdShort>: <Reg8: 12, Reg8: 3, UInt8: 1, string_id: 106>  # String: 'path' (Identifier)
==> 00000011: <StoreToEnvironment>: <Reg8: 6, UInt8: 0, Reg8: 12>
==> 00000015: <GetByIdShort>: <Reg8: 11, Reg8: 3, UInt8: 2, string_id: 195>  # String: 'navigation' (Identifier)
==> 0000001a: <StoreToEnvironment>: <Reg8: 6, UInt8: 1, Reg8: 11>
==> 0000001e: <GetByIdShort>: <Reg8: 10, Reg8: 3, UInt8: 3, string_id: 70>  # String: 'accentColor' (Identifier)
==> 00000023: <LoadConstUndefined>: <Reg8: 1>
==> 00000025: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 2, Reg8: 1>
==> 00000029: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 3, Reg8: 1>
==> 0000002d: <LoadConstNull>: <Reg8: 0>
==> 0000002f: <Eq>: <Reg8: 0, Reg8: 7, Reg8: 0>
==> 00000033: <LoadConstUndefined>: <Reg8: 3>
==> 00000035: <JmpTrue>: <Addr8: 18, Reg8: 0>  # Address: 00000047
==> 00000038: <GetByIdShort>: <Reg8: 5, Reg8: 7, UInt8: 4, string_id: 122>  # String: 'filter' (Identifier)
==> 0000003d: <CreateClosure>: <Reg8: 4, Reg8: 1, function_id: 28294>  # Function: [#28294  of 35 bytes]: 2 params @ offset 0x0079c05a
==> 00000042: <Call2>: <Reg8: 3, Reg8: 5, Reg8: 7, Reg8: 4>
==> 00000047: <JmpTrue>: <Addr8: 7, Reg8: 3>  # Address: 0000004e
==> 0000004a: <NewArray>: <Reg8: 3, UInt16: 0>
==> 0000004e: <GetParentEnvironment>: <Reg8: 7, UInt8: 0>
==> 00000051: <LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 9>
==> 00000055: <GetByIdShort>: <Reg8: 5, Reg8: 9, UInt8: 5, string_id: 245>  # String: 'useState' (Identifier)
==> 0000005a: <GetGlobalObject>: <Reg8: 4>
==> 0000005c: <TryGetById>: <Reg8: 4, Reg8: 4, UInt8: 6, string_id: 50>  # String: 'Set' (Identifier)
==> 00000062: <CreateThisForNew>: <Reg8: 8, Reg8: 4, UInt8: 7>
==> 00000066: <Mov>: <Reg8: 24, Reg8: 8>
==> 00000069: <Construct>: <Reg8: 4, Reg8: 4, UInt8: 1>
==> 0000006d: <SelectObject>: <Reg8: 4, Reg8: 8, Reg8: 4>
==> 00000071: <Call2>: <Reg8: 5, Reg8: 5, Reg8: 9, Reg8: 4>
==> 00000076: <Mov>: <Reg8: 8, Reg8: 5>
==> 00000079: <IteratorBegin>: <Reg8: 4, Reg8: 8>
==> 0000007c: <Mov>: <Reg8: 5, Reg8: 8>
==> 0000007f: <IteratorNext>: <Reg8: 13, Reg8: 4, Reg8: 5>
==> 00000083: <Mov>: <Reg8: 5, Reg8: 4>
==> 00000086: <StrictEq>: <Reg8: 0, Reg8: 5, Reg8: 1>
==> 0000008a: <LoadConstUndefined>: <Reg8: 5>
==> 0000008c: <JmpTrue>: <Addr8: 6, Reg8: 0>  # Address: 00000092
==> 0000008f: <Mov>: <Reg8: 5, Reg8: 13>
==> 00000092: <StoreToEnvironment>: <Reg8: 6, UInt8: 2, Reg8: 5>
==> 00000096: <LoadConstUndefined>: <Reg8: 5>
==> 00000098: <JmpTrue>: <Addr8: 28, Reg8: 0>  # Address: 000000b4
==> 0000009b: <IteratorNext>: <Reg8: 8, Reg8: 4, Reg8: 8>
==> 0000009f: <Mov>: <Reg8: 13, Reg8: 4>
==> 000000a2: <StrictEq>: <Reg8: 2, Reg8: 13, Reg8: 1>
==> 000000a6: <LoadConstUndefined>: <Reg8: 5>
==> 000000a8: <Mov>: <Reg8: 0, Reg8: 2>
==> 000000ab: <JmpTrue>: <Addr8: 9, Reg8: 2>  # Address: 000000b4
==> 000000ae: <Mov>: <Reg8: 5, Reg8: 8>
==> 000000b1: <Mov>: <Reg8: 0, Reg8: 2>
==> 000000b4: <StoreToEnvironment>: <Reg8: 6, UInt8: 3, Reg8: 5>
==> 000000b8: <JmpTrue>: <Addr8: 6, Reg8: 0>  # Address: 000000be
==> 000000bb: <IteratorClose>: <Reg8: 4, UInt8: 0>
==> 000000be: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 8, string_id: 242>  # String: 'useEffect' (Identifier)
==> 000000c3: <NewArray>: <Reg8: 5, UInt16: 1>
==> 000000c7: <DefineOwnInDenseArray>: <Reg8: 5, Reg8: 12, UInt8: 0>
==> 000000cb: <CreateClosure>: <Reg8: 4, Reg8: 6, function_id: 28295>  # Function: [#28295  of 108 bytes]: 1 params @ offset 0x0079c07d
==> 000000d0: <Call3>: <Reg8: 4, Reg8: 8, Reg8: 9, Reg8: 4, Reg8: 5>
==> 000000d6: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 30>
==> 000000da: <GetByIdShort>: <Reg8: 5, Reg8: 8, UInt8: 9, string_id: 183>  # String: 'jsxs' (Identifier)
==> 000000df: <GetById>: <Reg8: 4, Reg8: 8, UInt8: 10, string_id: 42408>  # String: 'Fragment' (Identifier)
==> 000000e5: <GetByIdShort>: <Reg8: 9, Reg8: 3, UInt8: 11, string_id: 187>  # String: 'map' (Identifier)
==> 000000ea: <CreateClosure>: <Reg8: 6, Reg8: 6, function_id: 28296>  # Function: [#28296  of 98 bytes]: 3 params @ offset 0x0079c0e9
==> 000000ef: <Call2>: <Reg8: 9, Reg8: 9, Reg8: 3, Reg8: 6>
==> 000000f4: <NewArray>: <Reg8: 6, UInt16: 3>
==> 000000f8: <DefineOwnInDenseArray>: <Reg8: 6, Reg8: 9, UInt8: 0>
==> 000000fc: <GetByIdShort>: <Reg8: 14, Reg8: 8, UInt8: 12, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000101: <LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 10>
==> 00000105: <GetByIdShort>: <Reg8: 13, Reg8: 9, UInt8: 13, string_id: 60>  # String: 'View' (Identifier)
==> 0000010a: <GetByIdShort>: <Reg8: 17, Reg8: 8, UInt8: 12, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000010f: <LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 26>
==> 00000113: <GetById>: <Reg8: 16, Reg8: 9, UInt8: 14, string_id: 58729>  # String: 'TipFootnote' (Identifier)
==> 00000119: <LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 28>
==> 0000011d: <GetByIdShort>: <Reg8: 21, Reg8: 9, UInt8: 15, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000122: <GetByIdShort>: <Reg8: 20, Reg8: 21, UInt8: 16, string_id: 2>  # String: 't' (Identifier)
==> 00000127: <LoadConstZero>: <Reg8: 18>
==> 00000129: <JmpFalse>: <Addr8: 8, Reg8: 3>  # Address: 00000131
==> 0000012c: <GetByIdShort>: <Reg8: 18, Reg8: 3, UInt8: 17, string_id: 51>  # String: 'length' (Identifier)
==> 00000131: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1807, UInt16: 12859>  # Object: {'children': null}
==> 00000137: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 1807, UInt16: 12859>  # Object: {'children': null}
==> 0000013d: <NewObjectWithBufferLong>: <Reg8: 15, UInt32: 3259, UInt32: 86553>  # Object: {'hideDivider': true, 'marginBottom': 20, 'marginTop': 0, 'text': null}
==> 00000147: <NewObjectWithBuffer>: <Reg8: 19, UInt16: 1921, UInt16: 12859>  # Object: {'count': null}
==> 0000014d: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 18, UInt8: 0>
==> 00000151: <LoadConstString>: <Reg8: 18, string_id: 14507>  # String: 'detailsScreen.fileCount' (String)
==> 00000155: <Call3>: <Reg8: 18, Reg8: 20, Reg8: 21, Reg8: 18, Reg8: 19>
==> 0000015b: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 3>
==> 0000015f: <Call3>: <Reg8: 15, Reg8: 17, Reg8: 1, Reg8: 16, Reg8: 15>
==> 00000165: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 15, UInt8: 0>
==> 00000169: <Call3>: <Reg8: 9, Reg8: 14, Reg8: 1, Reg8: 13, Reg8: 9>
==> 0000016f: <DefineOwnInDenseArray>: <Reg8: 6, Reg8: 9, UInt8: 1>
==> 00000173: <GetByIdShort>: <Reg8: 9, Reg8: 8, UInt8: 12, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000178: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 48>
==> 0000017c: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 3260, UInt16: 44266>  # Object: {'path': null, 'navigation': null, 'accentColor': null}
==> 00000182: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 12, UInt8: 0>
==> 00000186: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 11, UInt8: 1>
==> 0000018a: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 10, UInt8: 2>
==> 0000018e: <Call3>: <Reg8: 7, Reg8: 9, Reg8: 1, Reg8: 8, Reg8: 7>
==> 00000194: <DefineOwnInDenseArray>: <Reg8: 6, Reg8: 7, UInt8: 2>
==> 00000198: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 6, UInt8: 0>
==> 0000019c: <Call3>: <Reg8: 3, Reg8: 5, Reg8: 1, Reg8: 4, Reg8: 3>
==> 000001a2: <Ret>: <Reg8: 3>


===============

~~~

### Function #18373

Parser record: => [Function #18373 AnalysisResources of 198 bytes]: 2 params @ offset 0x0063de59

CreateClosure/CreateGenerator function references:
- line 720127: function #28297 — ==> 000000ab: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28297>  # Function: [#28297 onPress of 154 bytes]: 1 params @ offset 0x0079c14b

~~~text
=> [Function #18373 "AnalysisResources" of 198 bytes]: 2 params, frame size=22, strict=1, exc handler=0, debug info=0  @ offset 0x0063de59

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 8, UInt8: 0>
==> 00000003: <CreateFunctionEnvironment>: <Reg8: 7, UInt8: 4>
==> 00000006: <LoadParam>: <Reg8: 1, UInt8: 1>
==> 00000009: <GetByIdShort>: <Reg8: 2, Reg8: 1, UInt8: 0, string_id: 106>  # String: 'path' (Identifier)
==> 0000000e: <StoreToEnvironment>: <Reg8: 7, UInt8: 0, Reg8: 2>
==> 00000012: <GetByIdShort>: <Reg8: 2, Reg8: 1, UInt8: 1, string_id: 195>  # String: 'navigation' (Identifier)
==> 00000017: <StoreToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 2>
==> 0000001b: <GetByIdShort>: <Reg8: 1, Reg8: 1, UInt8: 2, string_id: 70>  # String: 'accentColor' (Identifier)
==> 00000020: <StoreToEnvironment>: <Reg8: 7, UInt8: 2, Reg8: 1>
==> 00000024: <LoadConstUndefined>: <Reg8: 0>
==> 00000026: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 3, Reg8: 0>
==> 0000002a: <LoadFromEnvironment>: <Reg8: 1, Reg8: 8, UInt8: 0>
==> 0000002e: <GetById>: <Reg8: 1, Reg8: 1, UInt8: 3, string_id: 41984>  # String: 'useActionSheet' (Identifier)
==> 00000034: <Call1>: <Reg8: 1, Reg8: 1, Reg8: 0>
==> 00000038: <GetById>: <Reg8: 1, Reg8: 1, UInt8: 4, string_id: 45621>  # String: 'showActionSheetWithOptions' (Identifier)
==> 0000003e: <StoreToEnvironment>: <Reg8: 7, UInt8: 3, Reg8: 1>
==> 00000042: <LoadFromEnvironment>: <Reg8: 4, Reg8: 8, UInt8: 30>
==> 00000046: <GetByIdShort>: <Reg8: 3, Reg8: 4, UInt8: 5, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000004b: <LoadFromEnvironment>: <Reg8: 1, Reg8: 8, UInt8: 10>
==> 0000004f: <GetByIdShort>: <Reg8: 2, Reg8: 1, UInt8: 6, string_id: 60>  # String: 'View' (Identifier)
==> 00000054: <NewObjectWithBuffer>: <Reg8: 1, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 0000005a: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 2957, UInt16: 51585>  # Object: {'alignItems': 'center', 'marginBottom': 35}
==> 00000060: <PutOwnBySlotIdx>: <Reg8: 1, Reg8: 5, UInt8: 0>
==> 00000064: <GetByIdShort>: <Reg8: 6, Reg8: 4, UInt8: 5, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000069: <LoadFromEnvironment>: <Reg8: 4, Reg8: 8, UInt8: 21>
==> 0000006d: <GetById>: <Reg8: 5, Reg8: 4, UInt8: 7, string_id: 52687>  # String: 'PillButton' (Identifier)
==> 00000073: <NewObjectWithBufferLong>: <Reg8: 4, UInt32: 2958, UInt32: 175387>  # Object: {'icon': 'book', 'text': null, 'backgroundColor': null, 'onPress': null}
==> 0000007d: <LoadFromEnvironment>: <Reg8: 9, Reg8: 8, UInt8: 28>
==> 00000081: <GetByIdShort>: <Reg8: 11, Reg8: 9, UInt8: 8, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000086: <GetByIdShort>: <Reg8: 10, Reg8: 11, UInt8: 9, string_id: 2>  # String: 't' (Identifier)
==> 0000008b: <LoadConstString>: <Reg8: 9, string_id: 24631>  # String: 'detailsScreen.buttons.analysisResources' (String)
==> 0000008f: <Call2>: <Reg8: 9, Reg8: 10, Reg8: 11, Reg8: 9>
==> 00000094: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 9, UInt8: 1>
==> 00000098: <LoadFromEnvironment>: <Reg8: 8, Reg8: 8, UInt8: 16>
==> 0000009c: <GetByIdShort>: <Reg8: 8, Reg8: 8, UInt8: 10, string_id: 88>  # String: 'default' (Identifier)
==> 000000a1: <GetById>: <Reg8: 8, Reg8: 8, UInt8: 11, string_id: 62583>  # String: 'grey5' (Identifier)
==> 000000a7: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 8, UInt8: 2>
==> 000000ab: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 28297>  # Function: [#28297 onPress of 154 bytes]: 1 params @ offset 0x0079c14b
==> 000000b0: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 7, UInt8: 3>
==> 000000b4: <Call3>: <Reg8: 4, Reg8: 6, Reg8: 0, Reg8: 5, Reg8: 4>
==> 000000ba: <PutOwnBySlotIdx>: <Reg8: 1, Reg8: 4, UInt8: 1>
==> 000000be: <Call3>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1>
==> 000000c4: <Ret>: <Reg8: 1>


===============

~~~

### Function #18374

Parser record: => [Function #18374 TagView of 102 bytes]: 2 params @ offset 0x0063df1f

CreateClosure/CreateGenerator function references:
- line 720158: function #28298 — ==> 0000004a: <CreateClosure>: <Reg8: 6, Reg8: 6, function_id: 28298>  # Function: [#28298  of 43 bytes]: 3 params @ offset 0x0079c1e5

~~~text
=> [Function #18374 "TagView" of 102 bytes]: 2 params, frame size=19, strict=1, exc handler=0, debug info=0  @ offset 0x0063df1f

Bytecode listing:

==> 00000000: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000003: <GetByIdShort>: <Reg8: 8, Reg8: 2, UInt8: 0, string_id: 234>  # String: 'tags' (Identifier)
==> 00000008: <JmpFalse>: <Addr8: 90, Reg8: 8>  # Address: 00000062
==> 0000000b: <GetByIdShort>: <Reg8: 2, Reg8: 8, UInt8: 1, string_id: 51>  # String: 'length' (Identifier)
==> 00000010: <LoadConstZero>: <Reg8: 0>
==> 00000012: <JStrictEqual>: <Addr8: 80, Reg8: 2, Reg8: 0>  # Address: 00000062
==> 00000016: <GetParentEnvironment>: <Reg8: 6, UInt8: 0>
==> 00000019: <LoadFromEnvironment>: <Reg8: 2, Reg8: 6, UInt8: 30>
==> 0000001d: <GetByIdShort>: <Reg8: 4, Reg8: 2, UInt8: 2, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000022: <LoadFromEnvironment>: <Reg8: 2, Reg8: 6, UInt8: 10>
==> 00000026: <GetByIdShort>: <Reg8: 3, Reg8: 2, UInt8: 3, string_id: 60>  # String: 'View' (Identifier)
==> 0000002b: <NewObjectWithBuffer>: <Reg8: 2, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000031: <NewObjectWithBufferLong>: <Reg8: 5, UInt32: 3261, UInt32: 175391>  # Object: {'flexDirection': 'row', 'justifyContent': 'center', 'marginVertical': 10, 'marginHorizontal': 10, 'flexWrap': 'wrap', 'alignItems': 'center'}
==> 0000003b: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 5, UInt8: 0>
==> 0000003f: <Mov>: <Reg8: 5, Reg8: 8>
==> 00000042: <JmpFalse>: <Addr8: 18, Reg8: 5>  # Address: 00000054
==> 00000045: <GetByIdShort>: <Reg8: 7, Reg8: 8, UInt8: 4, string_id: 187>  # String: 'map' (Identifier)
==> 0000004a: <CreateClosure>: <Reg8: 6, Reg8: 6, function_id: 28298>  # Function: [#28298  of 43 bytes]: 3 params @ offset 0x0079c1e5
==> 0000004f: <Call2>: <Reg8: 5, Reg8: 7, Reg8: 8, Reg8: 6>
==> 00000054: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 5, UInt8: 1>
==> 00000058: <LoadConstUndefined>: <Reg8: 1>
==> 0000005a: <Call3>: <Reg8: 2, Reg8: 4, Reg8: 1, Reg8: 3, Reg8: 2>
==> 00000060: <Ret>: <Reg8: 2>
==> 00000062: <LoadConstNull>: <Reg8: 1>
==> 00000064: <Ret>: <Reg8: 1>


===============

~~~

### Function #18375

Parser record: => [Function #18375 Tag of 186 bytes]: 2 params @ offset 0x0063df85

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #18375 "Tag" of 186 bytes]: 2 params, frame size=21, strict=1, exc handler=0, debug info=0  @ offset 0x0063df85

Bytecode listing:

==> 00000000: <LoadParam>: <Reg8: 1, UInt8: 1>
==> 00000003: <GetByIdShort>: <Reg8: 4, Reg8: 1, UInt8: 0, string_id: 89>  # String: 'text' (Identifier)
==> 00000008: <GetByIdShort>: <Reg8: 1, Reg8: 4, UInt8: 1, string_id: 229>  # String: 'startsWith' (Identifier)
==> 0000000d: <LoadConstString>: <Reg8: 3, string_id: 17100>  # String: 'studyName:' (String)
==> 00000011: <Call2>: <Reg8: 1, Reg8: 1, Reg8: 4, Reg8: 3>
==> 00000016: <Mov>: <Reg8: 7, Reg8: 4>
==> 00000019: <JmpFalse>: <Addr8: 18, Reg8: 1>  # Address: 0000002b
==> 0000001c: <GetByIdShort>: <Reg8: 2, Reg8: 4, UInt8: 2, string_id: 149>  # String: 'replace' (Identifier)
==> 00000021: <LoadConstString>: <Reg8: 1, string_id: 40566>  # String: '' (Identifier)
==> 00000025: <Call3>: <Reg8: 7, Reg8: 2, Reg8: 4, Reg8: 3, Reg8: 1>
==> 0000002b: <GetParentEnvironment>: <Reg8: 8, UInt8: 0>
==> 0000002e: <LoadFromEnvironment>: <Reg8: 5, Reg8: 8, UInt8: 30>
==> 00000032: <GetByIdShort>: <Reg8: 3, Reg8: 5, UInt8: 3, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000037: <LoadFromEnvironment>: <Reg8: 4, Reg8: 8, UInt8: 10>
==> 0000003b: <GetByIdShort>: <Reg8: 2, Reg8: 4, UInt8: 4, string_id: 60>  # String: 'View' (Identifier)
==> 00000040: <NewObjectWithBuffer>: <Reg8: 1, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000046: <NewObjectWithBufferLong>: <Reg8: 6, UInt32: 3262, UInt32: 175410>  # Object: {'borderRadius': 100, 'borderWidth': 1, 'borderColor': null, 'paddingHorizontal': 12, 'paddingVertical': 5, 'marginHorizontal': 5, 'marginVertical': 3}
==> 00000050: <LoadFromEnvironment>: <Reg8: 9, Reg8: 8, UInt8: 16>
==> 00000054: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000059: <GetById>: <Reg8: 8, Reg8: 8, UInt8: 6, string_id: 54845>  # String: 'grey4' (Identifier)
==> 0000005f: <PutOwnBySlotIdx>: <Reg8: 6, Reg8: 8, UInt8: 2>
==> 00000063: <PutOwnBySlotIdx>: <Reg8: 1, Reg8: 6, UInt8: 0>
==> 00000067: <GetByIdShort>: <Reg8: 6, Reg8: 5, UInt8: 3, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000006c: <GetByIdShort>: <Reg8: 5, Reg8: 4, UInt8: 7, string_id: 56>  # String: 'Text' (Identifier)
==> 00000071: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000077: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 1080, UInt32: 78767>  # Object: {'color': null, 'fontFamily': null, 'fontSize': 16, 'textAlign': 'center'}
==> 00000081: <GetByIdShort>: <Reg8: 10, Reg8: 9, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000086: <GetById>: <Reg8: 10, Reg8: 10, UInt8: 6, string_id: 54845>  # String: 'grey4' (Identifier)
==> 0000008c: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 10, UInt8: 0>
==> 00000090: <GetByIdShort>: <Reg8: 9, Reg8: 9, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000095: <GetByIdShort>: <Reg8: 9, Reg8: 9, UInt8: 8, string_id: 93>  # String: 'boldFont' (Identifier)
==> 0000009a: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 1>
==> 0000009e: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 8, UInt8: 0>
==> 000000a2: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 7, UInt8: 1>
==> 000000a6: <LoadConstUndefined>: <Reg8: 0>
==> 000000a8: <Call3>: <Reg8: 4, Reg8: 6, Reg8: 0, Reg8: 5, Reg8: 4>
==> 000000ae: <PutOwnBySlotIdx>: <Reg8: 1, Reg8: 4, UInt8: 1>
==> 000000b2: <Call3>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1>
==> 000000b8: <Ret>: <Reg8: 1>


===============

~~~

### Function #18376

Parser record: => [Function #18376 fixName of 178 bytes]: 2 params @ offset 0x0063e03f

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #18376 "fixName" of 178 bytes]: 2 params, frame size=17, strict=1, exc handler=0, debug info=0  @ offset 0x0063e03f

Bytecode listing:

==> 00000000: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000003: <LoadConstString>: <Reg8: 3, string_id: 46866>  # String: 'dBFS' (Identifier)
==> 00000007: <JStrictEqualLong>: <Addr32: 169, Reg8: 2, Reg8: 3>  # Address: 000000b0
==> 0000000e: <LoadConstString>: <Reg8: 3, string_id: 49492>  # String: 'WiFi' (Identifier)
==> 00000012: <JStrictEqualLong>: <Addr32: 156, Reg8: 2, Reg8: 3>  # Address: 000000ae
==> 00000019: <GetByIdShort>: <Reg8: 4, Reg8: 2, UInt8: 0, string_id: 229>  # String: 'startsWith' (Identifier)
==> 0000001e: <LoadConstString>: <Reg8: 3, string_id: 53613>  # String: 'bluetooth-data' (Identifier)
==> 00000022: <Call2>: <Reg8: 3, Reg8: 4, Reg8: 2, Reg8: 3>
==> 00000027: <JmpTrue>: <Addr8: 111, Reg8: 3>  # Address: 00000096
==> 0000002a: <GetByIdShort>: <Reg8: 4, Reg8: 2, UInt8: 0, string_id: 229>  # String: 'startsWith' (Identifier)
==> 0000002f: <LoadConstString>: <Reg8: 3, string_id: 47281>  # String: 'bluetooth' (Identifier)
==> 00000033: <Call2>: <Reg8: 3, Reg8: 4, Reg8: 2, Reg8: 3>
==> 00000038: <JmpTrue>: <Addr8: 70, Reg8: 3>  # Address: 0000007e
==> 0000003b: <GetByIdShort>: <Reg8: 4, Reg8: 2, UInt8: 1, string_id: 191>  # String: 'match' (Identifier)
==> 00000040: <CreateRegExp>: <Reg8: 3, string_id: 23152, string_id: 40742, UInt32: 377>  # String: '[A-Z][^A-Z ]*' (String)  # String: 'g' (Identifier)
==> 0000004e: <Call2>: <Reg8: 5, Reg8: 4, Reg8: 2, Reg8: 3>
==> 00000053: <LoadConstNull>: <Reg8: 1>
==> 00000055: <JEqual>: <Addr8: 39, Reg8: 5, Reg8: 1>  # Address: 0000007c
==> 00000059: <GetByIdShort>: <Reg8: 4, Reg8: 5, UInt8: 2, string_id: 181>  # String: 'join' (Identifier)
==> 0000005e: <LoadConstString>: <Reg8: 3, string_id: 41573>  # String: ' ' (Identifier)
==> 00000062: <Call2>: <Reg8: 6, Reg8: 4, Reg8: 5, Reg8: 3>
==> 00000067: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 3, string_id: 149>  # String: 'replace' (Identifier)
==> 0000006c: <LoadConstString>: <Reg8: 4, string_id: 5569>  # String: 'GPS' (String)
==> 00000070: <LoadConstString>: <Reg8: 3, string_id: 16218>  # String: 'Gps' (String)
==> 00000074: <Call3>: <Reg8: 3, Reg8: 5, Reg8: 6, Reg8: 3, Reg8: 4>
==> 0000007a: <Ret>: <Reg8: 3>
==> 0000007c: <Ret>: <Reg8: 2>
==> 0000007e: <GetById>: <Reg8: 3, Reg8: 2, UInt8: 4, string_id: 49928>  # String: 'substring' (Identifier)
==> 00000084: <LoadConstUInt8>: <Reg8: 0, UInt8: 10>
==> 00000087: <Call2>: <Reg8: 4, Reg8: 3, Reg8: 2, Reg8: 0>
==> 0000008c: <LoadConstString>: <Reg8: 3, string_id: 5218>  # String: 'Bluetooth ' (String)
==> 00000090: <Add>: <Reg8: 3, Reg8: 3, Reg8: 4>
==> 00000094: <Ret>: <Reg8: 3>
==> 00000096: <GetById>: <Reg8: 3, Reg8: 2, UInt8: 4, string_id: 49928>  # String: 'substring' (Identifier)
==> 0000009c: <LoadConstUInt8>: <Reg8: 0, UInt8: 15>
==> 0000009f: <Call2>: <Reg8: 4, Reg8: 3, Reg8: 2, Reg8: 0>
==> 000000a4: <LoadConstString>: <Reg8: 3, string_id: 11310>  # String: 'Bluetooth Data ' (String)
==> 000000a8: <Add>: <Reg8: 3, Reg8: 3, Reg8: 4>
==> 000000ac: <Ret>: <Reg8: 3>
==> 000000ae: <Ret>: <Reg8: 2>
==> 000000b0: <Ret>: <Reg8: 2>


===============

~~~

### Function #18377

Parser record: => [Function #18377 SensorItem of 768 bytes]: 2 params @ offset 0x0063e0f1

CreateClosure/CreateGenerator function references:
- line 720343: function #28299 — ==> 00000150: <CreateClosure>: <Reg8: 8, Reg8: 8, function_id: 28299>  # Function: [#28299 onPress of 47 bytes]: 1 params @ offset 0x0079c210

~~~text
=> [Function #18377 "SensorItem" of 768 bytes]: 2 params, frame size=36, strict=1, exc handler=0, debug info=0  @ offset 0x0063e0f1

Bytecode listing:

==> 00000000: <CreateTopLevelEnvironment>: <Reg8: 8, UInt32: 3>
==> 00000006: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000009: <GetByIdShort>: <Reg8: 3, Reg8: 2, UInt8: 0, string_id: 148>  # String: 'name' (Identifier)
==> 0000000e: <StoreToEnvironment>: <Reg8: 8, UInt8: 0, Reg8: 3>
==> 00000012: <GetByIdShort>: <Reg8: 4, Reg8: 2, UInt8: 1, string_id: 106>  # String: 'path' (Identifier)
==> 00000017: <StoreToEnvironment>: <Reg8: 8, UInt8: 1, Reg8: 4>
==> 0000001b: <GetByIdShort>: <Reg8: 4, Reg8: 2, UInt8: 2, string_id: 195>  # String: 'navigation' (Identifier)
==> 00000020: <StoreToEnvironment>: <Reg8: 8, UInt8: 2, Reg8: 4>
==> 00000024: <GetById>: <Reg8: 19, Reg8: 2, UInt8: 3, string_id: 61715>  # String: 'showFusionIcon' (Identifier)
==> 0000002a: <GetByIdShort>: <Reg8: 4, Reg8: 3, UInt8: 4, string_id: 227>  # String: 'split' (Identifier)
==> 0000002f: <LoadConstString>: <Reg8: 2, string_id: 41345>  # String: '.' (Identifier)
==> 00000033: <Call2>: <Reg8: 2, Reg8: 4, Reg8: 3, Reg8: 2>
==> 00000038: <GetByIndex>: <Reg8: 4, Reg8: 2, UInt8: 0>
==> 0000003c: <LoadConstString>: <Reg8: 2, string_id: 46866>  # String: 'dBFS' (Identifier)
==> 00000040: <Mov>: <Reg8: 22, Reg8: 4>
==> 00000043: <JStrictEqualLong>: <Addr32: 169, Reg8: 22, Reg8: 2>  # Address: 000000ec
==> 0000004a: <LoadConstString>: <Reg8: 2, string_id: 49492>  # String: 'WiFi' (Identifier)
==> 0000004e: <Mov>: <Reg8: 22, Reg8: 4>
==> 00000051: <JStrictEqualLong>: <Addr32: 155, Reg8: 4, Reg8: 2>  # Address: 000000ec
==> 00000058: <GetByIdShort>: <Reg8: 5, Reg8: 4, UInt8: 5, string_id: 229>  # String: 'startsWith' (Identifier)
==> 0000005d: <LoadConstString>: <Reg8: 2, string_id: 53613>  # String: 'bluetooth-data' (Identifier)
==> 00000061: <Call2>: <Reg8: 2, Reg8: 5, Reg8: 4, Reg8: 2>
==> 00000066: <JmpTrue>: <Addr8: 112, Reg8: 2>  # Address: 000000d6
==> 00000069: <GetByIdShort>: <Reg8: 5, Reg8: 4, UInt8: 5, string_id: 229>  # String: 'startsWith' (Identifier)
==> 0000006e: <LoadConstString>: <Reg8: 2, string_id: 47281>  # String: 'bluetooth' (Identifier)
==> 00000072: <Call2>: <Reg8: 2, Reg8: 5, Reg8: 4, Reg8: 2>
==> 00000077: <JmpTrue>: <Addr8: 71, Reg8: 2>  # Address: 000000be
==> 0000007a: <GetByIdShort>: <Reg8: 5, Reg8: 4, UInt8: 6, string_id: 191>  # String: 'match' (Identifier)
==> 0000007f: <CreateRegExp>: <Reg8: 2, string_id: 23152, string_id: 40742, UInt32: 377>  # String: '[A-Z][^A-Z ]*' (String)  # String: 'g' (Identifier)
==> 0000008d: <Call2>: <Reg8: 6, Reg8: 5, Reg8: 4, Reg8: 2>
==> 00000092: <LoadConstNull>: <Reg8: 1>
==> 00000094: <Mov>: <Reg8: 22, Reg8: 4>
==> 00000097: <JEqual>: <Addr8: 85, Reg8: 6, Reg8: 1>  # Address: 000000ec
==> 0000009b: <GetByIdShort>: <Reg8: 5, Reg8: 6, UInt8: 7, string_id: 181>  # String: 'join' (Identifier)
==> 000000a0: <LoadConstString>: <Reg8: 2, string_id: 41573>  # String: ' ' (Identifier)
==> 000000a4: <Call2>: <Reg8: 7, Reg8: 5, Reg8: 6, Reg8: 2>
==> 000000a9: <GetByIdShort>: <Reg8: 6, Reg8: 7, UInt8: 8, string_id: 149>  # String: 'replace' (Identifier)
==> 000000ae: <LoadConstString>: <Reg8: 5, string_id: 5569>  # String: 'GPS' (String)
==> 000000b2: <LoadConstString>: <Reg8: 2, string_id: 16218>  # String: 'Gps' (String)
==> 000000b6: <Call3>: <Reg8: 22, Reg8: 6, Reg8: 7, Reg8: 2, Reg8: 5>
==> 000000bc: <Jmp>: <Addr8: 48>  # Address: 000000ec
==> 000000be: <GetById>: <Reg8: 2, Reg8: 4, UInt8: 9, string_id: 49928>  # String: 'substring' (Identifier)
==> 000000c4: <LoadConstUInt8>: <Reg8: 0, UInt8: 10>
==> 000000c7: <Call2>: <Reg8: 5, Reg8: 2, Reg8: 4, Reg8: 0>
==> 000000cc: <LoadConstString>: <Reg8: 2, string_id: 5218>  # String: 'Bluetooth ' (String)
==> 000000d0: <Add>: <Reg8: 22, Reg8: 2, Reg8: 5>
==> 000000d4: <Jmp>: <Addr8: 24>  # Address: 000000ec
==> 000000d6: <GetById>: <Reg8: 2, Reg8: 4, UInt8: 9, string_id: 49928>  # String: 'substring' (Identifier)
==> 000000dc: <LoadConstUInt8>: <Reg8: 0, UInt8: 15>
==> 000000df: <Call2>: <Reg8: 4, Reg8: 2, Reg8: 4, Reg8: 0>
==> 000000e4: <LoadConstString>: <Reg8: 2, string_id: 11310>  # String: 'Bluetooth Data ' (String)
==> 000000e8: <Add>: <Reg8: 22, Reg8: 2, Reg8: 4>
==> 000000ec: <LoadConstString>: <Reg8: 2, string_id: 18449>  # String: 'Microphone.csv' (String)
==> 000000f0: <JStrictNotEqual>: <Addr8: 8, Reg8: 3, Reg8: 2>  # Address: 000000f8
==> 000000f4: <LoadConstString>: <Reg8: 22, string_id: 17930>  # String: 'Microphone Loudness' (String)
==> 000000f8: <LoadConstString>: <Reg8: 2, string_id: 18448>  # String: 'WatchMicrophone.csv' (String)
==> 000000fc: <JStrictNotEqual>: <Addr8: 8, Reg8: 3, Reg8: 2>  # Address: 00000104
==> 00000100: <LoadConstString>: <Reg8: 22, string_id: 17929>  # String: 'Watch Microphone Loudness' (String)
==> 00000104: <GetParentEnvironment>: <Reg8: 16, UInt8: 0>
==> 00000107: <LoadFromEnvironment>: <Reg8: 17, Reg8: 16, UInt8: 30>
==> 0000010b: <GetByIdShort>: <Reg8: 4, Reg8: 17, UInt8: 10, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000110: <LoadFromEnvironment>: <Reg8: 12, Reg8: 16, UInt8: 10>
==> 00000114: <GetByIdShort>: <Reg8: 3, Reg8: 12, UInt8: 11, string_id: 60>  # String: 'View' (Identifier)
==> 00000119: <NewObjectWithBuffer>: <Reg8: 2, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 0000011f: <NewObjectWithBufferLong>: <Reg8: 5, UInt32: 3263, UInt32: 144781>  # Object: {'padding': 15, 'borderBottomWidth': 1, 'borderBottomColor': null}
==> 00000129: <LoadFromEnvironment>: <Reg8: 20, Reg8: 16, UInt8: 16>
==> 0000012d: <GetByIdShort>: <Reg8: 6, Reg8: 20, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 00000132: <GetById>: <Reg8: 6, Reg8: 6, UInt8: 13, string_id: 62583>  # String: 'grey5' (Identifier)
==> 00000138: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 6, UInt8: 2>
==> 0000013c: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 5, UInt8: 0>
==> 00000140: <GetByIdShort>: <Reg8: 7, Reg8: 17, UInt8: 10, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000145: <GetByIdShort>: <Reg8: 6, Reg8: 12, UInt8: 14, string_id: 57>  # String: 'TouchableOpacity' (Identifier)
==> 0000014a: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 2882, UInt16: 44166>  # Object: {'onPress': null, 'children': null}
==> 00000150: <CreateClosure>: <Reg8: 8, Reg8: 8, function_id: 28299>  # Function: [#28299 onPress of 47 bytes]: 1 params @ offset 0x0079c210
==> 00000155: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 8, UInt8: 0>
==> 00000159: <GetByIdShort>: <Reg8: 10, Reg8: 17, UInt8: 15, string_id: 183>  # String: 'jsxs' (Identifier)
==> 0000015e: <GetByIdShort>: <Reg8: 9, Reg8: 12, UInt8: 11, string_id: 60>  # String: 'View' (Identifier)
==> 00000163: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000169: <NewObjectWithBufferLong>: <Reg8: 11, UInt32: 1265, UInt32: 68280>  # Object: {'flexDirection': 'row', 'alignItems': 'center'}
==> 00000173: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 11, UInt8: 0>
==> 00000177: <GetByIdShort>: <Reg8: 14, Reg8: 17, UInt8: 10, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000017c: <GetByIdShort>: <Reg8: 13, Reg8: 12, UInt8: 11, string_id: 60>  # String: 'View' (Identifier)
==> 00000181: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 00000187: <NewObjectWithBufferLong>: <Reg8: 15, UInt32: 1265, UInt32: 68280>  # Object: {'flexDirection': 'row', 'alignItems': 'center'}
==> 00000191: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 15, UInt8: 0>
==> 00000195: <GetByIdShort>: <Reg8: 21, Reg8: 17, UInt8: 10, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000019a: <GetByIdShort>: <Reg8: 18, Reg8: 12, UInt8: 16, string_id: 56>  # String: 'Text' (Identifier)
==> 0000019f: <NewObjectWithBuffer>: <Reg8: 15, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 000001a5: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 3264, UInt16: 44166>  # Object: {'fontFamily': null, 'color': null}
==> 000001ab: <GetByIdShort>: <Reg8: 24, Reg8: 20, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 000001b0: <GetByIdShort>: <Reg8: 24, Reg8: 24, UInt8: 17, string_id: 220>  # String: 'regularFont' (Identifier)
==> 000001b5: <PutOwnBySlotIdx>: <Reg8: 23, Reg8: 24, UInt8: 0>
==> 000001b9: <GetByIdShort>: <Reg8: 24, Reg8: 20, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 000001be: <GetById>: <Reg8: 24, Reg8: 24, UInt8: 18, string_id: 49518>  # String: 'darkGrey5' (Identifier)
==> 000001c4: <PutOwnBySlotIdx>: <Reg8: 23, Reg8: 24, UInt8: 1>
==> 000001c8: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 23, UInt8: 0>
==> 000001cc: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 22, UInt8: 1>
==> 000001d0: <LoadConstUndefined>: <Reg8: 1>
==> 000001d2: <Call3>: <Reg8: 15, Reg8: 21, Reg8: 1, Reg8: 18, Reg8: 15>
==> 000001d8: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 15, UInt8: 1>
==> 000001dc: <Call3>: <Reg8: 13, Reg8: 14, Reg8: 1, Reg8: 13, Reg8: 11>
==> 000001e2: <NewArray>: <Reg8: 11, UInt16: 2>
==> 000001e6: <DefineOwnInDenseArray>: <Reg8: 11, Reg8: 13, UInt8: 0>
==> 000001ea: <GetByIdShort>: <Reg8: 14, Reg8: 17, UInt8: 15, string_id: 183>  # String: 'jsxs' (Identifier)
==> 000001ef: <GetByIdShort>: <Reg8: 13, Reg8: 12, UInt8: 11, string_id: 60>  # String: 'View' (Identifier)
==> 000001f4: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 1711, UInt16: 44166>  # Object: {'style': null, 'children': null}
==> 000001fa: <NewObjectWithBufferLong>: <Reg8: 15, UInt32: 3265, UInt32: 136673>  # Object: {'flexDirection': 'row', 'alignItems': 'center', 'flex': 1, 'marginLeft': 'auto', 'justifyContent': 'flex-end'}
==> 00000204: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 15, UInt8: 0>
==> 00000208: <LoadConstString>: <Reg8: 15, string_id: 6300>  # String: 'Result' (String)
==> 0000020c: <LoadConstNull>: <Reg8: 21>
==> 0000020e: <JStrictNotEqual>: <Addr8: 62, Reg8: 22, Reg8: 15>  # Address: 0000024c
==> 00000212: <GetByIdShort>: <Reg8: 23, Reg8: 17, UInt8: 10, string_id: 182>  # String: 'jsx' (Identifier)
==> 00000217: <LoadFromEnvironment>: <Reg8: 15, Reg8: 16, UInt8: 1>
==> 0000021b: <GetByIdShort>: <Reg8: 22, Reg8: 15, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 00000220: <NewObjectWithBufferLong>: <Reg8: 15, UInt32: 3266, UInt32: 175437>  # Object: {'name': 'file', 'iconStyle': 'solid', 'size': 20, 'style': null}
==> 0000022a: <NewObjectWithBufferLong>: <Reg8: 24, UInt32: 2954, UInt32: 145215>  # Object: {'color': null, 'marginRight': 10}
==> 00000234: <GetByIdShort>: <Reg8: 25, Reg8: 20, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 00000239: <GetByIdShort>: <Reg8: 25, Reg8: 25, UInt8: 19, string_id: 164>  # String: 'grey3' (Identifier)
==> 0000023e: <PutOwnBySlotIdx>: <Reg8: 24, Reg8: 25, UInt8: 0>
==> 00000242: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 24, UInt8: 3>
==> 00000246: <Call3>: <Reg8: 21, Reg8: 23, Reg8: 1, Reg8: 22, Reg8: 15>
==> 0000024c: <NewArray>: <Reg8: 15, UInt16: 3>
==> 00000250: <DefineOwnInDenseArray>: <Reg8: 15, Reg8: 21, UInt8: 0>
==> 00000254: <LoadConstNull>: <Reg8: 18>
==> 00000256: <JmpFalse>: <Addr8: 62, Reg8: 19>  # Address: 00000294
==> 00000259: <GetByIdShort>: <Reg8: 22, Reg8: 17, UInt8: 10, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000025e: <LoadFromEnvironment>: <Reg8: 19, Reg8: 16, UInt8: 2>
==> 00000262: <GetByIdShort>: <Reg8: 21, Reg8: 19, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 00000267: <NewObjectWithBufferLong>: <Reg8: 19, UInt32: 2883, UInt32: 175448>  # Object: {'name': 'paw', 'size': 16, 'style': null}
==> 00000271: <NewObjectWithBufferLong>: <Reg8: 23, UInt32: 2954, UInt32: 79962>  # Object: {'color': null, 'marginRight': 8}
==> 0000027b: <GetByIdShort>: <Reg8: 24, Reg8: 20, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 00000280: <GetById>: <Reg8: 24, Reg8: 24, UInt8: 13, string_id: 62583>  # String: 'grey5' (Identifier)
==> 00000286: <PutOwnBySlotIdx>: <Reg8: 23, Reg8: 24, UInt8: 0>
==> 0000028a: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 23, UInt8: 2>
==> 0000028e: <Call3>: <Reg8: 18, Reg8: 22, Reg8: 1, Reg8: 21, Reg8: 19>
==> 00000294: <DefineOwnInDenseArray>: <Reg8: 15, Reg8: 18, UInt8: 1>
==> 00000298: <GetByIdShort>: <Reg8: 18, Reg8: 17, UInt8: 10, string_id: 182>  # String: 'jsx' (Identifier)
==> 0000029d: <LoadFromEnvironment>: <Reg8: 16, Reg8: 16, UInt8: 2>
==> 000002a1: <GetByIdShort>: <Reg8: 17, Reg8: 16, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 000002a6: <NewObjectWithBufferLong>: <Reg8: 16, UInt32: 2883, UInt32: 166391>  # Object: {'name': 'arrow-forward', 'size': 20, 'style': null}
==> 000002b0: <NewObjectWithBuffer>: <Reg8: 19, UInt16: 147, UInt16: 12859>  # Object: {'color': null}
==> 000002b6: <GetByIdShort>: <Reg8: 20, Reg8: 20, UInt8: 12, string_id: 88>  # String: 'default' (Identifier)
==> 000002bb: <GetByIdShort>: <Reg8: 20, Reg8: 20, UInt8: 19, string_id: 164>  # String: 'grey3' (Identifier)
==> 000002c0: <PutOwnBySlotIdx>: <Reg8: 19, Reg8: 20, UInt8: 0>
==> 000002c4: <PutOwnBySlotIdx>: <Reg8: 16, Reg8: 19, UInt8: 2>
==> 000002c8: <Call3>: <Reg8: 16, Reg8: 18, Reg8: 1, Reg8: 17, Reg8: 16>
==> 000002ce: <DefineOwnInDenseArray>: <Reg8: 15, Reg8: 16, UInt8: 2>
==> 000002d2: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 15, UInt8: 1>
==> 000002d6: <Call3>: <Reg8: 12, Reg8: 14, Reg8: 1, Reg8: 13, Reg8: 12>
==> 000002dc: <DefineOwnInDenseArray>: <Reg8: 11, Reg8: 12, UInt8: 1>
==> 000002e0: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 11, UInt8: 1>
==> 000002e4: <Call3>: <Reg8: 8, Reg8: 10, Reg8: 1, Reg8: 9, Reg8: 8>
==> 000002ea: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 8, UInt8: 1>
==> 000002ee: <Call3>: <Reg8: 5, Reg8: 7, Reg8: 1, Reg8: 6, Reg8: 5>
==> 000002f4: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 5, UInt8: 1>
==> 000002f8: <Call3>: <Reg8: 2, Reg8: 4, Reg8: 1, Reg8: 3, Reg8: 2>
==> 000002fe: <Ret>: <Reg8: 2>


===============

~~~

### Function #18378

Parser record: => [Function #18378 get of 9 bytes]: 1 params @ offset 0x0050ad43

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #18378 "get" of 9 bytes]: 1 params, frame size=1, strict=1, exc handler=0, debug info=0  @ offset 0x0050ad43

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 0, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 0, UInt8: 46>
==> 00000007: <Ret>: <Reg8: 0>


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

### Function #28269

Parser record: => [Function #28269 ?anon_2_prepareExport of 62 bytes]: 7 params @ offset 0x0079b929

CreateClosure/CreateGenerator function references:
- line 1162361: function #34916 — ==> 00000037: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 34916>  # Function: [#34916 ?anon_2_prepareExport of 755 bytes]: 7 params @ offset 0x00876158

~~~text
=> [Generator function #28269 "?anon_2_prepareExport" of 62 bytes]: 7 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x0079b929

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 10>
==> 00000003: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 2>
==> 0000000a: <LoadParam>: <Reg8: 2, UInt8: 2>
==> 0000000d: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 2>
==> 00000011: <LoadParam>: <Reg8: 2, UInt8: 3>
==> 00000014: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 2>
==> 00000018: <LoadParam>: <Reg8: 2, UInt8: 4>
==> 0000001b: <StoreToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 2>
==> 0000001f: <LoadParam>: <Reg8: 2, UInt8: 5>
==> 00000022: <StoreToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 2>
==> 00000026: <LoadParam>: <Reg8: 2, UInt8: 6>
==> 00000029: <StoreToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 2>
==> 0000002d: <LoadConstZero>: <Reg8: 0>
==> 0000002f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 0>
==> 00000033: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 0>
==> 00000037: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 34916>  # Function: [#34916 ?anon_2_prepareExport of 755 bytes]: 7 params @ offset 0x00876158
==> 0000003c: <Ret>: <Reg8: 1>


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

### Function #35690

Parser record: => [Function #35690 ?anon_2_uploadItem of 1109 bytes]: 8 params @ offset 0x008a488f

CreateClosure/CreateGenerator function references:
- line 1497383: function #38002 — ==> 000001e9: <CreateClosure>: <Reg8: 30, Reg8: 23, function_id: 38002>  # Function: [#38002  of 46 bytes]: 2 params @ offset 0x008fd1b0
- line 1497384: function #38001 — ==> 000001ee: <CreateClosure>: <Reg8: 31, Reg8: 23, function_id: 38001>  # Function: [#38001  of 40 bytes]: 2 params @ offset 0x008fd188
- line 1497458: function #38000 — ==> 00000324: <CreateClosure>: <Reg8: 32, Reg8: 23, function_id: 38000>  # Function: [#38000  of 36 bytes]: 2 params @ offset 0x008fd164

~~~text
=> [Function #35690 "?anon_2_uploadItem" of 1109 bytes]: 8 params, frame size=45, strict=1, exc handler=1, debug info=0  @ offset 0x008a488f
  [Exception handlers: [start=0x5d, end=0xcb, target=0x402] [start=0xd3, end=0xf9, target=0x402] [start=0x105, end=0x20c, target=0x402] [start=0x218, end=0x276, target=0x402] [start=0x27e, end=0x285, target=0x402] [start=0x291, end=0x348, target=0x402] [start=0x354, end=0x395, target=0x402] [start=0x39d, end=0x3de, target=0x402] [start=0x3e6, end=0x3ed, target=0x402] [start=0x3f9, end=0x402, target=0x402] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 12>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 1078, Reg8: 0, Reg8: 4>  # Address: 00000443
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 23, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstZero>: <Reg8: 22>
==> 00000022: <LoadConstString>: <Reg8: 21, string_id: 21137>  # String: 'detailsScreen.alerts.alreadyUploaded.title' (String)
==> 00000026: <LoadConstString>: <Reg8: 20, string_id: 11696>  # String: 'detailsScreen.alerts.alreadyUploaded.message' (String)
==> 0000002a: <LoadConstString>: <Reg8: 19, string_id: 24521>  # String: 'cloudUpload.tooManyConcurrent' (String)
==> 0000002e: <LoadConstString>: <Reg8: 18, string_id: 24522>  # String: 'cloudUpload.tooManyConcurrentMessage' (String)
==> 00000032: <LoadConstTrue>: <Reg8: 17>
==> 00000034: <LoadConstUndefined>: <Reg8: 16>
==> 00000036: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 00000039: <LoadConstString>: <Reg8: 15, string_id: 48284>  # String: 'RECORDING_NAME' (Identifier)
==> 0000003d: <LoadConstString>: <Reg8: 14, string_id: 44633>  # String: '.sqlite' (Identifier)
==> 00000041: <GetParentEnvironment>: <Reg8: 13, UInt8: 1>
==> 00000044: <LoadConstString>: <Reg8: 12, string_id: 13977>  # String: 'common.error' (String)
==> 00000048: <LoadConstString>: <Reg8: 11, string_id: 10310>  # String: 'cloudUpload.uploadError' (String)
==> 0000004c: <LoadConstFalse>: <Reg8: 10>
==> 0000004e: <LoadConstString>: <Reg8: 9, string_id: 56321>  # String: 'cloudUpload' (Identifier)
==> 00000052: <LoadConstString>: <Reg8: 8, string_id: 44456>  # String: 'story' (Identifier)
==> 00000056: <JStrictEqualLong>: <Addr32: 975, Reg8: 23, Reg8: 7>  # Address: 00000425
==> 0000005d: <Mov>: <Reg8: 2, Reg8: 4>
==> 00000060: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 4>
==> 00000064: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 11>
==> 00000068: <JStrictEqualLong>: <Addr32: 562, Reg8: 22, Reg8: 23>  # Address: 0000029a
==> 0000006f: <JStrictEqualLong>: <Addr32: 199, Reg8: 5, Reg8: 23>  # Address: 00000136
==> 00000076: <JStrictEqualLong>: <Addr32: 152, Reg8: 4, Reg8: 23>  # Address: 0000010e
==> 0000007d: <JStrictEqualLong>: <Addr32: 136, Reg8: 3, Reg8: 5>  # Address: 00000105
==> 00000084: <JStrictEqual>: <Addr8: 79, Reg8: 3, Reg8: 4>  # Address: 000000d3
==> 00000088: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 22>
==> 0000008c: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 7>
==> 00000090: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 8>
==> 00000094: <LoadFromEnvironment>: <Reg8: 24, Reg8: 24, UInt8: 3>
==> 00000098: <GetById>: <Reg8: 24, Reg8: 24, UInt8: 0, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
==> 0000009e: <LoadFromEnvironment>: <Reg8: 23, Reg8: 23, UInt8: 7>
==> 000000a2: <Call2>: <Reg8: 23, Reg8: 24, Reg8: 16, Reg8: 23>
==> 000000a7: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 7>
==> 000000ab: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 8>
==> 000000af: <LoadFromEnvironment>: <Reg8: 23, Reg8: 23, UInt8: 3>
==> 000000b3: <Call2>: <Reg8: 23, Reg8: 23, Reg8: 16, Reg8: 10>
==> 000000b8: <LoadFromEnvironment>: <Reg8: 23, Reg8: 24, UInt8: 21>
==> 000000bc: <Sub>: <Reg8: 23, Reg8: 23, Reg8: 5>
==> 000000c0: <StoreNPToEnvironment>: <Reg8: 24, UInt8: 21, Reg8: 23>
==> 000000c4: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000c7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 000000cb: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000000d1: <Ret>: <Reg8: 23>
==> 000000d3: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 22>
==> 000000d7: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 7>
==> 000000db: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 8>
==> 000000df: <LoadFromEnvironment>: <Reg8: 24, Reg8: 24, UInt8: 3>
==> 000000e3: <GetById>: <Reg8: 24, Reg8: 24, UInt8: 0, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
==> 000000e9: <LoadFromEnvironment>: <Reg8: 23, Reg8: 23, UInt8: 7>
==> 000000ed: <Call2>: <Reg8: 23, Reg8: 24, Reg8: 16, Reg8: 23>
==> 000000f2: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000f5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 000000f9: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000ff: <PutOwnBySlotIdx>: <Reg8: 23, Reg8: 0, UInt8: 0>
==> 00000103: <Ret>: <Reg8: 23>
==> 00000105: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000108: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 0000010c: <Throw>: <Reg8: 0>
==> 0000010e: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 7>
==> 00000112: <LoadFromEnvironment>: <Reg8: 25, Reg8: 1, UInt8: 8>
==> 00000116: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 9>
==> 0000011a: <Mov>: <Reg8: 6, Reg8: 23>
==> 0000011d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 22>
==> 00000121: <LoadFromEnvironment>: <Reg8: 25, Reg8: 25, UInt8: 3>
==> 00000125: <GetById>: <Reg8: 25, Reg8: 25, UInt8: 0, string_id: 53071>  # String: 'deactivateKeepAwake' (Identifier)
==> 0000012b: <LoadFromEnvironment>: <Reg8: 24, Reg8: 24, UInt8: 7>
==> 0000012f: <Call2>: <Reg8: 24, Reg8: 25, Reg8: 16, Reg8: 24>
==> 00000134: <Throw>: <Reg8: 23>
==> 00000136: <JStrictEqualLong>: <Addr32: 347, Reg8: 3, Reg8: 5>  # Address: 00000291
==> 0000013d: <JStrictEqualLong>: <Addr32: 321, Reg8: 3, Reg8: 4>  # Address: 0000027e
==> 00000144: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 7>
==> 00000148: <StoreToEnvironment>: <Reg8: 23, UInt8: 6, Reg8: 0>
==> 0000014c: <LoadFromEnvironment>: <Reg8: 23, Reg8: 23, UInt8: 6>
==> 00000150: <GetByIdShort>: <Reg8: 23, Reg8: 23, UInt8: 1, string_id: 51>  # String: 'length' (Identifier)
==> 00000155: <JStrictEqualLong>: <Addr32: 195, Reg8: 23, Reg8: 22>  # Address: 00000218
==> 0000015c: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 7>
==> 00000160: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 8>
==> 00000164: <LoadFromEnvironment>: <Reg8: 25, Reg8: 23, UInt8: 0>
==> 00000168: <GetByIdShort>: <Reg8: 25, Reg8: 25, UInt8: 2, string_id: 106>  # String: 'path' (Identifier)
==> 0000016d: <Add>: <Reg8: 25, Reg8: 9, Reg8: 25>
==> 00000171: <StoreToEnvironment>: <Reg8: 23, UInt8: 7, Reg8: 25>
==> 00000175: <LoadFromEnvironment>: <Reg8: 24, Reg8: 24, UInt8: 3>
==> 00000179: <GetById>: <Reg8: 24, Reg8: 24, UInt8: 3, string_id: 46779>  # String: 'activateKeepAwakeAsync' (Identifier)
==> 0000017f: <LoadFromEnvironment>: <Reg8: 23, Reg8: 23, UInt8: 7>
==> 00000183: <Call2>: <Reg8: 23, Reg8: 24, Reg8: 16, Reg8: 23>
==> 00000188: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 7>
==> 0000018c: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 8>
==> 00000190: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 5>
==> 00000194: <LoadFromEnvironment>: <Reg8: 25, Reg8: 24, UInt8: 8>
==> 00000198: <GetById>: <Reg8: 29, Reg8: 25, UInt8: 4, string_id: 64307>  # String: 'uploadFile' (Identifier)
==> 0000019e: <LoadFromEnvironment>: <Reg8: 26, Reg8: 24, UInt8: 7>
==> 000001a2: <GetById>: <Reg8: 27, Reg8: 26, UInt8: 5, string_id: 62667>  # String: 'getCustomerId' (Identifier)
==> 000001a8: <LoadFromEnvironment>: <Reg8: 26, Reg8: 23, UInt8: 1>
==> 000001ac: <Call2>: <Reg8: 35, Reg8: 27, Reg8: 16, Reg8: 26>
==> 000001b1: <NewObjectWithBuffer>: <Reg8: 27, UInt16: 5861, UInt16: 44166>  # Object: {'createdOn': null, 'tags': null}
==> 000001b7: <LoadFromEnvironment>: <Reg8: 26, Reg8: 23, UInt8: 0>
==> 000001bb: <GetById>: <Reg8: 26, Reg8: 26, UInt8: 6, string_id: 40800>  # String: 'date' (Identifier)
==> 000001c1: <PutOwnBySlotIdx>: <Reg8: 27, Reg8: 26, UInt8: 0>
==> 000001c5: <GetById>: <Reg8: 25, Reg8: 25, UInt8: 7, string_id: 49033>  # String: 'urlEncodeJson' (Identifier)
==> 000001cb: <LoadFromEnvironment>: <Reg8: 26, Reg8: 24, UInt8: 20>
==> 000001cf: <LoadFromEnvironment>: <Reg8: 24, Reg8: 23, UInt8: 0>
==> 000001d3: <Call2>: <Reg8: 24, Reg8: 26, Reg8: 16, Reg8: 24>
==> 000001d8: <Call2>: <Reg8: 24, Reg8: 25, Reg8: 16, Reg8: 24>
==> 000001dd: <PutOwnBySlotIdx>: <Reg8: 27, Reg8: 24, UInt8: 1>
==> 000001e1: <LoadFromEnvironment>: <Reg8: 24, Reg8: 23, UInt8: 6>
==> 000001e5: <GetByIndex>: <Reg8: 32, Reg8: 24, UInt8: 0>
==> 000001e9: <CreateClosure>: <Reg8: 30, Reg8: 23, function_id: 38002>  # Function: [#38002  of 46 bytes]: 2 params @ offset 0x008fd1b0
==> 000001ee: <CreateClosure>: <Reg8: 31, Reg8: 23, function_id: 38001>  # Function: [#38001  of 40 bytes]: 2 params @ offset 0x008fd188
==> 000001f3: <NewObject>: <Reg8: 33>
==> 000001f5: <LoadConstUndefined>: <Reg8: 37>
==> 000001f7: <Mov>: <Reg8: 36, Reg8: 8>
==> 000001fa: <Mov>: <Reg8: 34, Reg8: 27>
==> 000001fd: <Call>: <Reg8: 24, Reg8: 29, UInt8: 8>
==> 00000201: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 11, Reg8: 7>
==> 00000205: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000208: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 5>
==> 0000020c: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000212: <PutOwnBySlotIdx>: <Reg8: 23, Reg8: 24, UInt8: 0>
==> 00000216: <Ret>: <Reg8: 23>
==> 00000218: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 7>
==> 0000021c: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 8>
==> 00000220: <LoadFromEnvironment>: <Reg8: 25, Reg8: 24, UInt8: 2>
==> 00000224: <GetByIdShort>: <Reg8: 28, Reg8: 25, UInt8: 8, string_id: 0>  # String: 'Alert' (Identifier)
==> 00000229: <GetByIdShort>: <Reg8: 27, Reg8: 28, UInt8: 9, string_id: 73>  # String: 'alert' (Identifier)
==> 0000022e: <LoadFromEnvironment>: <Reg8: 25, Reg8: 24, UInt8: 6>
==> 00000232: <GetByIdShort>: <Reg8: 26, Reg8: 25, UInt8: 10, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000237: <GetByIdShort>: <Reg8: 25, Reg8: 26, UInt8: 11, string_id: 2>  # String: 't' (Identifier)
==> 0000023c: <Call2>: <Reg8: 26, Reg8: 25, Reg8: 26, Reg8: 12>
==> 00000241: <LoadFromEnvironment>: <Reg8: 25, Reg8: 24, UInt8: 6>
==> 00000245: <GetByIdShort>: <Reg8: 29, Reg8: 25, UInt8: 10, string_id: 166>  # String: 'i18n' (Identifier)
==> 0000024a: <GetByIdShort>: <Reg8: 25, Reg8: 29, UInt8: 11, string_id: 2>  # String: 't' (Identifier)
==> 0000024f: <Call2>: <Reg8: 25, Reg8: 25, Reg8: 29, Reg8: 11>
==> 00000254: <Call3>: <Reg8: 25, Reg8: 27, Reg8: 28, Reg8: 26, Reg8: 25>
==> 0000025a: <LoadFromEnvironment>: <Reg8: 23, Reg8: 23, UInt8: 3>
==> 0000025e: <Call2>: <Reg8: 23, Reg8: 23, Reg8: 16, Reg8: 10>
==> 00000263: <LoadFromEnvironment>: <Reg8: 23, Reg8: 24, UInt8: 21>
==> 00000267: <Sub>: <Reg8: 23, Reg8: 23, Reg8: 5>
==> 0000026b: <StoreNPToEnvironment>: <Reg8: 24, UInt8: 21, Reg8: 23>
==> 0000026f: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000272: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 00000276: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000027c: <Ret>: <Reg8: 23>
==> 0000027e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000281: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 00000285: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000028b: <PutOwnBySlotIdx>: <Reg8: 23, Reg8: 0, UInt8: 0>
==> 0000028f: <Ret>: <Reg8: 23>
==> 00000291: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000294: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 00000298: <Throw>: <Reg8: 0>
==> 0000029a: <JStrictEqualLong>: <Addr32: 351, Reg8: 3, Reg8: 5>  # Address: 000003f9
==> 000002a1: <JStrictEqualLong>: <Addr32: 325, Reg8: 3, Reg8: 4>  # Address: 000003e6
==> 000002a8: <StoreToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 13>
==> 000002ac: <CreateEnvironment>: <Reg8: 23, Reg8: 13, UInt32: 8>
==> 000002b3: <StoreToEnvironment>: <Reg8: 1, UInt8: 7, Reg8: 23>
==> 000002b7: <LoadFromEnvironment>: <Reg8: 26, Reg8: 1, UInt8: 0>
==> 000002bb: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 1>
==> 000002bf: <StoreToEnvironment>: <Reg8: 23, UInt8: 0, Reg8: 24>
==> 000002c3: <LoadFromEnvironment>: <Reg8: 27, Reg8: 1, UInt8: 2>
==> 000002c7: <StoreToEnvironment>: <Reg8: 23, UInt8: 1, Reg8: 27>
==> 000002cb: <LoadFromEnvironment>: <Reg8: 25, Reg8: 1, UInt8: 3>
==> 000002cf: <StoreToEnvironment>: <Reg8: 23, UInt8: 2, Reg8: 25>
==> 000002d3: <LoadFromEnvironment>: <Reg8: 25, Reg8: 1, UInt8: 4>
==> 000002d7: <StoreToEnvironment>: <Reg8: 23, UInt8: 3, Reg8: 25>
==> 000002db: <LoadFromEnvironment>: <Reg8: 28, Reg8: 1, UInt8: 5>
==> 000002df: <StoreToEnvironment>: <Reg8: 23, UInt8: 4, Reg8: 28>
==> 000002e3: <LoadFromEnvironment>: <Reg8: 28, Reg8: 1, UInt8: 6>
==> 000002e7: <StoreToEnvironment>: <Reg8: 23, UInt8: 5, Reg8: 28>
==> 000002eb: <StoreNPToEnvironment>: <Reg8: 23, UInt8: 6, Reg8: 16>
==> 000002ef: <StoreNPToEnvironment>: <Reg8: 23, UInt8: 7, Reg8: 16>
==> 000002f3: <JmpTrueLong>: <Addr32: 170, Reg8: 26>  # Address: 0000039d
==> 000002f9: <LoadFromEnvironment>: <Reg8: 26, Reg8: 13, UInt8: 21>
==> 000002fd: <JGreaterEqual>: <Addr8: 87, Reg8: 26, Reg8: 7>  # Address: 00000354
==> 00000301: <Call2>: <Reg8: 25, Reg8: 25, Reg8: 16, Reg8: 17>
==> 00000306: <LoadFromEnvironment>: <Reg8: 25, Reg8: 13, UInt8: 21>
==> 0000030a: <Add>: <Reg8: 25, Reg8: 25, Reg8: 5>
==> 0000030e: <StoreNPToEnvironment>: <Reg8: 13, UInt8: 21, Reg8: 25>
==> 00000312: <LoadFromEnvironment>: <Reg8: 25, Reg8: 13, UInt8: 11>
==> 00000316: <GetById>: <Reg8: 26, Reg8: 25, UInt8: 12, string_id: 49793>  # String: 'prepareExport' (Identifier)
==> 0000031c: <NewArray>: <Reg8: 25, UInt16: 1>
==> 00000320: <DefineOwnInDenseArray>: <Reg8: 25, Reg8: 24, UInt8: 0>
==> 00000324: <CreateClosure>: <Reg8: 32, Reg8: 23, function_id: 38000>  # Function: [#38000  of 36 bytes]: 2 params @ offset 0x008fd164
==> 00000329: <NewObject>: <Reg8: 33>
==> 0000032b: <LoadConstUndefined>: <Reg8: 37>
==> 0000032d: <Mov>: <Reg8: 36, Reg8: 25>
==> 00000330: <Mov>: <Reg8: 35, Reg8: 14>
==> 00000333: <Mov>: <Reg8: 34, Reg8: 15>
==> 00000336: <Mov>: <Reg8: 31, Reg8: 27>
==> 00000339: <Call>: <Reg8: 24, Reg8: 26, UInt8: 7>
==> 0000033d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 11, Reg8: 5>
==> 00000341: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000344: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 5>
==> 00000348: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000034e: <PutOwnBySlotIdx>: <Reg8: 23, Reg8: 24, UInt8: 0>
==> 00000352: <Ret>: <Reg8: 23>
==> 00000354: <LoadFromEnvironment>: <Reg8: 23, Reg8: 13, UInt8: 2>
==> 00000358: <GetByIdShort>: <Reg8: 26, Reg8: 23, UInt8: 8, string_id: 0>  # String: 'Alert' (Identifier)
==> 0000035d: <GetByIdShort>: <Reg8: 25, Reg8: 26, UInt8: 9, string_id: 73>  # String: 'alert' (Identifier)
==> 00000362: <LoadFromEnvironment>: <Reg8: 23, Reg8: 13, UInt8: 6>
==> 00000366: <GetByIdShort>: <Reg8: 24, Reg8: 23, UInt8: 10, string_id: 166>  # String: 'i18n' (Identifier)
==> 0000036b: <GetByIdShort>: <Reg8: 23, Reg8: 24, UInt8: 11, string_id: 2>  # String: 't' (Identifier)
==> 00000370: <Call2>: <Reg8: 24, Reg8: 23, Reg8: 24, Reg8: 19>
==> 00000375: <LoadFromEnvironment>: <Reg8: 23, Reg8: 13, UInt8: 6>
==> 00000379: <GetByIdShort>: <Reg8: 27, Reg8: 23, UInt8: 10, string_id: 166>  # String: 'i18n' (Identifier)
==> 0000037e: <GetByIdShort>: <Reg8: 23, Reg8: 27, UInt8: 11, string_id: 2>  # String: 't' (Identifier)
==> 00000383: <Call2>: <Reg8: 23, Reg8: 23, Reg8: 27, Reg8: 18>
==> 00000388: <Call3>: <Reg8: 23, Reg8: 25, Reg8: 26, Reg8: 24, Reg8: 23>
==> 0000038e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000391: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 00000395: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000039b: <Ret>: <Reg8: 23>
==> 0000039d: <LoadFromEnvironment>: <Reg8: 23, Reg8: 13, UInt8: 2>
==> 000003a1: <GetByIdShort>: <Reg8: 26, Reg8: 23, UInt8: 8, string_id: 0>  # String: 'Alert' (Identifier)
==> 000003a6: <GetByIdShort>: <Reg8: 25, Reg8: 26, UInt8: 9, string_id: 73>  # String: 'alert' (Identifier)
==> 000003ab: <LoadFromEnvironment>: <Reg8: 23, Reg8: 13, UInt8: 6>
==> 000003af: <GetByIdShort>: <Reg8: 24, Reg8: 23, UInt8: 10, string_id: 166>  # String: 'i18n' (Identifier)
==> 000003b4: <GetByIdShort>: <Reg8: 23, Reg8: 24, UInt8: 11, string_id: 2>  # String: 't' (Identifier)
==> 000003b9: <Call2>: <Reg8: 24, Reg8: 23, Reg8: 24, Reg8: 21>
==> 000003be: <LoadFromEnvironment>: <Reg8: 23, Reg8: 13, UInt8: 6>
==> 000003c2: <GetByIdShort>: <Reg8: 27, Reg8: 23, UInt8: 10, string_id: 166>  # String: 'i18n' (Identifier)
==> 000003c7: <GetByIdShort>: <Reg8: 23, Reg8: 27, UInt8: 11, string_id: 2>  # String: 't' (Identifier)
==> 000003cc: <Call2>: <Reg8: 23, Reg8: 23, Reg8: 27, Reg8: 20>
==> 000003d1: <Call3>: <Reg8: 23, Reg8: 25, Reg8: 26, Reg8: 24, Reg8: 23>
==> 000003d7: <Mov>: <Reg8: 2, Reg8: 7>
==> 000003da: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 000003de: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000003e4: <Ret>: <Reg8: 23>
==> 000003e6: <Mov>: <Reg8: 2, Reg8: 7>
==> 000003e9: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 000003ed: <NewObjectWithBuffer>: <Reg8: 23, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000003f3: <PutOwnBySlotIdx>: <Reg8: 23, Reg8: 0, UInt8: 0>
==> 000003f7: <Ret>: <Reg8: 23>
==> 000003f9: <Mov>: <Reg8: 2, Reg8: 7>
==> 000003fc: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 00000400: <Throw>: <Reg8: 0>
==> 00000402: <Catch>: <Reg8: 23>
==> 00000404: <Mov>: <Reg8: 6, Reg8: 23>
==> 00000407: <StoreToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 23>
==> 0000040b: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 10>
==> 0000040f: <JStrictEqual>: <Addr8: 13, Reg8: 22, Reg8: 23>  # Address: 0000041c
==> 00000413: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 11, Reg8: 4>
==> 00000417: <JmpLong>: <Addr32: -954>  # Address: 0000005d
==> 0000041c: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000041f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 7>
==> 00000423: <Throw>: <Reg8: 6>
==> 00000425: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 00000441
==> 00000429: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 00000435
==> 0000042d: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000433: <Ret>: <Reg8: 3>
==> 00000435: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000043b: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 0000043f: <Ret>: <Reg8: 3>
==> 00000441: <Throw>: <Reg8: 0>
==> 00000443: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 00000446: <Mov>: <Reg8: 2, Reg8: 0>
==> 00000449: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 0>
==> 0000044d: <LoadConstString>: <Reg8: 36, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 00000451: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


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

### Function #39611

Parser record: => [Function #39611 ?anon_0_prepareZip of 27 bytes]: 2 params @ offset 0x0092a278

CreateClosure/CreateGenerator function references:
- line 1670513: function #39851 — ==> 00000014: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39851>  # Function: [#39851 ?anon_0_prepareZip of 398 bytes]: 2 params @ offset 0x00932744

~~~text
=> [Generator function #39611 "?anon_0_prepareZip" of 27 bytes]: 2 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x0092a278

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 4>
==> 00000003: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 2>
==> 0000000a: <LoadConstZero>: <Reg8: 0>
==> 0000000c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 0>
==> 00000010: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 0>
==> 00000014: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39851>  # Function: [#39851 ?anon_0_prepareZip of 398 bytes]: 2 params @ offset 0x00932744
==> 00000019: <Ret>: <Reg8: 1>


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

### Function #39851

Parser record: => [Function #39851 ?anon_0_prepareZip of 398 bytes]: 2 params @ offset 0x00932744

CreateClosure/CreateGenerator function references:
- line 1681451: function #39960 — ==> 00000128: <CreateClosure>: <Reg8: 15, Reg8: 13, function_id: 39960>  # Function: [#39960  of 4 bytes]: 1 params @ offset 0x003fff86

~~~text
=> [Function #39851 "?anon_0_prepareZip" of 398 bytes]: 2 params, frame size=28, strict=1, exc handler=1, debug info=0  @ offset 0x00932744
  [Exception handlers: [start=0x27, end=0x8b, target=0x150] [start=0x97, end=0x9e, target=0x150] [start=0xa6, end=0xad, target=0x150] [start=0xb9, end=0x144, target=0x150] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 3>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 367, Reg8: 0, Reg8: 4>  # Address: 0000017c
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 5, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 6, UInt8: 3>
==> 00000020: <JStrictEqualLong>: <Addr32: 315, Reg8: 5, Reg8: 6>  # Address: 0000015b
==> 00000027: <Mov>: <Reg8: 2, Reg8: 4>
==> 0000002a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 4>
==> 0000002e: <LoadFromEnvironment>: <Reg8: 5, Reg8: 1, UInt8: 2>
==> 00000032: <LoadConstZero>: <Reg8: 7>
==> 00000034: <JStrictEqualLong>: <Addr32: 142, Reg8: 7, Reg8: 5>  # Address: 000000c2
==> 0000003b: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000003e: <JStrictEqual>: <Addr8: 123, Reg8: 3, Reg8: 5>  # Address: 000000b9
==> 00000042: <JStrictEqual>: <Addr8: 100, Reg8: 3, Reg8: 4>  # Address: 000000a6
==> 00000046: <LoadFromEnvironment>: <Reg8: 5, Reg8: 1, UInt8: 1>
==> 0000004a: <StoreToEnvironment>: <Reg8: 5, UInt8: 0, Reg8: 0>
==> 0000004e: <LoadFromEnvironment>: <Reg8: 5, Reg8: 5, UInt8: 0>
==> 00000052: <GetByIdShort>: <Reg8: 5, Reg8: 5, UInt8: 0, string_id: 51>  # String: 'length' (Identifier)
==> 00000057: <JStrictEqual>: <Addr8: 64, Reg8: 5, Reg8: 7>  # Address: 00000097
==> 0000005b: <LoadFromEnvironment>: <Reg8: 5, Reg8: 1, UInt8: 1>
==> 0000005f: <LoadFromEnvironment>: <Reg8: 5, Reg8: 5, UInt8: 0>
==> 00000063: <GetByIndex>: <Reg8: 9, Reg8: 5, UInt8: 0>
==> 00000067: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 1, string_id: 149>  # String: 'replace' (Identifier)
==> 0000006c: <LoadConstString>: <Reg8: 7, string_id: 40566>  # String: '' (Identifier)
==> 00000070: <CreateRegExp>: <Reg8: 5, string_id: 6872, string_id: 40566, UInt32: 266>  # String: '^file:\\/\\/' (String)  # String: '' (Identifier)
==> 0000007e: <Call3>: <Reg8: 7, Reg8: 8, Reg8: 9, Reg8: 5, Reg8: 7>
==> 00000084: <Mov>: <Reg8: 2, Reg8: 6>
==> 00000087: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 6>
==> 0000008b: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000091: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 7, UInt8: 0>
==> 00000095: <Ret>: <Reg8: 5>
==> 00000097: <Mov>: <Reg8: 2, Reg8: 6>
==> 0000009a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 6>
==> 0000009e: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000a4: <Ret>: <Reg8: 5>
==> 000000a6: <Mov>: <Reg8: 2, Reg8: 6>
==> 000000a9: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 6>
==> 000000ad: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000b3: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 0, UInt8: 0>
==> 000000b7: <Ret>: <Reg8: 5>
==> 000000b9: <Mov>: <Reg8: 2, Reg8: 6>
==> 000000bc: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 6>
==> 000000c0: <Throw>: <Reg8: 0>
==> 000000c2: <GetParentEnvironment>: <Reg8: 5, UInt8: 1>
==> 000000c5: <CreateTopLevelEnvironment>: <Reg8: 7, UInt32: 1>
==> 000000cb: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 7>
==> 000000cf: <LoadFromEnvironment>: <Reg8: 8, Reg8: 1, UInt8: 0>
==> 000000d3: <LoadConstUndefined>: <Reg8: 13>
==> 000000d5: <StoreNPToEnvironment>: <Reg8: 7, UInt8: 0, Reg8: 13>
==> 000000d9: <GetEnvironment>: <Reg8: 7, Reg8: 5, UInt8: 2>
==> 000000dd: <LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 13>
==> 000000e1: <GetById>: <Reg8: 12, Reg8: 9, UInt8: 2, string_id: 49793>  # String: 'prepareExport' (Identifier)
==> 000000e7: <NewArray>: <Reg8: 11, UInt16: 1>
==> 000000eb: <DefineOwnInDenseArray>: <Reg8: 11, Reg8: 8, UInt8: 0>
==> 000000ef: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 8>
==> 000000f3: <GetById>: <Reg8: 9, Reg8: 8, UInt8: 3, string_id: 47748>  # String: 'getFileName' (Identifier)
==> 000000f9: <GetEnvironment>: <Reg8: 5, Reg8: 5, UInt8: 1>
==> 000000fd: <LoadFromEnvironment>: <Reg8: 5, Reg8: 5, UInt8: 3>
==> 00000101: <GetByIdShort>: <Reg8: 8, Reg8: 5, UInt8: 4, string_id: 131>  # String: 'current' (Identifier)
==> 00000106: <Call2>: <Reg8: 17, Reg8: 9, Reg8: 13, Reg8: 8>
==> 0000010b: <LoadFromEnvironment>: <Reg8: 7, Reg8: 7, UInt8: 14>
==> 0000010f: <GetById>: <Reg8: 8, Reg8: 7, UInt8: 5, string_id: 63199>  # String: 'getAggregationFromState' (Identifier)
==> 00000115: <GetByIdShort>: <Reg8: 7, Reg8: 5, UInt8: 4, string_id: 131>  # String: 'current' (Identifier)
==> 0000011a: <Call2>: <Reg8: 16, Reg8: 8, Reg8: 13, Reg8: 7>
==> 0000011f: <GetByIdShort>: <Reg8: 14, Reg8: 5, UInt8: 4, string_id: 131>  # String: 'current' (Identifier)
==> 00000124: <LoadConstString>: <Reg8: 18, string_id: 44636>  # String: '.zip' (Identifier)
==> 00000128: <CreateClosure>: <Reg8: 15, Reg8: 13, function_id: 39960>  # Function: [#39960  of 4 bytes]: 1 params @ offset 0x003fff86
==> 0000012d: <LoadConstUndefined>: <Reg8: 20>
==> 0000012f: <Mov>: <Reg8: 19, Reg8: 11>
==> 00000132: <Call>: <Reg8: 7, Reg8: 12, UInt8: 7>
==> 00000136: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 00000139: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 5>
==> 0000013d: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000140: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 5>
==> 00000144: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000014a: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 7, UInt8: 0>
==> 0000014e: <Ret>: <Reg8: 5>
==> 00000150: <Catch>: <Reg8: 5>
==> 00000152: <Mov>: <Reg8: 2, Reg8: 6>
==> 00000155: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 6>
==> 00000159: <Throw>: <Reg8: 5>
==> 0000015b: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000015e: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 0000017a
==> 00000162: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 0000016e
==> 00000166: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000016c: <Ret>: <Reg8: 3>
==> 0000016e: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000174: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 00000178: <Ret>: <Reg8: 3>
==> 0000017a: <Throw>: <Reg8: 0>
==> 0000017c: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 0000017f: <Mov>: <Reg8: 2, Reg8: 0>
==> 00000182: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 0>
==> 00000186: <LoadConstString>: <Reg8: 19, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 0000018a: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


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

### Function #39960

Parser record: => [Function #39960  of 4 bytes]: 1 params @ offset 0x003fff86

CreateClosure/CreateGenerator function references:
- none

~~~text
=> [Function #39960 "" of 4 bytes]: 1 params, frame size=1, strict=1, exc handler=0, debug info=0  @ offset 0x003fff86

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <Ret>: <Reg8: 0>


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

## Extended prepareExport generator window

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
 1061077:                             r20 = r13.uniqueId;
 1061078:                             r12[0] = r20;
 1061079:                             r20 = r13.customerId;
 1061080:                             r12[1] = r20;
 1061081:                             r12[2] = r19;
 1061082:                             r12[3] = r18;
 1061083:                             r12[4] = r17;
 1061084:                             r17 = r13.recordings;
 1061085:                             r17 = r17.length;
 1061086:                             r12[5] = r17;
 1061087:                             r17 = r11.length;
 1061088:                             r12[6] = r17;
 1061089:                             r14[1] = r12;
 1061090:                             r12 = 'Exporting recordings';
 1061091:                             r12 = r15.bind(r16)(r12, r14);
 1061092:                             r15 = _closure0_slot32;
 1061093:                             r14 = r15.find;
 1061094:                             r12 = function(a0) { // Environment: r7
 1061095:                                 r1 = a0;
 1061096:                                 r2 = r1.id;
 1061097:                                 r1 = _closure1_slot2;
 1061098:                                 r0 = r2 === r1;
 1061099:                                 return r0;
 1061100:                             };
 1061101:                             r12 = r14.bind(r15)(r12);
 1061102:                             r15 = r12.sequence;
 1061103:                             _closure1_slot5 = r15;
 1061104:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1061105:                             _closure1_slot6 = r12;
 1061106:                             r14 = r15.every;
 1061107:                             r12 = function(a0) { // Environment: r7
 1061108:                                 r3 = _closure1_slot6;
 1061109:                                 r2 = r3.includes;
 1061110:                                 r1 = a0;
 1061111:                                 r1 = r2.bind(r3)(r1);
 1061112:                                 r0 = !r1;
 1061113:                                 return r0;
 1061114:                             };
 1061115:                             r12 = r14.bind(r15)(r12);
 1061116:                             _closure1_slot7 = r12;
 1061117:                             r12 = _closure0_slot18;
 1061118:                             r12 = r12.getUniqueDeviceId;
 1061119:                             r12 = r12.bind(r9)(r13);
 1061120:                             _closure1_slot8 = r12;
 1061121:                             r8 = _closure0_slot5;
 1061122:                             r12 = r8.activateKeepAwakeAsync;
 1061123:                             r8 = 'export';
 1061124:                             r8 = r12.bind(r9)(r8);
 1061125:                             r8 = true;
 1061126:                             r8 = r10.bind(r9)(r8);
 1061127:                             r8 = new Array(0);
 1061128:                             _closure1_slot9 = r8;
 1061129:                             r8 = new Array(0);
 1061130:                             _closure1_slot10 = r8;
 1061131:                             r8 = global;
 1061132:                             r9 = r8.Promise;
 1061133:                             r8 = r9.all;
 1061134:                             r10 = r11.map;
 1061135:                             r7 = async function(a0) { // Environment: r7
 1061136:                                 r0 = undefined;
 1061137:                                 r1 = undefined;
 1061138:                                 r1 = arguments;
 1061139:                                 r4 = r1;
 1061140:                                 r3 = makeAsyncIterator;
 1061141:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1061142:                                     r2 = a0;
 1061143:                                     var _closure2_slot0 = r2;
 1061144:                                     r0 = 0;
 1061145:                                     var _closure2_slot5 = r0;
 1061146:                                     var _closure2_slot6 = r0;
 1061147:                                     var _closure2_slot4 = r0;
 1061148:                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1061149:                                         _fun39578: for(var _fun39578_ip = 0; ; ) switch(_fun39578_ip) {
 1061150: case 0:
 1061151:                                             r0 = _closure2_slot6;
 1061152:                                             r2 = r0;
 1061153:                                             r4 = 2;
 1061154:                                             if(!(r0 !== r4)) { _fun39578_ip = 908; continue _fun39578 }
 1061155: case 20:
 1061156:                                             r0 = arguments[1];
 1061157:                                             r3 = a0;
 1061158:                                             r21 = r2;
 1061159:                                             r7 = 3;
 1061160:                                             r20 = 0;
 1061161:                                             r18 = undefined;
 1061162:                                             r5 = 1;
 1061163:                                             r16 = global;
 1061164:                                             r15 = 'file://';
 1061165:                                             r14 = '.csv';
 1061166:                                             r13 = '/';
 1061167:                                             r12 = '';
 1061168:                                             r11 = '.tmp';
 1061169:                                             r10 = 5;
 1061170:                                             r9 = 4;
 1061171:                                             r8 = null;
 1061172:                                             if(!(r21 !== r7)) { _fun39578_ip = 878; continue _fun39578 }
 1061173: case 83: // try_start_0
 1061174:                                             r2 = r4;
 1061175:                                             _closure2_slot6 = r4;
 1061176:                                             r21 = _closure2_slot5;
 1061177:                                             if(!(r20 !== r21)) { _fun39578_ip = 705; continue _fun39578 }
 1061178: case 101:
 1061179:                                             if(!(r5 !== r21)) { _fun39578_ip = 390; continue _fun39578 }
 1061180: case 108:
 1061181:                                             if(!(r4 !== r21)) { _fun39578_ip = 321; continue _fun39578 }
 1061182: case 115:
 1061183:                                             if(!(r7 !== r21)) { _fun39578_ip = 285; continue _fun39578 }
 1061184: case 122:
 1061185:                                             if(!(r9 !== r21)) { _fun39578_ip = 239; continue _fun39578 }
 1061186: case 126:
 1061187:                                             if(!(r3 !== r5)) { _fun39578_ip = 230; continue _fun39578 }
 1061188: case 130:
 1061189:                                             if(!(r3 !== r4)) { _fun39578_ip = 207; continue _fun39578 }
 1061190: case 134:
 1061191:                                             _closure2_slot4 = r20;
 1061192:                                             r21 = _closure2_slot1;
 1061193:                                             r21 = _env_r21_slot2;
 1061194:                                             if(!(r21 != r8)) { _fun39578_ip = 192; continue _fun39578 }
 1061195: case 150:
 1061196:                                             r21 = _closure2_slot1;
 1061197:                                             r22 = _closure2_slot2;
 1061198:                                             r23 = _env_r22_slot9;
 1061199:                                             r22 = r23.push;
 1061200:                                             r24 = _env_r21_slot2;
 1061201:                                             r21 = r16.HermesInternal;
 1061202:                                             r21 = r21.concat;
 1061203:                                             r21 = r21.bind(r15)(r24);
 1061204:                                             r21 = r22.bind(r23)(r21);
 1061205: case 192:
 1061206:                                             r2 = r7;
 1061207:                                             _closure2_slot6 = r7;
 1061208: case 199: // try_end0
 1061209:                                             r21 = {'value': undefined, 'done': true};
 1061210:                                             return r21;
 1061211: case 207: // try_start_1
 1061212:                                             _closure2_slot4 = r20;
 1061213:                                             r2 = r7;
 1061214:                                             _closure2_slot6 = r7;
 1061215: case 218: // try_end1
 1061216:                                             r21 = {'value': null, 'done': true};
 1061217:                                             r21[0] = r0;
 1061218:                                             return r21;
 1061219: case 230: // try_start_2
 1061220:                                             r2 = r7;
 1061221:                                             _closure2_slot6 = r7;
 1061222:                                             throw r0;
 1061223: case 239:
 1061224:                                             if(!(r3 !== r5)) { _fun39578_ip = 276; continue _fun39578 }
 1061225: case 243:
 1061226:                                             if(!(r3 !== r4)) { _fun39578_ip = 257; continue _fun39578 }
 1061227: case 247:
 1061228:                                             r21 = _closure2_slot1;
 1061229:                                             r21 = _env_r21_slot5;
 1061230:                                             throw r21;
 1061231: case 257:
 1061232:                                             r2 = r7;
 1061233:                                             _closure2_slot6 = r7;
 1061234: case 264: // try_end2
 1061235:                                             r21 = {'value': null, 'done': true};
 1061236:                                             r21[0] = r0;
 1061237:                                             return r21;
 1061238: case 276: // try_start_3
 1061239:                                             r2 = r7;
 1061240:                                             _closure2_slot6 = r7;
 1061241:                                             throw r0;
 1061242: case 285:
 1061243:                                             if(!(r3 !== r5)) { _fun39578_ip = 312; continue _fun39578 }
 1061244: case 289:
 1061245:                                             if(!(r3 === r4)) { _fun39578_ip = 407; continue _fun39578 }
 1061246: case 293:
 1061247:                                             r2 = r7;
 1061248:                                             _closure2_slot6 = r7;
 1061249: case 300: // try_end3
 1061250:                                             r21 = {'value': null, 'done': true};
 1061251:                                             r21[0] = r0;
 1061252:                                             return r21;
 1061253: case 312: // try_start_4
 1061254:                                             r2 = r7;
 1061255:                                             _closure2_slot6 = r7;
 1061256:                                             throw r0;
 1061257: case 321:
 1061258:                                             r21 = _closure2_slot1;
 1061259:                                             r22 = _closure2_slot2;
 1061260:                                             r23 = _closure2_slot3;
 1061261:                                             r6 = r23;
 1061262:                                             _closure2_slot4 = r20;
 1061263:                                             _env_r21_slot5 = r23;
 1061264:                                             r22 = _closure1_slot21;
 1061265:                                             r22 = r22.safeUnlink;
 1061266:                                             r21 = _env_r21_slot4;
 1061267:                                             r22 = r22.bind(r18)(r21);
 1061268:                                             _closure2_slot5 = r9;
 1061269:                                             r2 = r5;
 1061270:                                             _closure2_slot6 = r5;
 1061271: case 378: // try_end4
 1061272:                                             r21 = {'value': null, 'done': false};
 1061273:                                             r21[0] = r22;
 1061274:                                             return r21;
 1061275: case 390: // try_start_5
 1061276:                                             if(!(r3 !== r5)) { _fun39578_ip = 696; continue _fun39578 }
 1061277: case 397:
 1061278:                                             if(!(r3 !== r4)) { _fun39578_ip = 677; continue _fun39578 }
 1061279: case 404:
 1061280:                                             if(r0) { _fun39578_ip = 525; continue _fun39578 }
 1061281: case 407:
 1061282:                                             r22 = _closure2_slot1;
 1061283:                                             r21 = _closure2_slot2;
 1061284:                                             r24 = _closure1_slot33;
 1061285:                                             r21 = _closure1_slot0;
 1061286:                                             r23 = r21.path;
 1061287:                                             r21 = r16.HermesInternal;
 1061288:                                             r21 = r21.concat;
 1061289:                                             r21 = r21.bind(r12)(r24, r13, r23);
 1061290:                                             _closure1_slot3 = r21;
 1061291:                                             r21 = _closure1_slot1;
 1061292:                                             r21 = r21 + r11;
 1061293:                                             _closure1_slot4 = r21;
 1061294:                                             r21 = _closure2_slot1;
 1061295:                                             r22 = _closure2_slot2;
 1061296:                                             _closure2_slot4 = r5;
 1061297:                                             r22 = _closure1_slot21;
 1061298:                                             r22 = r22.queueExportTask;
 1061299:                                             r21 = async function() { // Environment: r21
 1061300:                                                 r0 = undefined;
 1061301:                                                 r1 = undefined;
 1061302:                                                 r1 = arguments;
 1061303:                                                 r4 = r1;
 1061304:                                                 r3 = makeAsyncIterator;
 1061305:                                                 r2 = function* () { // Original name: ?anon_0_, environment: r1
 1061306:                                                     r0 = 0;
 1061307:                                                     var _closure2_slot12 = r0;
 1061308:                                                     var _closure2_slot13 = r0;
 1061309:                                                     var _closure2_slot10 = r0;
 1061310:                                                     r1 = function* () { // Original name: ?anon_0_, environment: r1
 1061311:                                                         _fun39997: for(var _fun39997_ip = 0; ; ) switch(_fun39997_ip) {
 1061312: case 0:
 1061313:                                                             r0 = _closure2_slot13;
 1061314:                                                             r2 = r0;
 1061315:                                                             r4 = 2;
 1061316:                                                             if(!(r0 !== r4)) { _fun39997_ip = 3193; continue _fun39997 }
 1061317: case 20:
 1061318:                                                             r0 = arguments[1];
 1061319:                                                             r3 = arguments[0];
 1061320:                                                             r48 = r2;
 1061321:                                                             r7 = 3;
 1061322:                                                             r47 = 9;
 1061323:                                                             r46 = 11;
 1061324:                                                             r45 = 16;
 1061325:                                                             r5 = 1;
 1061326:                                                             r44 = 0;
 1061327:                                                             r42 = undefined;
 1061328:                                                             r40 = 4;
 1061329:                                                             r39 = 5;
 1061330:                                                             r38 = 6;
 1061331:                                                             r37 = 7;
 1061332:                                                             r36 = 8;
 1061333:                                                             r35 = 21;
 1061334:                                                             r34 = null;
 1061335:                                                             r33 = 22;
 1061336:                                                             r32 = '.sqlite';
 1061337:                                                             r31 = '.csv';
 1061338:                                                             r30 = '.kml';
 1061339:                                                             r29 = '.xlsx';
 1061340:                                                             r28 = '.json';
 1061341:                                                             r27 = '.zip';
 1061342:                                                             r26 = 'logger.lowStorageSpace';
 1061343:                                                             r25 = 'logger.lowStorageMessage';
 1061344:                                                             r24 = 1.5;
 1061345:                                                             r23 = '.dir.tmp';
 1061346:                                                             r22 = 12;
 1061347:                                                             r21 = 10;
 1061348:                                                             r20 = global;
 1061349:                                                             r19 = '\n\n';
 1061350:                                                             r18 = '';
 1061351:                                                             r17 = 17;
 1061352:                                                             r16 = 'detailsScreen.alerts.failedToExport.title';
 1061353:                                                             r15 = 'detailsScreen.alerts.failedToExport.message';
 1061354:                                                             r14 = 14;
 1061355:                                                             r13 = 13;
 1061356:                                                             r12 = 15;
 1061357:                                                             r11 = 20;
 1061358:                                                             r10 = ': ';
 1061359:                                                             r9 = 18;
 1061360:                                                             r8 = 19;
 1061361:                                                             if(!(r48 !== r7)) { _fun39997_ip = 3163; continue _fun39997 }
 1061362: case 180: // try_start_0
 1061363:                                                             r2 = r4;
 1061364:                                                             _closure2_slot13 = r4;
 1061365:                                                             r48 = _closure2_slot12;
 1061366:                                                             SwitchImm(value_reg=48, jump_table_address=3211, default_jump_address=3039, unsigned_min_value=0, unsigned_max_value=21) // Switch table: [2950, 2293, 2062, 2006, 1954, 1902, 1850, 1798, 1505, 1436, 1394, 1180, 1034, 702, 643, 584, 564, 424, 365, 314, 258, 209];
 1061367: case 209:
 1061368:                                                             if(!(r3 !== r5)) { _fun39997_ip = 249; continue _fun39997 }
 1061369: case 213:
 1061370:                                                             if(!(r3 !== r4)) { _fun39997_ip = 230; continue _fun39997 }
 1061371: case 217:
 1061372:                                                             r51 = _closure2_slot8;
 1061373:                                                             _env_r51_slot2 = r0;
 1061374:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061375: case 230:
 1061376:                                                             r2 = r7;
 1061377:                                                             _closure2_slot13 = r7;
 1061378: case 237: // try_end0
 1061379:                                                             r48 = {'value': null, 'done': true};
 1061380:                                                             r48[0] = r0;
 1061381:                                                             return r48;
 1061382: case 249: // try_start_1
 1061383:                                                             r2 = r7;
 1061384:                                                             _closure2_slot13 = r7;
 1061385:                                                             throw r0;
 1061386: case 258:
 1061387:                                                             if(!(r3 !== r5)) { _fun39997_ip = 305; continue _fun39997 }
 1061388: case 262:
 1061389:                                                             if(!(r3 !== r4)) { _fun39997_ip = 286; continue _fun39997 }
 1061390: case 266:
 1061391:                                                             r48 = _closure2_slot8;
 1061392:                                                             r49 = _env_r48_slot4;
 1061393:                                                             _env_r48_slot2 = r49;
 1061394:                                                             r51 = r48;
 1061395:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061396: case 286:
 1061397:                                                             r2 = r7;
 1061398:                                                             _closure2_slot13 = r7;
 1061399: case 293: // try_end1
 1061400:                                                             r48 = {'value': null, 'done': true};
 1061401:                                                             r48[0] = r0;
 1061402:                                                             return r48;
 1061403: case 305: // try_start_2
 1061404:                                                             r2 = r7;
 1061405:                                                             _closure2_slot13 = r7;
 1061406:                                                             throw r0;
 1061407: case 314:
 1061408:                                                             if(!(r3 !== r5)) { _fun39997_ip = 356; continue _fun39997 }
 1061409: case 318:
 1061410:                                                             if(!(r3 !== r4)) { _fun39997_ip = 337; continue _fun39997 }
 1061411: case 322:
 1061412:                                                             r2 = r7;
 1061413:                                                             _closure2_slot13 = r7;
 1061414: case 329: // try_end2
 1061415:                                                             r48 = {'value': undefined, 'done': true};
 1061416:                                                             return r48;
 1061417: case 337: // try_start_3
 1061418:                                                             r2 = r7;
 1061419:                                                             _closure2_slot13 = r7;
 1061420: case 344: // try_end3
 1061421:                                                             r48 = {'value': null, 'done': true};
 1061422:                                                             r48[0] = r0;
 1061423:                                                             return r48;
 1061424: case 356: // try_start_4
 1061425:                                                             r2 = r7;
 1061426:                                                             _closure2_slot13 = r7;
 1061427:                                                             throw r0;
 1061428: case 365:
 1061429:                                                             if(!(r3 !== r5)) { _fun39997_ip = 415; continue _fun39997 }
 1061430: case 369:
 1061431:                                                             if(!(r3 !== r4)) { _fun39997_ip = 396; continue _fun39997 }
 1061432: case 373:
 1061433:                                                             r2 = r7;
 1061434:                                                             _closure2_slot13 = r7;
 1061435: case 380: // try_end4
 1061436:                                                             r49 = _closure2_slot4;
 1061437:                                                             r48 = {'value': null, 'done': true};
 1061438:                                                             r48[0] = r49;
 1061439:                                                             return r48;
 1061440: case 396: // try_start_5
 1061441:                                                             r2 = r7;
 1061442:                                                             _closure2_slot13 = r7;
 1061443: case 403: // try_end5
 1061444:                                                             r48 = {'value': null, 'done': true};
 1061445:                                                             r48[0] = r0;
 1061446:                                                             return r48;
 1061447: case 415: // try_start_6
 1061448:                                                             r2 = r7;
 1061449:                                                             _closure2_slot13 = r7;
 1061450:                                                             throw r0;
 1061451: case 424:
 1061452:                                                             if(!(r3 !== r5)) { _fun39997_ip = 555; continue _fun39997 }
 1061453: case 431:
 1061454:                                                             var _closure2_slot4 = r0;
 1061455:                                                             if(!(r3 !== r4)) { _fun39997_ip = 497; continue _fun39997 }
 1061456: case 439:
 1061457:                                                             _closure2_slot10 = r44;
 1061458:                                                             r48 = _closure2_slot9;
 1061459:                                                             r49 = _closure2_slot8;
 1061460:                                                             r49 = _closure0_slot21;
 1061461:                                                             r49 = r49.safeUnlink;
 1061462:                                                             r48 = _env_r48_slot4;
 1061463:                                                             r49 = r49.bind(r42)(r48);
 1061464:                                                             _closure2_slot12 = r8;
 1061465:                                                             r2 = r5;
 1061466:                                                             _closure2_slot13 = r5;
 1061467: case 485: // try_end6
 1061468:                                                             r48 = {'value': null, 'done': false};
 1061469:                                                             r48[0] = r49;
 1061470:                                                             return r48;
 1061471: case 497: // try_start_7
 1061472:                                                             _closure2_slot10 = r44;
 1061473:                                                             r48 = _closure2_slot9;
 1061474:                                                             r49 = _closure2_slot8;
 1061475:                                                             r49 = _closure0_slot21;
 1061476:                                                             r49 = r49.safeUnlink;
 1061477:                                                             r48 = _env_r48_slot4;
 1061478:                                                             r49 = r49.bind(r42)(r48);
 1061479:                                                             _closure2_slot12 = r9;
 1061480:                                                             r2 = r5;
 1061481:                                                             _closure2_slot13 = r5;
 1061482: case 543: // try_end7
 1061483:                                                             r48 = {'value': null, 'done': false};
 1061484:                                                             r48[0] = r49;
 1061485:                                                             return r48;
 1061486: case 555: // try_start_8
 1061487:                                                             r2 = r7;
 1061488:                                                             _closure2_slot13 = r7;
 1061489:                                                             throw r0;
 1061490: case 564:
 1061491:                                                             r48 = _closure2_slot11;
 1061492:                                                             r6 = r48;
 1061493:                                                             _closure2_slot10 = r4;
 1061494:                                                             r49 = _closure2_slot1;
 1061495:                                                             r49.return();
 1061496:                                                             throw r48;
 1061497: case 584:
 1061498:                                                             if(!(r3 !== r5)) { _fun39997_ip = 634; continue _fun39997 }
 1061499: case 588:
 1061500:                                                             if(!(r3 !== r4)) { _fun39997_ip = 615; continue _fun39997 }
 1061501: case 592:
 1061502:                                                             r2 = r7;
 1061503:                                                             _closure2_slot13 = r7;
 1061504: case 599: // try_end8
 1061505:                                                             r49 = _closure2_slot5;
 1061506:                                                             r48 = {'value': null, 'done': true};
 1061507:                                                             r48[0] = r49;
 1061508:                                                             return r48;
 1061509: case 615: // try_start_9
 1061510:                                                             r2 = r7;
 1061511:                                                             _closure2_slot13 = r7;
 1061512: case 622: // try_end9
 1061513:                                                             r48 = {'value': null, 'done': true};
 1061514:                                                             r48[0] = r0;
 1061515:                                                             return r48;
 1061516: case 634: // try_start_10
 1061517:                                                             r2 = r7;
 1061518:                                                             _closure2_slot13 = r7;
 1061519:                                                             throw r0;
 1061520: case 643:
 1061521:                                                             if(!(r3 !== r5)) { _fun39997_ip = 693; continue _fun39997 }
 1061522: case 647:
 1061523:                                                             if(!(r3 !== r4)) { _fun39997_ip = 674; continue _fun39997 }
 1061524: case 651:
 1061525:                                                             r2 = r7;
 1061526:                                                             _closure2_slot13 = r7;
 1061527: case 658: // try_end10
 1061528:                                                             r49 = _closure2_slot6;
 1061529:                                                             r48 = {'value': null, 'done': true};
 1061530:                                                             r48[0] = r49;
 1061531:                                                             return r48;
 1061532: case 674: // try_start_11
 1061533:                                                             r2 = r7;
 1061534:                                                             _closure2_slot13 = r7;
 1061535: case 681: // try_end11
 1061536:                                                             r48 = {'value': null, 'done': true};
 1061537:                                                             r48[0] = r0;
 1061538:                                                             return r48;
 1061539: case 693: // try_start_12
 1061540:                                                             r2 = r7;
 1061541:                                                             _closure2_slot13 = r7;
 1061542:                                                             throw r0;
 1061543: case 702:
 1061544:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1025; continue _fun39997 }
 1061545: case 709:
 1061546:                                                             var _closure2_slot5 = r0;
 1061547:                                                             if(!(r3 !== r4)) { _fun39997_ip = 967; continue _fun39997 }
 1061548: case 720:
 1061549:                                                             r48 = _closure2_slot9;
 1061550:                                                             r48 = _env_r48_slot5;
 1061551:                                                             r48 = r48.keptAsCsv;
 1061552:                                                             var _closure2_slot2 = r48;
 1061553:                                                             r49 = r48;
 1061554:                                                             r48 = r49[Symbol.iterator];
 1061555:                                                             r49 = r48().next;
 1061556:                                                             _closure2_slot2 = r49;
 1061557:                                                             var _closure2_slot1 = r48;
 1061558: case 752:
 1061559:                                                             r49 = _closure2_slot2;
 1061560:                                                             r48 = _closure2_slot1;
 1061561:                                                             r50 = r49().value;
 1061562:                                                             _closure2_slot1 = r48;
 1061563:                                                             if(!(r48 !== r42)) { _fun39997_ip = 909; continue _fun39997 }
 1061564: case 775:
 1061565:                                                             r49 = _closure2_slot9;
 1061566:                                                             r48 = _closure2_slot8;
 1061567:                                                             _closure2_slot10 = r7;
 1061568:                                                             _closure0_slot6 = r50;
 1061569:                                                             r50 = _closure1_slot10;
 1061570:                                                             r49 = r50.push;
 1061571:                                                             r48 = _closure1_slot0;
 1061572:                                                             r48 = r48.length;
 1061573:                                                             if(!(!(r48 > r5))) { _fun39997_ip = 827; continue _fun39997 }
 1061574: case 817:
 1061575:                                                             r48 = _closure2_slot9;
 1061576:                                                             r48 = _closure1_slot6;
 1061577:                                                             _fun39997_ip = 895; continue _fun39997;
 1061578: case 827:
 1061579:                                                             r52 = _closure2_slot8;
 1061580:                                                             r52 = _env_r52_slot0;
 1061581:                                                             r52 = r52.title;
 1061582:                                                             var _closure2_slot3 = r52;
 1061583:                                                             if(!(r52 == r34)) { _fun39997_ip = 865; continue _fun39997 }
 1061584: case 848:
 1061585:                                                             r52 = _closure2_slot8;
 1061586:                                                             r52 = _env_r52_slot0;
 1061587:                                                             r52 = r52.path;
 1061588:                                                             _closure2_slot3 = r52;
 1061589: case 865:
 1061590:                                                             r52 = _closure2_slot9;
 1061591:                                                             r54 = _closure2_slot3;
 1061592:                                                             r53 = _env_r52_slot6;
 1061593:                                                             r52 = r20.HermesInternal;
 1061594:                                                             r52 = r52.concat;
 1061595:                                                             r48 = r52.bind(r18)(r54, r10, r53);
 1061596: case 895:
 1061597:                                                             r48 = r49.bind(r50)(r48);
 1061598:                                                             _closure2_slot10 = r4;
 1061599:                                                             _fun39997_ip = 752; continue _fun39997;
 1061600: case 909:
 1061601:                                                             _closure2_slot10 = r44;
 1061602:                                                             r48 = _closure2_slot9;
 1061603:                                                             r49 = _closure2_slot8;
 1061604:                                                             r49 = _closure0_slot21;
 1061605:                                                             r49 = r49.safeUnlink;
 1061606:                                                             r48 = _closure1_slot4;
 1061607:                                                             r49 = r49.bind(r42)(r48);
 1061608:                                                             _closure2_slot12 = r11;
 1061609:                                                             r2 = r5;
 1061610:                                                             _closure2_slot13 = r5;
 1061611: case 955: // try_end12
 1061612:                                                             r48 = {'value': null, 'done': false};
 1061613:                                                             r48[0] = r49;
 1061614:                                                             return r48;
 1061615: case 967: // try_start_13
 1061616:                                                             _closure2_slot10 = r44;
 1061617:                                                             r48 = _closure2_slot9;
 1061618:                                                             r49 = _closure2_slot8;
 1061619:                                                             r49 = _closure0_slot21;
 1061620:                                                             r49 = r49.safeUnlink;
 1061621:                                                             r48 = _closure1_slot4;
 1061622:                                                             r49 = r49.bind(r42)(r48);
 1061623:                                                             _closure2_slot12 = r12;
 1061624:                                                             r2 = r5;
 1061625:                                                             _closure2_slot13 = r5;
 1061626: case 1013: // try_end13
 1061627:                                                             r48 = {'value': null, 'done': false};
 1061628:                                                             r48[0] = r49;
 1061629:                                                             return r48;
 1061630: case 1025: // try_start_14
 1061631:                                                             r2 = r7;
 1061632:                                                             _closure2_slot13 = r7;
 1061633:                                                             throw r0;
 1061634: case 1034:
 1061635:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1171; continue _fun39997 }
 1061636: case 1041:
 1061637:                                                             var _closure2_slot6 = r0;
 1061638:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1113; continue _fun39997 }
 1061639: case 1049:
 1061640:                                                             r49 = _closure2_slot9;
 1061641:                                                             r48 = _closure2_slot8;
 1061642:                                                             _closure0_slot5 = r0;
 1061643:                                                             r50 = _closure0_slot15;
 1061644:                                                             r50 = r50.zip;
 1061645:                                                             r49 = _closure0_slot4;
 1061646:                                                             r48 = _closure1_slot4;
 1061647:                                                             r49 = r50.bind(r42)(r49, r48, r44);
 1061648:                                                             _closure2_slot12 = r13;
 1061649:                                                             r2 = r5;
 1061650:                                                             _closure2_slot13 = r5;
 1061651: case 1101: // try_end14
 1061652:                                                             r48 = {'value': null, 'done': false};
 1061653:                                                             r48[0] = r49;
 1061654:                                                             return r48;
 1061655: case 1113: // try_start_15
 1061656:                                                             _closure2_slot10 = r44;
 1061657:                                                             r48 = _closure2_slot9;
 1061658:                                                             r49 = _closure2_slot8;
 1061659:                                                             r49 = _closure0_slot21;
 1061660:                                                             r49 = r49.safeUnlink;
 1061661:                                                             r48 = _closure1_slot4;
 1061662:                                                             r49 = r49.bind(r42)(r48);
 1061663:                                                             _closure2_slot12 = r14;
 1061664:                                                             r2 = r5;
 1061665:                                                             _closure2_slot13 = r5;
 1061666: case 1159: // try_end15
 1061667:                                                             r48 = {'value': null, 'done': false};
 1061668:                                                             r48[0] = r49;
 1061669:                                                             return r48;
 1061670: case 1171: // try_start_16
 1061671:                                                             r2 = r7;
 1061672:                                                             _closure2_slot13 = r7;
 1061673:                                                             throw r0;
 1061674: case 1180:
 1061675:                                                             r48 = _closure2_slot9;
 1061676:                                                             r49 = _closure2_slot8;
 1061677:                                                             r50 = _closure2_slot11;
 1061678:                                                             r6 = r50;
 1061679:                                                             _closure2_slot10 = r5;
 1061680:                                                             _closure1_slot7 = r50;
 1061681:                                                             r53 = _closure0_slot4;
 1061682:                                                             r52 = r53.captureException;
 1061683:                                                             r50 = _closure1_slot7;
 1061684:                                                             r50 = r52.bind(r53)(r50);
 1061685:                                                             r50 = _closure0_slot10;
 1061686:                                                             r53 = r50.Alert;
 1061687:                                                             r52 = r53.alert;
 1061688:                                                             r50 = _closure0_slot28;
 1061689:                                                             r54 = r50.i18n;
 1061690:                                                             r50 = r54.t;
 1061691:                                                             r50 = r50.bind(r54)(r16);
 1061692:                                                             r49 = _closure0_slot28;
 1061693:                                                             r54 = r49.i18n;
 1061694:                                                             r49 = r54.t;
 1061695:                                                             r55 = r49.bind(r54)(r15);
 1061696:                                                             r49 = _closure1_slot7;
 1061697:                                                             r54 = r49 == r34;
 1061698:                                                             r48 = undefined;
 1061699:                                                             if(r54) { _fun39997_ip = 1296; continue _fun39997 }
 1061700: case 1291:
 1061701:                                                             r48 = r49.message;
 1061702: case 1296:
 1061703:                                                             var _closure2_slot0 = r48;
 1061704:                                                             if(!(r48 == r34)) { _fun39997_ip = 1316; continue _fun39997 }
 1061705: case 1304:
 1061706:                                                             r48 = _closure2_slot9;
 1061707:                                                             r48 = _closure1_slot7;
 1061708:                                                             _closure2_slot0 = r48;
 1061709: case 1316:
 1061710:                                                             r48 = _closure2_slot8;
 1061711:                                                             r54 = _closure2_slot0;
 1061712:                                                             r49 = r20.HermesInternal;
 1061713:                                                             r49 = r49.concat;
 1061714:                                                             r49 = r49.bind(r18)(r55, r19, r54);
 1061715:                                                             r49 = r52.bind(r53)(r50, r49);
 1061716:                                                             r49 = _closure0_slot21;
 1061717:                                                             r49 = r49.safeUnlink;
 1061718:                                                             r48 = _closure1_slot4;
 1061719:                                                             r49 = r49.bind(r42)(r48);
 1061720:                                                             _closure2_slot12 = r17;
 1061721:                                                             r2 = r5;
 1061722:                                                             _closure2_slot13 = r5;
 1061723: case 1382: // try_end16
 1061724:                                                             r48 = {'value': null, 'done': false};
 1061725:                                                             r48[0] = r49;
 1061726:                                                             return r48;
 1061727: case 1394: // try_start_17
 1061728:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1427; continue _fun39997 }
 1061729: case 1398:
 1061730:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1408; continue _fun39997 }
~~~

## Pseudo-source source windows

### prepareExport declaration

Source line 1060945

~~~text
 1060925:                             r3 = {'value': null, 'done': true};
 1060926:                             r3[0] = r0;
 1060927:                             return r3;
 1060928: case 474:
 1060929:                             throw r0;
 1060930: case 476:
 1060931:                             r0 = 3;
 1060932:                             r2 = r0;
 1060933:                             _closure1_slot10 = r0;
 1060934:                             r21 = 'Generator functions may not be called on executing generators';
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
 1061077:                             r20 = r13.uniqueId;
 1061078:                             r12[0] = r20;
 1061079:                             r20 = r13.customerId;
 1061080:                             r12[1] = r20;
 1061081:                             r12[2] = r19;
 1061082:                             r12[3] = r18;
 1061083:                             r12[4] = r17;
 1061084:                             r17 = r13.recordings;
 1061085:                             r17 = r17.length;
 1061086:                             r12[5] = r17;
 1061087:                             r17 = r11.length;
 1061088:                             r12[6] = r17;
 1061089:                             r14[1] = r12;
 1061090:                             r12 = 'Exporting recordings';
 1061091:                             r12 = r15.bind(r16)(r12, r14);
 1061092:                             r15 = _closure0_slot32;
 1061093:                             r14 = r15.find;
 1061094:                             r12 = function(a0) { // Environment: r7
 1061095:                                 r1 = a0;
 1061096:                                 r2 = r1.id;
 1061097:                                 r1 = _closure1_slot2;
 1061098:                                 r0 = r2 === r1;
 1061099:                                 return r0;
 1061100:                             };
 1061101:                             r12 = r14.bind(r15)(r12);
 1061102:                             r15 = r12.sequence;
 1061103:                             _closure1_slot5 = r15;
 1061104:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1061105:                             _closure1_slot6 = r12;
 1061106:                             r14 = r15.every;
 1061107:                             r12 = function(a0) { // Environment: r7
 1061108:                                 r3 = _closure1_slot6;
 1061109:                                 r2 = r3.includes;
 1061110:                                 r1 = a0;
 1061111:                                 r1 = r2.bind(r3)(r1);
 1061112:                                 r0 = !r1;
 1061113:                                 return r0;
 1061114:                             };
 1061115:                             r12 = r14.bind(r15)(r12);
 1061116:                             _closure1_slot7 = r12;
 1061117:                             r12 = _closure0_slot18;
 1061118:                             r12 = r12.getUniqueDeviceId;
 1061119:                             r12 = r12.bind(r9)(r13);
 1061120:                             _closure1_slot8 = r12;
 1061121:                             r8 = _closure0_slot5;
 1061122:                             r12 = r8.activateKeepAwakeAsync;
 1061123:                             r8 = 'export';
 1061124:                             r8 = r12.bind(r9)(r8);
~~~

### nested prepareExport generator

Source line 1060951

~~~text
 1060931:                             r0 = 3;
 1060932:                             r2 = r0;
 1060933:                             _closure1_slot10 = r0;
 1060934:                             r21 = 'Generator functions may not be called on executing generators';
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
 1061077:                             r20 = r13.uniqueId;
 1061078:                             r12[0] = r20;
 1061079:                             r20 = r13.customerId;
 1061080:                             r12[1] = r20;
 1061081:                             r12[2] = r19;
 1061082:                             r12[3] = r18;
 1061083:                             r12[4] = r17;
 1061084:                             r17 = r13.recordings;
 1061085:                             r17 = r17.length;
 1061086:                             r12[5] = r17;
 1061087:                             r17 = r11.length;
 1061088:                             r12[6] = r17;
 1061089:                             r14[1] = r12;
 1061090:                             r12 = 'Exporting recordings';
 1061091:                             r12 = r15.bind(r16)(r12, r14);
 1061092:                             r15 = _closure0_slot32;
 1061093:                             r14 = r15.find;
 1061094:                             r12 = function(a0) { // Environment: r7
 1061095:                                 r1 = a0;
 1061096:                                 r2 = r1.id;
 1061097:                                 r1 = _closure1_slot2;
 1061098:                                 r0 = r2 === r1;
 1061099:                                 return r0;
 1061100:                             };
 1061101:                             r12 = r14.bind(r15)(r12);
 1061102:                             r15 = r12.sequence;
 1061103:                             _closure1_slot5 = r15;
 1061104:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1061105:                             _closure1_slot6 = r12;
 1061106:                             r14 = r15.every;
 1061107:                             r12 = function(a0) { // Environment: r7
 1061108:                                 r3 = _closure1_slot6;
 1061109:                                 r2 = r3.includes;
 1061110:                                 r1 = a0;
 1061111:                                 r1 = r2.bind(r3)(r1);
 1061112:                                 r0 = !r1;
 1061113:                                 return r0;
 1061114:                             };
 1061115:                             r12 = r14.bind(r15)(r12);
 1061116:                             _closure1_slot7 = r12;
 1061117:                             r12 = _closure0_slot18;
 1061118:                             r12 = r12.getUniqueDeviceId;
 1061119:                             r12 = r12.bind(r9)(r13);
 1061120:                             _closure1_slot8 = r12;
 1061121:                             r8 = _closure0_slot5;
 1061122:                             r12 = r8.activateKeepAwakeAsync;
 1061123:                             r8 = 'export';
 1061124:                             r8 = r12.bind(r9)(r8);
 1061125:                             r8 = true;
 1061126:                             r8 = r10.bind(r9)(r8);
 1061127:                             r8 = new Array(0);
 1061128:                             _closure1_slot9 = r8;
 1061129:                             r8 = new Array(0);
 1061130:                             _closure1_slot10 = r8;
~~~

Source line 1060967

~~~text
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
 1061077:                             r20 = r13.uniqueId;
 1061078:                             r12[0] = r20;
 1061079:                             r20 = r13.customerId;
 1061080:                             r12[1] = r20;
 1061081:                             r12[2] = r19;
 1061082:                             r12[3] = r18;
 1061083:                             r12[4] = r17;
 1061084:                             r17 = r13.recordings;
 1061085:                             r17 = r17.length;
 1061086:                             r12[5] = r17;
 1061087:                             r17 = r11.length;
 1061088:                             r12[6] = r17;
 1061089:                             r14[1] = r12;
 1061090:                             r12 = 'Exporting recordings';
 1061091:                             r12 = r15.bind(r16)(r12, r14);
 1061092:                             r15 = _closure0_slot32;
 1061093:                             r14 = r15.find;
 1061094:                             r12 = function(a0) { // Environment: r7
 1061095:                                 r1 = a0;
 1061096:                                 r2 = r1.id;
 1061097:                                 r1 = _closure1_slot2;
 1061098:                                 r0 = r2 === r1;
 1061099:                                 return r0;
 1061100:                             };
 1061101:                             r12 = r14.bind(r15)(r12);
 1061102:                             r15 = r12.sequence;
 1061103:                             _closure1_slot5 = r15;
 1061104:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1061105:                             _closure1_slot6 = r12;
 1061106:                             r14 = r15.every;
 1061107:                             r12 = function(a0) { // Environment: r7
 1061108:                                 r3 = _closure1_slot6;
 1061109:                                 r2 = r3.includes;
 1061110:                                 r1 = a0;
 1061111:                                 r1 = r2.bind(r3)(r1);
 1061112:                                 r0 = !r1;
 1061113:                                 return r0;
 1061114:                             };
 1061115:                             r12 = r14.bind(r15)(r12);
 1061116:                             _closure1_slot7 = r12;
 1061117:                             r12 = _closure0_slot18;
 1061118:                             r12 = r12.getUniqueDeviceId;
 1061119:                             r12 = r12.bind(r9)(r13);
 1061120:                             _closure1_slot8 = r12;
 1061121:                             r8 = _closure0_slot5;
 1061122:                             r12 = r8.activateKeepAwakeAsync;
 1061123:                             r8 = 'export';
 1061124:                             r8 = r12.bind(r9)(r8);
 1061125:                             r8 = true;
 1061126:                             r8 = r10.bind(r9)(r8);
 1061127:                             r8 = new Array(0);
 1061128:                             _closure1_slot9 = r8;
 1061129:                             r8 = new Array(0);
 1061130:                             _closure1_slot10 = r8;
 1061131:                             r8 = global;
 1061132:                             r9 = r8.Promise;
 1061133:                             r8 = r9.all;
 1061134:                             r10 = r11.map;
 1061135:                             r7 = async function(a0) { // Environment: r7
 1061136:                                 r0 = undefined;
 1061137:                                 r1 = undefined;
 1061138:                                 r1 = arguments;
 1061139:                                 r4 = r1;
 1061140:                                 r3 = makeAsyncIterator;
 1061141:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1061142:                                     r2 = a0;
 1061143:                                     var _closure2_slot0 = r2;
 1061144:                                     r0 = 0;
 1061145:                                     var _closure2_slot5 = r0;
 1061146:                                     var _closure2_slot6 = r0;
~~~

### temporary directory suffix

Source line 1061345

~~~text
 1061325:                                                             r5 = 1;
 1061326:                                                             r44 = 0;
 1061327:                                                             r42 = undefined;
 1061328:                                                             r40 = 4;
 1061329:                                                             r39 = 5;
 1061330:                                                             r38 = 6;
 1061331:                                                             r37 = 7;
 1061332:                                                             r36 = 8;
 1061333:                                                             r35 = 21;
 1061334:                                                             r34 = null;
 1061335:                                                             r33 = 22;
 1061336:                                                             r32 = '.sqlite';
 1061337:                                                             r31 = '.csv';
 1061338:                                                             r30 = '.kml';
 1061339:                                                             r29 = '.xlsx';
 1061340:                                                             r28 = '.json';
 1061341:                                                             r27 = '.zip';
 1061342:                                                             r26 = 'logger.lowStorageSpace';
 1061343:                                                             r25 = 'logger.lowStorageMessage';
 1061344:                                                             r24 = 1.5;
 1061345:                                                             r23 = '.dir.tmp';
 1061346:                                                             r22 = 12;
 1061347:                                                             r21 = 10;
 1061348:                                                             r20 = global;
 1061349:                                                             r19 = '\n\n';
 1061350:                                                             r18 = '';
 1061351:                                                             r17 = 17;
 1061352:                                                             r16 = 'detailsScreen.alerts.failedToExport.title';
 1061353:                                                             r15 = 'detailsScreen.alerts.failedToExport.message';
 1061354:                                                             r14 = 14;
 1061355:                                                             r13 = 13;
 1061356:                                                             r12 = 15;
 1061357:                                                             r11 = 20;
 1061358:                                                             r10 = ': ';
 1061359:                                                             r9 = 18;
 1061360:                                                             r8 = 19;
 1061361:                                                             if(!(r48 !== r7)) { _fun39997_ip = 3163; continue _fun39997 }
 1061362: case 180: // try_start_0
 1061363:                                                             r2 = r4;
 1061364:                                                             _closure2_slot13 = r4;
 1061365:                                                             r48 = _closure2_slot12;
 1061366:                                                             SwitchImm(value_reg=48, jump_table_address=3211, default_jump_address=3039, unsigned_min_value=0, unsigned_max_value=21) // Switch table: [2950, 2293, 2062, 2006, 1954, 1902, 1850, 1798, 1505, 1436, 1394, 1180, 1034, 702, 643, 584, 564, 424, 365, 314, 258, 209];
 1061367: case 209:
 1061368:                                                             if(!(r3 !== r5)) { _fun39997_ip = 249; continue _fun39997 }
 1061369: case 213:
 1061370:                                                             if(!(r3 !== r4)) { _fun39997_ip = 230; continue _fun39997 }
 1061371: case 217:
 1061372:                                                             r51 = _closure2_slot8;
 1061373:                                                             _env_r51_slot2 = r0;
 1061374:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061375: case 230:
 1061376:                                                             r2 = r7;
 1061377:                                                             _closure2_slot13 = r7;
 1061378: case 237: // try_end0
 1061379:                                                             r48 = {'value': null, 'done': true};
 1061380:                                                             r48[0] = r0;
 1061381:                                                             return r48;
 1061382: case 249: // try_start_1
 1061383:                                                             r2 = r7;
 1061384:                                                             _closure2_slot13 = r7;
 1061385:                                                             throw r0;
 1061386: case 258:
 1061387:                                                             if(!(r3 !== r5)) { _fun39997_ip = 305; continue _fun39997 }
 1061388: case 262:
 1061389:                                                             if(!(r3 !== r4)) { _fun39997_ip = 286; continue _fun39997 }
 1061390: case 266:
 1061391:                                                             r48 = _closure2_slot8;
 1061392:                                                             r49 = _env_r48_slot4;
 1061393:                                                             _env_r48_slot2 = r49;
 1061394:                                                             r51 = r48;
 1061395:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061396: case 286:
 1061397:                                                             r2 = r7;
 1061398:                                                             _closure2_slot13 = r7;
 1061399: case 293: // try_end1
 1061400:                                                             r48 = {'value': null, 'done': true};
 1061401:                                                             r48[0] = r0;
 1061402:                                                             return r48;
 1061403: case 305: // try_start_2
 1061404:                                                             r2 = r7;
 1061405:                                                             _closure2_slot13 = r7;
 1061406:                                                             throw r0;
 1061407: case 314:
 1061408:                                                             if(!(r3 !== r5)) { _fun39997_ip = 356; continue _fun39997 }
 1061409: case 318:
 1061410:                                                             if(!(r3 !== r4)) { _fun39997_ip = 337; continue _fun39997 }
 1061411: case 322:
 1061412:                                                             r2 = r7;
 1061413:                                                             _closure2_slot13 = r7;
 1061414: case 329: // try_end2
 1061415:                                                             r48 = {'value': undefined, 'done': true};
 1061416:                                                             return r48;
 1061417: case 337: // try_start_3
 1061418:                                                             r2 = r7;
 1061419:                                                             _closure2_slot13 = r7;
 1061420: case 344: // try_end3
 1061421:                                                             r48 = {'value': null, 'done': true};
 1061422:                                                             r48[0] = r0;
 1061423:                                                             return r48;
 1061424: case 356: // try_start_4
 1061425:                                                             r2 = r7;
 1061426:                                                             _closure2_slot13 = r7;
 1061427:                                                             throw r0;
 1061428: case 365:
 1061429:                                                             if(!(r3 !== r5)) { _fun39997_ip = 415; continue _fun39997 }
 1061430: case 369:
 1061431:                                                             if(!(r3 !== r4)) { _fun39997_ip = 396; continue _fun39997 }
 1061432: case 373:
 1061433:                                                             r2 = r7;
 1061434:                                                             _closure2_slot13 = r7;
 1061435: case 380: // try_end4
 1061436:                                                             r49 = _closure2_slot4;
 1061437:                                                             r48 = {'value': null, 'done': true};
 1061438:                                                             r48[0] = r49;
 1061439:                                                             return r48;
 1061440: case 396: // try_start_5
 1061441:                                                             r2 = r7;
 1061442:                                                             _closure2_slot13 = r7;
 1061443: case 403: // try_end5
 1061444:                                                             r48 = {'value': null, 'done': true};
 1061445:                                                             r48[0] = r0;
 1061446:                                                             return r48;
 1061447: case 415: // try_start_6
 1061448:                                                             r2 = r7;
 1061449:                                                             _closure2_slot13 = r7;
 1061450:                                                             throw r0;
 1061451: case 424:
 1061452:                                                             if(!(r3 !== r5)) { _fun39997_ip = 555; continue _fun39997 }
 1061453: case 431:
 1061454:                                                             var _closure2_slot4 = r0;
 1061455:                                                             if(!(r3 !== r4)) { _fun39997_ip = 497; continue _fun39997 }
 1061456: case 439:
 1061457:                                                             _closure2_slot10 = r44;
 1061458:                                                             r48 = _closure2_slot9;
 1061459:                                                             r49 = _closure2_slot8;
 1061460:                                                             r49 = _closure0_slot21;
 1061461:                                                             r49 = r49.safeUnlink;
 1061462:                                                             r48 = _env_r48_slot4;
 1061463:                                                             r49 = r49.bind(r42)(r48);
 1061464:                                                             _closure2_slot12 = r8;
 1061465:                                                             r2 = r5;
 1061466:                                                             _closure2_slot13 = r5;
 1061467: case 485: // try_end6
 1061468:                                                             r48 = {'value': null, 'done': false};
 1061469:                                                             r48[0] = r49;
 1061470:                                                             return r48;
 1061471: case 497: // try_start_7
 1061472:                                                             _closure2_slot10 = r44;
 1061473:                                                             r48 = _closure2_slot9;
 1061474:                                                             r49 = _closure2_slot8;
 1061475:                                                             r49 = _closure0_slot21;
 1061476:                                                             r49 = r49.safeUnlink;
 1061477:                                                             r48 = _env_r48_slot4;
 1061478:                                                             r49 = r49.bind(r42)(r48);
 1061479:                                                             _closure2_slot12 = r9;
 1061480:                                                             r2 = r5;
 1061481:                                                             _closure2_slot13 = r5;
 1061482: case 543: // try_end7
 1061483:                                                             r48 = {'value': null, 'done': false};
 1061484:                                                             r48[0] = r49;
 1061485:                                                             return r48;
 1061486: case 555: // try_start_8
 1061487:                                                             r2 = r7;
 1061488:                                                             _closure2_slot13 = r7;
 1061489:                                                             throw r0;
 1061490: case 564:
 1061491:                                                             r48 = _closure2_slot11;
 1061492:                                                             r6 = r48;
 1061493:                                                             _closure2_slot10 = r4;
 1061494:                                                             r49 = _closure2_slot1;
 1061495:                                                             r49.return();
 1061496:                                                             throw r48;
 1061497: case 584:
 1061498:                                                             if(!(r3 !== r5)) { _fun39997_ip = 634; continue _fun39997 }
 1061499: case 588:
 1061500:                                                             if(!(r3 !== r4)) { _fun39997_ip = 615; continue _fun39997 }
 1061501: case 592:
 1061502:                                                             r2 = r7;
 1061503:                                                             _closure2_slot13 = r7;
 1061504: case 599: // try_end8
 1061505:                                                             r49 = _closure2_slot5;
 1061506:                                                             r48 = {'value': null, 'done': true};
 1061507:                                                             r48[0] = r49;
 1061508:                                                             return r48;
 1061509: case 615: // try_start_9
 1061510:                                                             r2 = r7;
 1061511:                                                             _closure2_slot13 = r7;
 1061512: case 622: // try_end9
 1061513:                                                             r48 = {'value': null, 'done': true};
 1061514:                                                             r48[0] = r0;
 1061515:                                                             return r48;
 1061516: case 634: // try_start_10
 1061517:                                                             r2 = r7;
 1061518:                                                             _closure2_slot13 = r7;
 1061519:                                                             throw r0;
 1061520: case 643:
 1061521:                                                             if(!(r3 !== r5)) { _fun39997_ip = 693; continue _fun39997 }
 1061522: case 647:
 1061523:                                                             if(!(r3 !== r4)) { _fun39997_ip = 674; continue _fun39997 }
 1061524: case 651:
~~~

### ZIP extension constant

Source line 569023

~~~text
  569003:                     r2 = global;
  569004:                     r5 = r2.JSON;
  569005:                     r4 = r5.parse;
  569006:                     r6 = _closure0_slot0;
  569007:                     r6 = r6.decompress;
  569008:                     r7 = r2.Array;
  569009:                     r2 = r7.from;
  569010:                     r2 = r2.bind(r7)(r8);
  569011:                     r2 = r6.bind(r3)(r2);
  569012:                     r4 = r4.bind(r5)(r2);
  569013:                     r1 = r4;
  569014:                     r2 = _closure0_slot67;
  569015:                     r2 = r2.bind(r3)(r4);
  569016:                     r4['fileFormat'] = r2;
  569017:                     r2 = _closure0_slot55;
  569018:                     r2 = r4[r2];
  569019:                     if(!r2) { _fun13678_ip = 172; continue _fun13678 }
  569020: case 142:
  569021:                     r2 = r1;
  569022:                     r4 = r2.fileFormat;
  569023:                     r2 = '.zip';
  569024:                     if(!(r4 === r2)) { _fun13678_ip = 172; continue _fun13678 }
  569025: case 159:
  569026:                     r4 = r1;
  569027:                     r2 = _closure0_slot69;
  569028:                     r4['fileFormat'] = r2;
  569029: case 172:
  569030:                     r2 = _closure0_slot68;
  569031:                     r2 = r2.bind(r3)(r1);
  569032:                     r1['fileName'] = r2;
  569033: case 187: // try_end0
  569034:                     return r1;
  569035: case 189: // catch_target0
  569036:                     CatchBlockStart(arg_register=4);
  569037:                     r3 = a1;
  569038:                     r1 = global;
  569039:                     r2 = r1.console;
  569040:                     r1 = r2.log;
  569041:                     r1 = r1.bind(r2)(r4);
  569042:                     r1 = null;
  569043:                     if(!(r3 != r1)) { _fun13678_ip = 261; continue _fun13678 }
  569044: case 218:
  569045:                     r1 = _closure0_slot35;
  569046:                     r2 = r1.Alert;
  569047:                     r1 = r2.alert;
  569048:                     r0 = _closure0_slot36;
  569049:                     r5 = r0.i18n;
  569050:                     r4 = r5.t;
  569051:                     r0 = 'stateAlerts.error';
  569052:                     r0 = r4.bind(r5)(r0);
  569053:                     r0 = r1.bind(r2)(r0, r3);
  569054: case 261:
  569055:                     r0 = {};
  569056:                     return r0;
  569057:                 }
  569058:             };
  569059:             var _closure0_slot56 = r11;
  569060:             r10 = function(a0, a1) { // Original name: getActiveFusionModes, environment: r3
  569061:                 _fun13759: for(var _fun13759_ip = 0; ; ) switch(_fun13759_ip) {
  569062: case 0:
  569063:                     r8 = a0;
  569064:                     var _closure1_slot0 = r8;
  569065:                     r7 = a1;
  569066:                     r6 = undefined;
  569067:                     r12 = undefined;
  569068:                     r11 = undefined;
  569069:                     r10 = undefined;
  569070:                     r0 = {};
  569071:                     r1 = global;
  569072:                     r3 = r1.Object;
  569073:                     r2 = r3.entries;
  569074:                     r1 = _closure0_slot39;
  569075:                     r1 = r1.FUSION_CATEGORIES;
  569076:                     r1 = r2.bind(r3)(r1);
  569077:                     r5 = r1;
  569078:                     r2 = r5[Symbol.iterator];
  569079:                     r5 = r2().next;
  569080:                     r4 = 0;
  569081:                     r3 = 'system';
  569082:                     r1 = null;
  569083: case 71:
  569084:                     r14 = r5;
  569085:                     r15 = r14().value;
  569086:                     r14 = r2;
  569087:                     if(!(r14 !== r6)) { _fun13759_ip = 267; continue _fun13759 }
  569088: case 88: // try_start_0
  569089:                     r17 = r15;
  569090:                     r14 = r17[Symbol.iterator];
  569091:                     r17 = r14().next;
  569092:                     r15 = r17;
  569093:                     r18 = r15().value;
  569094:                     r15 = r14;
  569095:                     r15 = r15 === r6;
  569096:                     r16 = undefined;
  569097:                     if(r15) { _fun13759_ip = 116; continue _fun13759 }
  569098: case 113:
  569099:                     r16 = r18;
  569100: case 116:
  569101:                     r12 = r16;
  569102:                     r16 = undefined;
  569103:                     if(r15) { _fun13759_ip = 149; continue _fun13759 }
  569104: case 124:
  569105:                     r18 = r17().value;
  569106:                     r17 = r14;
  569107:                     r17 = r17 === r6;
  569108:                     r16 = undefined;
  569109:                     r15 = r17;
  569110:                     if(r17) { _fun13759_ip = 149; continue _fun13759 }
  569111: case 143:
  569112:                     r16 = r18;
  569113:                     r15 = r17;
  569114: case 149:
  569115:                     r11 = r16;
  569116:                     if(r15) { _fun13759_ip = 158; continue _fun13759 }
  569117: case 155:
  569118:                     r14.return();
  569119: case 158:
  569120:                     r15 = r8 == r1;
  569121:                     r14 = undefined;
  569122:                     if(r15) { _fun13759_ip = 193; continue _fun13759 }
  569123: case 167:
  569124:                     r15 = r11;
  569125:                     r15 = r15.key;
  569126:                     r15 = r8[r15];
  569127:                     r16 = r15 == r1;
  569128:                     r14 = undefined;
  569129:                     if(r16) { _fun13759_ip = 193; continue _fun13759 }
  569130: case 188:
  569131:                     r14 = r15.mode;
  569132: case 193:
  569133:                     if(!(r14 == r1)) { _fun13759_ip = 200; continue _fun13759 }
  569134: case 197:
  569135:                     r14 = r3;
  569136: case 200:
  569137:                     r10 = r14;
  569138:                     if(!(r14 !== r3)) { _fun13759_ip = 250; continue _fun13759 }
  569139: case 207:
  569140:                     if(!r7) { _fun13759_ip = 240; continue _fun13759 }
  569141: case 210:
  569142:                     r15 = _closure0_slot64;
  569143:                     r14 = r10;
  569144:                     r16 = r15.bind(r4)(r14);
  569145:                     r15 = r16.some;
  569146:                     r14 = function(a0) { // Environment: r9
  569147:                         r3 = a0;
  569148:                         r2 = r3.check;
  569149:                         r1 = _closure1_slot0;
  569150:                         r1 = r2.bind(r3)(r1);
  569151:                         r0 = !r1;
  569152:                         return r0;
  569153:                     };
  569154:                     r14 = r15.bind(r16)(r14);
  569155:                     if(r14) { _fun13759_ip = 255; continue _fun13759 }
  569156: case 240:
  569157:                     r15 = r12;
  569158:                     r14 = r10;
  569159:                     r0[r15] = r14;
  569160: case 250:
  569161:                     _fun13759_ip = 71; continue _fun13759;
  569162: case 255:
  569163:                     _fun13759_ip = 71; continue _fun13759;
  569164: case 260: // try_end0 // catch_target0
  569165:                     CatchBlockStart(arg_register=1);
  569166:                     r2.return();
  569167:                     throw r1;
  569168: case 267:
  569169:                     return r0;
  569170:                 }
  569171:             };
  569172:             var _closure0_slot62 = r10;
  569173:             r8 = function(a0) { // Original name: checkZooParams, environment: r3
  569174:                 _fun13761: for(var _fun13761_ip = 0; ; ) switch(_fun13761_ip) {
  569175: case 0:
  569176:                     r9 = a0;
  569177:                     r8 = undefined;
  569178:                     r20 = undefined;
  569179:                     r19 = undefined;
  569180:                     r18 = undefined;
  569181:                     r17 = undefined;
  569182:                     r16 = undefined;
  569183:                     r15 = undefined;
  569184:                     r14 = undefined;
  569185:                     r13 = undefined;
  569186:                     r12 = undefined;
  569187:                     r11 = undefined;
  569188:                     r10 = undefined;
  569189:                     r0 = new Array(0);
  569190:                     r7 = global;
  569191:                     r3 = r7.Object;
  569192:                     r2 = r3.values;
  569193:                     r1 = _closure0_slot39;
  569194:                     r1 = r1.FUSION_CATEGORIES;
  569195:                     r1 = r2.bind(r3)(r1);
  569196:                     r6 = r1;
  569197:                     r2 = r6[Symbol.iterator];
  569198:                     r6 = r2().next;
  569199:                     r5 = 'route';
  569200:                     r4 = 'mode';
  569201:                     r3 = 1;
  569202:                     r1 = null;
~~~

Source line 569466

~~~text
  569446: case 41:
  569447:                     r2 = new Array(0);
  569448: case 45:
  569449:                     return r2;
  569450:                 }
  569451:             };
  569452:             var _closure0_slot64 = r4;
  569453:             r7 = function(a0) { // Original name: getFileFormat
  569454:                 _fun13818: for(var _fun13818_ip = 0; ; ) switch(_fun13818_ip) {
  569455: case 0:
  569456:                     r3 = a0;
  569457:                     r0 = null;
  569458:                     r1 = r3 == r0;
  569459:                     r2 = undefined;
  569460:                     if(r1) { _fun13818_ip = 20; continue _fun13818 }
  569461: case 14:
  569462:                     r2 = r3.fileFormat;
  569463: case 20:
  569464:                     if(!(r2 == r0)) { _fun13818_ip = 28; continue _fun13818 }
  569465: case 24:
  569466:                     r2 = '.zip';
  569467: case 28:
  569468:                     return r2;
  569469:                 }
  569470:             };
  569471:             var _closure0_slot67 = r7;
  569472:             r4 = function(a0) { // Original name: getFileName
  569473:                 _fun13820: for(var _fun13820_ip = 0; ; ) switch(_fun13820_ip) {
  569474: case 0:
  569475:                     r3 = a0;
  569476:                     r0 = null;
  569477:                     r1 = r3 == r0;
  569478:                     r2 = undefined;
  569479:                     if(r1) { _fun13820_ip = 20; continue _fun13820 }
  569480: case 14:
  569481:                     r2 = r3.fileName;
  569482: case 20:
  569483:                     if(!(r2 == r0)) { _fun13820_ip = 28; continue _fun13820 }
  569484: case 24:
  569485:                     r2 = 'RECORDING_NAME-DATETIME_UTC_FORMATTED';
  569486: case 28:
  569487:                     return r2;
  569488:                 }
  569489:             };
  569490:             var _closure0_slot68 = r4;
  569491:             r9 = global;
  569492:             r16 = r9.Object;
  569493:             r15 = r16.defineProperty;
  569494:             r14 = '__esModule';
  569495:             r13 = {'value': true};
  569496:             r13 = r15.bind(r16)(r6, r14, r13);
  569497:             r16 = r9.Object;
  569498:             r15 = r16.defineProperty;
  569499:             r14 = {'enumerable': true, 'get': null};
  569500:             r13 = function() { // Original name: get, environment: r3
  569501:                 r0 = _closure0_slot41;
  569502:                 r0 = r0.getSensorEnabled;
  569503:                 return r0;
  569504:             };
  569505:             r14[1] = r13;
  569506:             r13 = 'getSensorEnabled';
  569507:             r13 = r15.bind(r16)(r6, r13, r14);
  569508:             r16 = r9.Object;
  569509:             r15 = r16.defineProperty;
  569510:             r14 = {'enumerable': true, 'get': null};
  569511:             r13 = function() { // Original name: get, environment: r3
  569512:                 r0 = _closure0_slot41;
  569513:                 r0 = r0.getSensorSpeed;
  569514:                 return r0;
  569515:             };
  569516:             r14[1] = r13;
  569517:             r13 = 'getSensorSpeed';
  569518:             r13 = r15.bind(r16)(r6, r13, r14);
  569519:             r16 = r9.Object;
  569520:             r15 = r16.defineProperty;
  569521:             r14 = {'enumerable': true, 'get': null};
  569522:             r13 = function() { // Original name: get, environment: r3
  569523:                 r0 = _closure0_slot41;
  569524:                 r0 = r0.getUncalibrated;
  569525:                 return r0;
  569526:             };
  569527:             r14[1] = r13;
  569528:             r13 = 'getUncalibrated';
  569529:             r13 = r15.bind(r16)(r6, r13, r14);
  569530:             r16 = r9.Object;
  569531:             r15 = r16.defineProperty;
  569532:             r14 = {'enumerable': true, 'get': null};
  569533:             r13 = function() { // Original name: get, environment: r3
  569534:                 r0 = _closure0_slot41;
  569535:                 r0 = r0.getStandardise;
  569536:                 return r0;
  569537:             };
  569538:             r14[1] = r13;
  569539:             r13 = 'getStandardise';
  569540:             r13 = r15.bind(r16)(r6, r13, r14);
  569541:             r16 = r9.Object;
  569542:             r15 = r16.defineProperty;
  569543:             r14 = {'enumerable': true, 'get': null};
  569544:             r13 = function() { // Original name: get, environment: r3
  569545:                 r0 = _closure0_slot41;
  569546:                 r0 = r0.getCoordinatesCloaking;
  569547:                 return r0;
  569548:             };
  569549:             r14[1] = r13;
  569550:             r13 = 'getCoordinatesCloaking';
  569551:             r13 = r15.bind(r16)(r6, r13, r14);
  569552:             r16 = r9.Object;
  569553:             r15 = r16.defineProperty;
  569554:             r14 = {'enumerable': true, 'get': null};
  569555:             r13 = function() { // Original name: get, environment: r3
  569556:                 r0 = _closure0_slot41;
  569557:                 r0 = r0.recordsUncalibrated;
  569558:                 return r0;
  569559:             };
  569560:             r14[1] = r13;
  569561:             r13 = 'recordsUncalibrated';
  569562:             r13 = r15.bind(r16)(r6, r13, r14);
  569563:             r16 = r9.Object;
  569564:             r15 = r16.defineProperty;
  569565:             r14 = {'enumerable': true, 'get': null};
  569566:             r13 = function() { // Original name: get, environment: r3
  569567:                 r0 = _closure0_slot43;
  569568:                 return r0;
  569569:             };
  569570:             r14[1] = r13;
  569571:             r13 = 'STATE_KEY';
  569572:             r13 = r15.bind(r16)(r6, r13, r14);
  569573:             r13 = function(a0, a1, a2) { // Original name: getData, environment: r3
  569574:                 _fun13672: for(var _fun13672_ip = 0; ; ) switch(_fun13672_ip) {
  569575: case 0:
  569576:                     r6 = a0;
  569577:                     r3 = a2;
  569578:                     var _closure1_slot0 = r3;
  569579:                     var _closure1_slot1 = r6;
  569580:                     r5 = r6.indexOf;
  569581:                     r4 = 'totalacceleration';
  569582:                     r4 = r5.bind(r6)(r4);
  569583:                     r0 = -1;
  569584:                     if(!(r4 !== r0)) { _fun13672_ip = 87; continue _fun13672 }
  569585: case 44:
  569586:                     r4 = r6.indexOf;
  569587:                     r5 = 'accelerometer';
  569588:                     r4 = r4.bind(r6)(r5);
  569589:                     if(!(r4 === r0)) { _fun13672_ip = 87; continue _fun13672 }
  569590: case 62:
  569591:                     r4 = new Array(1);
  569592:                     r8 = 0;
  569593:                     r10 = r4;
  569594:                     r9 = r6;
  569595:                     r0 = arraySpread(r11, r10, r9);
  569596:                     r4[0] = r5;
  569597:                     _closure1_slot1 = r4;
  569598: case 87:
  569599:                     r4 = _closure0_slot45;
  569600:                     r1 = undefined;
  569601:                     r7 = r4.bind(r1)();
  569602:                     r6 = r7.map;
  569603:                     r4 = function(a0) { // Environment: r2
  569604:                         r1 = a0;
  569605:                         r0 = {};
  569606:                         r5 = r0;
  569607:                         r4 = r1;
  569608:                         r2 = copyDataProperties(r6, r5);
  569609:                         r3 = r1.data;
  569610:                         r2 = r3.filter;
  569611:                         r1 = function(a0) { // Environment: r1
  569612:                             r4 = _closure1_slot1;
  569613:                             r3 = r4.indexOf;
  569614:                             r2 = a0;
  569615:                             r5 = r2.title;
  569616:                             r2 = r5.toLowerCase;
  569617:                             r2 = r2.bind(r5)();
  569618:                             r2 = r3.bind(r4)(r2);
  569619:                             r0 = -1;
  569620:                             r1 = r2 !== r0;
  569621:                             return r1;
  569622:                         };
  569623:                         r1 = r2.bind(r3)(r1);
  569624:                         r0['data'] = r1;
  569625:                         return r0;
  569626:                     };
  569627:                     r7 = r6.bind(r7)(r4);
  569628:                     r6 = r7.filter;
  569629:                     r4 = function(a0) {
  569630:                         r2 = a0;
  569631:                         r2 = r2.data;
  569632:                         r2 = r2.length;
  569633:                         r0 = 0;
  569634:                         r1 = r2 > r0;
  569635:                         return r1;
  569636:                     };
  569637:                     r6 = r6.bind(r7)(r4);
  569638:                     r4 = r6;
  569639:                     if(!(r3 !== r1)) { _fun13672_ip = 153; continue _fun13672 }
  569640: case 137:
  569641:                     r3 = r6.sort;
  569642:                     r2 = function(a0, a1) { // Environment: r2
  569643:                         r3 = _closure1_slot0;
  569644:                         r1 = r3.indexOf;
  569645:                         r0 = a0;
~~~

Source line 569849

~~~text
  569829:                             r1[r3] = r2;
  569830: case 97:
  569831:                             return r1;
  569832:                         }
  569833:                     };
  569834:                     r10 = r5.bind(r6)(r2, r4);
  569835:                     r4 = r10.keepAwake;
  569836:                     r2 = 'On & Black';
  569837:                     if(!(r4 === r2)) { _fun13677_ip = 73; continue _fun13677 }
  569838: case 53:
  569839:                     r2 = 'On & Dim';
  569840:                     r10['keepAwake'] = r2;
  569841:                     r2 = _closure0_slot54;
  569842:                     r1 = true;
  569843:                     r10[r2] = r1;
  569844: case 73:
  569845:                     r4 = r10.fileFormat;
  569846:                     r2 = _closure0_slot69;
  569847:                     if(!(r4 === r2)) { _fun13677_ip = 107; continue _fun13677 }
  569848: case 87:
  569849:                     r2 = '.zip';
  569850:                     r10['fileFormat'] = r2;
  569851:                     r2 = _closure0_slot55;
  569852:                     r1 = true;
  569853:                     r10[r2] = r1;
  569854: case 107:
  569855:                     r4 = a1;
  569856:                     r2 = _closure0_slot2;
  569857:                     r7 = r2.Buffer;
  569858:                     r6 = r7.from;
  569859:                     r2 = _closure0_slot0;
  569860:                     r8 = r2.compress;
  569861:                     r2 = global;
  569862:                     r9 = r2.JSON;
  569863:                     r5 = r9.stringify;
  569864:                     r0 = 0;
  569865:                     r1 = null;
  569866:                     r5 = r5.bind(r9)(r10, r1, r0);
  569867:                     r0 = 10;
  569868:                     r1 = undefined;
  569869:                     r5 = r8.bind(r1)(r5, r0);
  569870:                     r7 = r6.bind(r7)(r5);
  569871:                     r6 = r7.toString;
  569872:                     r5 = 'base64';
  569873:                     r6 = r6.bind(r7)(r5);
  569874:                     if(r4) { _fun13677_ip = 194; continue _fun13677 }
  569875: case 192:
  569876:                     return r6;
  569877: case 194:
  569878:                     r3 = _closure0_slot37;
  569879:                     r5 = r3.APP_URL;
  569880:                     r2 = r2.HermesInternal;
  569881:                     r4 = r2.concat;
  569882:                     r3 = 'config/';
  569883:                     r2 = '';
  569884:                     r2 = r4.bind(r2)(r5, r3, r6);
  569885:                     return r2;
  569886:                 }
  569887:             };
  569888:             r6['getExportable'] = r12;
  569889:             r6['decodeConfig'] = r11;
  569890:             r11 = function(a0, a1, a2, a3, a4, a5) { // Original name: restoreFromExported, environment: r3
  569891:                 _fun13679: for(var _fun13679_ip = 0; ; ) switch(_fun13679_ip) {
  569892: case 0:
  569893:                     r5 = a1;
  569894:                     r7 = a5;
  569895:                     var _closure1_slot0 = r7;
  569896:                     r10 = _closure0_slot56;
  569897:                     r2 = undefined;
  569898:                     r9 = a4;
  569899:                     r7 = a0;
  569900:                     r9 = r10.bind(r2)(r7, r9);
  569901:                     var _closure1_slot1 = r9;
  569902:                     r11 = global;
  569903:                     r10 = r11.Object;
  569904:                     r7 = r10.keys;
  569905:                     r7 = r7.bind(r10)(r9);
  569906:                     r7 = r7.length;
  569907:                     r0 = 0;
  569908:                     if(!(r7 !== r0)) { _fun13679_ip = 809; continue _fun13679 }
  569909: case 70:
  569910:                     r7 = r9.merge;
  569911:                     r3 = null;
  569912:                     if(!(r7 == r3)) { _fun13679_ip = 687; continue _fun13679 }
  569913: case 85:
  569914:                     r12 = a3;
  569915:                     r10 = {};
  569916:                     var _closure1_slot2 = r10;
  569917:                     r1 = false;
  569918:                     var _closure1_slot3 = r1;
  569919:                     if(r12) { _fun13679_ip = 136; continue _fun13679 }
  569920: case 103:
  569921:                     r1 = r5 == r3;
  569922:                     r13 = undefined;
  569923:                     if(r1) { _fun13679_ip = 118; continue _fun13679 }
  569924: case 112:
  569925:                     r13 = r5.subscription;
  569926: case 118:
  569927:                     r1 = r13 != r3;
  569928:                     if(!r1) { _fun13679_ip = 133; continue _fun13679 }
  569929: case 125:
  569930:                     r7 = 'free';
  569931:                     r1 = r13 !== r7;
  569932: case 133:
  569933:                     r12 = r1;
  569934: case 136:
  569935:                     r7 = a2;
  569936:                     var _closure1_slot4 = r12;
  569937:                     r15 = _closure0_slot47;
  569938:                     r14 = r15.forEach;
  569939:                     r13 = function(a0) { // Environment: r8
  569940:                         _fun25677: for(var _fun25677_ip = 0; ; ) switch(_fun25677_ip) {
  569941: case 0:
  569942:                             r3 = a0;
  569943:                             r2 = _closure1_slot4;
  569944:                             if(r2) { _fun25677_ip = 65; continue _fun25677 }
  569945: case 13:
  569946:                             r4 = _closure0_slot48;
  569947:                             r2 = r4.includes;
  569948:                             r2 = r2.bind(r4)(r3);
  569949:                             if(!r2) { _fun25677_ip = 65; continue _fun25677 }
  569950: case 33:
  569951:                             r2 = _closure1_slot1;
  569952:                             r2 = r2[r3];
  569953:                             r0 = null;
  569954:                             if(!(r2 != r0)) { _fun25677_ip = 65; continue _fun25677 }
  569955: case 47:
  569956:                             r0 = true;
  569957:                             _closure1_slot3 = r0;
  569958:                             r2 = _closure1_slot2;
  569959:                             r0 = undefined;
  569960:                             r2[r3] = r0;
  569961:                             return r0;
  569962: case 65:
  569963:                             r2 = _closure1_slot0;
  569964:                             if(r2) { _fun25677_ip = 96; continue _fun25677 }
  569965: case 72:
  569966:                             r4 = _closure0_slot50;
  569967:                             r2 = r4.includes;
  569968:                             r2 = r2.bind(r4)(r3);
  569969:                             if(!r2) { _fun25677_ip = 96; continue _fun25677 }
  569970: case 92:
  569971:                             r0 = undefined;
  569972:                             return r0;
  569973: case 96:
  569974:                             r2 = _closure1_slot2;
  569975:                             r1 = _closure1_slot1;
  569976:                             r1 = r1[r3];
  569977:                             r2[r3] = r1;
  569978:                             r0 = undefined;
  569979:                             return r0;
  569980:                         }
  569981:                     };
  569982:                     r13 = r14.bind(r15)(r13);
  569983:                     if(r12) { _fun13679_ip = 203; continue _fun13679 }
  569984: case 165:
  569985:                     if(r7) { _fun13679_ip = 203; continue _fun13679 }
  569986: case 168:
  569987:                     r14 = r11.Object;
  569988:                     r13 = r14.keys;
  569989:                     r12 = _closure0_slot49;
  569990:                     r14 = r13.bind(r14)(r12);
  569991:                     r13 = r14.forEach;
  569992:                     r12 = function(a0) { // Environment: r8
  569993:                         _fun25678: for(var _fun25678_ip = 0; ; ) switch(_fun25678_ip) {
  569994: case 0:
  569995:                             r5 = a0;
  569996:                             r4 = _closure1_slot2;
  569997:                             r7 = r4[r5];
  569998:                             r3 = global;
  569999:                             r6 = r3.Array;
  570000:                             r3 = r6.isArray;
  570001:                             r3 = r3.bind(r6)(r7);
  570002:                             if(!r3) { _fun25678_ip = 82; continue _fun25678 }
  570003: case 35:
  570004:                             r8 = r7.length;
  570005:                             r3 = _closure0_slot49;
  570006:                             r6 = r3[r5];
  570007:                             if(!(r8 > r6)) { _fun25678_ip = 82; continue _fun25678 }
  570008: case 55:
  570009:                             r6 = r7.slice;
  570010:                             r3 = r3[r5];
  570011:                             r0 = 0;
  570012:                             r3 = r6.bind(r7)(r0, r3);
  570013:                             r4[r5] = r3;
  570014:                             r1 = true;
  570015:                             _closure1_slot3 = r1;
  570016: case 82:
  570017:                             r1 = undefined;
  570018:                             return r1;
  570019:                         }
  570020:                     };
  570021:                     r12 = r13.bind(r14)(r12);
  570022: case 203:
  570023:                     r12 = _closure0_slot54;
  570024:                     r12 = r9[r12];
  570025:                     if(!r12) { _fun13679_ip = 238; continue _fun13679 }
  570026: case 214:
  570027:                     r13 = r10.keepAwake;
  570028:                     r12 = 'On & Dim';
~~~

Source line 575829

~~~text
  575809:             r2 = {'value': null, 'result': true};
  575810:             var _closure0_slot53 = r2;
  575811:             r2 = 'keepAwakeBlack';
  575812:             var _closure0_slot54 = r2;
  575813:             r2 = 'fileFormatParquet';
  575814:             var _closure0_slot55 = r2;
  575815:             r2 = {'enabled': false, 'sendPhotos': false};
  575816:             var _closure0_slot57 = r2;
  575817:             r2 = {'port': 8080};
  575818:             var _closure0_slot58 = r2;
  575819:             r2 = {'notify': false};
  575820:             var _closure0_slot59 = r2;
  575821:             r2 = {'enabled': false, 'targetNodeNum': null, 'targetNodeName': null, 'channelIndex': 0, 'summaryIntervalMs': 60000, 'sendAnnotations': true, 'sendNotifications': true};
  575822:             var _closure0_slot60 = r2;
  575823:             r2 = ['wide-angle-camera', 'ultra-wide-angle-camera', 'telephoto-camera'];
  575824:             var _closure0_slot61 = r2;
  575825:             r2 = [1, 3, 12, 24];
  575826:             var _closure0_slot65 = r2;
  575827:             r2 = ['Relative', 'Time of Day'];
  575828:             var _closure0_slot66 = r2;
  575829:             r2 = '.parquet.zip';
  575830:             var _closure0_slot69 = r2;
  575831:             return r1;
  575832:         }
  575833:     };
  575834:     r3 = r8.bind(r2)(r3, r7, r6);
  575835:     r8 = r0.__d;
  575836:     r7 = 1564;
  575837:     r6 = [1565, 1569];
  575838:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  575839:         _fun1571: for(var _fun1571_ip = 0; ; ) switch(_fun1571_ip) {
  575840: case 0:
  575841:             r4 = a1;
  575842:             r8 = a5;
  575843:             r3 = a6;
  575844:             r1 = global;
  575845:             r9 = r1.Object;
  575846:             r7 = r9.defineProperty;
  575847:             r6 = '__esModule';
  575848:             r5 = {'value': true};
  575849:             r5 = r7.bind(r9)(r8, r6, r5);
  575850:             r9 = r1.Object;
  575851:             r7 = r9.defineProperty;
  575852:             r6 = {'enumerable': true, 'get': null};
  575853:             r5 = function() { // Original name: get, environment: r2
  575854:                 r0 = _closure0_slot0;
  575855:                 r0 = r0.useAsyncStorage;
  575856:                 return r0;
  575857:             };
  575858:             r6[1] = r5;
  575859:             r5 = 'useAsyncStorage';
  575860:             r5 = r7.bind(r9)(r8, r5, r6);
  575861:             r7 = r1.Object;
  575862:             r6 = r7.defineProperty;
  575863:             r5 = {'enumerable': true, 'get': null};
  575864:             r1 = function() { // Original name: get, environment: r2
  575865:                 r0 = _closure0_slot1;
  575866:                 return r0;
  575867:             };
  575868:             r5[1] = r1;
  575869:             r1 = 'default';
  575870:             r1 = r6.bind(r7)(r8, r1, r5);
  575871:             r1 = r3[r0];
  575872:             r0 = undefined;
  575873:             r6 = r4.bind(r0)(r1);
  575874:             if(!r6) { _fun1571_ip = 141; continue _fun1571 }
  575875: case 130:
  575876:             r5 = r6.__esModule;
  575877:             r1 = r6;
  575878:             if(r5) { _fun1571_ip = 154; continue _fun1571 }
  575879: case 141:
  575880:             r5 = {'default': null};
  575881:             r5[0] = r6;
  575882:             r1 = r5;
  575883: case 154:
  575884:             r3 = r3[r1];
  575885:             r3 = r4.bind(r0)(r3);
  575886:             var _closure0_slot0 = r3;
  575887:             r1 = r1.default;
  575888:             var _closure0_slot1 = r1;
  575889:             return r0;
  575890:         }
  575891:     };
  575892:     r3 = r8.bind(r2)(r3, r7, r6);
  575893:     r8 = r0.__d;
  575894:     r7 = 1565;
  575895:     r6 = [1566, 1567];
  575896:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  575897:         _fun1572: for(var _fun1572_ip = 0; ; ) switch(_fun1572_ip) {
  575898: case 0:
  575899:             r5 = a1;
  575900:             r10 = a5;
  575901:             r4 = a6;
  575902:             r2 = global;
  575903:             r9 = r2.Object;
  575904:             r8 = r9.defineProperty;
  575905:             r7 = '__esModule';
  575906:             r6 = {'value': true};
  575907:             r6 = r8.bind(r9)(r10, r7, r6);
  575908:             r9 = r2.Object;
  575909:             r8 = r9.defineProperty;
  575910:             r7 = {'enumerable': true, 'get': null};
  575911:             r6 = function() { // Original name: get, environment: r3
  575912:                 r0 = _closure0_slot3;
  575913:                 return r0;
  575914:             };
  575915:             r7[1] = r6;
  575916:             r6 = 'default';
  575917:             r6 = r8.bind(r9)(r10, r6, r7);
  575918:             r6 = r4[r0];
  575919:             r0 = undefined;
  575920:             r6 = r5.bind(r0)(r6);
  575921:             var _closure0_slot0 = r6;
  575922:             r4 = r4[r1];
  575923:             r6 = r5.bind(r0)(r4);
  575924:             if(!r6) { _fun1572_ip = 117; continue _fun1572 }
  575925: case 106:
  575926:             r5 = r6.__esModule;
  575927:             r4 = r6;
  575928:             if(r5) { _fun1572_ip = 130; continue _fun1572 }
  575929: case 117:
  575930:             r5 = {'default': null};
  575931:             r5[0] = r6;
  575932:             r4 = r5;
  575933: case 130:
  575934:             var _closure0_slot1 = r4;
  575935:             r4 = r4.default;
  575936:             if(r4) { _fun1572_ip = 169; continue _fun1572 }
  575937: case 142:
  575938:             r5 = r2.Error;
  575939:             r4 = Object.create(r5.prototype);
  575940:             r13 = "[@RNC/AsyncStorage]: NativeModule: AsyncStorage is null.\n\nTo fix this issue try these steps:\n\n  • Uninstall, rebuild and restart the app.\n\n  • Run the packager with `--reset-cache` flag.\n\n  • If you are using CocoaPods on iOS, run `pod install` in the `ios` directory, then rebuild and re-run the app.\n\n  • Make sure your project's `package.json` depends on `@react-native-async-storage/async-storage`, even if you only depend on it indirectly through other dependencies. CLI only autolinks native modules found in your `package.json`.\n\n  • If this happens while testing with Jest, check out how to integrate AsyncStorage here: https://react-native-async-storage.github.io/async-storage/docs/advanced/jest\n\nIf none of these fix the issue, please open an issue on the GitHub repository: https://github.com/react-native-async-storage/async-storage/issues\n";
  575941:             r14 = r4;
  575942:             r2 = new r15[r5](r14, r13);
  575943:             r2 = r2 instanceof Object ? r2 : r4;
  575944:             throw r2;
  575945: case 169:
  575946:             r2 = new Array(0);
  575947:             var _closure1_slot0 = r2;
  575948:             r2 = new Array(0);
  575949:             var _closure1_slot1 = r2;
  575950:             r1 = null;
  575951:             var _closure1_slot2 = r1;
  575952:             r2 = {'getItem': null, 'setItem': null, 'removeItem': null, 'mergeItem': null, 'clear': null, 'getAllKeys': null, 'flushGetRequests': null, 'multiGet': null, 'multiSet': null, 'multiRemove': null, 'multiMerge': null};
  575953:             r5 = function(a0, a1) { // Original name: getItem, environment: r3
  575954:                 r1 = a0;
  575955:                 var _closure1_slot0 = r1;
  575956:                 r1 = a1;
  575957:                 var _closure1_slot1 = r1;
  575958:                 r1 = global;
  575959:                 r2 = r1.Promise;
  575960:                 r1 = Object.create(r2.prototype);
  575961:                 r3 = function(a0, a1) { // Environment: r0
  575962:                     r2 = a0;
  575963:                     var _closure2_slot0 = r2;
  575964:                     r2 = a1;
  575965:                     var _closure2_slot1 = r2;
  575966:                     r3 = _closure0_slot0;
  575967:                     r3 = r3.checkValidInput;
  575968:                     r5 = _closure1_slot0;
  575969:                     r0 = undefined;
  575970:                     r3 = r3.bind(r0)(r5);
  575971:                     r2 = _closure0_slot1;
  575972:                     r4 = r2.default;
  575973:                     r3 = r4.multiGet;
  575974:                     r2 = new Array(1);
  575975:                     r2[0] = r5;
  575976:                     r1 = function(a0, a1) { // Environment: r1
  575977:                         _fun36604: for(var _fun36604_ip = 0; ; ) switch(_fun36604_ip) {
  575978: case 0:
  575979:                             r3 = a1;
  575980:                             r1 = null;
  575981:                             r2 = r3 == r1;
  575982:                             r0 = undefined;
  575983:                             r4 = undefined;
  575984:                             if(r2) { _fun36604_ip = 33; continue _fun36604 }
  575985: case 16:
  575986:                             r5 = r3[r0];
  575987:                             r2 = r5 == r1;
  575988:                             r4 = undefined;
  575989:                             if(r2) { _fun36604_ip = 33; continue _fun36604 }
  575990: case 29:
  575991:                             r4 = r5[r1];
  575992: case 33:
  575993:                             r6 = null;
  575994:                             if(!r4) { _fun36604_ip = 46; continue _fun36604 }
  575995: case 38:
  575996:                             r3 = r3[r0];
  575997:                             r6 = r3[r1];
  575998: case 46:
  575999:                             r4 = a0;
  576000:                             r3 = _closure0_slot0;
  576001:                             r3 = r3.convertErrors;
  576002:                             r3 = r3.bind(r0)(r4);
  576003:                             r5 = _closure1_slot1;
  576004:                             if(!(r5 != r1)) { _fun36604_ip = 97; continue _fun36604 }
  576005: case 78:
  576006:                             r1 = r3 == r1;
  576007:                             r4 = undefined;
  576008:                             if(r1) { _fun36604_ip = 91; continue _fun36604 }
~~~

Source line 1061341

~~~text
 1061321:                                                             r7 = 3;
 1061322:                                                             r47 = 9;
 1061323:                                                             r46 = 11;
 1061324:                                                             r45 = 16;
 1061325:                                                             r5 = 1;
 1061326:                                                             r44 = 0;
 1061327:                                                             r42 = undefined;
 1061328:                                                             r40 = 4;
 1061329:                                                             r39 = 5;
 1061330:                                                             r38 = 6;
 1061331:                                                             r37 = 7;
 1061332:                                                             r36 = 8;
 1061333:                                                             r35 = 21;
 1061334:                                                             r34 = null;
 1061335:                                                             r33 = 22;
 1061336:                                                             r32 = '.sqlite';
 1061337:                                                             r31 = '.csv';
 1061338:                                                             r30 = '.kml';
 1061339:                                                             r29 = '.xlsx';
 1061340:                                                             r28 = '.json';
 1061341:                                                             r27 = '.zip';
 1061342:                                                             r26 = 'logger.lowStorageSpace';
 1061343:                                                             r25 = 'logger.lowStorageMessage';
 1061344:                                                             r24 = 1.5;
 1061345:                                                             r23 = '.dir.tmp';
 1061346:                                                             r22 = 12;
 1061347:                                                             r21 = 10;
 1061348:                                                             r20 = global;
 1061349:                                                             r19 = '\n\n';
 1061350:                                                             r18 = '';
 1061351:                                                             r17 = 17;
 1061352:                                                             r16 = 'detailsScreen.alerts.failedToExport.title';
 1061353:                                                             r15 = 'detailsScreen.alerts.failedToExport.message';
 1061354:                                                             r14 = 14;
 1061355:                                                             r13 = 13;
 1061356:                                                             r12 = 15;
 1061357:                                                             r11 = 20;
 1061358:                                                             r10 = ': ';
 1061359:                                                             r9 = 18;
 1061360:                                                             r8 = 19;
 1061361:                                                             if(!(r48 !== r7)) { _fun39997_ip = 3163; continue _fun39997 }
 1061362: case 180: // try_start_0
 1061363:                                                             r2 = r4;
 1061364:                                                             _closure2_slot13 = r4;
 1061365:                                                             r48 = _closure2_slot12;
 1061366:                                                             SwitchImm(value_reg=48, jump_table_address=3211, default_jump_address=3039, unsigned_min_value=0, unsigned_max_value=21) // Switch table: [2950, 2293, 2062, 2006, 1954, 1902, 1850, 1798, 1505, 1436, 1394, 1180, 1034, 702, 643, 584, 564, 424, 365, 314, 258, 209];
 1061367: case 209:
 1061368:                                                             if(!(r3 !== r5)) { _fun39997_ip = 249; continue _fun39997 }
 1061369: case 213:
 1061370:                                                             if(!(r3 !== r4)) { _fun39997_ip = 230; continue _fun39997 }
 1061371: case 217:
 1061372:                                                             r51 = _closure2_slot8;
 1061373:                                                             _env_r51_slot2 = r0;
 1061374:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061375: case 230:
 1061376:                                                             r2 = r7;
 1061377:                                                             _closure2_slot13 = r7;
 1061378: case 237: // try_end0
 1061379:                                                             r48 = {'value': null, 'done': true};
 1061380:                                                             r48[0] = r0;
 1061381:                                                             return r48;
 1061382: case 249: // try_start_1
 1061383:                                                             r2 = r7;
 1061384:                                                             _closure2_slot13 = r7;
 1061385:                                                             throw r0;
 1061386: case 258:
 1061387:                                                             if(!(r3 !== r5)) { _fun39997_ip = 305; continue _fun39997 }
 1061388: case 262:
 1061389:                                                             if(!(r3 !== r4)) { _fun39997_ip = 286; continue _fun39997 }
 1061390: case 266:
 1061391:                                                             r48 = _closure2_slot8;
 1061392:                                                             r49 = _env_r48_slot4;
 1061393:                                                             _env_r48_slot2 = r49;
 1061394:                                                             r51 = r48;
 1061395:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061396: case 286:
 1061397:                                                             r2 = r7;
 1061398:                                                             _closure2_slot13 = r7;
 1061399: case 293: // try_end1
 1061400:                                                             r48 = {'value': null, 'done': true};
 1061401:                                                             r48[0] = r0;
 1061402:                                                             return r48;
 1061403: case 305: // try_start_2
 1061404:                                                             r2 = r7;
 1061405:                                                             _closure2_slot13 = r7;
 1061406:                                                             throw r0;
 1061407: case 314:
 1061408:                                                             if(!(r3 !== r5)) { _fun39997_ip = 356; continue _fun39997 }
 1061409: case 318:
 1061410:                                                             if(!(r3 !== r4)) { _fun39997_ip = 337; continue _fun39997 }
 1061411: case 322:
 1061412:                                                             r2 = r7;
 1061413:                                                             _closure2_slot13 = r7;
 1061414: case 329: // try_end2
 1061415:                                                             r48 = {'value': undefined, 'done': true};
 1061416:                                                             return r48;
 1061417: case 337: // try_start_3
 1061418:                                                             r2 = r7;
 1061419:                                                             _closure2_slot13 = r7;
 1061420: case 344: // try_end3
 1061421:                                                             r48 = {'value': null, 'done': true};
 1061422:                                                             r48[0] = r0;
 1061423:                                                             return r48;
 1061424: case 356: // try_start_4
 1061425:                                                             r2 = r7;
 1061426:                                                             _closure2_slot13 = r7;
 1061427:                                                             throw r0;
 1061428: case 365:
 1061429:                                                             if(!(r3 !== r5)) { _fun39997_ip = 415; continue _fun39997 }
 1061430: case 369:
 1061431:                                                             if(!(r3 !== r4)) { _fun39997_ip = 396; continue _fun39997 }
 1061432: case 373:
 1061433:                                                             r2 = r7;
 1061434:                                                             _closure2_slot13 = r7;
 1061435: case 380: // try_end4
 1061436:                                                             r49 = _closure2_slot4;
 1061437:                                                             r48 = {'value': null, 'done': true};
 1061438:                                                             r48[0] = r49;
 1061439:                                                             return r48;
 1061440: case 396: // try_start_5
 1061441:                                                             r2 = r7;
 1061442:                                                             _closure2_slot13 = r7;
 1061443: case 403: // try_end5
 1061444:                                                             r48 = {'value': null, 'done': true};
 1061445:                                                             r48[0] = r0;
 1061446:                                                             return r48;
 1061447: case 415: // try_start_6
 1061448:                                                             r2 = r7;
 1061449:                                                             _closure2_slot13 = r7;
 1061450:                                                             throw r0;
 1061451: case 424:
 1061452:                                                             if(!(r3 !== r5)) { _fun39997_ip = 555; continue _fun39997 }
 1061453: case 431:
 1061454:                                                             var _closure2_slot4 = r0;
 1061455:                                                             if(!(r3 !== r4)) { _fun39997_ip = 497; continue _fun39997 }
 1061456: case 439:
 1061457:                                                             _closure2_slot10 = r44;
 1061458:                                                             r48 = _closure2_slot9;
 1061459:                                                             r49 = _closure2_slot8;
 1061460:                                                             r49 = _closure0_slot21;
 1061461:                                                             r49 = r49.safeUnlink;
 1061462:                                                             r48 = _env_r48_slot4;
 1061463:                                                             r49 = r49.bind(r42)(r48);
 1061464:                                                             _closure2_slot12 = r8;
 1061465:                                                             r2 = r5;
 1061466:                                                             _closure2_slot13 = r5;
 1061467: case 485: // try_end6
 1061468:                                                             r48 = {'value': null, 'done': false};
 1061469:                                                             r48[0] = r49;
 1061470:                                                             return r48;
 1061471: case 497: // try_start_7
 1061472:                                                             _closure2_slot10 = r44;
 1061473:                                                             r48 = _closure2_slot9;
 1061474:                                                             r49 = _closure2_slot8;
 1061475:                                                             r49 = _closure0_slot21;
 1061476:                                                             r49 = r49.safeUnlink;
 1061477:                                                             r48 = _env_r48_slot4;
 1061478:                                                             r49 = r49.bind(r42)(r48);
 1061479:                                                             _closure2_slot12 = r9;
 1061480:                                                             r2 = r5;
 1061481:                                                             _closure2_slot13 = r5;
 1061482: case 543: // try_end7
 1061483:                                                             r48 = {'value': null, 'done': false};
 1061484:                                                             r48[0] = r49;
 1061485:                                                             return r48;
 1061486: case 555: // try_start_8
 1061487:                                                             r2 = r7;
 1061488:                                                             _closure2_slot13 = r7;
 1061489:                                                             throw r0;
 1061490: case 564:
 1061491:                                                             r48 = _closure2_slot11;
 1061492:                                                             r6 = r48;
 1061493:                                                             _closure2_slot10 = r4;
 1061494:                                                             r49 = _closure2_slot1;
 1061495:                                                             r49.return();
 1061496:                                                             throw r48;
 1061497: case 584:
 1061498:                                                             if(!(r3 !== r5)) { _fun39997_ip = 634; continue _fun39997 }
 1061499: case 588:
 1061500:                                                             if(!(r3 !== r4)) { _fun39997_ip = 615; continue _fun39997 }
 1061501: case 592:
 1061502:                                                             r2 = r7;
 1061503:                                                             _closure2_slot13 = r7;
 1061504: case 599: // try_end8
 1061505:                                                             r49 = _closure2_slot5;
 1061506:                                                             r48 = {'value': null, 'done': true};
 1061507:                                                             r48[0] = r49;
 1061508:                                                             return r48;
 1061509: case 615: // try_start_9
 1061510:                                                             r2 = r7;
 1061511:                                                             _closure2_slot13 = r7;
 1061512: case 622: // try_end9
 1061513:                                                             r48 = {'value': null, 'done': true};
 1061514:                                                             r48[0] = r0;
 1061515:                                                             return r48;
 1061516: case 634: // try_start_10
 1061517:                                                             r2 = r7;
 1061518:                                                             _closure2_slot13 = r7;
 1061519:                                                             throw r0;
 1061520: case 643:
~~~

Source line 1061644

~~~text
 1061624:                                                             r2 = r5;
 1061625:                                                             _closure2_slot13 = r5;
 1061626: case 1013: // try_end13
 1061627:                                                             r48 = {'value': null, 'done': false};
 1061628:                                                             r48[0] = r49;
 1061629:                                                             return r48;
 1061630: case 1025: // try_start_14
 1061631:                                                             r2 = r7;
 1061632:                                                             _closure2_slot13 = r7;
 1061633:                                                             throw r0;
 1061634: case 1034:
 1061635:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1171; continue _fun39997 }
 1061636: case 1041:
 1061637:                                                             var _closure2_slot6 = r0;
 1061638:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1113; continue _fun39997 }
 1061639: case 1049:
 1061640:                                                             r49 = _closure2_slot9;
 1061641:                                                             r48 = _closure2_slot8;
 1061642:                                                             _closure0_slot5 = r0;
 1061643:                                                             r50 = _closure0_slot15;
 1061644:                                                             r50 = r50.zip;
 1061645:                                                             r49 = _closure0_slot4;
 1061646:                                                             r48 = _closure1_slot4;
 1061647:                                                             r49 = r50.bind(r42)(r49, r48, r44);
 1061648:                                                             _closure2_slot12 = r13;
 1061649:                                                             r2 = r5;
 1061650:                                                             _closure2_slot13 = r5;
 1061651: case 1101: // try_end14
 1061652:                                                             r48 = {'value': null, 'done': false};
 1061653:                                                             r48[0] = r49;
 1061654:                                                             return r48;
 1061655: case 1113: // try_start_15
 1061656:                                                             _closure2_slot10 = r44;
 1061657:                                                             r48 = _closure2_slot9;
 1061658:                                                             r49 = _closure2_slot8;
 1061659:                                                             r49 = _closure0_slot21;
 1061660:                                                             r49 = r49.safeUnlink;
 1061661:                                                             r48 = _closure1_slot4;
 1061662:                                                             r49 = r49.bind(r42)(r48);
 1061663:                                                             _closure2_slot12 = r14;
 1061664:                                                             r2 = r5;
 1061665:                                                             _closure2_slot13 = r5;
 1061666: case 1159: // try_end15
 1061667:                                                             r48 = {'value': null, 'done': false};
 1061668:                                                             r48[0] = r49;
 1061669:                                                             return r48;
 1061670: case 1171: // try_start_16
 1061671:                                                             r2 = r7;
 1061672:                                                             _closure2_slot13 = r7;
 1061673:                                                             throw r0;
 1061674: case 1180:
 1061675:                                                             r48 = _closure2_slot9;
 1061676:                                                             r49 = _closure2_slot8;
 1061677:                                                             r50 = _closure2_slot11;
 1061678:                                                             r6 = r50;
 1061679:                                                             _closure2_slot10 = r5;
 1061680:                                                             _closure1_slot7 = r50;
 1061681:                                                             r53 = _closure0_slot4;
 1061682:                                                             r52 = r53.captureException;
 1061683:                                                             r50 = _closure1_slot7;
 1061684:                                                             r50 = r52.bind(r53)(r50);
 1061685:                                                             r50 = _closure0_slot10;
 1061686:                                                             r53 = r50.Alert;
 1061687:                                                             r52 = r53.alert;
 1061688:                                                             r50 = _closure0_slot28;
 1061689:                                                             r54 = r50.i18n;
 1061690:                                                             r50 = r54.t;
 1061691:                                                             r50 = r50.bind(r54)(r16);
 1061692:                                                             r49 = _closure0_slot28;
 1061693:                                                             r54 = r49.i18n;
 1061694:                                                             r49 = r54.t;
 1061695:                                                             r55 = r49.bind(r54)(r15);
 1061696:                                                             r49 = _closure1_slot7;
 1061697:                                                             r54 = r49 == r34;
 1061698:                                                             r48 = undefined;
 1061699:                                                             if(r54) { _fun39997_ip = 1296; continue _fun39997 }
 1061700: case 1291:
 1061701:                                                             r48 = r49.message;
 1061702: case 1296:
 1061703:                                                             var _closure2_slot0 = r48;
 1061704:                                                             if(!(r48 == r34)) { _fun39997_ip = 1316; continue _fun39997 }
 1061705: case 1304:
 1061706:                                                             r48 = _closure2_slot9;
 1061707:                                                             r48 = _closure1_slot7;
 1061708:                                                             _closure2_slot0 = r48;
 1061709: case 1316:
 1061710:                                                             r48 = _closure2_slot8;
 1061711:                                                             r54 = _closure2_slot0;
 1061712:                                                             r49 = r20.HermesInternal;
 1061713:                                                             r49 = r49.concat;
 1061714:                                                             r49 = r49.bind(r18)(r55, r19, r54);
 1061715:                                                             r49 = r52.bind(r53)(r50, r49);
 1061716:                                                             r49 = _closure0_slot21;
 1061717:                                                             r49 = r49.safeUnlink;
 1061718:                                                             r48 = _closure1_slot4;
 1061719:                                                             r49 = r49.bind(r42)(r48);
 1061720:                                                             _closure2_slot12 = r17;
 1061721:                                                             r2 = r5;
 1061722:                                                             _closure2_slot13 = r5;
 1061723: case 1382: // try_end16
 1061724:                                                             r48 = {'value': null, 'done': false};
 1061725:                                                             r48[0] = r49;
 1061726:                                                             return r48;
 1061727: case 1394: // try_start_17
 1061728:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1427; continue _fun39997 }
 1061729: case 1398:
 1061730:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1408; continue _fun39997 }
 1061731: case 1402:
 1061732:                                                             r48 = _closure2_slot7;
 1061733:                                                             throw r48;
 1061734: case 1408:
 1061735:                                                             r2 = r7;
 1061736:                                                             _closure2_slot13 = r7;
 1061737: case 1415: // try_end17
 1061738:                                                             r48 = {'value': null, 'done': true};
 1061739:                                                             r48[0] = r0;
 1061740:                                                             return r48;
 1061741: case 1427: // try_start_18
 1061742:                                                             r2 = r7;
 1061743:                                                             _closure2_slot13 = r7;
 1061744:                                                             throw r0;
 1061745: case 1436:
 1061746:                                                             r48 = _closure2_slot9;
 1061747:                                                             r49 = _closure2_slot8;
 1061748:                                                             r50 = _closure2_slot11;
 1061749:                                                             r6 = r50;
 1061750:                                                             var _closure2_slot7 = r50;
 1061751:                                                             _closure2_slot10 = r44;
 1061752:                                                             r49 = _closure0_slot21;
 1061753:                                                             r49 = r49.safeUnlink;
 1061754:                                                             r48 = _closure1_slot4;
 1061755:                                                             r49 = r49.bind(r42)(r48);
 1061756:                                                             _closure2_slot12 = r21;
 1061757:                                                             r2 = r5;
 1061758:                                                             _closure2_slot13 = r5;
 1061759: case 1493: // try_end18
 1061760:                                                             r48 = {'value': null, 'done': false};
 1061761:                                                             r48[0] = r49;
 1061762:                                                             return r48;
 1061763: case 1505: // try_start_19
 1061764:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1789; continue _fun39997 }
 1061765: case 1512:
 1061766:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1770; continue _fun39997 }
 1061767: case 1519:
 1061768:                                                             r48 = _closure2_slot9;
 1061769:                                                             r49 = _closure2_slot8;
 1061770:                                                             _closure1_slot2 = r0;
 1061771:                                                             r49 = _closure0_slot27;
 1061772:                                                             r49 = r49.Paths;
 1061773:                                                             r49 = r49.availableDiskSpace;
 1061774:                                                             _closure1_slot3 = r49;
 1061775:                                                             r49 = _closure1_slot3;
 1061776:                                                             r48 = _closure1_slot2;
 1061777:                                                             r48 = r48 * r4;
 1061778:                                                             if(!(!(r49 < r48))) { _fun39997_ip = 1689; continue _fun39997 }
 1061779: case 1571:
 1061780:                                                             r48 = _closure2_slot9;
 1061781:                                                             r53 = _closure2_slot8;
 1061782:                                                             r49 = _env_r53_slot1;
 1061783:                                                             r49 = r49 + r23;
 1061784:                                                             _closure1_slot4 = r49;
 1061785:                                                             _closure2_slot10 = r4;
 1061786:                                                             r49 = _closure0_slot11;
 1061787:                                                             r52 = r49.exportRecording;
 1061788:                                                             r50 = _env_r53_slot3;
 1061789:                                                             r49 = _closure1_slot4;
 1061790:                                                             r48 = {'format': 'parquet', 'parquetCompressionLevel': null, 'parquetCompact': null};
 1061791:                                                             r54 = _closure1_slot3;
 1061792:                                                             r54 = r54.parquetCompressionLevel;
 1061793:                                                             r48[1] = r54;
 1061794:                                                             r53 = _closure1_slot3;
 1061795:                                                             r53 = r53.parquetCompact;
 1061796:                                                             r48[2] = r53;
 1061797:                                                             r49 = r52.bind(r42)(r50, r49, r48);
 1061798:                                                             _closure2_slot12 = r22;
 1061799:                                                             r2 = r5;
 1061800:                                                             _closure2_slot13 = r5;
 1061801: case 1677: // try_end19
 1061802:                                                             r48 = {'value': null, 'done': false};
 1061803:                                                             r48[0] = r49;
 1061804:                                                             return r48;
 1061805: case 1689: // try_start_20
 1061806:                                                             r48 = _closure2_slot8;
 1061807:                                                             r49 = _closure0_slot10;
 1061808:                                                             r52 = r49.Alert;
 1061809:                                                             r50 = r52.alert;
 1061810:                                                             r49 = _closure0_slot28;
 1061811:                                                             r53 = r49.i18n;
 1061812:                                                             r49 = r53.t;
 1061813:                                                             r49 = r49.bind(r53)(r26);
 1061814:                                                             r48 = _closure0_slot28;
 1061815:                                                             r53 = r48.i18n;
 1061816:                                                             r48 = r53.t;
 1061817:                                                             r48 = r48.bind(r53)(r25);
 1061818:                                                             r48 = r50.bind(r52)(r49, r48);
 1061819:                                                             r2 = r7;
 1061820:                                                             _closure2_slot13 = r7;
 1061821: case 1762: // try_end20
 1061822:                                                             r48 = {'value': undefined, 'done': true};
 1061823:                                                             return r48;
~~~

Source line 1061955

~~~text
 1061935:                                                             throw r0;
 1061936: case 2062:
 1061937:                                                             if(!(r3 !== r5)) { _fun39997_ip = 2284; continue _fun39997 }
 1061938: case 2069:
 1061939:                                                             if(!(r3 !== r4)) { _fun39997_ip = 2265; continue _fun39997 }
 1061940: case 2076:
 1061941:                                                             r48 = _closure2_slot9;
 1061942:                                                             r49 = _closure2_slot8;
 1061943:                                                             _closure0_slot0 = r0;
 1061944:                                                             r49 = _closure0_slot27;
 1061945:                                                             r49 = r49.Paths;
 1061946:                                                             r49 = r49.availableDiskSpace;
 1061947:                                                             _closure0_slot1 = r49;
 1061948:                                                             r49 = _closure0_slot1;
 1061949:                                                             r48 = _closure0_slot0;
 1061950:                                                             r48 = r48 * r24;
 1061951:                                                             if(!(!(r49 < r48))) { _fun39997_ip = 2184; continue _fun39997 }
 1061952: case 2128:
 1061953:                                                             r48 = _closure2_slot8;
 1061954:                                                             r49 = _closure0_slot15;
 1061955:                                                             r50 = r49.zip;
 1061956:                                                             r49 = _closure0_slot3;
 1061957:                                                             r48 = _closure0_slot4;
 1061958:                                                             r49 = r50.bind(r42)(r49, r48, r4);
 1061959:                                                             _closure2_slot12 = r7;
 1061960:                                                             r2 = r5;
 1061961:                                                             _closure2_slot13 = r5;
 1061962: case 2172: // try_end27
 1061963:                                                             r48 = {'value': null, 'done': false};
 1061964:                                                             r48[0] = r49;
 1061965:                                                             return r48;
 1061966: case 2184: // try_start_28
 1061967:                                                             r48 = _closure2_slot8;
 1061968:                                                             r49 = _closure0_slot10;
 1061969:                                                             r52 = r49.Alert;
 1061970:                                                             r50 = r52.alert;
 1061971:                                                             r49 = _closure0_slot28;
 1061972:                                                             r53 = r49.i18n;
 1061973:                                                             r49 = r53.t;
 1061974:                                                             r49 = r49.bind(r53)(r26);
 1061975:                                                             r48 = _closure0_slot28;
 1061976:                                                             r53 = r48.i18n;
 1061977:                                                             r48 = r53.t;
 1061978:                                                             r48 = r48.bind(r53)(r25);
 1061979:                                                             r48 = r50.bind(r52)(r49, r48);
 1061980:                                                             r2 = r7;
 1061981:                                                             _closure2_slot13 = r7;
 1061982: case 2257: // try_end28
 1061983:                                                             r48 = {'value': undefined, 'done': true};
 1061984:                                                             return r48;
 1061985: case 2265: // try_start_29
 1061986:                                                             r2 = r7;
 1061987:                                                             _closure2_slot13 = r7;
 1061988: case 2272: // try_end29
 1061989:                                                             r48 = {'value': null, 'done': true};
 1061990:                                                             r48[0] = r0;
 1061991:                                                             return r48;
 1061992: case 2284: // try_start_30
 1061993:                                                             r2 = r7;
 1061994:                                                             _closure2_slot13 = r7;
 1061995:                                                             throw r0;
 1061996: case 2293:
 1061997:                                                             if(!(r3 !== r5)) { _fun39997_ip = 2941; continue _fun39997 }
 1061998: case 2300:
 1061999:                                                             if(!(r3 !== r4)) { _fun39997_ip = 2922; continue _fun39997 }
 1062000: case 2307:
 1062001:                                                             r48 = _closure2_slot8;
 1062002:                                                             r49 = _closure1_slot1;
 1062003:                                                             if(!(r49 !== r27)) { _fun39997_ip = 2876; continue _fun39997 }
 1062004: case 2326:
 1062005:                                                             r49 = _closure1_slot1;
 1062006:                                                             if(!(r49 !== r28)) { _fun39997_ip = 2814; continue _fun39997 }
 1062007: case 2337:
 1062008:                                                             r49 = _closure1_slot1;
 1062009:                                                             if(!(r49 !== r29)) { _fun39997_ip = 2769; continue _fun39997 }
 1062010: case 2348:
 1062011:                                                             r49 = _closure1_slot1;
 1062012:                                                             if(!(r49 !== r30)) { _fun39997_ip = 2707; continue _fun39997 }
 1062013: case 2359:
 1062014:                                                             r49 = _closure1_slot1;
 1062015:                                                             if(!(r49 !== r31)) { _fun39997_ip = 2634; continue _fun39997 }
 1062016: case 2370:
 1062017:                                                             r50 = _closure1_slot1;
 1062018:                                                             r49 = _closure0_slot18;
 1062019:                                                             r49 = r49.PARQUET_FORMAT;
 1062020:                                                             if(!(r50 !== r49)) { _fun39997_ip = 2584; continue _fun39997 }
 1062021: case 2395:
 1062022:                                                             r50 = _closure2_slot8;
 1062023:                                                             r52 = _closure1_slot1;
 1062024:                                                             r51 = r50;
 1062025:                                                             if(!(r52 !== r32)) { _fun39997_ip = 2491; continue _fun39997 }
 1062026: case 2414:
 1062027:                                                             r54 = _env_r51_slot2;
 1062028:                                                             r52 = _env_r51_slot4;
 1062029:                                                             if(!(r54 === r52)) { _fun39997_ip = 3059; continue _fun39997 }
 1062030: case 2429:
 1062031:                                                             r52 = _closure0_slot12;
 1062032:                                                             r52 = r52.default;
 1062033:                                                             r55 = r52.fs;
 1062034:                                                             r54 = r55.mv;
 1062035:                                                             r52 = _env_r51_slot4;
 1062036:                                                             r51 = _env_r51_slot1;
 1062037:                                                             r52 = r54.bind(r55)(r52, r51);
 1062038:                                                             _closure2_slot12 = r33;
 1062039:                                                             r2 = r5;
 1062040:                                                             _closure2_slot13 = r5;
 1062041: case 2479: // try_end30
 1062042:                                                             r51 = {'value': null, 'done': false};
 1062043:                                                             r51[0] = r52;
 1062044:                                                             return r51;
 1062045: case 2491: // try_start_31
 1062046:                                                             r54 = _closure0_slot41;
 1062047:                                                             r52 = _closure0_slot3;
 1062048:                                                             r51 = _closure0_slot4;
 1062049:                                                             r50 = _closure0_slot0;
 1062050:                                                             r50 = r50.tags;
 1062051:                                                             r49 = _closure1_slot0;
 1062052:                                                             r55 = r49.length;
 1062053:                                                             r49 = null;
 1062054:                                                             if(!(r55 === r5)) { _fun39997_ip = 2543; continue _fun39997 }
 1062055: case 2531:
 1062056:                                                             r55 = _closure2_slot8;
 1062057:                                                             r49 = _closure1_slot4;
 1062058: case 2543:
 1062059:                                                             r60 = undefined;
 1062060:                                                             r59 = r52;
 1062061:                                                             r58 = r51;
 1062062:                                                             r57 = r50;
 1062063:                                                             r56 = r49;
 1062064:                                                             r50 = r61[r54](r60, r59, r58, r57, r56);
 1062065:                                                             _closure2_slot12 = r35;
 1062066:                                                             r2 = r5;
 1062067:                                                             _closure2_slot13 = r5;
 1062068: case 2572: // try_end31
 1062069:                                                             r49 = {'value': null, 'done': false};
 1062070:                                                             r49[0] = r50;
 1062071:                                                             return r49;
 1062072: case 2584: // try_start_32
 1062073:                                                             r49 = _closure2_slot8;
 1062074:                                                             r50 = _closure0_slot21;
 1062075:                                                             r50 = r50.getFolderSize;
 1062076:                                                             r49 = _closure1_slot3;
 1062077:                                                             r50 = r50.bind(r42)(r49);
 1062078:                                                             _closure2_slot12 = r36;
 1062079:                                                             r2 = r5;
 1062080:                                                             _closure2_slot13 = r5;
 1062081: case 2622: // try_end32
 1062082:                                                             r49 = {'value': null, 'done': false};
 1062083:                                                             r49[0] = r50;
 1062084:                                                             return r49;
 1062085: case 2634: // try_start_33
 1062086:                                                             r49 = _closure0_slot11;
 1062087:                                                             r52 = r49.exportRecording;
 1062088:                                                             r51 = _closure0_slot3;
 1062089:                                                             r50 = _closure0_slot4;
 1062090:                                                             r49 = {'format': 'csv'};
 1062091:                                                             r58 = _closure1_slot3;
 1062092:                                                             r59 = r49;
 1062093:                                                             r53 = copyDataProperties(r60, r59);
 1062094:                                                             r50 = r52.bind(r42)(r51, r50, r49);
 1062095:                                                             _closure2_slot12 = r37;
 1062096:                                                             r2 = r5;
 1062097:                                                             _closure2_slot13 = r5;
 1062098: case 2695: // try_end33
 1062099:                                                             r49 = {'value': null, 'done': false};
 1062100:                                                             r49[0] = r50;
 1062101:                                                             return r49;
 1062102: case 2707: // try_start_34
 1062103:                                                             r49 = _closure0_slot11;
 1062104:                                                             r52 = r49.exportRecording;
 1062105:                                                             r51 = _closure0_slot3;
 1062106:                                                             r50 = _closure0_slot4;
 1062107:                                                             r49 = {'format': 'kml'};
 1062108:                                                             r50 = r52.bind(r42)(r51, r50, r49);
 1062109:                                                             _closure2_slot12 = r38;
 1062110:                                                             r2 = r5;
 1062111:                                                             _closure2_slot13 = r5;
 1062112: case 2757: // try_end34
 1062113:                                                             r49 = {'value': null, 'done': false};
 1062114:                                                             r49[0] = r50;
 1062115:                                                             return r49;
 1062116: case 2769: // try_start_35
 1062117:                                                             r51 = _closure0_slot44;
 1062118:                                                             r50 = _closure0_slot3;
 1062119:                                                             r49 = _closure0_slot4;
 1062120:                                                             r50 = r51.bind(r42)(r50, r49);
 1062121:                                                             _closure2_slot12 = r39;
 1062122:                                                             r2 = r5;
 1062123:                                                             _closure2_slot13 = r5;
 1062124: case 2802: // try_end35
 1062125:                                                             r49 = {'value': null, 'done': false};
 1062126:                                                             r49[0] = r50;
 1062127:                                                             return r49;
 1062128: case 2814: // try_start_36
 1062129:                                                             r49 = _closure0_slot11;
 1062130:                                                             r52 = r49.exportRecording;
 1062131:                                                             r51 = _closure0_slot3;
 1062132:                                                             r50 = _closure0_slot4;
 1062133:                                                             r49 = {'format': 'json'};
 1062134:                                                             r50 = r52.bind(r42)(r51, r50, r49);
~~~

Source line 1062708

~~~text
 1062688:                                     r0 = undefined;
 1062689:                                     r3 = function(a0) { // Environment: r2
 1062690:                                         r2 = _env_r2_slot0;
 1062691:                                         r2 = r2.path;
 1062692:                                         r3 = new Array(1);
 1062693:                                         r3[0] = r2;
 1062694:                                         r4 = r3.forEach;
 1062695:                                         r2 = function(a0) { // Environment: r1
 1062696:                                             _fun28277: for(var _fun28277_ip = 0; ; ) switch(_fun28277_ip) {
 1062697: case 0:
 1062698:                                                 r4 = _env_r1_slot33;
 1062699:                                                 r6 = global;
 1062700:                                                 r0 = r6.HermesInternal;
 1062701:                                                 r3 = r0.concat;
 1062702:                                                 r2 = '/';
 1062703:                                                 r5 = '';
 1062704:                                                 r0 = a0;
 1062705:                                                 r2 = r3.bind(r5)(r4, r2, r0);
 1062706:                                                 r0 = _env_r1_slot18;
 1062707:                                                 r3 = r0.PARQUET_FORMAT;
 1062708:                                                 r0 = ['.json', '.zip', '.csv', '.xlsx', '.kml', '.sqlite'];
 1062709:                                                 r0[6] = r3;
 1062710:                                                 r3 = r0;
 1062711:                                                 r4 = r3[Symbol.iterator];
 1062712:                                                 r3 = r4().next;
 1062713:                                                 r0 = undefined;
 1062714: case 70:
 1062715:                                                 r7 = r3;
 1062716:                                                 r9 = r7().value;
 1062717:                                                 r7 = r4;
 1062718:                                                 if(!(r7 !== r0)) { _fun28277_ip = 125; continue _fun28277 }
 1062719: case 84: // try_start_0
 1062720:                                                 r7 = _env_r1_slot21;
 1062721:                                                 r8 = r7.safeUnlink;
 1062722:                                                 r7 = r6.HermesInternal;
 1062723:                                                 r7 = r7.concat;
 1062724:                                                 r7 = r7.bind(r5)(r2, r9);
 1062725:                                                 r7 = r8.bind(r0)(r7);
 1062726:                                                 _fun28277_ip = 70; continue _fun28277;
 1062727: case 118: // try_end0 // catch_target0
 1062728:                                                 CatchBlockStart(arg_register=3);
 1062729:                                                 r4.return();
 1062730:                                                 throw r3;
 1062731: case 125:
 1062732:                                                 r1 = _env_r1_slot21;
 1062733:                                                 r1 = r1.safeUnlink;
 1062734:                                                 r1 = r1.bind(r0)(r2);
 1062735:                                                 return r0;
 1062736:                                             }
 1062737:                                         };
 1062738:                                         r2 = r4.bind(r3)(r2);
 1062739:                                         r1 = _env_r1_slot18;
 1062740:                                         r2 = r1.removeRecordings;
 1062741:                                         r0 = undefined;
 1062742:                                         r1 = a0;
 1062743:                                         r1 = r2.bind(r0)(r1, r3);
 1062744:                                         return r1;
 1062745:                                     };
 1062746:                                     r3 = r4.bind(r0)(r3);
 1062747:                                     r3 = _env_r2_slot6;
 1062748:                                     r1 = null;
 1062749:                                     if(!(r3 != r1)) { _fun37756_ip = 64; continue _fun37756 }
 1062750: case 60:
 1062751:                                     r3 = r3.bind(r0)();
 1062752: case 64:
 1062753:                                     r3 = _closure0_slot20;
 1062754:                                     r3 = r3.clearUploadReminder;
 1062755:                                     r2 = _env_r2_slot1;
 1062756:                                     r0 = undefined;
 1062757:                                     r2 = r3.bind(r0)(r2);
 1062758:                                     return r0;
 1062759:                                 }
 1062760:                             };
 1062761:                             r25 = undefined;
 1062762:                             r24 = r15;
 1062763:                             r22 = r13;
 1062764:                             r21 = r12;
 1062765:                             r10 = r26[r16](r25, r24, r23, r22, r21, r20, r19, r18);
 1062766:                             r9 = 4;
 1062767:                             _closure1_slot9 = r9;
 1062768:                             r2 = r5;
 1062769:                             _closure1_slot10 = r5;
 1062770: case 588: // try_end3
 1062771:                             r9 = {'value': null, 'done': false};
 1062772:                             r9[0] = r10;
 1062773:                             return r9;
 1062774: case 600: // try_start_4
 1062775:                             r9 = _closure1_slot8;
 1062776:                             r9 = _env_r9_slot12;
 1062777:                             r9 = r9.default;
 1062778:                             r11 = r9.fs;
 1062779:                             r10 = r11.readFile;
 1062780:                             r9 = _env_r7_slot9;
 1062781:                             r7 = 'utf8';
 1062782:                             r9 = r10.bind(r11)(r9, r7);
 1062783:                             _closure1_slot9 = r6;
 1062784:                             r2 = r5;
 1062785:                             _closure1_slot10 = r5;
 1062786: case 650: // try_end4
 1062787:                             r7 = {'value': null, 'done': false};
 1062788:                             r7[0] = r9;
 1062789:                             return r7;
 1062790: case 662: // try_start_5
 1062791:                             r2 = r6;
 1062792:                             _closure1_slot10 = r6;
 1062793: case 669: // try_end5
 1062794:                             r7 = {'value': null, 'done': true};
 1062795:                             r7[0] = r0;
 1062796:                             return r7;
 1062797: case 681: // try_start_6
 1062798:                             r2 = r6;
 1062799:                             _closure1_slot10 = r6;
 1062800:                             throw r0;
 1062801: case 690:
 1062802:                             if(!(r3 !== r5)) { _fun34917_ip = 889; continue _fun34917 }
 1062803: case 697:
 1062804:                             if(!(r3 !== r4)) { _fun34917_ip = 870; continue _fun34917 }
 1062805: case 704:
 1062806:                             r7 = _closure1_slot7;
 1062807:                             _env_r7_slot7 = r0;
 1062808:                             r7 = _env_r7_slot7;
 1062809:                             r7 = r7.length;
 1062810:                             if(!(r7 !== r8)) { _fun34917_ip = 838; continue _fun34917 }
 1062811: case 725:
 1062812:                             r7 = _closure1_slot7;
 1062813:                             r8 = _closure1_slot8;
 1062814:                             r9 = {};
 1062815:                             _env_r7_slot8 = r9;
 1062816:                             r24 = _env_r8_slot33;
 1062817:                             r9 = _env_r7_slot0;
 1062818:                             r22 = r9.path;
 1062819:                             r9 = global;
 1062820:                             r9 = r9.HermesInternal;
 1062821:                             r12 = r9.concat;
 1062822:                             r21 = '/StudyMetadata.json';
 1062823:                             r23 = '/';
 1062824:                             r25 = '';
 1062825:                             r9 = r26[r12](r25, r24, r23, r22, r21);
 1062826:                             _env_r7_slot9 = r9;
 1062827:                             r8 = _env_r8_slot12;
 1062828:                             r8 = r8.default;
 1062829:                             r9 = r8.fs;
 1062830:                             r8 = r9.exists;
 1062831:                             r7 = _env_r7_slot9;
 1062832:                             r7 = r8.bind(r9)(r7);
 1062833:                             _closure1_slot9 = r4;
 1062834:                             r2 = r5;
 1062835:                             _closure1_slot10 = r5;
 1062836: case 826: // try_end6
 1062837:                             r5 = {'value': null, 'done': false};
 1062838:                             r5[0] = r7;
 1062839:                             return r5;
 1062840: case 838: // try_start_7
 1062841:                             r5 = _closure1_slot7;
 1062842:                             r8 = _env_r5_slot2;
 1062843:                             r7 = false;
 1062844:                             r5 = undefined;
 1062845:                             r5 = r8.bind(r5)(r7);
 1062846:                             r2 = r6;
 1062847:                             _closure1_slot10 = r6;
 1062848: case 862: // try_end7
 1062849:                             r5 = {'value': undefined, 'done': true};
 1062850:                             return r5;
 1062851: case 870: // try_start_8
 1062852:                             r2 = r6;
 1062853:                             _closure1_slot10 = r6;
 1062854: case 877: // try_end8
 1062855:                             r5 = {'value': null, 'done': true};
 1062856:                             r5[0] = r0;
 1062857:                             return r5;
 1062858: case 889: // try_start_9
 1062859:                             r2 = r6;
 1062860:                             _closure1_slot10 = r6;
 1062861:                             throw r0;
 1062862: case 898:
 1062863:                             r5 = 1;
 1062864:                             if(!(r3 !== r5)) { _fun34917_ip = 1150; continue _fun34917 }
 1062865: case 908:
 1062866:                             if(!(r3 !== r4)) { _fun34917_ip = 1131; continue _fun34917 }
 1062867: case 915:
 1062868:                             var _closure1_slot8 = r8;
 1062869:                             var _closure1_slot7 = r9;
 1062870:                             r7 = _closure1_slot0;
 1062871:                             var _closure1_slot0 = r7;
 1062872:                             r10 = _closure1_slot1;
 1062873:                             var _closure1_slot1 = r10;
 1062874:                             r10 = _closure1_slot2;
 1062875:                             var _closure1_slot2 = r10;
 1062876:                             r14 = _closure1_slot3;
 1062877:                             var _closure1_slot3 = r14;
 1062878:                             r11 = _closure1_slot4;
 1062879:                             var _closure1_slot4 = r11;
 1062880:                             r11 = _closure1_slot5;
 1062881:                             var _closure1_slot5 = r11;
 1062882:                             r11 = _closure1_slot6;
 1062883:                             var _closure1_slot6 = r11;
 1062884:                             r13 = undefined;
 1062885:                             var _closure1_slot7 = r13;
 1062886:                             var _closure1_slot8 = r13;
 1062887:                             var _closure1_slot9 = r13;
~~~

Source line 1067482

~~~text
 1067462:             var _closure0_slot24 = r5;
 1067463:             r5 = r3[r25];
 1067464:             r5 = r4.bind(r0)(r5);
 1067465:             var _closure0_slot25 = r5;
 1067466:             r5 = r3[r26];
 1067467:             r5 = r4.bind(r0)(r5);
 1067468:             var _closure0_slot26 = r5;
 1067469:             r5 = r3[r27];
 1067470:             r5 = r4.bind(r0)(r5);
 1067471:             var _closure0_slot27 = r5;
 1067472:             r5 = r3[r28];
 1067473:             r5 = r4.bind(r0)(r5);
 1067474:             var _closure0_slot28 = r5;
 1067475:             r5 = r3[r29];
 1067476:             r5 = r4.bind(r0)(r5);
 1067477:             var _closure0_slot29 = r5;
 1067478:             r3 = r3[r30];
 1067479:             r3 = r4.bind(r0)(r3);
 1067480:             var _closure0_slot30 = r3;
 1067481:             r3 = function() { // Original name: getFormatOptions, environment: r2
 1067482:                 r1 = {'title': 'CSV in Zip File', 'description': null, 'proOnly': false, 'id': '.zip'};
 1067483:                 r2 = _closure0_slot28;
 1067484:                 r5 = r2.i18n;
 1067485:                 r4 = r5.t;
 1067486:                 r0 = 'exportFormats.csvZip.description';
 1067487:                 r0 = r4.bind(r5)(r0);
 1067488:                 r1[1] = r0;
 1067489:                 r0 = new Array(7);
 1067490:                 r0[0] = r1;
 1067491:                 r1 = {'title': 'JSON', 'description': null, 'proOnly': false, 'id': '.json'};
 1067492:                 r6 = r2.i18n;
 1067493:                 r5 = r6.t;
 1067494:                 r4 = 'exportFormats.json.description';
 1067495:                 r4 = r5.bind(r6)(r4);
 1067496:                 r1[1] = r4;
 1067497:                 r0[1] = r1;
 1067498:                 r1 = {'title': 'Combined CSV', 'description': null, 'proOnly': true, 'id': '.csv'};
 1067499:                 r6 = r2.i18n;
 1067500:                 r5 = r6.t;
 1067501:                 r4 = 'exportFormats.combinedCsv.description';
 1067502:                 r4 = r5.bind(r6)(r4);
 1067503:                 r1[1] = r4;
 1067504:                 r0[2] = r1;
 1067505:                 r1 = {'title': 'Parquet in Zip File', 'description': null, 'proOnly': true, 'id': null};
 1067506:                 r6 = r2.i18n;
 1067507:                 r5 = r6.t;
 1067508:                 r4 = 'exportFormats.parquet.description';
 1067509:                 r4 = r5.bind(r6)(r4);
 1067510:                 r1[1] = r4;
 1067511:                 r3 = _closure0_slot18;
 1067512:                 r3 = r3.PARQUET_FORMAT;
 1067513:                 r1[3] = r3;
 1067514:                 r0[3] = r1;
 1067515:                 r1 = {'title': 'Excel Sheets', 'description': null, 'proOnly': true, 'id': '.xlsx'};
 1067516:                 r5 = r2.i18n;
 1067517:                 r4 = r5.t;
 1067518:                 r3 = 'exportFormats.excelSheets.description';
 1067519:                 r3 = r4.bind(r5)(r3);
 1067520:                 r1[1] = r3;
 1067521:                 r0[4] = r1;
 1067522:                 r1 = {'title': 'KML', 'description': null, 'proOnly': true, 'id': '.kml'};
 1067523:                 r5 = r2.i18n;
 1067524:                 r4 = r5.t;
 1067525:                 r3 = 'exportFormats.kml.description';
 1067526:                 r3 = r4.bind(r5)(r3);
 1067527:                 r1[1] = r3;
 1067528:                 r0[5] = r1;
 1067529:                 r1 = {'title': 'SQLite', 'description': null, 'proOnly': true, 'id': '.sqlite'};
 1067530:                 r4 = r2.i18n;
 1067531:                 r3 = r4.t;
 1067532:                 r2 = 'exportFormats.sqlite.description';
 1067533:                 r2 = r3.bind(r4)(r2);
 1067534:                 r1[1] = r2;
 1067535:                 r0[6] = r1;
 1067536:                 return r0;
 1067537:             };
 1067538:             var _closure0_slot31 = r3;
 1067539:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_LOCAL_FORMATTED'};
 1067540:             r3 = ['RECORDING_NAME', 'DATETIME_LOCAL_FORMATTED'];
 1067541:             r4[0] = r3;
 1067542:             r3 = new Array(18);
 1067543:             r3[0] = r4;
 1067544:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED'};
 1067545:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED'];
 1067546:             r4[0] = r5;
 1067547:             r3[1] = r4;
 1067548:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM'};
 1067549:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'DEVICE_ID'];
 1067550:             r4[0] = r5;
 1067551:             r3[2] = r4;
 1067552:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM'};
 1067553:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'PLATFORM'];
 1067554:             r4[0] = r5;
 1067555:             r3[3] = r4;
 1067556:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'};
 1067557:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_EPOCH'];
 1067558:             r4[0] = r5;
 1067559:             r3[4] = r4;
 1067560:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'};
 1067561:             r5 = ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME'];
 1067562:             r4[0] = r5;
 1067563:             r3[5] = r4;
 1067564:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'};
 1067565:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME'];
 1067566:             r4[0] = r5;
 1067567:             r3[6] = r4;
 1067568:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID'};
 1067569:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'DEVICE_ID'];
 1067570:             r4[0] = r5;
 1067571:             r3[7] = r4;
 1067572:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-PLATFORM'};
 1067573:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'PLATFORM'];
 1067574:             r4[0] = r5;
 1067575:             r3[8] = r4;
 1067576:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH-RECORDING_NAME'};
 1067577:             r5 = ['DATETIME_UTC_EPOCH', 'RECORDING_NAME'];
 1067578:             r4[0] = r5;
 1067579:             r3[9] = r4;
 1067580:             r4 = {'sequence': null, 'id': 'RECORDING_NAME'};
 1067581:             r5 = ['RECORDING_NAME'];
 1067582:             r4[0] = r5;
 1067583:             r3[10] = r4;
 1067584:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DEVICE_ID'};
 1067585:             r5 = ['RECORDING_NAME', 'DEVICE_ID'];
 1067586:             r4[0] = r5;
 1067587:             r3[11] = r4;
 1067588:             r4 = {'sequence': null, 'id': 'DEVICE_ID-RECORDING_NAME'};
 1067589:             r5 = ['DEVICE_ID', 'RECORDING_NAME'];
 1067590:             r4[0] = r5;
 1067591:             r3[12] = r4;
 1067592:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED'};
 1067593:             r5 = ['DATETIME_LOCAL_FORMATTED'];
 1067594:             r4[0] = r5;
 1067595:             r3[13] = r4;
 1067596:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED'};
 1067597:             r5 = ['DATETIME_UTC_FORMATTED'];
 1067598:             r4[0] = r5;
 1067599:             r3[14] = r4;
 1067600:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH'};
 1067601:             r5 = ['DATETIME_UTC_EPOCH'];
 1067602:             r4[0] = r5;
 1067603:             r3[15] = r4;
 1067604:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1067605:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1067606:             r4[0] = r5;
 1067607:             r3[16] = r4;
 1067608:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1067609:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1067610:             r4[0] = r5;
 1067611:             r3[17] = r4;
 1067612:             var _closure0_slot32 = r3;
 1067613:             r1 = r1.default;
 1067614:             r1 = r1.fs;
 1067615:             r1 = r1.dirs;
 1067616:             r1 = r1.DocumentDir;
 1067617:             var _closure0_slot33 = r1;
 1067618:             r1 = {};
 1067619:             var _closure0_slot45 = r1;
 1067620:             return r0;
 1067621:         }
 1067622:     };
 1067623:     r3 = r8.bind(r2)(r3, r7, r6);
 1067624:     r8 = r0.__d;
 1067625:     r7 = 2461;
 1067626:     r6 = [295, 2462, 2463];
 1067627:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1067628:         _fun2468: for(var _fun2468_ip = 0; ; ) switch(_fun2468_ip) {
 1067629: case 0:
 1067630:             r4 = a1;
 1067631:             r9 = a5;
 1067632:             var _closure0_slot0 = r9;
 1067633:             r1 = a6;
 1067634:             r5 = global;
 1067635:             r8 = r5.Object;
 1067636:             r7 = r8.defineProperty;
 1067637:             r6 = '__esModule';
 1067638:             r3 = {'value': true};
 1067639:             r3 = r7.bind(r8)(r9, r6, r3);
 1067640:             r8 = r5.Object;
 1067641:             r7 = r8.defineProperty;
 1067642:             r6 = {'enumerable': true, 'get': null};
 1067643:             r3 = function() { // Original name: get, environment: r2
 1067644:                 r0 = _closure0_slot2;
 1067645:                 r0 = r0.Storage;
 1067646:                 return r0;
 1067647:             };
 1067648:             r6[1] = r3;
 1067649:             r3 = 'Storage';
 1067650:             r3 = r7.bind(r8)(r9, r3, r6);
 1067651:             r8 = r5.Object;
 1067652:             r7 = r8.defineProperty;
 1067653:             r6 = {'enumerable': true, 'get': null};
 1067654:             r3 = function() { // Original name: get, environment: r2
 1067655:                 r0 = _closure0_slot3;
 1067656:                 return r0;
 1067657:             };
 1067658:             r6[1] = r3;
 1067659:             r3 = 'IOS_DOCUMENT_PATH';
 1067660:             r3 = r7.bind(r8)(r9, r3, r6);
 1067661:             r8 = r5.Object;
~~~

Source line 1077900

~~~text
 1077880:                 throw r4;
 1077881: case 116:
 1077882:                 r5 = r2.NativeEventEmitter;
 1077883:                 r18 = _closure0_slot1;
 1077884:                 r4 = Object.create(r5.prototype);
 1077885:                 r19 = r4;
 1077886:                 r2 = new r20[r5](r19, r18);
 1077887:                 r2 = r2 instanceof Object ? r2 : r4;
 1077888:                 _closure0_slot2 = r2;
 1077889: case 145:
 1077890:                 r10 = a0;
 1077891:                 r11 = a1;
 1077892:                 r7 = a2;
 1077893:                 r6 = _closure0_slot1;
 1077894:                 r2 = global;
 1077895:                 r4 = r2.Array;
 1077896:                 r2 = r4.isArray;
 1077897:                 r2 = r2.bind(r4)(r10);
 1077898:                 if(r2) { _fun18496_ip = 310; continue _fun18496 }
 1077899: case 182:
 1077900:                 r5 = r6.zipFolderWithPassword;
 1077901:                 r2 = _closure0_slot3;
 1077902:                 if(!(typeof r2 !== 'object')) { _fun18496_ip = 208; continue _fun18496 }
 1077903: case 200:
 1077904:                 r18 = 'Trying to call a non-function';
 1077905:                 r4 = throwTypeError(r19);
 1077906: case 208:
 1077907:                 r4 = r10.startsWith;
 1077908:                 r12 = 'file://';
 1077909:                 r13 = r4.bind(r10)(r12);
 1077910:                 r4 = r10;
 1077911:                 if(!r13) { _fun18496_ip = 241; continue _fun18496 }
 1077912: case 228:
 1077913:                 r13 = r10.slice;
 1077914:                 r0 = 7;
 1077915:                 r4 = r13.bind(r10)(r0);
 1077916: case 241:
 1077917:                 if(!(typeof r2 !== 'object')) { _fun18496_ip = 257; continue _fun18496 }
 1077918: case 249:
 1077919:                 r18 = 'Trying to call a non-function';
 1077920:                 r2 = throwTypeError(r19);
 1077921: case 257:
 1077922:                 r2 = r11.startsWith;
 1077923:                 r12 = r2.bind(r11)(r12);
 1077924:                 r2 = r11;
 1077925:                 if(!r12) { _fun18496_ip = 286; continue _fun18496 }
 1077926: case 273:
 1077927:                 r12 = r11.slice;
 1077928:                 r0 = 7;
 1077929:                 r2 = r12.bind(r11)(r0);
 1077930: case 286:
 1077931:                 r19 = r6;
 1077932:                 r18 = r4;
 1077933:                 r17 = r2;
 1077934:                 r16 = r7;
 1077935:                 r15 = r9;
 1077936:                 r14 = r8;
 1077937:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1077938:                 _fun18496_ip = 401; continue _fun18496;
 1077939: case 310:
 1077940:                 r5 = r6.zipFilesWithPassword;
 1077941:                 r4 = r10.map;
 1077942:                 r3 = _closure0_slot3;
 1077943:                 r4 = r4.bind(r10)(r3);
 1077944:                 if(!(typeof r3 !== 'object')) { _fun18496_ip = 346; continue _fun18496 }
 1077945: case 338:
 1077946:                 r18 = 'Trying to call a non-function';
 1077947:                 r3 = throwTypeError(r19);
 1077948: case 346:
 1077949:                 r10 = r11.startsWith;
 1077950:                 r3 = 'file://';
 1077951:                 r10 = r10.bind(r11)(r3);
 1077952:                 r3 = r11;
 1077953:                 if(!r10) { _fun18496_ip = 379; continue _fun18496 }
 1077954: case 366:
 1077955:                 r10 = r11.slice;
 1077956:                 r0 = 7;
 1077957:                 r3 = r10.bind(r11)(r0);
 1077958: case 379:
 1077959:                 r19 = r6;
 1077960:                 r18 = r4;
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
~~~

Source line 1077940

~~~text
 1077920:                 r2 = throwTypeError(r19);
 1077921: case 257:
 1077922:                 r2 = r11.startsWith;
 1077923:                 r12 = r2.bind(r11)(r12);
 1077924:                 r2 = r11;
 1077925:                 if(!r12) { _fun18496_ip = 286; continue _fun18496 }
 1077926: case 273:
 1077927:                 r12 = r11.slice;
 1077928:                 r0 = 7;
 1077929:                 r2 = r12.bind(r11)(r0);
 1077930: case 286:
 1077931:                 r19 = r6;
 1077932:                 r18 = r4;
 1077933:                 r17 = r2;
 1077934:                 r16 = r7;
 1077935:                 r15 = r9;
 1077936:                 r14 = r8;
 1077937:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1077938:                 _fun18496_ip = 401; continue _fun18496;
 1077939: case 310:
 1077940:                 r5 = r6.zipFilesWithPassword;
 1077941:                 r4 = r10.map;
 1077942:                 r3 = _closure0_slot3;
 1077943:                 r4 = r4.bind(r10)(r3);
 1077944:                 if(!(typeof r3 !== 'object')) { _fun18496_ip = 346; continue _fun18496 }
 1077945: case 338:
 1077946:                 r18 = 'Trying to call a non-function';
 1077947:                 r3 = throwTypeError(r19);
 1077948: case 346:
 1077949:                 r10 = r11.startsWith;
 1077950:                 r3 = 'file://';
 1077951:                 r10 = r10.bind(r11)(r3);
 1077952:                 r3 = r11;
 1077953:                 if(!r10) { _fun18496_ip = 379; continue _fun18496 }
 1077954: case 366:
 1077955:                 r10 = r11.slice;
 1077956:                 r0 = 7;
 1077957:                 r3 = r10.bind(r11)(r0);
 1077958: case 379:
 1077959:                 r19 = r6;
 1077960:                 r18 = r4;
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
 1078081:         };
 1078082:         var _closure0_slot13 = r3;
 1078083:         r3 = function(a0, a1) { // Original name: unzipAssets, environment: r4
 1078084:             _fun18498: for(var _fun18498_ip = 0; ; ) switch(_fun18498_ip) {
 1078085: case 0:
 1078086:                 r2 = _closure0_slot1;
 1078087:                 if(r2) { _fun18498_ip = 121; continue _fun18498 }
 1078088: case 10:
 1078089:                 r2 = _closure0_slot0;
 1078090:                 r5 = r2.TurboModuleRegistry;
 1078091:                 r4 = r5.get;
 1078092:                 r3 = 'RNZipArchive';
 1078093:                 r3 = r4.bind(r5)(r3);
 1078094:                 _closure0_slot1 = r3;
 1078095:                 if(r3) { _fun18498_ip = 60; continue _fun18498 }
 1078096: case 41:
 1078097:                 r4 = r2.NativeModules;
 1078098:                 r4 = r4.RNZipArchive;
 1078099:                 _closure0_slot1 = r4;
 1078100:                 r3 = r4;
 1078101: case 60:
 1078102:                 if(r3) { _fun18498_ip = 92; continue _fun18498 }
 1078103: case 63:
 1078104:                 r3 = global;
 1078105:                 r5 = r3.Error;
 1078106:                 r4 = Object.create(r5.prototype);
 1078107:                 r9 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078108:                 r10 = r4;
 1078109:                 r3 = new r11[r5](r10, r9);
 1078110:                 r3 = r3 instanceof Object ? r3 : r4;
 1078111:                 throw r3;
 1078112: case 92:
 1078113:                 r4 = r2.NativeEventEmitter;
 1078114:                 r9 = _closure0_slot1;
 1078115:                 r3 = Object.create(r4.prototype);
 1078116:                 r10 = r3;
 1078117:                 r2 = new r11[r4](r10, r9);
 1078118:                 r2 = r2 instanceof Object ? r2 : r3;
 1078119:                 _closure0_slot2 = r2;
~~~

Source line 1078024

~~~text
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
 1078081:         };
 1078082:         var _closure0_slot13 = r3;
 1078083:         r3 = function(a0, a1) { // Original name: unzipAssets, environment: r4
 1078084:             _fun18498: for(var _fun18498_ip = 0; ; ) switch(_fun18498_ip) {
 1078085: case 0:
 1078086:                 r2 = _closure0_slot1;
 1078087:                 if(r2) { _fun18498_ip = 121; continue _fun18498 }
 1078088: case 10:
 1078089:                 r2 = _closure0_slot0;
 1078090:                 r5 = r2.TurboModuleRegistry;
 1078091:                 r4 = r5.get;
 1078092:                 r3 = 'RNZipArchive';
 1078093:                 r3 = r4.bind(r5)(r3);
 1078094:                 _closure0_slot1 = r3;
 1078095:                 if(r3) { _fun18498_ip = 60; continue _fun18498 }
 1078096: case 41:
 1078097:                 r4 = r2.NativeModules;
 1078098:                 r4 = r4.RNZipArchive;
 1078099:                 _closure0_slot1 = r4;
 1078100:                 r3 = r4;
 1078101: case 60:
 1078102:                 if(r3) { _fun18498_ip = 92; continue _fun18498 }
 1078103: case 63:
 1078104:                 r3 = global;
 1078105:                 r5 = r3.Error;
 1078106:                 r4 = Object.create(r5.prototype);
 1078107:                 r9 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078108:                 r10 = r4;
 1078109:                 r3 = new r11[r5](r10, r9);
 1078110:                 r3 = r3 instanceof Object ? r3 : r4;
 1078111:                 throw r3;
 1078112: case 92:
 1078113:                 r4 = r2.NativeEventEmitter;
 1078114:                 r9 = _closure0_slot1;
 1078115:                 r3 = Object.create(r4.prototype);
 1078116:                 r10 = r3;
 1078117:                 r2 = new r11[r4](r10, r9);
 1078118:                 r2 = r2 instanceof Object ? r2 : r3;
 1078119:                 _closure0_slot2 = r2;
 1078120: case 121:
 1078121:                 r4 = _closure0_slot1;
 1078122:                 r2 = r4.unzipAssets;
 1078123:                 if(r2) { _fun18498_ip = 163; continue _fun18498 }
 1078124: case 134:
 1078125:                 r2 = global;
 1078126:                 r5 = r2.Error;
 1078127:                 r3 = Object.create(r5.prototype);
 1078128:                 r9 = 'unzipAssets not supported on this platform';
 1078129:                 r10 = r3;
 1078130:                 r2 = new r11[r5](r10, r9);
 1078131:                 r2 = r2 instanceof Object ? r2 : r3;
 1078132:                 throw r2;
 1078133: case 163:
 1078134:                 r3 = r4.unzipAssets;
 1078135:                 r1 = _closure0_slot3;
 1078136:                 if(!(typeof r1 !== 'object')) { _fun18498_ip = 189; continue _fun18498 }
 1078137: case 181:
 1078138:                 r9 = 'Trying to call a non-function';
 1078139:                 r2 = throwTypeError(r10);
 1078140: case 189:
 1078141:                 r7 = a0;
 1078142:                 r2 = r7.startsWith;
 1078143:                 r5 = 'file://';
 1078144:                 r6 = r2.bind(r7)(r5);
 1078145:                 r2 = r7;
 1078146:                 if(!r6) { _fun18498_ip = 225; continue _fun18498 }
 1078147: case 212:
 1078148:                 r6 = r7.slice;
 1078149:                 r0 = 7;
 1078150:                 r2 = r6.bind(r7)(r0);
 1078151: case 225:
 1078152:                 if(!(typeof r1 !== 'object')) { _fun18498_ip = 241; continue _fun18498 }
 1078153: case 233:
 1078154:                 r9 = 'Trying to call a non-function';
 1078155:                 r1 = throwTypeError(r10);
 1078156: case 241:
 1078157:                 r6 = a1;
 1078158:                 r1 = r6.startsWith;
 1078159:                 r5 = r1.bind(r6)(r5);
 1078160:                 r1 = r6;
 1078161:                 if(!r5) { _fun18498_ip = 273; continue _fun18498 }
 1078162: case 260:
 1078163:                 r5 = r6.slice;
 1078164:                 r0 = 7;
 1078165:                 r1 = r5.bind(r6)(r0);
 1078166: case 273:
 1078167:                 r1 = r3.bind(r4)(r2, r1);
 1078168:                 return r1;
 1078169:             }
 1078170:         };
 1078171:         var _closure0_slot14 = r3;
 1078172:         r3 = function(a0) { // Original name: subscribe, environment: r4
 1078173:             _fun18499: for(var _fun18499_ip = 0; ; ) switch(_fun18499_ip) {
 1078174: case 0:
 1078175:                 r1 = _closure0_slot1;
 1078176:                 if(r1) { _fun18499_ip = 121; continue _fun18499 }
 1078177: case 10:
 1078178:                 r1 = _closure0_slot0;
 1078179:                 r4 = r1.TurboModuleRegistry;
 1078180:                 r3 = r4.get;
 1078181:                 r2 = 'RNZipArchive';
 1078182:                 r2 = r3.bind(r4)(r2);
 1078183:                 _closure0_slot1 = r2;
 1078184:                 if(r2) { _fun18499_ip = 60; continue _fun18499 }
 1078185: case 41:
 1078186:                 r3 = r1.NativeModules;
 1078187:                 r3 = r3.RNZipArchive;
 1078188:                 _closure0_slot1 = r3;
 1078189:                 r2 = r3;
 1078190: case 60:
 1078191:                 if(r2) { _fun18499_ip = 92; continue _fun18499 }
 1078192: case 63:
 1078193:                 r2 = global;
 1078194:                 r4 = r2.Error;
 1078195:                 r3 = Object.create(r4.prototype);
 1078196:                 r6 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078197:                 r7 = r3;
 1078198:                 r2 = new r8[r4](r7, r6);
 1078199:                 r2 = r2 instanceof Object ? r2 : r3;
 1078200:                 throw r2;
 1078201: case 92:
 1078202:                 r3 = r1.NativeEventEmitter;
 1078203:                 r6 = _closure0_slot1;
~~~

### ZIP wrapper declaration

Source line 1077971

~~~text
 1077951:                 r10 = r10.bind(r11)(r3);
 1077952:                 r3 = r11;
 1077953:                 if(!r10) { _fun18496_ip = 379; continue _fun18496 }
 1077954: case 366:
 1077955:                 r10 = r11.slice;
 1077956:                 r0 = 7;
 1077957:                 r3 = r10.bind(r11)(r0);
 1077958: case 379:
 1077959:                 r19 = r6;
 1077960:                 r18 = r4;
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
 1078081:         };
 1078082:         var _closure0_slot13 = r3;
 1078083:         r3 = function(a0, a1) { // Original name: unzipAssets, environment: r4
 1078084:             _fun18498: for(var _fun18498_ip = 0; ; ) switch(_fun18498_ip) {
 1078085: case 0:
 1078086:                 r2 = _closure0_slot1;
 1078087:                 if(r2) { _fun18498_ip = 121; continue _fun18498 }
 1078088: case 10:
 1078089:                 r2 = _closure0_slot0;
 1078090:                 r5 = r2.TurboModuleRegistry;
 1078091:                 r4 = r5.get;
 1078092:                 r3 = 'RNZipArchive';
 1078093:                 r3 = r4.bind(r5)(r3);
 1078094:                 _closure0_slot1 = r3;
 1078095:                 if(r3) { _fun18498_ip = 60; continue _fun18498 }
 1078096: case 41:
 1078097:                 r4 = r2.NativeModules;
 1078098:                 r4 = r4.RNZipArchive;
 1078099:                 _closure0_slot1 = r4;
 1078100:                 r3 = r4;
 1078101: case 60:
 1078102:                 if(r3) { _fun18498_ip = 92; continue _fun18498 }
 1078103: case 63:
 1078104:                 r3 = global;
 1078105:                 r5 = r3.Error;
 1078106:                 r4 = Object.create(r5.prototype);
 1078107:                 r9 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078108:                 r10 = r4;
 1078109:                 r3 = new r11[r5](r10, r9);
 1078110:                 r3 = r3 instanceof Object ? r3 : r4;
 1078111:                 throw r3;
 1078112: case 92:
 1078113:                 r4 = r2.NativeEventEmitter;
 1078114:                 r9 = _closure0_slot1;
 1078115:                 r3 = Object.create(r4.prototype);
 1078116:                 r10 = r3;
 1078117:                 r2 = new r11[r4](r10, r9);
 1078118:                 r2 = r2 instanceof Object ? r2 : r3;
 1078119:                 _closure0_slot2 = r2;
 1078120: case 121:
 1078121:                 r4 = _closure0_slot1;
 1078122:                 r2 = r4.unzipAssets;
 1078123:                 if(r2) { _fun18498_ip = 163; continue _fun18498 }
 1078124: case 134:
 1078125:                 r2 = global;
 1078126:                 r5 = r2.Error;
 1078127:                 r3 = Object.create(r5.prototype);
 1078128:                 r9 = 'unzipAssets not supported on this platform';
 1078129:                 r10 = r3;
 1078130:                 r2 = new r11[r5](r10, r9);
 1078131:                 r2 = r2 instanceof Object ? r2 : r3;
 1078132:                 throw r2;
 1078133: case 163:
 1078134:                 r3 = r4.unzipAssets;
 1078135:                 r1 = _closure0_slot3;
 1078136:                 if(!(typeof r1 !== 'object')) { _fun18498_ip = 189; continue _fun18498 }
 1078137: case 181:
 1078138:                 r9 = 'Trying to call a non-function';
 1078139:                 r2 = throwTypeError(r10);
 1078140: case 189:
 1078141:                 r7 = a0;
 1078142:                 r2 = r7.startsWith;
 1078143:                 r5 = 'file://';
 1078144:                 r6 = r2.bind(r7)(r5);
 1078145:                 r2 = r7;
 1078146:                 if(!r6) { _fun18498_ip = 225; continue _fun18498 }
 1078147: case 212:
 1078148:                 r6 = r7.slice;
 1078149:                 r0 = 7;
 1078150:                 r2 = r6.bind(r7)(r0);
~~~

### queue task declaration

Source line 682056

~~~text
  682036:                 r4 = {'d': 'M80.398 948c0-33.602 24-63.602 57.602-69.602 50.398-9.602 99.602-31.199 147.6-66 66-46.801 99.602-104.4 99.602-172.8 0-62.398-58.801-60-105.6-55.199-165.6 18-276-159.6-188.4-301.2 84-136.8 295.2-130.8 391.2-13.199 138 169.2 90 476.4-63.602 620.4-73.199 68.398-158.4 110.4-256.8 128.4-41.996 7.203-81.598-27.598-81.598-70.797zm576 0c0-33.602 24-63.602 57.602-69.602 50.398-9.602 99.602-31.199 147.6-66 66-46.801 99.602-104.4 99.602-172.8 0-62.398-58.801-60-105.6-55.199-165.6 18-276-159.6-188.4-302.4 84-136.8 295.2-130.8 391.2-13.199 138 169.2 90 476.4-63.602 620.4-73.199 68.398-158.4 110.4-256.8 128.4-42 8.402-81.602-26.398-81.602-69.598z'};
  682037:                 r4 = r6.bind(r0)(r5, r4);
  682038:                 r1['children'] = r4;
  682039:                 r1 = r3.bind(r0)(r2, r1);
  682040:                 return r1;
  682041:             };
  682042:             var _closure0_slot3 = r1;
  682043:             return r0;
  682044:         }
  682045:     };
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
  682166:                             r13 = r13.reject;
  682167:                             _env_r14_slot2 = r13;
  682168:                             r13 = _closure1_slot0;
  682169:                             _closure1_slot3 = r5;
  682170:                             r13 = _closure2_slot0;
  682171:                             r14 = r13.bind(r11)();
  682172:                             _closure1_slot4 = r4;
  682173:                             r2 = r5;
  682174:                             _closure1_slot5 = r5;
  682175: case 354: // try_end2
  682176:                             r13 = {'value': null, 'done': false};
  682177:                             r13[0] = r14;
  682178:                             return r13;
  682179: case 366: // try_start_3
  682180:                             r2 = r7;
  682181:                             _closure1_slot5 = r7;
  682182: case 373: // try_end3
  682183:                             r13 = {'value': undefined, 'done': true};
  682184:                             return r13;
  682185: case 381: // try_start_4
  682186:                             r2 = r7;
  682187:                             _closure1_slot5 = r7;
  682188: case 388: // try_end4
  682189:                             r13 = {'value': null, 'done': true};
  682190:                             r13[0] = r0;
  682191:                             return r13;
  682192: case 400: // try_start_5
  682193:                             r2 = r7;
  682194:                             _closure1_slot5 = r7;
  682195:                             throw r0;
  682196: case 409: // try_end5 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5
  682197:                             CatchBlockStart(arg_register=13);
  682198:                             r6 = r13;
  682199:                             var _closure1_slot2 = r13;
  682200:                             r13 = _closure1_slot3;
  682201:                             if(!(r12 !== r13)) { _fun32877_ip = 435; continue _fun32877 }
  682202: case 426:
  682203:                             _closure1_slot4 = r5;
  682204:                             _fun32877_ip = 53; continue _fun32877;
  682205: case 435:
  682206:                             r2 = r7;
  682207:                             _closure1_slot5 = r7;
  682208:                             throw r6;
  682209: case 444:
  682210:                             if(!(r3 !== r5)) { _fun32877_ip = 472; continue _fun32877 }
  682211: case 448:
  682212:                             if(!(r3 !== r4)) { _fun32877_ip = 460; continue _fun32877 }
  682213: case 452:
  682214:                             r3 = {'value': undefined, 'done': true};
  682215:                             return r3;
  682216: case 460:
  682217:                             r3 = {'value': null, 'done': true};
  682218:                             r3[0] = r0;
  682219:                             return r3;
  682220: case 472:
  682221:                             throw r0;
  682222: case 474:
  682223:                             r0 = 3;
  682224:                             r2 = r0;
  682225:                             _closure1_slot5 = r0;
  682226:                             r16 = 'Generator functions may not be called on executing generators';
  682227:                             r0 = throwTypeError(r17);
  682228:                         }
  682229:                     };
  682230:                     return r1;
  682231:                 };
  682232:                 r1 = this;
  682233:                 r2 = r3.bind(r0)(r2, r1, r4);
  682234:                 return r2;
  682235:             };
~~~

Source line 685160

~~~text
  685140:                 }
  685141:             };
  685142:             var _closure0_slot56 = r3;
  685143:             r3 = global;
  685144:             r20 = r3.Object;
  685145:             r19 = r20.defineProperty;
  685146:             r18 = '__esModule';
  685147:             r17 = {'value': true};
  685148:             r17 = r19.bind(r20)(r6, r18, r17);
  685149:             r20 = r3.Object;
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
  685270: case 63:
  685271:                             if(!(r3 === r4)) { _fun32878_ip = 173; continue _fun32878 }
  685272: case 67:
  685273:                             r2 = r6;
  685274:                             _closure1_slot3 = r6;
  685275: case 74: // try_end0
  685276:                             r5 = {'value': null, 'done': true};
  685277:                             r5[0] = r0;
  685278:                             return r5;
  685279: case 86: // try_start_1
  685280:                             r2 = r6;
  685281:                             _closure1_slot3 = r6;
  685282:                             throw r0;
  685283: case 95:
  685284:                             r5 = 1;
  685285:                             if(!(r3 !== r5)) { _fun32878_ip = 314; continue _fun32878 }
  685286: case 105:
  685287:                             if(!(r3 !== r4)) { _fun32878_ip = 295; continue _fun32878 }
  685288: case 112:
  685289:                             r7 = _closure1_slot0;
  685290:                             r13 = _closure1_slot1;
  685291:                             r9 = r7.tags;
  685292:                             var _closure1_slot2 = r9;
  685293:                             r7 = null;
  685294:                             if(!(r9 == r7)) { _fun32878_ip = 143; continue _fun32878 }
  685295: case 135:
  685296:                             r7 = new Array(0);
  685297:                             _closure1_slot2 = r7;
  685298: case 143:
  685299:                             r10 = _closure1_slot2;
  685300:                             r9 = r10.filter;
  685301:                             r7 = undefined;
  685302:                             r7 = function(a0) { // Environment: r7
  685303:                                 _fun36680: for(var _fun36680_ip = 0; ; ) switch(_fun36680_ip) {
  685304: case 0:
  685305:                                     r3 = a0;
  685306:                                     r2 = r3.startsWith;
  685307:                                     r1 = 'studyName:';
  685308:                                     r1 = r2.bind(r3)(r1);
  685309:                                     if(r1) { _fun36680_ip = 28; continue _fun36680 }
  685310: case 20:
  685311:                                     r2 = 'To Upload';
  685312:                                     r1 = r3 === r2;
  685313: case 28:
  685314:                                     if(r1) { _fun36680_ip = 39; continue _fun36680 }
  685315: case 31:
  685316:                                     r2 = 'Uploaded';
  685317:                                     r1 = r3 === r2;
  685318: case 39:
  685319:                                     if(r1) { _fun36680_ip = 50; continue _fun36680 }
  685320: case 42:
  685321:                                     r2 = 'Story';
  685322:                                     r1 = r3 === r2;
  685323: case 50:
  685324:                                     if(r1) { _fun36680_ip = 61; continue _fun36680 }
  685325: case 53:
  685326:                                     r2 = 'Stream';
  685327:                                     r1 = r3 === r2;
  685328: case 61:
  685329:                                     if(r1) { _fun36680_ip = 72; continue _fun36680 }
  685330: case 64:
  685331:                                     r2 = 'Result';
  685332:                                     r1 = r3 === r2;
  685333: case 72:
  685334:                                     r0 = !r1;
  685335:                                     return r0;
  685336:                                 }
  685337:                             };
  685338:                             r12 = r9.bind(r10)(r7);
  685339:                             r7 = r12.length;
~~~

## Reconstructed per-record path flow (1.72)

- Public async wrapper #18362 (offset 0x0063cfea) creates generator wrapper #28269 (0x0079b929). Wrapper #28269 creates a 10-slot function environment and stores its six explicit arguments in slots 0 through 5 before creating the inner prepareExport generator #34916 (0x00876158).
- The per-record callback #37753 creates generator wrapper #39000, which creates the 926-byte per-record generator #39578 (0x00927f7b). That generator constructs its ZIP source-folder string as DocumentDirectoryPath + '/' + recording.path and stores it in the queued task environment's source slot.
- In #39578, the temporary destination is constructed as the value in its captured per-record environment slot 1 plus the literal '.tmp', then stored in slot 4. The code at 0x01c6–0x01ce does not add DocumentDirectoryPath or the source-folder path to that value.
- The ZIP worker chain is #39578 → async wrapper #39830 → generator wrapper #39957 → worker generator #39997. In #39997, the ZIP branch is selected by the '.zip' format value and calls the ZIP wrapper with captured source and destination values (0x081c–0x086a).
- The worker's finalizer separately checks the '.zip' format, compares captured environment slot 2 with slot 4, then calls fs.mv with slot 4 as source and slot 1 as destination (0x095b–0x099e). The final path is built separately in #39578 through makePath(record.path, title, date, sequence, device ID, aggregation) plus the selected extension, and fs.exists is called on that result.

## Proven path facts versus unresolved alias/base facts

**Proven statically:**
- ZIP input folder is rooted at DocumentDirectoryPath and the recording's stored path.
- The temporary string is formed from a captured value plus '.tmp'; no Documents-directory join is visible in that expression.
- The archive final path is a separate makePath(...) result plus the selected format extension. The makePath prefix is proven to be `default.fs.dirs.DocumentDir`: module factory #2467 loads `default`, then `fs`, then `dirs`, then `DocumentDir` at 0x069f–0x06b0 and stores that value in environment slot 33 at 0x06b6; makePath #18360 reads parent-environment slot 33 and appends '/'.
- RNZipArchive receives the source/destination strings from JavaScript; its wrapper strips a leading file:// prefix but does not prepend DocumentDirectoryPath.
- The native worker constructs java.io.File directly from the destination string. No Documents-directory join is present in processZip/zipFolder.
- After ZIP completion, the HBC worker invokes fs.mv(captured slot4, captured slot1) only on the ZIP branch and when the captured slot2/slot4 equality guard passes.

**Still unresolved statically:**
- Whether the per-record environment's slot-1 value used to form '.tmp' is exactly the '.zip' extension value selected by the worker. Similar slot numbers in different nested environments are not sufficient proof.
- Whether the temp destination passed to RNZipArchive and the later fs.mv source are the same runtime string across the nested #39578/#39997 environment chain. The call flow and slots are known, but the complete captured-cell identity has not been closed.
- The absolute path produced by Java File(String) for a relative destination. Static code shows no base join, but not the process working directory on the original device.
- Existing-final-file, failed ZIP/move cleanup and retry/overwrite behavior.


 
## 2026-12-29 audit refinement

See [ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md](ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md). The shared `.dir.tmp` working directory in #34916 is distinct from the per-record `.tmp` suffix in #39578. A separate #39851 `prepareZip` helper strips `file://` and calls `prepareExport` with literal `.zip`, but that does not prove that the captured value used by #39578 to form `.tmp` is that same `.zip` value. The final path and `fs.mv` branch are separately traced; the nested captured-cell identity and relative path base remain unresolved. Function #35690 is `uploadItem` and is not part of this local ZIP path.
