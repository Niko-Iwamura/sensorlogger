# Sensor Logger Android 1.72 — ZIP export path trace

Inputs: checked-in 1.72 Hermes pseudo-source, raw HBC disassembly, and HBC parser output.
The pseudo-source is reconstructed output, not original JavaScript. Raw HBC instruction operands are the primary evidence for call/closure flow.

## Function map

- Function #18482: not found in parser output
- Function #34916: not found in parser output
- Function #39516: not found in parser output
- Function #39519: not found in parser output

## Raw HBC function bodies

### Function #18482

~~~text
=> [Function #18482 "get" of 9 bytes]: 1 params, frame size=2, strict=1, exc handler=0, debug info=0  @ offset 0x00594142
=> [Function #18482 "get" of 9 bytes]: 1 params, frame size=2, strict=1, exc handler=0, debug info=0  @ offset 0x00594142

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 7>
==> 00000007: <Ret>: <Reg8: 0>


===============

~~~

### Function #34916

~~~text
=> [Function #34916 "?anon_2_prepareExport" of 755 bytes]: 7 params, frame size=31, strict=1, exc handler=1, debug info=0  @ offset 0x00876158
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

### Function #39516

~~~text
=> [Function #39516 "?anon_0_" of 989 bytes]: 1 params, frame size=41, strict=1, exc handler=1, debug info=0  @ offset 0x00926372
=> [Function #39516 "?anon_0_" of 989 bytes]: 1 params, frame size=41, strict=1, exc handler=1, debug info=0  @ offset 0x00926372
  [Exception handlers: [start=0x3f, end=0x17b, target=0x38a] [start=0x187, end=0x1b9, target=0x38a] [start=0x1c5, end=0x37e, target=0x38a] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 5>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 958, Reg8: 0, Reg8: 4>  # Address: 000003cb
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 15, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 00000023: <LoadConstZero>: <Reg8: 14>
==> 00000025: <GetParentEnvironment>: <Reg8: 13, UInt8: 1>
==> 00000028: <LoadConstUndefined>: <Reg8: 12>
==> 0000002a: <GetEnvironment>: <Reg8: 11, Reg8: 13, UInt8: 2>
==> 0000002e: <GetEnvironment>: <Reg8: 10, Reg8: 13, UInt8: 1>
==> 00000032: <LoadConstNull>: <Reg8: 9>
==> 00000034: <LoadConstString>: <Reg8: 8, string_id: 22479>  # String: 'Unexpected subscription-change response for express purchase.' (String)
==> 00000038: <JStrictEqualLong>: <Addr32: 885, Reg8: 15, Reg8: 7>  # Address: 000003ad
==> 0000003f: <Mov>: <Reg8: 2, Reg8: 4>
==> 00000042: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 4>
==> 00000046: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 4>
==> 0000004a: <JStrictEqualLong>: <Addr32: 498, Reg8: 14, Reg8: 15>  # Address: 0000023c
==> 00000051: <JStrictEqualLong>: <Addr32: 381, Reg8: 5, Reg8: 15>  # Address: 000001ce
==> 00000058: <JStrictEqualLong>: <Addr32: 365, Reg8: 3, Reg8: 5>  # Address: 000001c5
==> 0000005f: <JStrictEqualLong>: <Addr32: 335, Reg8: 3, Reg8: 4>  # Address: 000001ae
==> 00000066: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 0>
==> 0000006a: <LoadFromEnvironment>: <Reg8: 16, Reg8: 1, UInt8: 1>
==> 0000006e: <StoreToEnvironment>: <Reg8: 15, UInt8: 0, Reg8: 0>
==> 00000072: <GetEnvironment>: <Reg8: 16, Reg8: 16, UInt8: 2>
==> 00000076: <LoadFromEnvironmentL>: <Reg8: 16, Reg8: 16, UInt16: 265>
==> 0000007b: <LoadFromEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 0>
==> 0000007f: <Call2>: <Reg8: 15, Reg8: 16, Reg8: 14, Reg8: 15>
==> 00000084: <JmpTrueLong>: <Addr32: 259, Reg8: 15>  # Address: 00000187
==> 0000008a: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 0>
==> 0000008e: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 1>
==> 00000092: <LoadFromEnvironment>: <Reg8: 16, Reg8: 17, UInt8: 0>
==> 00000096: <GetById>: <Reg8: 16, Reg8: 16, UInt8: 0, string_id: 58257>  # String: 'management_url' (Identifier)
==> 0000009c: <StoreToEnvironment>: <Reg8: 17, UInt8: 1, Reg8: 16>
==> 000000a0: <GetEnvironment>: <Reg8: 16, Reg8: 15, UInt8: 2>
==> 000000a4: <LoadFromEnvironment>: <Reg8: 16, Reg8: 16, UInt8: 178>
==> 000000a8: <GetEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 1>
==> 000000ac: <LoadFromEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 4>
==> 000000b0: <Call2>: <Reg8: 15, Reg8: 16, Reg8: 12, Reg8: 15>
==> 000000b5: <JmpTrue>: <Addr8: 39, Reg8: 15>  # Address: 000000dc
==> 000000b8: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 1>
==> 000000bc: <GetEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 2>
==> 000000c0: <LoadFromEnvironmentL>: <Reg8: 16, Reg8: 15, UInt16: 268>
==> 000000c5: <LoadFromEnvironmentL>: <Reg8: 15, Reg8: 15, UInt16: 267>
==> 000000ca: <GetById>: <Reg8: 32, Reg8: 15, UInt8: 1, string_id: 53021>  # String: 'ErrorSettingUpPurchase' (Identifier)
==> 000000d0: <CreateThisForNew>: <Reg8: 17, Reg8: 16, UInt8: 2>
==> 000000d4: <LoadConstUndefined>: <Reg8: 33>
==> 000000d6: <Construct>: <Reg8: 15, Reg8: 16, UInt8: 2>
==> 000000da: <Throw>: <Reg8: 15>
==> 000000dc: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 0>
==> 000000e0: <LoadFromEnvironment>: <Reg8: 16, Reg8: 1, UInt8: 1>
==> 000000e4: <GetEnvironment>: <Reg8: 17, Reg8: 16, UInt8: 2>
==> 000000e8: <LoadFromEnvironmentL>: <Reg8: 24, Reg8: 17, UInt16: 967>
==> 000000ed: <LoadFromEnvironment>: <Reg8: 18, Reg8: 17, UInt8: 178>
==> 000000f1: <GetEnvironment>: <Reg8: 16, Reg8: 16, UInt8: 1>
==> 000000f5: <LoadFromEnvironment>: <Reg8: 17, Reg8: 16, UInt8: 4>
==> 000000f9: <Call2>: <Reg8: 32, Reg8: 18, Reg8: 12, Reg8: 17>
==> 000000fe: <LoadFromEnvironment>: <Reg8: 17, Reg8: 15, UInt8: 0>
==> 00000102: <GetById>: <Reg8: 31, Reg8: 17, UInt8: 3, string_id: 45818>  # String: 'gateway_params' (Identifier)
==> 00000108: <LoadFromEnvironment>: <Reg8: 30, Reg8: 15, UInt8: 1>
==> 0000010c: <LoadFromEnvironment>: <Reg8: 17, Reg8: 16, UInt8: 0>
==> 00000110: <GetById>: <Reg8: 29, Reg8: 17, UInt8: 4, string_id: 51681>  # String: 'rcPackage' (Identifier)
==> 00000116: <LoadFromEnvironment>: <Reg8: 17, Reg8: 16, UInt8: 0>
==> 0000011a: <GetById>: <Reg8: 28, Reg8: 17, UInt8: 5, string_id: 55049>  # String: 'purchaseOption' (Identifier)
==> 00000120: <LoadFromEnvironment>: <Reg8: 17, Reg8: 16, UInt8: 0>
==> 00000124: <GetById>: <Reg8: 27, Reg8: 17, UInt8: 6, string_id: 43399>  # String: 'translator' (Identifier)
==> 0000012a: <LoadFromEnvironment>: <Reg8: 17, Reg8: 16, UInt8: 0>
==> 0000012e: <GetById>: <Reg8: 26, Reg8: 17, UInt8: 7, string_id: 59928>  # String: 'brandingInfo' (Identifier)
==> 00000134: <LoadFromEnvironment>: <Reg8: 16, Reg8: 16, UInt8: 0>
==> 00000138: <GetById>: <Reg8: 25, Reg8: 16, UInt8: 8, string_id: 44532>  # String: 'walletButtonTheme' (Identifier)
==> 0000013e: <LoadConstZero>: <Reg8: 33>
==> 00000140: <Call>: <Reg8: 16, Reg8: 24, UInt8: 9>
==> 00000144: <GetById>: <Reg8: 16, Reg8: 16, UInt8: 9, string_id: 45860>  # String: 'expOptions' (Identifier)
==> 0000014a: <StoreToEnvironment>: <Reg8: 15, UInt8: 2, Reg8: 16>
==> 0000014e: <NewObjectWithBuffer>: <Reg8: 16, UInt16: 6157, UInt16: 44166>  # Object: {'applePay': null, 'lineItems': null}
==> 00000154: <LoadFromEnvironment>: <Reg8: 17, Reg8: 15, UInt8: 2>
==> 00000158: <GetById>: <Reg8: 17, Reg8: 17, UInt8: 10, string_id: 52120>  # String: 'applePay' (Identifier)
==> 0000015e: <PutOwnBySlotIdx>: <Reg8: 16, Reg8: 17, UInt8: 0>
==> 00000162: <LoadFromEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 2>
==> 00000166: <GetById>: <Reg8: 15, Reg8: 15, UInt8: 11, string_id: 57341>  # String: 'lineItems' (Identifier)
==> 0000016c: <PutOwnBySlotIdx>: <Reg8: 16, Reg8: 15, UInt8: 1>
==> 00000170: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 14>
==> 00000174: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000177: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 0000017b: <NewObjectWithBuffer>: <Reg8: 15, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000181: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 16, UInt8: 0>
==> 00000185: <Ret>: <Reg8: 15>
==> 00000187: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 1>
==> 0000018b: <GetEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 2>
==> 0000018f: <LoadFromEnvironmentL>: <Reg8: 16, Reg8: 15, UInt16: 268>
==> 00000194: <LoadFromEnvironmentL>: <Reg8: 15, Reg8: 15, UInt16: 267>
==> 00000199: <GetById>: <Reg8: 32, Reg8: 15, UInt8: 1, string_id: 53021>  # String: 'ErrorSettingUpPurchase' (Identifier)
==> 0000019f: <CreateThisForNew>: <Reg8: 17, Reg8: 16, UInt8: 2>
==> 000001a3: <LoadConstUndefined>: <Reg8: 33>
==> 000001a5: <Mov>: <Reg8: 31, Reg8: 8>
==> 000001a8: <Construct>: <Reg8: 15, Reg8: 16, UInt8: 3>
==> 000001ac: <Throw>: <Reg8: 15>
==> 000001ae: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 14>
==> 000001b2: <Mov>: <Reg8: 2, Reg8: 7>
==> 000001b5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 000001b9: <NewObjectWithBuffer>: <Reg8: 15, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000001bf: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 0, UInt8: 0>
==> 000001c3: <Ret>: <Reg8: 15>
==> 000001c5: <Mov>: <Reg8: 2, Reg8: 7>
==> 000001c8: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 000001cc: <Throw>: <Reg8: 0>
==> 000001ce: <LoadFromEnvironment>: <Reg8: 16, Reg8: 1, UInt8: 0>
==> 000001d2: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 1>
==> 000001d6: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 2>
==> 000001da: <Mov>: <Reg8: 6, Reg8: 17>
==> 000001dd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 14>
==> 000001e1: <StoreToEnvironment>: <Reg8: 16, UInt8: 3, Reg8: 17>
==> 000001e5: <GetEnvironment>: <Reg8: 17, Reg8: 15, UInt8: 1>
==> 000001e9: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 7>
==> 000001ed: <LoadFromEnvironment>: <Reg8: 16, Reg8: 16, UInt8: 3>
==> 000001f1: <GetEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 2>
==> 000001f5: <LoadFromEnvironmentL>: <Reg8: 15, Reg8: 15, UInt16: 268>
==> 000001fa: <InstanceOf>: <Reg8: 15, Reg8: 16, Reg8: 15>
==> 000001fe: <JmpTrue>: <Addr8: 39, Reg8: 15>  # Address: 00000225
==> 00000201: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 1>
==> 00000205: <GetEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 2>
==> 00000209: <LoadFromEnvironmentL>: <Reg8: 16, Reg8: 15, UInt16: 268>
==> 0000020e: <LoadFromEnvironmentL>: <Reg8: 15, Reg8: 15, UInt16: 267>
==> 00000213: <GetById>: <Reg8: 32, Reg8: 15, UInt8: 1, string_id: 53021>  # String: 'ErrorSettingUpPurchase' (Identifier)
==> 00000219: <CreateThisForNew>: <Reg8: 18, Reg8: 16, UInt8: 2>
==> 0000021d: <LoadConstUndefined>: <Reg8: 33>
==> 0000021f: <Construct>: <Reg8: 16, Reg8: 16, UInt8: 2>
==> 00000223: <Jmp>: <Addr8: 10>  # Address: 0000022d
==> 00000225: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 0>
==> 00000229: <LoadFromEnvironment>: <Reg8: 16, Reg8: 15, UInt8: 3>
==> 0000022d: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 0>
==> 00000231: <Call2>: <Reg8: 16, Reg8: 17, Reg8: 14, Reg8: 16>
==> 00000236: <LoadFromEnvironment>: <Reg8: 15, Reg8: 15, UInt8: 3>
==> 0000023a: <Throw>: <Reg8: 15>
==> 0000023c: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 13>
==> 00000240: <CreateTopLevelEnvironment>: <Reg8: 15, UInt32: 4>
==> 00000246: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 15>
==> 0000024a: <StoreNPToEnvironment>: <Reg8: 15, UInt8: 0, Reg8: 12>
==> 0000024e: <StoreNPToEnvironment>: <Reg8: 15, UInt8: 1, Reg8: 12>
==> 00000252: <StoreNPToEnvironment>: <Reg8: 15, UInt8: 2, Reg8: 12>
==> 00000256: <LoadFromEnvironmentL>: <Reg8: 16, Reg8: 11, UInt16: 631>
==> 0000025b: <LoadFromEnvironment>: <Reg8: 15, Reg8: 10, UInt8: 0>
==> 0000025f: <GetById>: <Reg8: 15, Reg8: 15, UInt8: 7, string_id: 59928>  # String: 'brandingInfo' (Identifier)
==> 00000265: <Eq>: <Reg8: 18, Reg8: 9, Reg8: 15>
==> 00000269: <LoadConstUndefined>: <Reg8: 17>
==> 0000026b: <JmpTrue>: <Addr8: 9, Reg8: 18>  # Address: 00000274
==> 0000026e: <GetById>: <Reg8: 17, Reg8: 15, UInt8: 12, string_id: 41955>  # String: 'appearance' (Identifier)
==> 00000274: <NewObjectWithBufferLong>: <Reg8: 15, UInt32: 6155, UInt32: 146171>  # Object: {'appearance': null, 'rcPackage': null, 'purchaseOptionToUse': null, 'customerEmail': null, 'mode': 'express_purchase_button'}
==> 0000027e: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 17, UInt8: 0>
==> 00000282: <LoadFromEnvironment>: <Reg8: 17, Reg8: 10, UInt8: 0>
==> 00000286: <GetById>: <Reg8: 17, Reg8: 17, UInt8: 4, string_id: 51681>  # String: 'rcPackage' (Identifier)
==> 0000028c: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 17, UInt8: 1>
==> 00000290: <LoadFromEnvironment>: <Reg8: 17, Reg8: 10, UInt8: 0>
==> 00000294: <GetById>: <Reg8: 17, Reg8: 17, UInt8: 5, string_id: 55049>  # String: 'purchaseOption' (Identifier)
==> 0000029a: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 17, UInt8: 2>
==> 0000029e: <LoadFromEnvironment>: <Reg8: 17, Reg8: 10, UInt8: 0>
==> 000002a2: <GetById>: <Reg8: 17, Reg8: 17, UInt8: 13, string_id: 62778>  # String: 'customerEmail' (Identifier)
==> 000002a8: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 17, UInt8: 3>
==> 000002ac: <Call2>: <Reg8: 17, Reg8: 16, Reg8: 14, Reg8: 15>
==> 000002b1: <LoadFromEnvironment>: <Reg8: 15, Reg8: 10, UInt8: 0>
==> 000002b5: <GetById>: <Reg8: 16, Reg8: 15, UInt8: 14, string_id: 49052>  # String: 'eventsTracker' (Identifier)
==> 000002bb: <GetById>: <Reg8: 15, Reg8: 16, UInt8: 15, string_id: 59831>  # String: 'trackSDKEvent' (Identifier)
==> 000002c1: <Call2>: <Reg8: 15, Reg8: 15, Reg8: 16, Reg8: 17>
==> 000002c6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 5>
==> 000002ca: <LoadFromEnvironment>: <Reg8: 15, Reg8: 10, UInt8: 0>
==> 000002ce: <GetById>: <Reg8: 17, Reg8: 15, UInt8: 16, string_id: 64373>  # String: 'purchaseOperationHelper' (Identifier)
==> 000002d4: <GetById>: <Reg8: 16, Reg8: 17, UInt8: 17, string_id: 50519>  # String: 'checkoutStart' (Identifier)
==> 000002da: <NewObjectWithBuffer>: <Reg8: 15, UInt16: 6156, UInt16: 43667>  # Object: {'appUserId': null, 'productId': null, 'purchaseOption': null, 'presentedOfferingContext': null, 'customerEmail': null, 'externalPurchaseTokenId': null, 'metadata': null, 'locale': null}
==> 000002e0: <LoadFromEnvironment>: <Reg8: 18, Reg8: 10, UInt8: 0>
==> 000002e4: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 18, string_id: 59877>  # String: 'appUserId' (Identifier)
==> 000002ea: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 0>
==> 000002ee: <LoadFromEnvironment>: <Reg8: 18, Reg8: 10, UInt8: 0>
==> 000002f2: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 4, string_id: 51681>  # String: 'rcPackage' (Identifier)
==> 000002f8: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 19, string_id: 42417>  # String: 'webBillingProduct' (Identifier)
==> 000002fe: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 20, string_id: 45304>  # String: 'identifier' (Identifier)
==> 00000304: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 1>
==> 00000308: <LoadFromEnvironment>: <Reg8: 18, Reg8: 10, UInt8: 0>
==> 0000030c: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 5, string_id: 55049>  # String: 'purchaseOption' (Identifier)
==> 00000312: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 2>
==> 00000316: <LoadFromEnvironment>: <Reg8: 18, Reg8: 10, UInt8: 0>
==> 0000031a: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 4, string_id: 51681>  # String: 'rcPackage' (Identifier)
==> 00000320: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 19, string_id: 42417>  # String: 'webBillingProduct' (Identifier)
==> 00000326: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 21, string_id: 52308>  # String: 'presentedOfferingContext' (Identifier)
==> 0000032c: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 3>
==> 00000330: <LoadFromEnvironment>: <Reg8: 18, Reg8: 10, UInt8: 0>
==> 00000334: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 13, string_id: 62778>  # String: 'customerEmail' (Identifier)
==> 0000033a: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 4>
==> 0000033e: <LoadFromEnvironment>: <Reg8: 18, Reg8: 10, UInt8: 0>
==> 00000342: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 22, string_id: 59055>  # String: 'externalPurchaseTokenId' (Identifier)
==> 00000348: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 5>
==> 0000034c: <LoadFromEnvironment>: <Reg8: 18, Reg8: 10, UInt8: 0>
==> 00000350: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 23, string_id: 42484>  # String: 'metadata' (Identifier)
==> 00000356: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 6>
==> 0000035a: <LoadFromEnvironment>: <Reg8: 18, Reg8: 10, UInt8: 0>
==> 0000035e: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 6, string_id: 43399>  # String: 'translator' (Identifier)
==> 00000364: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 24, string_id: 64629>  # String: 'selectedLocale' (Identifier)
==> 0000036a: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 18, UInt8: 7>
==> 0000036e: <Call2>: <Reg8: 16, Reg8: 16, Reg8: 17, Reg8: 15>
==> 00000373: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 4>
==> 00000377: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000037a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 5>
==> 0000037e: <NewObjectWithBuffer>: <Reg8: 15, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000384: <PutOwnBySlotIdx>: <Reg8: 15, Reg8: 16, UInt8: 0>
==> 00000388: <Ret>: <Reg8: 15>
==> 0000038a: <Catch>: <Reg8: 15>
==> 0000038c: <Mov>: <Reg8: 6, Reg8: 15>
==> 0000038f: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 15>
==> 00000393: <LoadFromEnvironment>: <Reg8: 15, Reg8: 1, UInt8: 3>
==> 00000397: <JStrictEqual>: <Addr8: 13, Reg8: 14, Reg8: 15>  # Address: 000003a4
==> 0000039b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 0000039f: <JmpLong>: <Addr32: -864>  # Address: 0000003f
==> 000003a4: <Mov>: <Reg8: 2, Reg8: 7>
==> 000003a7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 000003ab: <Throw>: <Reg8: 6>
==> 000003ad: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 000003c9
==> 000003b1: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 000003bd
==> 000003b5: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000003bb: <Ret>: <Reg8: 3>
==> 000003bd: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000003c3: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 000003c7: <Ret>: <Reg8: 3>
==> 000003c9: <Throw>: <Reg8: 0>
==> 000003cb: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 000003ce: <Mov>: <Reg8: 2, Reg8: 0>
==> 000003d1: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 000003d5: <LoadConstString>: <Reg8: 32, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 000003d9: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #39519

~~~text
=> [Function #39519 "a" of 209 bytes]: 1 params, frame size=18, strict=1, exc handler=0, debug info=0  @ offset 0x0092674f
=> [Function #39519 "a" of 209 bytes]: 1 params, frame size=18, strict=1, exc handler=0, debug info=0  @ offset 0x0092674f

Bytecode listing:

==> 00000000: <LoadParam>: <Reg8: 1, UInt8: 1>
==> 00000003: <LoadConstUndefined>: <Reg8: 2>
==> 00000005: <JStrictNotEqual>: <Addr8: 7, Reg8: 1, Reg8: 2>  # Address: 0000000c
==> 00000009: <LoadConstUInt8>: <Reg8: 1, UInt8: 1>
==> 0000000c: <GetParentEnvironment>: <Reg8: 3, UInt8: 0>
==> 0000000f: <CreateFunctionEnvironment>: <Reg8: 4, UInt8: 1>
==> 00000012: <StoreNPToEnvironment>: <Reg8: 4, UInt8: 0, Reg8: 1>
==> 00000016: <GetParentEnvironment>: <Reg8: 6, UInt8: 1>
==> 00000019: <LoadFromEnvironment>: <Reg8: 5, Reg8: 6, UInt8: 1>
==> 0000001d: <GetById>: <Reg8: 7, Reg8: 5, UInt8: 0, string_id: 64161>  # String: 'maxNumberAttempts' (Identifier)
==> 00000023: <JGreater>: <Addr8: 57, Reg8: 1, Reg8: 7>  # Address: 0000005c
==> 00000027: <GetById>: <Reg8: 8, Reg8: 5, UInt8: 1, string_id: 53255>  # String: 'backend' (Identifier)
==> 0000002d: <GetById>: <Reg8: 7, Reg8: 8, UInt8: 2, string_id: 56200>  # String: 'getCheckoutStatus' (Identifier)
==> 00000033: <LoadFromEnvironment>: <Reg8: 6, Reg8: 6, UInt8: 0>
==> 00000037: <Call2>: <Reg8: 7, Reg8: 7, Reg8: 8, Reg8: 6>
==> 0000003c: <GetByIdShort>: <Reg8: 6, Reg8: 7, UInt8: 3, string_id: 236>  # String: 'then' (Identifier)
==> 00000041: <CreateClosure>: <Reg8: 4, Reg8: 4, function_id: 39807>  # Function: [#39807  of 609 bytes]: 2 params @ offset 0x0092fc63
==> 00000046: <Call2>: <Reg8: 7, Reg8: 6, Reg8: 7, Reg8: 4>
==> 0000004b: <GetByIdShort>: <Reg8: 6, Reg8: 7, UInt8: 4, string_id: 32>  # String: 'catch' (Identifier)
==> 00000050: <CreateClosure>: <Reg8: 4, Reg8: 3, function_id: 39808>  # Function: [#39808  of 42 bytes]: 2 params @ offset 0x0092fec4
==> 00000055: <Call2>: <Reg8: 4, Reg8: 6, Reg8: 7, Reg8: 4>
==> 0000005a: <Ret>: <Reg8: 2>
==> 0000005c: <GetById>: <Reg8: 4, Reg8: 5, UInt8: 5, string_id: 62308>  # String: 'clearPurchaseInProgress' (Identifier)
==> 00000062: <Call1>: <Reg8: 4, Reg8: 4, Reg8: 5>
==> 00000066: <LoadFromEnvironment>: <Reg8: 4, Reg8: 3, UInt8: 1>
==> 0000006a: <GetParentEnvironment>: <Reg8: 3, UInt8: 2>
==> 0000006d: <LoadFromEnvironmentL>: <Reg8: 7, Reg8: 3, UInt16: 268>
==> 00000072: <CreateThisForNew>: <Reg8: 5, Reg8: 7, UInt8: 6>
==> 00000076: <JmpTypeOfIs>: <Addr32: 16, Reg8: 7, UInt16: 128>  # Address: 00000086
==> 0000007e: <LoadConstString>: <Reg8: 9, string_id: 22356>  # String: 'Trying to call a non-function' (String)
==> 00000082: <CallBuiltin>: <Reg8: 5, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]
==> 00000086: <LoadFromEnvironmentL>: <Reg8: 3, Reg8: 3, UInt16: 1004>
==> 0000008b: <LoadParentNoTraps>: <Reg8: 6, Reg8: 3>
==> 0000008e: <CreateThisForSuper>: <Reg8: 5, Reg8: 6, Reg8: 7, UInt8: 6>
==> 00000093: <LoadConstString>: <Reg8: 9, string_id: 3378>  # String: 'Max attempts reached trying to get successful purchase status' (String)
==> 00000097: <Mov>: <Reg8: 10, Reg8: 5>
==> 0000009a: <CallWithNewTarget>: <Reg8: 3, Reg8: 6, Reg8: 7, UInt8: 2>
==> 0000009f: <SelectObject>: <Reg8: 3, Reg8: 5, Reg8: 3>
==> 000000a3: <LoadConstEmpty>: <Reg8: 5>
==> 000000a5: <ThrowIfThisInitialized>: <Reg8: 5>
==> 000000a7: <LoadConstUInt8>: <Reg8: 0, UInt8: 2>
==> 000000aa: <PutByIdStrict>: <Reg8: 3, Reg8: 0, UInt8: 0, string_id: 44465>  # String: 'errorCode' (Identifier)
==> 000000b0: <PutByIdStrict>: <Reg8: 3, Reg8: 2, UInt8: 1, string_id: 45209>  # String: 'underlyingErrorMessage' (Identifier)
==> 000000b6: <PutByIdStrict>: <Reg8: 3, Reg8: 2, UInt8: 2, string_id: 64543>  # String: 'purchasesErrorCode' (Identifier)
==> 000000bc: <PutByIdStrict>: <Reg8: 3, Reg8: 2, UInt8: 3, string_id: 40832>  # String: 'extra' (Identifier)
==> 000000c2: <PutByIdStrict>: <Reg8: 3, Reg8: 2, UInt8: 4, string_id: 52351>  # String: 'displayPurchaseFlowErrorCode' (Identifier)
==> 000000c8: <Call2>: <Reg8: 3, Reg8: 4, Reg8: 2, Reg8: 3>
==> 000000cd: <LoadConstUndefined>: <Reg8: 2>
==> 000000cf: <Ret>: <Reg8: 2>


===============

~~~

## Raw CreateClosure creator census

Each entry shows the enclosing HBC function header and the bytecode lines preceding the closure creation.

### function_id 18482

References: 1

#### Raw disassembly line 214952

Enclosing function: => [Function #2488 "" of 675 bytes]: 8 params, frame size=21, strict=1, exc handler=0, debug info=0  @ offset 0x004ce15c

~~~text
==> 0000007f: <CreateClosure>: <Reg8: 5, Reg8: 4, function_id: 18481>  # Function: [#18481 get of 9 bytes]: 1 params @ offset 0x00594139
==> 00000084: <PutOwnBySlotIdx>: <Reg8: 6, Reg8: 5, UInt8: 1>
==> 00000088: <LoadConstString>: <Reg8: 5, string_id: 18728>  # String: 'NO_COMPRESSION' (String)
==> 0000008c: <Call4>: <Reg8: 5, Reg8: 7, Reg8: 9, Reg8: 8, Reg8: 5, Reg8: 6>
==> 00000093: <TryGetById>: <Reg8: 9, Reg8: 3, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 00000099: <GetByIdShort>: <Reg8: 7, Reg8: 9, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 0000009e: <NewObjectWithBuffer>: <Reg8: 6, UInt16: 27, UInt16: 46561>  # Object: {'enumerable': true, 'get': null}
==> 000000a4: <CreateClosure>: <Reg8: 5, Reg8: 4, function_id: 18482>  # Function: [#18482 get of 9 bytes]: 1 params @ offset 0x00594142
~~~

### function_id 34916

References: 1

#### Raw disassembly line 1162361

Enclosing function: => [Generator function #28269 "?anon_2_prepareExport" of 62 bytes]: 7 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x0079b929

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

### function_id 39519

References: 1

#### Raw disassembly line 1642886

Enclosing function: => [Function #38875 "" of 36 bytes]: 3 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x00915e58

~~~text
Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 3, UInt8: 3>
==> 00000003: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 3, UInt8: 0, Reg8: 2>
==> 0000000a: <LoadParam>: <Reg8: 2, UInt8: 2>
==> 0000000d: <StoreToEnvironment>: <Reg8: 3, UInt8: 1, Reg8: 2>
==> 00000011: <CreateClosure>: <Reg8: 2, Reg8: 3, function_id: 39519>  # Function: [#39519 a of 209 bytes]: 1 params @ offset 0x0092674f
~~~

### function_id 39516

References: 1

#### Raw disassembly line 1642605

Enclosing function: => [Generator function #38871 "?anon_0_" of 24 bytes]: 1 params, frame size=2, strict=1, exc handler=0, debug info=0  @ offset 0x00915a10

~~~text
Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 6>
==> 00000003: <LoadConstZero>: <Reg8: 0>
==> 00000005: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 0>
==> 00000009: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 0000000d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 0>
==> 00000011: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39516>  # Function: [#39516 ?anon_0_ of 989 bytes]: 1 params @ offset 0x00926372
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
~~~

### ZIP wrapper call

Source line 1061644

~~~text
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
~~~

Source line 1061955

~~~text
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
~~~

Source line 1077900

~~~text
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
~~~

Source line 1077940

~~~text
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
~~~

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
~~~

Source line 1078024

~~~text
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
~~~

Source line 1078058

~~~text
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
~~~

Source line 1164510

~~~text
 1164500:                                             r2 = r6;
 1164501:                                             _closure0_slot2 = r6;
 1164502:                                             throw r0;
 1164503: case 226:
 1164504:                                             if(!(r3 !== r5)) { _fun39596_ip = 311; continue _fun39596 }
 1164505: case 230:
 1164506:                                             if(!(r3 !== r4)) { _fun39596_ip = 292; continue _fun39596 }
 1164507: case 234:
 1164508:                                             r7 = _closure0_slot0;
 1164509:                                             r8 = _env_r8_slot3;
 1164510:                                             r10 = r8.zip;
 1164511:                                             r9 = _env_r7_slot4;
 1164512:                                             r8 = _env_r7_slot7;
 1164513:                                             r7 = undefined;
 1164514:                                             r7 = r10.bind(r7)(r9, r8, r4);
 1164515:                                             _closure0_slot1 = r4;
 1164516:                                             r2 = r5;
 1164517:                                             _closure0_slot2 = r5;
 1164518: case 280: // try_end4
 1164519:                                             r5 = {'value': null, 'done': false};
 1164520:                                             r5[0] = r7;
 1164521:                                             return r5;
 1164522: case 292: // try_start_5
 1164523:                                             r2 = r6;
 1164524:                                             _closure0_slot2 = r6;
 1164525: case 299: // try_end5
 1164526:                                             r5 = {'value': null, 'done': true};
 1164527:                                             r5[0] = r0;
 1164528:                                             return r5;
 1164529: case 311: // try_start_6
 1164530:                                             r2 = r6;
 1164531:                                             _closure0_slot2 = r6;
 1164532:                                             throw r0;
 1164533: case 320:
 1164534:                                             var _closure0_slot0 = r5;
 1164535:                                             r7 = _env_r7_slot6;
 1164536:                                             r9 = r7.writeTagsCsv;
 1164537:                                             r8 = _env_r5_slot3;
 1164538:                                             r7 = _env_r5_slot4;
 1164539:                                             r5 = undefined;
 1164540:                                             r7 = r9.bind(r5)(r8, r7);
 1164541:                                             r5 = 1;
 1164542:                                             _closure0_slot1 = r5;
 1164543:                                             r2 = r5;
 1164544:                                             _closure0_slot2 = r5;
 1164545: case 371: // try_end6
 1164546:                                             r5 = {'value': null, 'done': false};
 1164547:                                             r5[0] = r7;
 1164548:                                             return r5;
 1164549: case 383: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6
 1164550:                                             CatchBlockStart(arg_register=5);
 1164551:                                             r2 = r6;
 1164552:                                             _closure0_slot2 = r6;
 1164553:                                             throw r5;
 1164554: case 394:
 1164555:                                             r5 = 1;
 1164556:                                             if(!(r3 !== r5)) { _fun39596_ip = 425; continue _fun39596 }
 1164557: case 401:
 1164558:                                             if(!(r3 !== r4)) { _fun39596_ip = 413; continue _fun39596 }
 1164559: case 405:
 1164560:                                             r3 = {'value': undefined, 'done': true};
 1164561:                                             return r3;
 1164562: case 413:
 1164563:                                             r3 = {'value': null, 'done': true};
 1164564:                                             r3[0] = r0;
 1164565:                                             return r3;
 1164566: case 425:
 1164567:                                             throw r0;
 1164568: case 427:
 1164569:                                             r0 = 3;
 1164570:                                             r2 = r0;
 1164571:                                             _closure0_slot2 = r0;
 1164572:                                             r13 = 'Generator functions may not be called on executing generators';
 1164573:                                             r0 = throwTypeError(r14);
 1164574:                                         }
 1164575:                                     };
 1164576:                                     return r1;
 1164577:                                 };
 1164578:                                 r1 = this;
 1164579:                                 r1 = r3.bind(r0)(r2, r1, r4);
 1164580:                                 return r1;
 1164581:                             };
 1164582:                             r39 = r39.bind(r28)(r38);
 1164583:                             _closure1_slot18 = r16;
 1164584:                             r2 = r5;
 1164585:                             _closure1_slot19 = r5;
 1164586: case 1819: // try_end21
 1164587:                             r38 = {'value': null, 'done': false};
 1164588:                             r38[0] = r39;
 1164589:                             return r38;
 1164590: case 1831: // try_start_22
 1164591:                             r38 = _closure1_slot11;
 1164592:                             r39 = _closure1_slot10;
 1164593:                             r41 = _env_r39_slot23;
 1164594:                             r40 = _env_r38_slot4;
 1164595:                             r39 = _env_r38_slot3;
 1164596:                             r38 = _env_r38_slot5;
 1164597:                             r39 = r41.bind(r28)(r40, r39, r38);
 1164598:                             _closure1_slot18 = r17;
 1164599:                             r2 = r5;
 1164600:                             _closure1_slot19 = r5;
 1164601: case 1873: // try_end22
 1164602:                             r38 = {'value': null, 'done': false};
 1164603:                             r38[0] = r39;
 1164604:                             return r38;
~~~

### queue task closure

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
~~~

Source line 685187

~~~text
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
~~~

Source line 1061298

~~~text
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
~~~

Source line 1164416

~~~text
 1164406:                             var _closure1_slot14 = r0;
 1164407:                             if(!(r3 !== r4)) { _fun35244_ip = 1885; continue _fun35244 }
 1164408: case 1769:
 1164409:                             r38 = _closure1_slot11;
 1164410:                             _env_r38_slot10 = r0;
 1164411:                             r39 = _env_r38_slot10;
 1164412:                             if(r39) { _fun35244_ip = 1831; continue _fun35244 }
 1164413: case 1784:
 1164414:                             r39 = _closure1_slot10;
 1164415:                             r39 = _env_r39_slot6;
 1164416:                             r39 = r39.queueExportTask;
 1164417:                             r38 = async function() {
 1164418:                                 r0 = undefined;
 1164419:                                 r1 = undefined;
 1164420:                                 r1 = arguments;
 1164421:                                 r4 = r1;
 1164422:                                 r3 = makeAsyncIterator;
 1164423:                                 r2 = function* () { // Original name: ?anon_0_, environment: r1
 1164424:                                     r0 = 0;
 1164425:                                     var _closure0_slot1 = r0;
 1164426:                                     var _closure0_slot2 = r0;
 1164427:                                     r1 = function* () { // Original name: ?anon_0_, environment: r1
 1164428:                                         _fun39596: for(var _fun39596_ip = 0; ; ) switch(_fun39596_ip) {
 1164429: case 0:
 1164430:                                             r0 = _closure0_slot2;
 1164431:                                             r2 = r0;
 1164432:                                             r4 = 2;
 1164433:                                             if(!(r0 !== r4)) { _fun39596_ip = 427; continue _fun39596 }
 1164434: case 20:
 1164435:                                             r0 = arguments[1];
 1164436:                                             r3 = arguments[0];
 1164437:                                             r5 = r2;
 1164438:                                             r6 = 3;
 1164439:                                             if(!(r5 !== r6)) { _fun39596_ip = 394; continue _fun39596 }
 1164440: case 39: // try_start_0
 1164441:                                             r2 = r4;
 1164442:                                             _closure0_slot2 = r4;
 1164443:                                             r7 = _closure0_slot1;
 1164444:                                             r5 = 0;
 1164445:                                             if(!(r5 !== r7)) { _fun39596_ip = 320; continue _fun39596 }
 1164446: case 59:
 1164447:                                             r5 = 1;
 1164448:                                             if(!(r5 !== r7)) { _fun39596_ip = 226; continue _fun39596 }
 1164449: case 69:
 1164450:                                             if(!(r4 !== r7)) { _fun39596_ip = 124; continue _fun39596 }
 1164451: case 73:
 1164452:                                             if(!(r3 !== r5)) { _fun39596_ip = 115; continue _fun39596 }
 1164453: case 77:
 1164454:                                             if(!(r3 !== r4)) { _fun39596_ip = 96; continue _fun39596 }
 1164455: case 81:
 1164456:                                             r2 = r6;
 1164457:                                             _closure0_slot2 = r6;
 1164458: case 88: // try_end0
 1164459:                                             r7 = {'value': undefined, 'done': true};
 1164460:                                             return r7;
 1164461: case 96: // try_start_1
 1164462:                                             r2 = r6;
 1164463:                                             _closure0_slot2 = r6;
 1164464: case 103: // try_end1
 1164465:                                             r7 = {'value': null, 'done': true};
 1164466:                                             r7[0] = r0;
 1164467:                                             return r7;
 1164468: case 115: // try_start_2
 1164469:                                             r2 = r6;
 1164470:                                             _closure0_slot2 = r6;
 1164471:                                             throw r0;
 1164472: case 124:
 1164473:                                             if(!(r3 !== r5)) { _fun39596_ip = 217; continue _fun39596 }
 1164474: case 128:
 1164475:                                             if(!(r3 !== r4)) { _fun39596_ip = 198; continue _fun39596 }
 1164476: case 132:
 1164477:                                             r7 = _closure0_slot0;
 1164478:                                             r8 = _env_r8_slot2;
 1164479:                                             r8 = r8.default;
 1164480:                                             r10 = r8.fs;
 1164481:                                             r9 = r10.mv;
 1164482:                                             r8 = _env_r7_slot7;
 1164483:                                             r7 = _env_r7_slot6;
 1164484:                                             r8 = r9.bind(r10)(r8, r7);
 1164485:                                             _closure0_slot1 = r6;
 1164486:                                             r2 = r5;
 1164487:                                             _closure0_slot2 = r5;
 1164488: case 186: // try_end2
 1164489:                                             r7 = {'value': null, 'done': false};
 1164490:                                             r7[0] = r8;
 1164491:                                             return r7;
 1164492: case 198: // try_start_3
 1164493:                                             r2 = r6;
 1164494:                                             _closure0_slot2 = r6;
 1164495: case 205: // try_end3
 1164496:                                             r7 = {'value': null, 'done': true};
 1164497:                                             r7[0] = r0;
 1164498:                                             return r7;
 1164499: case 217: // try_start_4
 1164500:                                             r2 = r6;
 1164501:                                             _closure0_slot2 = r6;
 1164502:                                             throw r0;
 1164503: case 226:
 1164504:                                             if(!(r3 !== r5)) { _fun39596_ip = 311; continue _fun39596 }
 1164505: case 230:
 1164506:                                             if(!(r3 !== r4)) { _fun39596_ip = 292; continue _fun39596 }
 1164507: case 234:
 1164508:                                             r7 = _closure0_slot0;
 1164509:                                             r8 = _env_r8_slot3;
 1164510:                                             r10 = r8.zip;
~~~

### final move and cleanup

Source line 30597

~~~text
   30587:                     r21 = r7.bind(r4)(r8, r5);
   30588:                     r5 = Object.create(r6.prototype);
   30589:                     r22 = r5;
   30590:                     r4 = new r23[r6](r22, r21);
   30591:                     r4 = r4 instanceof Object ? r4 : r5;
   30592:                     throw r4;
   30593:                 }
   30594:             };
   30595:             r8[9] = r7;
   30596:             r9 = 'removeEventListener';
   30597:             r7 = function(a0, a1) { // Original name: removeEventListener, environment: r3
   30598:                 _fun3493: for(var _fun3493_ip = 0; ; ) switch(_fun3493_ip) {
   30599: case 0:
   30600:                     r1 = undefined;
   30601:                     r5 = undefined;
   30602:                     r4 = arguments[2];
   30603:                     if(!(r4 === r1)) { _fun3493_ip = 13; continue _fun3493 }
   30604: case 11:
   30605:                     r4 = {};
   30606: case 13:
   30607:                     r6 = r5;
   30608:                     r6 = arguments.length;
   30609:                     r0 = 2;
   30610:                     if(!(!(r6 < r0))) { _fun3493_ip = 243; continue _fun3493 }
   30611: case 29:
   30612:                     r7 = a1;
   30613:                     r2 = null;
   30614:                     if(!(r7 != r2)) { _fun3493_ip = 241; continue _fun3493 }
   30615: case 41:
   30616:                     if(!(typeof r7 !== 'object')) { _fun3493_ip = 57; continue _fun3493 }
   30617: case 49:
   30618:                     if(!((typeof r7 === 'function' || r7 === null))) { _fun3493_ip = 187; continue _fun3493 }
   30619: case 57:
   30620:                     r9 = a0;
   30621:                     r6 = global;
   30622:                     r8 = r6.String;
   30623:                     r9 = r8.bind(r1)(r9);
   30624:                     r8 = r4;
   30625:                     if(!(typeof r8 !== 'string')) { _fun3493_ip = 101; continue _fun3493 }
   30626: case 84:
   30627:                     r6 = r6.Boolean;
   30628:                     r4 = r4.capture;
   30629:                     r8 = r6.bind(r1)(r4);
   30630: case 101:
   30631:                     r6 = this;
   30632:                     if(r8) { _fun3493_ip = 120; continue _fun3493 }
   30633: case 110:
   30634:                     r8 = _closure0_slot11;
   30635:                     r8 = r6[r8];
   30636:                     _fun3493_ip = 128; continue _fun3493;
   30637: case 120:
   30638:                     r4 = _closure0_slot10;
   30639:                     r8 = r6[r4];
   30640: case 128:
   30641:                     r3 = r8 == r2;
   30642:                     r6 = undefined;
   30643:                     if(r3) { _fun3493_ip = 147; continue _fun3493 }
   30644: case 137:
   30645:                     r4 = r8.get;
   30646:                     r6 = r4.bind(r8)(r9);
   30647: case 147:
   30648:                     if(!(r6 != r2)) { _fun3493_ip = 185; continue _fun3493 }
   30649: case 151:
   30650:                     r4 = r6.get;
   30651:                     r4 = r4.bind(r6)(r7);
   30652:                     if(!(r4 != r2)) { _fun3493_ip = 183; continue _fun3493 }
   30653: case 165:
   30654:                     r2 = true;
   30655:                     r4['removed'] = r2;
   30656:                     r4 = r6.delete;
   30657:                     r4 = r4.bind(r6)(r7);
   30658: case 183:
   30659:                     return r1;
   30660: case 185:
   30661:                     return r1;
   30662: case 187:
   30663:                     r4 = global;
   30664:                     r7 = r4.TypeError;
   30665:                     r4 = r4.HermesInternal;
   30666:                     r9 = r4.concat;
   30667:                     r8 = "' on 'EventTarget': parameter 2 is not of type 'Object'.";
   30668:                     r6 = 'removeEventListener';
   30669:                     r4 = "Failed to execute '";
   30670:                     r11 = r9.bind(r4)(r6, r8);
   30671:                     r6 = Object.create(r7.prototype);
   30672:                     r12 = r6;
   30673:                     r4 = new r13[r7](r12, r11);
   30674:                     r4 = r4 instanceof Object ? r4 : r6;
   30675:                     throw r4;
   30676: case 241:
   30677:                     return r1;
   30678: case 243:
   30679:                     r4 = global;
   30680:                     r6 = r4.TypeError;
   30681:                     r8 = arguments.length;
   30682:                     r4 = r4.HermesInternal;
   30683:                     r7 = r4.concat;
   30684:                     r5 = ' present.';
   30685:                     r4 = "Failed to execute 'removeEventListener' on 'EventTarget': 2 arguments required, but only ";
   30686:                     r11 = r7.bind(r4)(r8, r5);
   30687:                     r5 = Object.create(r6.prototype);
   30688:                     r12 = r5;
   30689:                     r4 = new r13[r6](r12, r11);
   30690:                     r4 = r4 instanceof Object ? r4 : r5;
   30691:                     throw r4;
~~~

Source line 46869

~~~text
   46859:                 r1 = new r9[r1](r8);
   46860:                 r1 = r1 instanceof Object ? r1 : r6;
   46861:                 r2[r5] = r1;
   46862:                 r3 = r1;
   46863: case 69:
   46864:                 r5 = a2;
   46865:                 var _closure1_slot0 = r3;
   46866:                 r1 = {'context': null, 'listener': null, 'remove': null};
   46867:                 r1[0] = r5;
   46868:                 r1[1] = r4;
   46869:                 r4 = function() { // Original name: remove, environment: r2
   46870:                     r3 = _closure1_slot0;
   46871:                     r2 = r3.delete;
   46872:                     r1 = _closure1_slot1;
   46873:                     r1 = r2.bind(r3)(r1);
   46874:                     r0 = undefined;
   46875:                     return r0;
   46876:                 };
   46877:                 r1[2] = r4;
   46878:                 var _closure1_slot1 = r1;
   46879:                 r2 = r3.add;
   46880:                 r2 = r2.bind(r3)(r1);
   46881:                 return r1;
   46882: case 121:
   46883:                 r1 = global;
   46884:                 r3 = r1.TypeError;
   46885:                 r2 = Object.create(r3.prototype);
   46886:                 r7 = 'EventEmitter.addListener(...): 2nd argument must be a function.';
   46887:                 r8 = r2;
   46888:                 r1 = new r9[r3](r8, r7);
   46889:                 r1 = r1 instanceof Object ? r1 : r2;
   46890:                 throw r1;
   46891:             }
   46892:         };
   46893:         r5[4] = r3;
   46894:         r4 = 'emit';
   46895:         r3 = function(a0) { // Original name: emit, environment: r2
   46896:             _fun3850: for(var _fun3850_ip = 0; ; ) switch(_fun3850_ip) {
   46897: case 0:
   46898:                 r8 = 1;
   46899:                 r3 = copyRestArgs(r9);
   46900:                 r1 = _closure0_slot1;
   46901:                 r0 = this;
   46902:                 r1 = r0[r1];
   46903:                 r0 = a0;
   46904:                 r2 = r1[r0];
   46905:                 r0 = null;
   46906:                 if(!(r2 != r0)) { _fun3850_ip = 107; continue _fun3850 }
   46907: case 35:
   46908:                 r0 = global;
   46909:                 r1 = r0.Array;
   46910:                 r0 = r1.from;
   46911:                 r0 = r0.bind(r1)(r2);
   46912:                 r2 = r0;
   46913:                 r1 = r2[Symbol.iterator];
   46914:                 r2 = r1().next;
   46915:                 r0 = undefined;
   46916: case 61:
   46917:                 r4 = r2;
   46918:                 r4 = r4().value;
   46919:                 r5 = r1;
   46920:                 if(!(r5 !== r0)) { _fun3850_ip = 107; continue _fun3850 }
   46921: case 75: // try_start_0
   46922:                 r6 = r4.listener;
   46923:                 r5 = r6.apply;
   46924:                 r4 = r4.context;
   46925:                 r4 = r5.bind(r6)(r4, r3);
   46926:                 _fun3850_ip = 61; continue _fun3850;
   46927: case 100: // try_end0 // catch_target0
   46928:                 CatchBlockStart(arg_register=0);
   46929:                 r1.return();
   46930:                 throw r0;
   46931: case 107:
   46932:                 r0 = undefined;
   46933:                 return r0;
   46934:             }
   46935:         };
   46936:         r5[4] = r3;
   46937:         r4 = 'removeAllListeners';
   46938:         r3 = function(a0) { // Original name: removeAllListeners, environment: r2
   46939:             _fun3851: for(var _fun3851_ip = 0; ; ) switch(_fun3851_ip) {
   46940: case 0:
   46941:                 r4 = this;
   46942:                 r5 = a0;
   46943:                 r0 = null;
   46944:                 if(!(r5 != r0)) { _fun3851_ip = 31; continue _fun3851 }
   46945: case 15:
   46946:                 r3 = _closure0_slot1;
   46947:                 r3 = r4[r3];
   46948:                 r1 = delete r3[r5];
   46949:                 _fun3851_ip = 58; continue _fun3851;
   46950: case 31:
   46951:                 r3 = _closure0_slot1;
   46952:                 r2 = global;
   46953:                 r5 = r2.Object;
   46954:                 r2 = r5.create;
   46955:                 r2 = r2.bind(r5)(r0);
   46956:                 r4[r3] = r2;
   46957: case 58:
   46958:                 r0 = undefined;
   46959:                 return r0;
   46960:             }
   46961:         };
   46962:         r5[4] = r3;
   46963:         r4 = 'listenerCount';
~~~

Source line 46938

~~~text
   46928:                 CatchBlockStart(arg_register=0);
   46929:                 r1.return();
   46930:                 throw r0;
   46931: case 107:
   46932:                 r0 = undefined;
   46933:                 return r0;
   46934:             }
   46935:         };
   46936:         r5[4] = r3;
   46937:         r4 = 'removeAllListeners';
   46938:         r3 = function(a0) { // Original name: removeAllListeners, environment: r2
   46939:             _fun3851: for(var _fun3851_ip = 0; ; ) switch(_fun3851_ip) {
   46940: case 0:
   46941:                 r4 = this;
   46942:                 r5 = a0;
   46943:                 r0 = null;
   46944:                 if(!(r5 != r0)) { _fun3851_ip = 31; continue _fun3851 }
   46945: case 15:
   46946:                 r3 = _closure0_slot1;
   46947:                 r3 = r4[r3];
   46948:                 r1 = delete r3[r5];
   46949:                 _fun3851_ip = 58; continue _fun3851;
   46950: case 31:
   46951:                 r3 = _closure0_slot1;
   46952:                 r2 = global;
   46953:                 r5 = r2.Object;
   46954:                 r2 = r5.create;
   46955:                 r2 = r2.bind(r5)(r0);
   46956:                 r4[r3] = r2;
   46957: case 58:
   46958:                 r0 = undefined;
   46959:                 return r0;
   46960:             }
   46961:         };
   46962:         r5[4] = r3;
   46963:         r4 = 'listenerCount';
   46964:         r3 = function(a0) { // Original name: listenerCount, environment: r2
   46965:             _fun3852: for(var _fun3852_ip = 0; ; ) switch(_fun3852_ip) {
   46966: case 0:
   46967:                 r2 = _closure0_slot1;
   46968:                 r1 = this;
   46969:                 r2 = r1[r2];
   46970:                 r1 = a0;
   46971:                 r2 = r2[r1];
   46972:                 r0 = null;
   46973:                 r0 = r2 == r0;
   46974:                 r1 = 0;
   46975:                 if(r0) { _fun3852_ip = 38; continue _fun3852 }
   46976: case 33:
   46977:                 r1 = r2.size;
   46978: case 38:
   46979:                 return r1;
   46980:             }
   46981:         };
   46982:         r5[4] = r3;
   46983:         var _closure0_slot0 = r1;
   46984:         r0 = undefined;
   46985:         return r0;
   46986:     };
   46987:     r6 = r9.bind(r2)(r6, r8, r7);
   46988:     r9 = r0.__d;
   46989:     r8 = 91;
   46990:     r7 = [92];
   46991:     r6 = function(a0, a1, a2, a3, a4, a5, a6) {
   46992:         _fun98: for(var _fun98_ip = 0; ; ) switch(_fun98_ip) {
   46993: case 0:
   46994:             r7 = a5;
   46995:             var _closure0_slot0 = r7;
   46996:             r1 = global;
   46997:             r6 = r1.Object;
   46998:             r5 = r6.defineProperty;
   46999:             r4 = '__esModule';
   47000:             r3 = {'value': true};
   47001:             r3 = r5.bind(r6)(r7, r4, r3);
   47002:             r6 = r1.Object;
   47003:             r5 = r6.defineProperty;
   47004:             r4 = {'enumerable': true, 'get': null};
   47005:             r3 = function() { // Original name: get, environment: r2
   47006:                 r0 = _closure0_slot2;
   47007:                 r0 = r0.default;
   47008:                 return r0;
   47009:             };
   47010:             r4[1] = r3;
   47011:             r3 = 'default';
   47012:             r3 = r5.bind(r6)(r7, r3, r4);
   47013:             r3 = a6;
   47014:             r4 = r3[r0];
   47015:             r0 = undefined;
   47016:             r3 = a1;
   47017:             r4 = r3.bind(r0)(r4);
   47018:             var _closure0_slot1 = r4;
   47019:             r3 = r1.Object;
   47020:             r1 = r3.keys;
   47021:             r5 = r1.bind(r3)(r4);
   47022:             r3 = r5.forEach;
   47023:             r1 = function(a0) { // Environment: r2
   47024:                 _fun3854: for(var _fun3854_ip = 0; ; ) switch(_fun3854_ip) {
   47025: case 0:
   47026:                     r5 = a0;
   47027:                     var _closure1_slot0 = r5;
   47028:                     r1 = 'default';
   47029:                     if(!(r5 !== r1)) { _fun3854_ip = 101; continue _fun3854 }
   47030: case 18:
   47031:                     r1 = global;
   47032:                     r2 = r1.Object;
~~~

Source line 56258

~~~text
   56248:                 r3 = r1.Error;
   56249:                 r2 = Object.create(r3.prototype);
   56250:                 r9 = 'Touch object is missing identifier.';
   56251:                 r10 = r2;
   56252:                 r1 = new r11[r3](r10, r9);
   56253:                 r1 = r1 instanceof Object ? r1 : r2;
   56254:                 throw r1;
   56255:             }
   56256:         };
   56257:         var _closure0_slot2 = r1;
   56258:         r1 = function(a0) { // Original name: recordTouchMove, environment: r2
   56259:             _fun4067: for(var _fun4067_ip = 0; ; ) switch(_fun4067_ip) {
   56260: case 0:
   56261:                 r4 = a0;
   56262:                 r3 = _closure0_slot0;
   56263:                 r2 = r4.identifier;
   56264:                 r0 = null;
   56265:                 if(!(r2 != r0)) { _fun4067_ip = 131; continue _fun4067 }
   56266: case 22:
   56267:                 r3 = r3[r2];
   56268:                 if(!r3) { _fun4067_ip = 127; continue _fun4067 }
   56269: case 29:
   56270:                 r0 = true;
   56271:                 r3['touchActive'] = r0;
   56272:                 r2 = r3.currentPageX;
   56273:                 r3['previousPageX'] = r2;
   56274:                 r2 = r3.currentPageY;
   56275:                 r3['previousPageY'] = r2;
   56276:                 r2 = r3.currentTimeStamp;
   56277:                 r3['previousTimeStamp'] = r2;
   56278:                 r2 = r4.pageX;
   56279:                 r3['currentPageX'] = r2;
   56280:                 r2 = r4.pageY;
   56281:                 r3['currentPageY'] = r2;
   56282:                 r2 = r4.timeStamp;
   56283:                 if(r2) { _fun4067_ip = 111; continue _fun4067 }
   56284: case 106:
   56285:                 r2 = r4.timestamp;
   56286: case 111:
   56287:                 r3['currentTimeStamp'] = r2;
   56288:                 r1 = _closure0_slot1;
   56289:                 r1['mostRecentTimeStamp'] = r2;
   56290: case 127:
   56291:                 r0 = undefined;
   56292:                 return r0;
   56293: case 131:
   56294:                 r1 = global;
   56295:                 r3 = r1.Error;
   56296:                 r2 = Object.create(r3.prototype);
   56297:                 r5 = 'Touch object is missing identifier.';
   56298:                 r6 = r2;
   56299:                 r1 = new r7[r3](r6, r5);
   56300:                 r1 = r1 instanceof Object ? r1 : r2;
   56301:                 throw r1;
   56302:             }
   56303:         };
   56304:         var _closure0_slot3 = r1;
   56305:         r1 = function(a0) { // Original name: recordTouchEnd, environment: r2
   56306:             _fun4068: for(var _fun4068_ip = 0; ; ) switch(_fun4068_ip) {
   56307: case 0:
   56308:                 r4 = a0;
   56309:                 r3 = _closure0_slot0;
   56310:                 r2 = r4.identifier;
   56311:                 r0 = null;
   56312:                 if(!(r2 != r0)) { _fun4068_ip = 131; continue _fun4068 }
   56313: case 22:
   56314:                 r3 = r3[r2];
   56315:                 if(!r3) { _fun4068_ip = 127; continue _fun4068 }
   56316: case 29:
   56317:                 r0 = false;
   56318:                 r3['touchActive'] = r0;
   56319:                 r2 = r3.currentPageX;
   56320:                 r3['previousPageX'] = r2;
   56321:                 r2 = r3.currentPageY;
   56322:                 r3['previousPageY'] = r2;
   56323:                 r2 = r3.currentTimeStamp;
   56324:                 r3['previousTimeStamp'] = r2;
   56325:                 r2 = r4.pageX;
   56326:                 r3['currentPageX'] = r2;
   56327:                 r2 = r4.pageY;
   56328:                 r3['currentPageY'] = r2;
   56329:                 r2 = r4.timeStamp;
   56330:                 if(r2) { _fun4068_ip = 111; continue _fun4068 }
   56331: case 106:
   56332:                 r2 = r4.timestamp;
   56333: case 111:
   56334:                 r3['currentTimeStamp'] = r2;
   56335:                 r1 = _closure0_slot1;
   56336:                 r1['mostRecentTimeStamp'] = r2;
   56337: case 127:
   56338:                 r0 = undefined;
   56339:                 return r0;
   56340: case 131:
   56341:                 r1 = global;
   56342:                 r3 = r1.Error;
   56343:                 r2 = Object.create(r3.prototype);
   56344:                 r5 = 'Touch object is missing identifier.';
   56345:                 r6 = r2;
   56346:                 r1 = new r7[r3](r6, r5);
   56347:                 r1 = r1 instanceof Object ? r1 : r2;
   56348:                 throw r1;
   56349:             }
   56350:         };
   56351:         var _closure0_slot4 = r1;
   56352:         r1 = global;
~~~

Source line 57796

~~~text
   57786: case 338:
   57787:                     r1 = global;
   57788:                     r2 = r1.Error;
   57789:                     r1 = 'Touch object is missing identifier.';
   57790:                     r0 = undefined;
   57791:                     r1 = r2.bind(r0)(r1);
   57792:                     throw r1;
   57793:                 }
   57794:             };
   57795:             var _closure0_slot51 = r3;
   57796:             r3 = function(a0) { // Original name: recordTouchMove, environment: r1
   57797:                 _fun4088: for(var _fun4088_ip = 0; ; ) switch(_fun4088_ip) {
   57798: case 0:
   57799:                     r3 = a0;
   57800:                     r4 = _closure0_slot48;
   57801:                     r2 = r3.identifier;
   57802:                     r0 = null;
   57803:                     if(!(r0 != r2)) { _fun4088_ip = 148; continue _fun4088 }
   57804: case 25:
   57805:                     r4 = r4[r2];
   57806:                     if(!r4) { _fun4088_ip = 144; continue _fun4088 }
   57807: case 32:
   57808:                     r0 = true;
   57809:                     r4['touchActive'] = r0;
   57810:                     r2 = r4.currentPageX;
   57811:                     r4['previousPageX'] = r2;
   57812:                     r2 = r4.currentPageY;
   57813:                     r4['previousPageY'] = r2;
   57814:                     r2 = r4.currentTimeStamp;
   57815:                     r4['previousTimeStamp'] = r2;
   57816:                     r2 = r3.pageX;
   57817:                     r4['currentPageX'] = r2;
   57818:                     r2 = r3.pageY;
   57819:                     r4['currentPageY'] = r2;
   57820:                     r2 = r3.timeStamp;
   57821:                     if(r2) { _fun4088_ip = 114; continue _fun4088 }
   57822: case 109:
   57823:                     r2 = r3.timestamp;
   57824: case 114:
   57825:                     r4['currentTimeStamp'] = r2;
   57826:                     r2 = _closure0_slot49;
   57827:                     r1 = r3.timeStamp;
   57828:                     if(r1) { _fun4088_ip = 138; continue _fun4088 }
   57829: case 133:
   57830:                     r1 = r3.timestamp;
   57831: case 138:
   57832:                     r2['mostRecentTimeStamp'] = r1;
   57833: case 144:
   57834:                     r0 = undefined;
   57835:                     return r0;
   57836: case 148:
   57837:                     r1 = global;
   57838:                     r2 = r1.Error;
   57839:                     r1 = 'Touch object is missing identifier.';
   57840:                     r0 = undefined;
   57841:                     r1 = r2.bind(r0)(r1);
   57842:                     throw r1;
   57843:                 }
   57844:             };
   57845:             var _closure0_slot52 = r3;
   57846:             r3 = function(a0) { // Original name: recordTouchEnd, environment: r1
   57847:                 _fun4089: for(var _fun4089_ip = 0; ; ) switch(_fun4089_ip) {
   57848: case 0:
   57849:                     r3 = a0;
   57850:                     r4 = _closure0_slot48;
   57851:                     r2 = r3.identifier;
   57852:                     r0 = null;
   57853:                     if(!(r0 != r2)) { _fun4089_ip = 148; continue _fun4089 }
   57854: case 25:
   57855:                     r4 = r4[r2];
   57856:                     if(!r4) { _fun4089_ip = 144; continue _fun4089 }
   57857: case 32:
   57858:                     r0 = false;
   57859:                     r4['touchActive'] = r0;
   57860:                     r2 = r4.currentPageX;
   57861:                     r4['previousPageX'] = r2;
   57862:                     r2 = r4.currentPageY;
   57863:                     r4['previousPageY'] = r2;
   57864:                     r2 = r4.currentTimeStamp;
   57865:                     r4['previousTimeStamp'] = r2;
   57866:                     r2 = r3.pageX;
   57867:                     r4['currentPageX'] = r2;
   57868:                     r2 = r3.pageY;
   57869:                     r4['currentPageY'] = r2;
   57870:                     r2 = r3.timeStamp;
   57871:                     if(r2) { _fun4089_ip = 114; continue _fun4089 }
   57872: case 109:
   57873:                     r2 = r3.timestamp;
   57874: case 114:
   57875:                     r4['currentTimeStamp'] = r2;
   57876:                     r2 = _closure0_slot49;
   57877:                     r1 = r3.timeStamp;
   57878:                     if(r1) { _fun4089_ip = 138; continue _fun4089 }
   57879: case 133:
   57880:                     r1 = r3.timestamp;
   57881: case 138:
   57882:                     r2['mostRecentTimeStamp'] = r1;
   57883: case 144:
   57884:                     r0 = undefined;
   57885:                     return r0;
   57886: case 148:
   57887:                     r1 = global;
   57888:                     r2 = r1.Error;
   57889:                     r1 = 'Touch object is missing identifier.';
   57890:                     r0 = undefined;
~~~

Source line 108658

~~~text
  108648:                 r0 = undefined;
  108649:                 r2 = r4.bind(r0)(r3, r2);
  108650:                 r3 = r1.default;
  108651:                 r2 = r3.addWebSocketHandler;
  108652:                 r1 = a0;
  108653:                 r1 = r2.bind(r3)(r1);
  108654:                 return r0;
  108655:             };
  108656:             r2[6] = r5;
  108657:             r6 = 'removeWebSocketHandler';
  108658:             r5 = function(a0) { // Original name: removeWebSocketHandler, environment: r3
  108659:                 r2 = _closure0_slot2;
  108660:                 r4 = r2.default;
  108661:                 r1 = _closure0_slot1;
  108662:                 r3 = r1.default;
  108663:                 r2 = 'NativeBlobModule is available.';
  108664:                 r0 = undefined;
  108665:                 r2 = r4.bind(r0)(r3, r2);
  108666:                 r3 = r1.default;
  108667:                 r2 = r3.removeWebSocketHandler;
  108668:                 r1 = a0;
  108669:                 r1 = r2.bind(r3)(r1);
  108670:                 return r0;
  108671:             };
  108672:             r2[6] = r5;
  108673:             r6 = 'sendOverSocket';
  108674:             r5 = function(a0, a1) { // Original name: sendOverSocket, environment: r3
  108675:                 r2 = _closure0_slot2;
  108676:                 r4 = r2.default;
  108677:                 r1 = _closure0_slot1;
  108678:                 r3 = r1.default;
  108679:                 r2 = 'NativeBlobModule is available.';
  108680:                 r0 = undefined;
  108681:                 r2 = r4.bind(r0)(r3, r2);
  108682:                 r4 = r1.default;
  108683:                 r3 = r4.sendOverSocket;
  108684:                 r1 = a0;
  108685:                 r2 = r1.data;
  108686:                 r1 = a1;
  108687:                 r1 = r3.bind(r4)(r2, r1);
  108688:                 return r0;
  108689:             };
  108690:             r2[6] = r5;
  108691:             _closure0_slot6 = r2;
  108692:             r4 = r4.default;
  108693:             r1 = !r4;
  108694:             r1 = !r1;
  108695:             r2['isAvailable'] = r1;
  108696:             var _closure0_slot5 = r2;
  108697:             return r0;
  108698:         }
  108699:     };
  108700:     r6 = r9.bind(r2)(r6, r8, r7);
  108701:     r9 = r0.__d;
  108702:     r8 = 180;
  108703:     r7 = [181];
  108704:     r6 = function(a0, a1, a2, a3, a4, a5, a6) {
  108705:         _fun187: for(var _fun187_ip = 0; ; ) switch(_fun187_ip) {
  108706: case 0:
  108707:             r7 = a5;
  108708:             var _closure0_slot0 = r7;
  108709:             r1 = global;
  108710:             r6 = r1.Object;
  108711:             r5 = r6.defineProperty;
  108712:             r4 = '__esModule';
  108713:             r3 = {'value': true};
  108714:             r3 = r5.bind(r6)(r7, r4, r3);
  108715:             r6 = r1.Object;
  108716:             r5 = r6.defineProperty;
  108717:             r4 = {'enumerable': true, 'get': null};
  108718:             r3 = function() { // Original name: get, environment: r2
  108719:                 r0 = _closure0_slot2;
  108720:                 return r0;
  108721:             };
  108722:             r4[1] = r3;
  108723:             r3 = 'default';
  108724:             r3 = r5.bind(r6)(r7, r3, r4);
  108725:             r3 = a6;
  108726:             r4 = r3[r0];
  108727:             r0 = undefined;
  108728:             r3 = a1;
  108729:             r4 = r3.bind(r0)(r4);
  108730:             var _closure0_slot1 = r4;
  108731:             r3 = r1.Object;
  108732:             r1 = r3.keys;
  108733:             r5 = r1.bind(r3)(r4);
  108734:             r3 = r5.forEach;
  108735:             r1 = function(a0) { // Environment: r2
  108736:                 _fun4700: for(var _fun4700_ip = 0; ; ) switch(_fun4700_ip) {
  108737: case 0:
  108738:                     r5 = a0;
  108739:                     var _closure1_slot0 = r5;
  108740:                     r1 = 'default';
  108741:                     if(!(r5 !== r1)) { _fun4700_ip = 101; continue _fun4700 }
  108742: case 18:
  108743:                     r1 = global;
  108744:                     r2 = r1.Object;
  108745:                     r2 = r2.prototype;
  108746:                     r3 = r2.hasOwnProperty;
  108747:                     r2 = r3.call;
  108748:                     r4 = _closure0_slot0;
  108749:                     if(r2) { _fun4700_ip = 60; continue _fun4700 }
  108750: case 52:
  108751:                     r2 = r2.bind(r3)(r4, r5);
  108752:                     _fun4700_ip = 65; continue _fun4700;
~~~

Source line 108921

~~~text
  108911:             r4[1] = r5;
  108912:             r5 = function(a0) { // Original name: addWebSocketHandler, environment: r3
  108913:                 r3 = _closure0_slot0;
  108914:                 r2 = r3.addWebSocketHandler;
  108915:                 r1 = a0;
  108916:                 r1 = r2.bind(r3)(r1);
  108917:                 r0 = undefined;
  108918:                 return r0;
  108919:             };
  108920:             r4[2] = r5;
  108921:             r5 = function(a0) { // Original name: removeWebSocketHandler, environment: r3
  108922:                 r3 = _closure0_slot0;
  108923:                 r2 = r3.removeWebSocketHandler;
  108924:                 r1 = a0;
  108925:                 r1 = r2.bind(r3)(r1);
  108926:                 r0 = undefined;
  108927:                 return r0;
  108928:             };
  108929:             r4[3] = r5;
  108930:             r5 = function(a0, a1) { // Original name: sendOverSocket, environment: r3
  108931:                 r4 = _closure0_slot0;
  108932:                 r3 = r4.sendOverSocket;
  108933:                 r2 = a1;
  108934:                 r1 = a0;
  108935:                 r1 = r3.bind(r4)(r1, r2);
  108936:                 r0 = undefined;
  108937:                 return r0;
  108938:             };
  108939:             r4[4] = r5;
  108940:             r5 = function(a0, a1) { // Original name: createFromParts, environment: r3
  108941:                 r4 = _closure0_slot0;
  108942:                 r3 = r4.createFromParts;
  108943:                 r2 = a1;
  108944:                 r1 = a0;
  108945:                 r1 = r3.bind(r4)(r1, r2);
  108946:                 r0 = undefined;
  108947:                 return r0;
  108948:             };
  108949:             r4[5] = r5;
  108950:             r5 = function(a0) { // Original name: release, environment: r3
  108951:                 r3 = _closure0_slot0;
  108952:                 r2 = r3.release;
  108953:                 r1 = a0;
  108954:                 r1 = r2.bind(r3)(r1);
  108955:                 r0 = undefined;
  108956:                 return r0;
  108957:             };
  108958:             r4[6] = r5;
  108959:             r2 = r4;
  108960: case 267:
  108961:             var _closure0_slot2 = r2;
  108962:             return r0;
  108963:         }
  108964:     };
  108965:     r6 = r9.bind(r2)(r6, r8, r7);
  108966:     r9 = r0.__d;
  108967:     r8 = 182;
  108968:     r7 = [179];
  108969:     r6 = function(a0, a1, a2, a3, a4, a5, a6) {
  108970:         r1 = a1;
  108971:         var _closure0_slot0 = r1;
  108972:         r6 = a5;
  108973:         r1 = a6;
  108974:         var _closure0_slot1 = r1;
  108975:         r1 = global;
  108976:         r7 = r1.Object;
  108977:         r5 = r7.defineProperty;
  108978:         r4 = '__esModule';
  108979:         r3 = {'value': true};
  108980:         r3 = r5.bind(r7)(r6, r4, r3);
  108981:         r5 = r1.Object;
  108982:         r4 = r5.defineProperty;
  108983:         r3 = {'enumerable': true, 'get': null};
  108984:         r1 = function() { // Original name: get, environment: r2
  108985:             r0 = _closure0_slot2;
  108986:             return r0;
  108987:         };
  108988:         r3[1] = r1;
  108989:         r1 = 'default';
  108990:         r1 = r4.bind(r5)(r6, r1, r3);
  108991:         // Unsupported instruction: 00000057: <CreateBaseClass>: <Reg8: 1, Reg8: 3, Reg8: 2, UInt16: 4710>;
  108992:         r5 = r3;
  108993:         r4 = 'data';
  108994:         r0 = undefined;
  108995:         r3 = function(a0) { // Original name: set data
  108996:             r2 = a0;
  108997:             r1 = this;
  108998:             r1['_data'] = r2;
  108999:             r0 = undefined;
  109000:             return r0;
  109001:         };
  109002:         Object.defineProperty(r5, r4, {get: r0, set: r3, enumerable: false});
  109003:         r3 = function() { // Original name: get data
  109004:             _fun4712: for(var _fun4712_ip = 0; ; ) switch(_fun4712_ip) {
  109005: case 0:
  109006:                 r0 = this;
  109007:                 r1 = r0._data;
  109008:                 if(r1) { _fun4712_ip = 41; continue _fun4712 }
  109009: case 12:
  109010:                 r1 = global;
  109011:                 r3 = r1.Error;
  109012:                 r2 = Object.create(r3.prototype);
  109013:                 r4 = 'Blob has been closed and is no longer available';
  109014:                 r5 = r2;
  109015:                 r1 = new r6[r3](r5, r4);
~~~

Source line 109563

~~~text
  109553:                     r1 = r1.bind(r3)(r6);
  109554: case 38:
  109555:                     r5 = a1;
  109556:                     r4 = a2;
  109557:                     r1 = _closure0_slot0;
  109558:                     r3 = r1.default;
  109559:                     r1 = r3.addListener;
  109560:                     r1 = r1.bind(r3)(r6, r5, r4);
  109561:                     var _closure1_slot0 = r1;
  109562:                     r1 = {'remove': null};
  109563:                     r2 = function() { // Original name: remove, environment: r2
  109564:                         _fun23096: for(var _fun23096_ip = 0; ; ) switch(_fun23096_ip) {
  109565: case 0:
  109566:                             r3 = _closure1_slot0;
  109567:                             r1 = null;
  109568:                             if(!(r3 != r1)) { _fun23096_ip = 59; continue _fun23096 }
  109569: case 13:
  109570:                             r3 = _closure1_slot1;
  109571:                             r4 = r3._nativeModule;
  109572:                             if(!(r4 != r1)) { _fun23096_ip = 41; continue _fun23096 }
  109573: case 27:
  109574:                             r3 = r4.removeListeners;
  109575:                             r0 = 1;
  109576:                             r3 = r3.bind(r4)(r0);
  109577: case 41:
  109578:                             r4 = _closure1_slot0;
  109579:                             r3 = r4.remove;
  109580:                             r3 = r3.bind(r4)();
  109581:                             _closure1_slot0 = r1;
  109582: case 59:
  109583:                             r1 = undefined;
  109584:                             return r1;
  109585:                         }
  109586:                     };
  109587:                     r1[0] = r2;
  109588:                     return r1;
  109589:                 }
  109590:             };
  109591:             r5[4] = r3;
  109592:             r4 = 'emit';
  109593:             r3 = function(a0) { // Original name: emit, environment: r2
  109594:                 r0 = 1;
  109595:                 r9 = r0;
  109596:                 r8 = copyRestArgs(r10);
  109597:                 r2 = _closure0_slot0;
  109598:                 r4 = r2.default;
  109599:                 r3 = r4.emit;
  109600:                 r2 = new Array(1);
  109601:                 r6 = a0;
  109602:                 r2[0] = r6;
  109603:                 r9 = r2;
  109604:                 r7 = r0;
  109605:                 r0 = arraySpread(r10, r9, r8);
  109606:                 r9 = r3;
  109607:                 r8 = r2;
  109608:                 r7 = r4;
  109609:                 r2 = apply(r10, r9, r8);
  109610:                 r1 = undefined;
  109611:                 return r1;
  109612:             };
  109613:             r5[4] = r3;
  109614:             r4 = 'removeAllListeners';
  109615:             r3 = function(a0) { // Original name: removeAllListeners, environment: r2
  109616:                 _fun4732: for(var _fun4732_ip = 0; ; ) switch(_fun4732_ip) {
  109617: case 0:
  109618:                     r8 = this;
  109619:                     r5 = a0;
  109620:                     r4 = _closure0_slot1;
  109621:                     r6 = r4.default;
  109622:                     r1 = null;
  109623:                     r0 = r5 != r1;
  109624:                     r4 = '`NativeEventEmitter.removeAllListener()` requires a non-null argument.';
  109625:                     r2 = undefined;
  109626:                     r4 = r6.bind(r2)(r0, r4);
  109627:                     r7 = r8._nativeModule;
  109628:                     if(!(r7 != r1)) { _fun4732_ip = 68; continue _fun4732 }
  109629: case 46:
  109630:                     r6 = r7.removeListeners;
  109631:                     r4 = r8.listenerCount;
  109632:                     r4 = r4.bind(r8)(r5);
  109633:                     r4 = r6.bind(r7)(r4);
  109634: case 68:
  109635:                     r3 = _closure0_slot0;
  109636:                     r4 = r3.default;
  109637:                     r3 = r4.removeAllListeners;
  109638:                     r3 = r3.bind(r4)(r5);
  109639:                     return r2;
  109640:                 }
  109641:             };
  109642:             r5[4] = r3;
  109643:             r4 = 'listenerCount';
  109644:             r3 = function(a0) { // Original name: listenerCount, environment: r2
  109645:                 r0 = _closure0_slot0;
  109646:                 r2 = r0.default;
  109647:                 r1 = r2.listenerCount;
  109648:                 r0 = a0;
  109649:                 r0 = r1.bind(r2)(r0);
  109650:                 return r0;
  109651:             };
  109652:             r5[4] = r3;
  109653:             var _closure0_slot2 = r1;
  109654:             return r0;
  109655:         }
  109656:     };
  109657:     r6 = r9.bind(r2)(r6, r8, r7);
~~~

Source line 109615

~~~text
  109605:                 r0 = arraySpread(r10, r9, r8);
  109606:                 r9 = r3;
  109607:                 r8 = r2;
  109608:                 r7 = r4;
  109609:                 r2 = apply(r10, r9, r8);
  109610:                 r1 = undefined;
  109611:                 return r1;
  109612:             };
  109613:             r5[4] = r3;
  109614:             r4 = 'removeAllListeners';
  109615:             r3 = function(a0) { // Original name: removeAllListeners, environment: r2
  109616:                 _fun4732: for(var _fun4732_ip = 0; ; ) switch(_fun4732_ip) {
  109617: case 0:
  109618:                     r8 = this;
  109619:                     r5 = a0;
  109620:                     r4 = _closure0_slot1;
  109621:                     r6 = r4.default;
  109622:                     r1 = null;
  109623:                     r0 = r5 != r1;
  109624:                     r4 = '`NativeEventEmitter.removeAllListener()` requires a non-null argument.';
  109625:                     r2 = undefined;
  109626:                     r4 = r6.bind(r2)(r0, r4);
  109627:                     r7 = r8._nativeModule;
  109628:                     if(!(r7 != r1)) { _fun4732_ip = 68; continue _fun4732 }
  109629: case 46:
  109630:                     r6 = r7.removeListeners;
  109631:                     r4 = r8.listenerCount;
  109632:                     r4 = r4.bind(r8)(r5);
  109633:                     r4 = r6.bind(r7)(r4);
  109634: case 68:
  109635:                     r3 = _closure0_slot0;
  109636:                     r4 = r3.default;
  109637:                     r3 = r4.removeAllListeners;
  109638:                     r3 = r3.bind(r4)(r5);
  109639:                     return r2;
  109640:                 }
  109641:             };
  109642:             r5[4] = r3;
  109643:             r4 = 'listenerCount';
  109644:             r3 = function(a0) { // Original name: listenerCount, environment: r2
  109645:                 r0 = _closure0_slot0;
  109646:                 r2 = r0.default;
  109647:                 r1 = r2.listenerCount;
  109648:                 r0 = a0;
  109649:                 r0 = r1.bind(r2)(r0);
  109650:                 return r0;
  109651:             };
  109652:             r5[4] = r3;
  109653:             var _closure0_slot2 = r1;
  109654:             return r0;
  109655:         }
  109656:     };
  109657:     r6 = r9.bind(r2)(r6, r8, r7);
  109658:     r9 = r0.__d;
  109659:     r8 = 186;
  109660:     r7 = [182, 187, 189];
  109661:     r6 = function(a0, a1, a2, a3, a4, a5, a6) {
  109662:         r3 = a1;
  109663:         r8 = a5;
  109664:         r1 = a6;
  109665:         r4 = global;
  109666:         r9 = r4.Object;
  109667:         r7 = r9.defineProperty;
  109668:         r6 = '__esModule';
  109669:         r5 = {'value': true};
  109670:         r5 = r7.bind(r9)(r8, r6, r5);
  109671:         r7 = r4.Object;
  109672:         r6 = r7.defineProperty;
  109673:         r5 = {'enumerable': true, 'get': null};
  109674:         r4 = function() { // Original name: get, environment: r2
  109675:             r0 = _closure0_slot3;
  109676:             return r0;
  109677:         };
  109678:         r5[1] = r4;
  109679:         r4 = 'default';
  109680:         r4 = r6.bind(r7)(r8, r4, r5);
  109681:         r4 = r1[r0];
  109682:         r0 = undefined;
  109683:         r4 = r3.bind(r0)(r4);
  109684:         r4 = r4.default;
  109685:         var _closure0_slot0 = r4;
  109686:         r4 = r1[r1];
  109687:         r4 = r3.bind(r0)(r4);
  109688:         r4 = r4.default;
  109689:         var _closure0_slot1 = r4;
  109690:         r1 = r1[r2];
  109691:         r1 = r3.bind(r0)(r1);
  109692:         r1 = r1.default;
  109693:         var _closure0_slot2 = r1;
  109694:         r1 = function(a0) { // Original name: convertRequestBody, environment: r2
  109695:             _fun4734: for(var _fun4734_ip = 0; ; ) switch(_fun4734_ip) {
  109696: case 0:
  109697:                 r2 = a0;
  109698:                 if(!(typeof r2 !== 'boolean')) { _fun4734_ip = 135; continue _fun4734 }
  109699: case 11:
  109700:                 r1 = _closure0_slot0;
  109701:                 r0 = r2 instanceof r1;
  109702:                 if(r0) { _fun4734_ip = 118; continue _fun4734 }
  109703: case 25:
  109704:                 r1 = _closure0_slot2;
  109705:                 r0 = r2 instanceof r1;
  109706:                 if(r0) { _fun4734_ip = 96; continue _fun4734 }
  109707: case 36:
  109708:                 r1 = global;
  109709:                 r4 = r1.ArrayBuffer;
~~~

Source line 118272

~~~text
  118262:                 r3 = r1.console;
  118263:                 r2 = r3.warn;
  118264:                 r1 = "The default `IPerformanceLogger` provided by `react-native` (the `'GlobalPerformanceLogger'` callable native module and the `scopedPerformanceLogger` argument passed to the hook registered with `AppRegistry.setComponentProviderInstrumentationHook`) is deprecated and will be removed in a future release. The instance supplied today is a no-op stub. Embedders that need a per-app performance logger should attach their own implementation.";
  118265:                 r1 = r2.bind(r3)(r1);
  118266: case 38:
  118267:                 r0 = undefined;
  118268:                 return r0;
  118269:             }
  118270:         };
  118271:         r1[13] = r3;
  118272:         r3 = function() { // Original name: removeExtra, environment: r2
  118273:             _fun4910: for(var _fun4910_ip = 0; ; ) switch(_fun4910_ip) {
  118274: case 0:
  118275:                 r0 = _closure0_slot0;
  118276:                 if(r0) { _fun4910_ip = 38; continue _fun4910 }
  118277: case 10:
  118278:                 r0 = true;
  118279:                 _closure0_slot0 = r0;
  118280:                 r1 = global;
  118281:                 r3 = r1.console;
  118282:                 r2 = r3.warn;
  118283:                 r1 = "The default `IPerformanceLogger` provided by `react-native` (the `'GlobalPerformanceLogger'` callable native module and the `scopedPerformanceLogger` argument passed to the hook registered with `AppRegistry.setComponentProviderInstrumentationHook`) is deprecated and will be removed in a future release. The instance supplied today is a no-op stub. Embedders that need a per-app performance logger should attach their own implementation.";
  118284:                 r1 = r2.bind(r3)(r1);
  118285: case 38:
  118286:                 r0 = undefined;
  118287:                 return r0;
  118288:             }
  118289:         };
  118290:         r1[14] = r3;
  118291:         r3 = function() { // Original name: setExtra, environment: r2
  118292:             _fun4911: for(var _fun4911_ip = 0; ; ) switch(_fun4911_ip) {
  118293: case 0:
  118294:                 r0 = _closure0_slot0;
  118295:                 if(r0) { _fun4911_ip = 38; continue _fun4911 }
  118296: case 10:
  118297:                 r0 = true;
  118298:                 _closure0_slot0 = r0;
  118299:                 r1 = global;
  118300:                 r3 = r1.console;
  118301:                 r2 = r3.warn;
  118302:                 r1 = "The default `IPerformanceLogger` provided by `react-native` (the `'GlobalPerformanceLogger'` callable native module and the `scopedPerformanceLogger` argument passed to the hook registered with `AppRegistry.setComponentProviderInstrumentationHook`) is deprecated and will be removed in a future release. The instance supplied today is a no-op stub. Embedders that need a per-app performance logger should attach their own implementation.";
  118303:                 r1 = r2.bind(r3)(r1);
  118304: case 38:
  118305:                 r0 = undefined;
  118306:                 return r0;
  118307:             }
  118308:         };
  118309:         r1[15] = r3;
  118310:         r3 = function() { // Original name: startTimespan, environment: r2
  118311:             _fun4912: for(var _fun4912_ip = 0; ; ) switch(_fun4912_ip) {
  118312: case 0:
  118313:                 r0 = _closure0_slot0;
  118314:                 if(r0) { _fun4912_ip = 38; continue _fun4912 }
  118315: case 10:
  118316:                 r0 = true;
  118317:                 _closure0_slot0 = r0;
  118318:                 r1 = global;
  118319:                 r3 = r1.console;
  118320:                 r2 = r3.warn;
  118321:                 r1 = "The default `IPerformanceLogger` provided by `react-native` (the `'GlobalPerformanceLogger'` callable native module and the `scopedPerformanceLogger` argument passed to the hook registered with `AppRegistry.setComponentProviderInstrumentationHook`) is deprecated and will be removed in a future release. The instance supplied today is a no-op stub. Embedders that need a per-app performance logger should attach their own implementation.";
  118322:                 r1 = r2.bind(r3)(r1);
  118323: case 38:
  118324:                 r0 = undefined;
  118325:                 return r0;
  118326:             }
  118327:         };
  118328:         r1[16] = r3;
  118329:         r3 = function() { // Original name: stopTimespan, environment: r2
  118330:             _fun4913: for(var _fun4913_ip = 0; ; ) switch(_fun4913_ip) {
  118331: case 0:
  118332:                 r0 = _closure0_slot0;
  118333:                 if(r0) { _fun4913_ip = 38; continue _fun4913 }
  118334: case 10:
  118335:                 r0 = true;
  118336:                 _closure0_slot0 = r0;
  118337:                 r1 = global;
  118338:                 r3 = r1.console;
  118339:                 r2 = r3.warn;
  118340:                 r1 = "The default `IPerformanceLogger` provided by `react-native` (the `'GlobalPerformanceLogger'` callable native module and the `scopedPerformanceLogger` argument passed to the hook registered with `AppRegistry.setComponentProviderInstrumentationHook`) is deprecated and will be removed in a future release. The instance supplied today is a no-op stub. Embedders that need a per-app performance logger should attach their own implementation.";
  118341:                 r1 = r2.bind(r3)(r1);
  118342: case 38:
  118343:                 r0 = undefined;
  118344:                 return r0;
  118345:             }
  118346:         };
  118347:         r1[17] = r3;
  118348:         var _closure0_slot1 = r1;
  118349:         r0 = undefined;
  118350:         return r0;
  118351:     };
  118352:     r6 = r9.bind(r2)(r6, r8, r7);
  118353:     r9 = r0.__d;
  118354:     r8 = 217;
  118355:     r7 = new Array(0);
  118356:     r6 = function(a0, a1, a2, a3, a4, a5, a6) {
  118357:         r6 = a5;
  118358:         r1 = global;
  118359:         r7 = r1.Object;
  118360:         r5 = r7.defineProperty;
  118361:         r4 = '__esModule';
  118362:         r3 = {'value': true};
  118363:         r3 = r5.bind(r7)(r6, r4, r3);
  118364:         r5 = r1.Object;
  118365:         r4 = r5.defineProperty;
  118366:         r3 = {'enumerable': true, 'get': null};
~~~

## Interpretation boundary

- Source-folder base, recording.path, temporary ZIP destination, final filename, equality guards and fs.mv arguments must be followed as separate values. Similar suffixes do not prove alias identity.
- A bare .zip.tmp argument is relative unless a prior string concatenation or native path-normalization step makes it absolute. Do not assign a directory base without evidence.
- Java File(String) receives the exact destination string supplied by RNZipArchive. The native trace contains no visible DocumentDirectoryPath join in processZip/zipFolder.
- If the raw HBC shows a final-move source derived from a different captured variable than the ZIP destination, preserve that as a possible alias/path mismatch rather than silently equating them.
- Static bytecode cannot reveal the process working directory used to resolve a relative Java File path on the original device. That last base-directory question requires a runtime observation.

