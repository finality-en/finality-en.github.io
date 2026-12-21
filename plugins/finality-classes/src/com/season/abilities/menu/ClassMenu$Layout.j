.version 65 0
.class final super com/season/abilities/menu/ClassMenu$Layout
.super java/lang/Object
.field final rows I
.field final slots Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/Integer;>;
.end fieldattributes

.method private <init> : (ILjava/util/List;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     iload_1
L6:     putfield Field com/season/abilities/menu/ClassMenu$Layout rows I
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/ClassMenu$Layout slots Ljava/util/List;
L14:    return
L15:    
        .linenumbertable
            L0 374
            L4 375
            L9 376
            L14 377
        .end linenumbertable
    .end code
    .signature (ILjava/util/List<Ljava/lang/Integer;>;)V
.end method

.method static plan : (ILjava/lang/String;I)Lcom/season/abilities/menu/ClassMenu$Layout;
    .code stack 4 locals 21
L0:     iload_0
L1:     iconst_4
L2:     if_icmpgt L13
L5:     iconst_1
L6:     istore_3
L7:     iconst_1
L8:     istore 4
L10:    goto L60

        .stack same
L13:    iload_0
L14:    bipush 8
L16:    if_icmpgt L27
L19:    iconst_2
L20:    istore_3
L21:    iconst_1
L22:    istore 4
L24:    goto L60

        .stack same
L27:    iload_0
L28:    bipush 16
L30:    if_icmpgt L45
L33:    iload_0
L34:    iconst_3
L35:    iadd
L36:    iconst_4
L37:    idiv
L38:    istore_3
L39:    iconst_1
L40:    istore 4
L42:    goto L60

        .stack same
L45:    iconst_4
L46:    iload_0
L47:    bipush 6
L49:    iadd
L50:    bipush 7
L52:    idiv
L53:    invokestatic Method java/lang/Math min (II)I
L56:    istore_3
L57:    iconst_0
L58:    istore 4

        .stack append Integer Integer
L60:    iconst_1
L61:    iload_3
L62:    iadd
L63:    iload_3
L64:    iconst_1
L65:    isub
L66:    iadd
L67:    iconst_1
L68:    iadd
L69:    bipush 6
L71:    if_icmpgt L78
L74:    iconst_1
L75:    goto L79

        .stack same
L78:    iconst_0

        .stack stack_1 Integer
L79:    istore 5
L81:    iconst_1
L82:    iload_3
L83:    iadd
L84:    iload 5
L86:    ifeq L95
L89:    iload_3
L90:    iconst_1
L91:    isub
L92:    goto L96

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer
            stack Integer
        .end stack
L95:    iconst_0

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer
            stack Integer Integer
        .end stack
L96:    iadd
L97:    iconst_1
L98:    iadd
L99:    istore 6
L101:   iload 6
L103:   istore 7
L105:   aload_1
L106:   ifnull L132
L109:   aload_1
L110:   ldc "auto"
L112:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L115:   ifne L132
        .catch java/lang/NumberFormatException from L118 to L127 using L130
L118:   aload_1
L119:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L122:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L125:   istore 7
L127:   goto L132

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer Integer Integer
            stack Object java/lang/NumberFormatException
        .end stack
L130:   astore 8

        .stack same
L132:   iload 7
L134:   iload_2
L135:   bipush 9
L137:   idiv
L138:   iconst_1
L139:   iadd
L140:   invokestatic Method java/lang/Math max (II)I
L143:   istore 7
L145:   iconst_1
L146:   bipush 6
L148:   iload 7
L150:   invokestatic Method java/lang/Math min (II)I
L153:   invokestatic Method java/lang/Math max (II)I
L156:   istore 7
L158:   iconst_1
L159:   iload 7
L161:   iconst_2
L162:   isub
L163:   invokestatic Method java/lang/Math max (II)I
L166:   istore 8
L168:   iload 7
L170:   iload 6
L172:   if_icmpge L190
L175:   iconst_0
L176:   istore 5
L178:   iload_3
L179:   iload 8
L181:   if_icmple L190
L184:   iload 8
L186:   istore_3
L187:   iconst_0
L188:   istore 4

        .stack append Integer
L190:   iload_3
L191:   iload 5
L193:   ifeq L202
L196:   iload_3
L197:   iconst_1
L198:   isub
L199:   goto L203

        .stack stack_1 Integer
L202:   iconst_0

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer Integer Integer Integer
            stack Integer Integer
        .end stack
L203:   iadd
L204:   istore 9
L206:   iload 7
L208:   iconst_2
L209:   if_icmpgt L216
L212:   iconst_0
L213:   goto L231

        .stack append Integer
L216:   iconst_1
L217:   iconst_0
L218:   iload 7
L220:   iconst_2
L221:   isub
L222:   iload 9
L224:   isub
L225:   iconst_2
L226:   idiv
L227:   invokestatic Method java/lang/Math max (II)I
L230:   iadd

        .stack stack_1 Integer
L231:   istore 10
L233:   new java/util/ArrayList
L236:   dup
L237:   invokespecial Method java/util/ArrayList <init> ()V
L240:   astore 11
L242:   iload_0
L243:   istore 12
L245:   iconst_0
L246:   istore 13

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer Integer Integer Integer Integer Integer Object java/util/List Integer Integer
            stack
        .end stack
L248:   iload 13
L250:   iload_3
L251:   if_icmpge L392
L254:   iload 12
L256:   ifle L392
L259:   iload_3
L260:   iload 13
L262:   isub
L263:   istore 14
L265:   iload 12
L267:   iload 14
L269:   iadd
L270:   iconst_1
L271:   isub
L272:   iload 14
L274:   idiv
L275:   istore 15
L277:   iload 15
L279:   iload 4
L281:   ifeq L288
L284:   iconst_4
L285:   goto L290

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer Integer Integer Integer Integer Integer Object java/util/List Integer Integer Integer Integer
            stack Integer
        .end stack
L288:   bipush 7

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer Integer Integer Integer Integer Integer Object java/util/List Integer Integer Integer Integer
            stack Integer Integer
        .end stack
L290:   invokestatic Method java/lang/Math min (II)I
L293:   istore 15
L295:   iload 10
L297:   iload 13
L299:   iload 5
L301:   ifeq L308
L304:   iconst_2
L305:   goto L309

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer Integer Integer Integer Integer Integer Object java/util/List Integer Integer Integer Integer
            stack Integer Integer
        .end stack
L308:   iconst_1

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer Integer Integer Integer Integer Integer Object java/util/List Integer Integer Integer Integer
            stack Integer Integer Integer
        .end stack
L309:   imul
L310:   iadd
L311:   istore 16
L313:   iload 16
L315:   iload 7
L317:   if_icmplt L323
L320:   goto L392

        .stack append Integer
L323:   iload 15
L325:   iload 4
L327:   invokestatic Method com/season/abilities/menu/ClassMenu$Layout columns (IZ)[I
L330:   astore 17
L332:   aload 17
L334:   arraylength
L335:   istore 18
L337:   iconst_0
L338:   istore 19

        .stack append Object [I Integer Integer
L340:   iload 19
L342:   iload 18
L344:   if_icmpge L379
L347:   aload 17
L349:   iload 19
L351:   iaload
L352:   istore 20
L354:   aload 11
L356:   iload 16
L358:   bipush 9
L360:   imul
L361:   iload 20
L363:   iadd
L364:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L367:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L372:   pop
L373:   iinc 19 1
L376:   goto L340

        .stack chop 3
L379:   iload 12
L381:   iload 15
L383:   isub
L384:   istore 12
L386:   iinc 13 1
L389:   goto L248

        .stack full
            locals Integer Object java/lang/String Integer Integer Integer Integer Integer Integer Integer Integer Integer Object java/util/List Integer
            stack
        .end stack
L392:   new com/season/abilities/menu/ClassMenu$Layout
L395:   dup
L396:   iload 7
L398:   aload 11
L400:   invokespecial Method com/season/abilities/menu/ClassMenu$Layout <init> (ILjava/util/List;)V
L403:   areturn
L404:   
        .linenumbertable
            L0 383
            L5 384
            L7 385
            L13 386
            L19 387
            L21 388
            L27 389
            L33 390
            L39 391
            L45 393
            L57 394
            L60 396
            L81 397
            L101 399
            L105 400
            L118 402
            L127 405
            L130 403
            L132 407
            L145 408
            L158 411
            L168 412
            L175 413
            L178 414
            L184 415
            L187 416
            L190 420
            L206 421
            L233 423
            L242 424
            L245 425
            L259 426
            L265 427
            L277 428
            L295 429
            L313 430
            L320 431
            L323 433
            L354 434
            L373 433
            L379 436
            L386 425
            L392 438
        .end linenumbertable
    .end code
.end method

.method private static columns : (IZ)[I
    .code stack 4 locals 5
L0:     iload_1
L1:     ifeq L96
L4:     iload_0
L5:     tableswitch 1
            L32
            L42
            L56
            default : L75

        .stack same
L32:    iconst_1
L33:    newarray int
L35:    dup
L36:    iconst_0
L37:    iconst_4
L38:    iastore
L39:    goto L95

        .stack same
L42:    iconst_2
L43:    newarray int
L45:    dup
L46:    iconst_0
L47:    iconst_3
L48:    iastore
L49:    dup
L50:    iconst_1
L51:    iconst_5
L52:    iastore
L53:    goto L95

        .stack same
L56:    iconst_3
L57:    newarray int
L59:    dup
L60:    iconst_0
L61:    iconst_2
L62:    iastore
L63:    dup
L64:    iconst_1
L65:    iconst_4
L66:    iastore
L67:    dup
L68:    iconst_2
L69:    bipush 6
L71:    iastore
L72:    goto L95

        .stack same
L75:    iconst_4
L76:    newarray int
L78:    dup
L79:    iconst_0
L80:    iconst_1
L81:    iastore
L82:    dup
L83:    iconst_1
L84:    iconst_3
L85:    iastore
L86:    dup
L87:    iconst_2
L88:    iconst_5
L89:    iastore
L90:    dup
L91:    iconst_3
L92:    bipush 7
L94:    iastore

        .stack stack_1 Object [I
L95:    areturn

        .stack same
L96:    bipush 9
L98:    iload_0
L99:    isub
L100:   iconst_2
L101:   idiv
L102:   istore_2
L103:   iload_0
L104:   newarray int
L106:   astore_3
L107:   iconst_0
L108:   istore 4

        .stack append Integer Object [I Integer
L110:   iload 4
L112:   iload_0
L113:   if_icmpge L130
L116:   aload_3
L117:   iload 4
L119:   iload_2
L120:   iload 4
L122:   iadd
L123:   iastore
L124:   iinc 4 1
L127:   goto L110

        .stack chop 1
L130:   aload_3
L131:   areturn
L132:   
        .linenumbertable
            L0 442
            L4 443
            L32 444
            L42 445
            L56 446
            L75 447
            L95 443
            L96 450
            L103 451
            L107 452
            L116 453
            L124 452
            L130 455
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassMenu.java"
.nesthost com/season/abilities/menu/ClassMenu
.innerclasses
    com/season/abilities/menu/ClassMenu$Layout com/season/abilities/menu/ClassMenu Layout static final
.end innerclasses
.end class
