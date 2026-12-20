.version 65 0
.class public final super com/season/abilities/effect/WebwalkerService
.super java/lang/Object
.implements org/bukkit/event/Listener
.field public static final ID Ljava/lang/String; = "webwalker"
.field public static final MAX_LEVEL I = 2
.field private static final H_MULT D = 5e-1
.field private static final V_MULT D = 2.5e-1
.field private static final SHORT_TICKS I = 10
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final timed Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Lcom/season/abilities/effect/WebwalkerService$Timed;>;
.end fieldattributes
.field private final boosted Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Ljava/util/UUID;>;
.end fieldattributes
.field private final lastInWeb Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;
.end fieldattributes
.field private task Lorg/bukkit/scheduler/BukkitTask;
.field private final lastLava Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;
.end fieldattributes
.field private final speedKey Lorg/bukkit/NamespacedKey;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
    .code stack 5 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/concurrent/ConcurrentHashMap
L8:     dup
L9:     invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L12:    putfield Field com/season/abilities/effect/WebwalkerService timed Ljava/util/Map;
L15:    aload_0
L16:    invokestatic Method java/util/concurrent/ConcurrentHashMap newKeySet ()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
L19:    putfield Field com/season/abilities/effect/WebwalkerService boosted Ljava/util/Set;
L22:    aload_0
L23:    new java/util/concurrent/ConcurrentHashMap
L26:    dup
L27:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L30:    putfield Field com/season/abilities/effect/WebwalkerService lastInWeb Ljava/util/Map;
L33:    aload_0
L34:    new java/util/concurrent/ConcurrentHashMap
L37:    dup
L38:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L41:    putfield Field com/season/abilities/effect/WebwalkerService lastLava Ljava/util/Map;
L44:    aload_0
L45:    new org/bukkit/NamespacedKey
L48:    dup
L49:    ldc "finality"
L51:    ldc "webwalker_speed"
L53:    invokespecial Method org/bukkit/NamespacedKey <init> (Ljava/lang/String;Ljava/lang/String;)V
L56:    putfield Field com/season/abilities/effect/WebwalkerService speedKey Lorg/bukkit/NamespacedKey;
L59:    aload_0
L60:    aload_1
L61:    putfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L64:    aload_0
L65:    aload_2
L66:    putfield Field com/season/abilities/effect/WebwalkerService classManager Lcom/season/abilities/clazz/ClassManager;
L69:    return
L70:    
        .linenumbertable
            L0 59
            L4 52
            L15 54
            L22 56
            L33 99
            L44 267
            L59 60
            L64 61
            L69 62
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "webwalker"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "webwalker"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 65
            L13 66
        .end linenumbertable
    .end code
.end method

.method public displayName : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/effect/WebwalkerService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "name"
L6:     ldc "Webwalker"
L8:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L13:    areturn
L14:    
        .linenumbertable
            L0 70
        .end linenumbertable
    .end code
.end method

.method private showIcon : ()Z
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/effect/WebwalkerService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "show-effect-icon"
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ireturn
L13:    
        .linenumbertable
            L0 75
        .end linenumbertable
    .end code
.end method

.method public start : ()V
    .code stack 8 locals 1
L0:     aload_0
L1:     invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L4:     aload_0
L5:     getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L8:     aload_0
L9:     invokedynamic [_94]
L14:    lconst_1
L15:    lconst_1
L16:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskTimer (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;JJ)Lorg/bukkit/scheduler/BukkitTask; 7
L21:    putfield Field com/season/abilities/effect/WebwalkerService task Lorg/bukkit/scheduler/BukkitTask;
L24:    return
L25:    
        .linenumbertable
            L0 79
            L24 80
        .end linenumbertable
    .end code
.end method

.method public stop : ()V
    .code stack 3 locals 4
L0:     aload_0
L1:     getfield Field com/season/abilities/effect/WebwalkerService task Lorg/bukkit/scheduler/BukkitTask;
L4:     ifnull L21
L7:     aload_0
L8:     getfield Field com/season/abilities/effect/WebwalkerService task Lorg/bukkit/scheduler/BukkitTask;
L11:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitTask cancel ()V 1
L16:    aload_0
L17:    aconst_null
L18:    putfield Field com/season/abilities/effect/WebwalkerService task Lorg/bukkit/scheduler/BukkitTask;

        .stack same
L21:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L24:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L29:    astore_1

        .stack append Object java/util/Iterator
L30:    aload_1
L31:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L36:    ifeq L58
L39:    aload_1
L40:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L45:    checkcast org/bukkit/entity/Player
L48:    astore_2
L49:    aload_0
L50:    aload_2
L51:    iconst_0
L52:    invokevirtual Method com/season/abilities/effect/WebwalkerService setGroundBoost (Lorg/bukkit/entity/Player;I)V
L55:    goto L30

        .stack chop 1
L58:    aload_0
L59:    getfield Field com/season/abilities/effect/WebwalkerService boosted Ljava/util/Set;
L62:    invokestatic InterfaceMethod java/util/Set copyOf (Ljava/util/Collection;)Ljava/util/Set;
L65:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L70:    astore_1

        .stack append Object java/util/Iterator
L71:    aload_1
L72:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L77:    ifeq L107
L80:    aload_1
L81:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L86:    checkcast java/util/UUID
L89:    astore_2
L90:    aload_2
L91:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L94:    astore_3
L95:    aload_3
L96:    ifnull L104
L99:    aload_0
L100:   aload_3
L101:   invokevirtual Method com/season/abilities/effect/WebwalkerService clearWeaving (Lorg/bukkit/entity/Player;)V

        .stack same
L104:   goto L71

        .stack chop 1
L107:   return
L108:   
        .linenumbertable
            L0 83
            L7 84
            L16 85
            L21 87
            L58 88
            L90 89
            L95 90
            L99 91
            L104 93
            L107 94
        .end linenumbertable
    .end code
.end method

.method public recentlyLavaBoosted : (Lorg/bukkit/entity/Player;J)Z
    .code stack 4 locals 5
L0:     aload_0
L1:     getfield Field com/season/abilities/effect/WebwalkerService lastLava Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L15:    checkcast java/lang/Long
L18:    astore 4
L20:    aload 4
L22:    ifnull L43
L25:    invokestatic Method java/lang/System currentTimeMillis ()J
L28:    aload 4
L30:    invokevirtual Method java/lang/Long longValue ()J
L33:    lsub
L34:    lload_2
L35:    lcmp
L36:    ifgt L43
L39:    iconst_1
L40:    goto L44

        .stack append Object java/lang/Long
L43:    iconst_0

        .stack stack_1 Integer
L44:    ireturn
L45:    
        .linenumbertable
            L0 103
            L20 104
        .end linenumbertable
    .end code
.end method

.method private lavaBoost : (Lorg/bukkit/entity/Player;)V
    .code stack 9 locals 27
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isInLava ()Z 1
L6:     ifeq L27
L9:     aload_1
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player isFlying ()Z 1
L15:    ifne L27
L18:    aload_1
L19:    invokeinterface InterfaceMethod org/bukkit/entity/Player isInsideVehicle ()Z 1
L24:    ifeq L28

        .stack same
L27:    return

        .stack same
L28:    aload_0
L29:    getfield Field com/season/abilities/effect/WebwalkerService classManager Lcom/season/abilities/clazz/ClassManager;
L32:    aload_1
L33:    invokevirtual Method com/season/abilities/clazz/ClassManager classSet (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L36:    ldc "lava_speed"
L38:    invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L41:    dstore_2
L42:    dload_2
L43:    dconst_0
L44:    dcmpg
L45:    ifgt L49
L48:    return

        .stack append Double
L49:    aload_0
L50:    getfield Field com/season/abilities/effect/WebwalkerService lastLava Ljava/util/Map;
L53:    aload_1
L54:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L59:    invokestatic Method java/lang/System currentTimeMillis ()J
L62:    invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L65:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L70:    pop
L71:    aload_1
L72:    invokeinterface InterfaceMethod org/bukkit/entity/Player getCurrentInput ()Lorg/bukkit/Input; 1
L77:    astore 4
L79:    aload 4
L81:    invokeinterface InterfaceMethod org/bukkit/Input isForward ()Z 1
L86:    ifeq L93
L89:    iconst_1
L90:    goto L94

        .stack append Object org/bukkit/Input
L93:    iconst_0

        .stack stack_1 Integer
L94:    aload 4
L96:    invokeinterface InterfaceMethod org/bukkit/Input isBackward ()Z 1
L101:   ifeq L108
L104:   iconst_1
L105:   goto L109

        .stack stack_1 Integer
L108:   iconst_0

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Double Object org/bukkit/Input
            stack Integer Integer
        .end stack
L109:   isub
L110:   i2d
L111:   dstore 5
L113:   aload 4
L115:   invokeinterface InterfaceMethod org/bukkit/Input isLeft ()Z 1
L120:   ifeq L127
L123:   iconst_1
L124:   goto L128

        .stack append Double
L127:   iconst_0

        .stack stack_1 Integer
L128:   aload 4
L130:   invokeinterface InterfaceMethod org/bukkit/Input isRight ()Z 1
L135:   ifeq L142
L138:   iconst_1
L139:   goto L143

        .stack stack_1 Integer
L142:   iconst_0

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Double Object org/bukkit/Input Double
            stack Integer Integer
        .end stack
L143:   isub
L144:   i2d
L145:   dstore 7
L147:   dconst_1
L148:   dload_2
L149:   ldc2_w 1e2
L152:   ddiv
L153:   dadd
L154:   dstore 9
L156:   aload_1
L157:   invokeinterface InterfaceMethod org/bukkit/entity/Player getVelocity ()Lorg/bukkit/util/Vector; 1
L162:   astore 11
L164:   aload 11
L166:   invokevirtual Method org/bukkit/util/Vector getY ()D
L169:   dstore 12
L171:   aload 4
L173:   invokeinterface InterfaceMethod org/bukkit/Input isJump ()Z 1
L178:   ifeq L213
L181:   aload_0
L182:   getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L185:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L188:   ldc "abilities.lava-speed.base-vertical"
L190:   ldc2_w 6e-2
L193:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L196:   dload 9
L198:   dmul
L199:   dstore 14
L201:   dload 12
L203:   dload 14
L205:   invokestatic Method java/lang/Math max (DD)D
L208:   dstore 12
L210:   goto L336

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Double Object org/bukkit/Input Double Double Double Object org/bukkit/util/Vector Double
            stack
        .end stack
L213:   aload 4
L215:   invokeinterface InterfaceMethod org/bukkit/Input isSneak ()Z 1
L220:   ifeq L257
L223:   aload_0
L224:   getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L227:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L230:   ldc_w "abilities.lava-speed.base-down"
L233:   ldc2_w 9e-2
L236:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L239:   dload 9
L241:   dmul
L242:   dstore 14
L244:   dload 12
L246:   dload 14
L248:   dneg
L249:   invokestatic Method java/lang/Math min (DD)D
L252:   dstore 12
L254:   goto L336

        .stack same
L257:   dload 5
L259:   dconst_0
L260:   dcmpl
L261:   ifle L336
L264:   aload_1
L265:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L270:   invokevirtual Method org/bukkit/Location getPitch ()F
L273:   ldc_w 2.5e1f
L276:   fcmpl
L277:   ifle L336
L280:   aload_1
L281:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L286:   invokevirtual Method org/bukkit/Location getPitch ()F
L289:   f2d
L290:   invokestatic Method java/lang/Math toRadians (D)D
L293:   dstore 14
L295:   aload_0
L296:   getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L299:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L302:   ldc_w "abilities.lava-speed.base-speed"
L305:   ldc2_w 4.5e-2
L308:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L311:   dload 9
L313:   dmul
L314:   ldc2_w 1.6e0
L317:   dmul
L318:   dload 14
L320:   invokestatic Method java/lang/Math sin (D)D
L323:   dmul
L324:   dstore 16
L326:   dload 12
L328:   dload 16
L330:   dneg
L331:   invokestatic Method java/lang/Math min (DD)D
L334:   dstore 12

        .stack same_extended
L336:   dload 5
L338:   dconst_0
L339:   dcmpl
L340:   ifne L387
L343:   dload 7
L345:   dconst_0
L346:   dcmpl
L347:   ifne L387
L350:   dload 12
L352:   aload 11
L354:   invokevirtual Method org/bukkit/util/Vector getY ()D
L357:   dcmpl
L358:   ifeq L386
L361:   aload_1
L362:   new org/bukkit/util/Vector
L365:   dup
L366:   aload 11
L368:   invokevirtual Method org/bukkit/util/Vector getX ()D
L371:   dload 12
L373:   aload 11
L375:   invokevirtual Method org/bukkit/util/Vector getZ ()D
L378:   invokespecial Method org/bukkit/util/Vector <init> (DDD)V
L381:   invokeinterface InterfaceMethod org/bukkit/entity/Player setVelocity (Lorg/bukkit/util/Vector;)V 2

        .stack same
L386:   return

        .stack same
L387:   aload_0
L388:   getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L391:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L394:   ldc_w "abilities.lava-speed.base-speed"
L397:   ldc2_w 4.5e-2
L400:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L403:   dstore 14
L405:   dload 14
L407:   dload 9
L409:   dmul
L410:   dstore 16
L412:   aload_1
L413:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L418:   invokevirtual Method org/bukkit/Location getYaw ()F
L421:   f2d
L422:   invokestatic Method java/lang/Math toRadians (D)D
L425:   dstore 18
L427:   dload 18
L429:   invokestatic Method java/lang/Math sin (D)D
L432:   dneg
L433:   dload 5
L435:   dmul
L436:   dload 18
L438:   invokestatic Method java/lang/Math cos (D)D
L441:   dload 7
L443:   dmul
L444:   dadd
L445:   dstore 20
L447:   dload 18
L449:   invokestatic Method java/lang/Math cos (D)D
L452:   dload 5
L454:   dmul
L455:   dload 18
L457:   invokestatic Method java/lang/Math sin (D)D
L460:   dload 7
L462:   dmul
L463:   dadd
L464:   dstore 22
L466:   dload 20
L468:   dload 20
L470:   dmul
L471:   dload 22
L473:   dload 22
L475:   dmul
L476:   dadd
L477:   invokestatic Method java/lang/Math sqrt (D)D
L480:   dstore 24
L482:   dload 20
L484:   dload 24
L486:   ddiv
L487:   dload 16
L489:   dmul
L490:   dstore 20
L492:   dload 22
L494:   dload 24
L496:   ddiv
L497:   dload 16
L499:   dmul
L500:   dstore 22
L502:   aload 11
L504:   invokevirtual Method org/bukkit/util/Vector getX ()D
L507:   aload 11
L509:   invokevirtual Method org/bukkit/util/Vector getX ()D
L512:   dmul
L513:   aload 11
L515:   invokevirtual Method org/bukkit/util/Vector getZ ()D
L518:   aload 11
L520:   invokevirtual Method org/bukkit/util/Vector getZ ()D
L523:   dmul
L524:   dadd
L525:   dload 20
L527:   dload 20
L529:   dmul
L530:   dload 22
L532:   dload 22
L534:   dmul
L535:   dadd
L536:   dcmpg
L537:   ifge L544
L540:   iconst_1
L541:   goto L545

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Double Object org/bukkit/Input Double Double Double Object org/bukkit/util/Vector Double Double Double Double Double Double Double
            stack
        .end stack
L544:   iconst_0

        .stack stack_1 Integer
L545:   istore 26
L547:   iload 26
L549:   ifne L563
L552:   dload 12
L554:   aload 11
L556:   invokevirtual Method org/bukkit/util/Vector getY ()D
L559:   dcmpl
L560:   ifeq L609

        .stack append Integer
L563:   aload_1
L564:   iload 26
L566:   ifeq L585
L569:   new org/bukkit/util/Vector
L572:   dup
L573:   dload 20
L575:   dload 12
L577:   dload 22
L579:   invokespecial Method org/bukkit/util/Vector <init> (DDD)V
L582:   goto L604

        .stack stack_1 Object org/bukkit/entity/Player
L585:   new org/bukkit/util/Vector
L588:   dup
L589:   aload 11
L591:   invokevirtual Method org/bukkit/util/Vector getX ()D
L594:   dload 12
L596:   aload 11
L598:   invokevirtual Method org/bukkit/util/Vector getZ ()D
L601:   invokespecial Method org/bukkit/util/Vector <init> (DDD)V

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Double Object org/bukkit/Input Double Double Double Object org/bukkit/util/Vector Double Double Double Double Double Double Double Integer
            stack Object org/bukkit/entity/Player Object org/bukkit/util/Vector
        .end stack
L604:   invokeinterface InterfaceMethod org/bukkit/entity/Player setVelocity (Lorg/bukkit/util/Vector;)V 2

        .stack same
L609:   return
L610:   
        .linenumbertable
            L0 109
            L27 110
            L28 112
            L42 113
            L48 114
            L49 116
            L71 117
            L79 118
            L113 119
            L147 120
            L156 121
            L164 122
            L171 124
            L181 125
            L201 126
            L210 127
            L223 129
            L244 130
            L254 131
            L280 133
            L295 134
            L326 135
            L336 137
            L350 138
            L361 139
            L386 141
            L387 143
            L405 144
            L412 145
            L427 146
            L447 147
            L466 148
            L482 149
            L492 150
            L502 151
            L547 152
            L563 153
            L609 155
        .end linenumbertable
    .end code
.end method

.method private waterSpeed : (Lorg/bukkit/entity/Player;)V
    .code stack 7 locals 9
L0:     aload_1
L1:     getstatic Field org/bukkit/attribute/Attribute WATER_MOVEMENT_EFFICIENCY Lorg/bukkit/attribute/Attribute;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L9:     astore_2
L10:    aload_2
L11:    ifnonnull L15
L14:    return

        .stack append Object org/bukkit/attribute/AttributeInstance
L15:    new org/bukkit/NamespacedKey
L18:    dup
L19:    aload_0
L20:    getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L23:    ldc_w "pharo_water_speed"
L26:    invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L29:    astore_3
L30:    aload_0
L31:    getfield Field com/season/abilities/effect/WebwalkerService classManager Lcom/season/abilities/clazz/ClassManager;
L34:    aload_1
L35:    invokevirtual Method com/season/abilities/clazz/ClassManager classSet (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L38:    ldc_w "water_speed"
L41:    invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L44:    dstore 4
L46:    dload 4
L48:    dconst_0
L49:    dcmpg
L50:    ifgt L57
L53:    dconst_0
L54:    goto L80

        .stack append Object org/bukkit/NamespacedKey Double
L57:    dload 4
L59:    ldc2_w 1e2
L62:    ddiv
L63:    aload_0
L64:    getfield Field com/season/abilities/effect/WebwalkerService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L67:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L70:    ldc_w "abilities.water-speed.efficiency-per-100-percent"
L73:    ldc2_w 5e-1
L76:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L79:    dmul

        .stack stack_1 Double
L80:    dstore 6
L82:    aload_2
L83:    aload_3
L84:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getModifier (Lnet/kyori/adventure/key/Key;)Lorg/bukkit/attribute/AttributeModifier; 2
L89:    astore 8
L91:    dload 6
L93:    dconst_0
L94:    dcmpg
L95:    ifgt L111
L98:    aload 8
L100:   ifnull L110
L103:   aload_2
L104:   aload_3
L105:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack append Double Object org/bukkit/attribute/AttributeModifier
L110:   return

        .stack same
L111:   aload 8
L113:   ifnull L135
L116:   aload 8
L118:   invokevirtual Method org/bukkit/attribute/AttributeModifier getAmount ()D
L121:   dload 6
L123:   dsub
L124:   invokestatic Method java/lang/Math abs (D)D
L127:   ldc2_w 1e-6
L130:   dcmpg
L131:   ifge L135
L134:   return

        .stack same
L135:   aload 8
L137:   ifnull L147
L140:   aload_2
L141:   aload_3
L142:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack same
L147:   aload_2
L148:   new org/bukkit/attribute/AttributeModifier
L151:   dup
L152:   aload_3
L153:   dload 6
L155:   getstatic Field org/bukkit/attribute/AttributeModifier$Operation ADD_NUMBER Lorg/bukkit/attribute/AttributeModifier$Operation;
L158:   invokespecial Method org/bukkit/attribute/AttributeModifier <init> (Lorg/bukkit/NamespacedKey;DLorg/bukkit/attribute/AttributeModifier$Operation;)V
L161:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance addTransientModifier (Lorg/bukkit/attribute/AttributeModifier;)V 2
L166:   return
L167:   
        .linenumbertable
            L0 162
            L10 163
            L15 164
            L30 165
            L46 166
            L82 167
            L91 168
            L111 169
            L135 170
            L147 171
            L166 172
        .end linenumbertable
    .end code
.end method

.method public recentlyInWeb : (Lorg/bukkit/entity/Player;J)Z
    .code stack 4 locals 5
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/effect/WebwalkerService level (Lorg/bukkit/entity/Player;)I
L5:     ifgt L10
L8:     iconst_0
L9:     ireturn

        .stack same
L10:    aload_0
L11:    getfield Field com/season/abilities/effect/WebwalkerService lastInWeb Ljava/util/Map;
L14:    aload_1
L15:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L20:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L25:    checkcast java/lang/Long
L28:    astore 4
L30:    aload 4
L32:    ifnull L49
L35:    invokestatic Method java/lang/System currentTimeMillis ()J
L38:    aload 4
L40:    invokevirtual Method java/lang/Long longValue ()J
L43:    lsub
L44:    lload_2
L45:    lcmp
L46:    ifle L56

        .stack append Object java/lang/Long
L49:    aload_1
L50:    invokestatic Method com/season/abilities/effect/WebwalkerService inCobweb (Lorg/bukkit/entity/Player;)Z
L53:    ifeq L60

        .stack same
L56:    iconst_1
L57:    goto L61

        .stack same
L60:    iconst_0

        .stack stack_1 Integer
L61:    ireturn
L62:    
        .linenumbertable
            L0 176
            L8 177
            L10 179
            L30 180
        .end linenumbertable
    .end code
.end method

.method public giveTimed : (Lorg/bukkit/entity/Player;II)V
    .code stack 7 locals 6
L0:     iconst_1
L1:     iconst_2
L2:     iload_2
L3:     invokestatic Method java/lang/Math min (II)I
L6:     invokestatic Method java/lang/Math max (II)I
L9:     istore_2
L10:    iload_3
L11:    ifge L20
L14:    ldc2_w -1L
L17:    goto L30

        .stack same
L20:    invokestatic Method java/lang/System currentTimeMillis ()J
L23:    iload_3
L24:    i2l
L25:    ldc2_w 1000L
L28:    lmul
L29:    ladd

        .stack stack_1 Long
L30:    lstore 4
L32:    aload_0
L33:    getfield Field com/season/abilities/effect/WebwalkerService timed Ljava/util/Map;
L36:    aload_1
L37:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L42:    new com/season/abilities/effect/WebwalkerService$Timed
L45:    dup
L46:    iload_2
L47:    lload 4
L49:    invokespecial Method com/season/abilities/effect/WebwalkerService$Timed <init> (IJ)V
L52:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L57:    pop
L58:    return
L59:    
        .linenumbertable
            L0 184
            L10 185
            L32 186
            L58 187
        .end linenumbertable
    .end code
.end method

.method public clearTimed : (Ljava/util/UUID;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/effect/WebwalkerService timed Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L10:    pop
L11:    return
L12:    
        .linenumbertable
            L0 190
            L11 191
        .end linenumbertable
    .end code
.end method

.method public level : (Lorg/bukkit/entity/Player;)I
    .code stack 4 locals 5
L0:     iconst_0
L1:     istore_2
L2:     aload_0
L3:     getfield Field com/season/abilities/effect/WebwalkerService classManager Lcom/season/abilities/clazz/ClassManager;
L6:     aload_1
L7:     invokevirtual Method com/season/abilities/clazz/ClassManager classSet (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L10:    invokevirtual Method com/season/abilities/clazz/ClassSet effects ()Ljava/util/List;
L13:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L18:    astore_3

        .stack append Integer Object java/util/Iterator
L19:    aload_3
L20:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L25:    ifeq L67
L28:    aload_3
L29:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L34:    checkcast com/season/abilities/clazz/PlayerClass$EffectSpec
L37:    astore 4
L39:    ldc "webwalker"
L41:    aload 4
L43:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec custom ()Ljava/lang/String;
L46:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L49:    ifeq L64
L52:    iload_2
L53:    aload 4
L55:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec amplifier ()I
L58:    iconst_1
L59:    iadd
L60:    invokestatic Method java/lang/Math max (II)I
L63:    istore_2

        .stack same
L64:    goto L19

        .stack chop 1
L67:    aload_0
L68:    getfield Field com/season/abilities/effect/WebwalkerService timed Ljava/util/Map;
L71:    aload_1
L72:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L77:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L82:    checkcast com/season/abilities/effect/WebwalkerService$Timed
L85:    astore_3
L86:    aload_3
L87:    ifnull L138
L90:    aload_3
L91:    invokevirtual Method com/season/abilities/effect/WebwalkerService$Timed expiresAt ()J
L94:    lconst_0
L95:    lcmp
L96:    iflt L129
L99:    invokestatic Method java/lang/System currentTimeMillis ()J
L102:   aload_3
L103:   invokevirtual Method com/season/abilities/effect/WebwalkerService$Timed expiresAt ()J
L106:   lcmp
L107:   ifle L129
L110:   aload_0
L111:   getfield Field com/season/abilities/effect/WebwalkerService timed Ljava/util/Map;
L114:   aload_1
L115:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L120:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L125:   pop
L126:   goto L138

        .stack append Object com/season/abilities/effect/WebwalkerService$Timed
L129:   iload_2
L130:   aload_3
L131:   invokevirtual Method com/season/abilities/effect/WebwalkerService$Timed level ()I
L134:   invokestatic Method java/lang/Math max (II)I
L137:   istore_2

        .stack same
L138:   iconst_2
L139:   iload_2
L140:   invokestatic Method java/lang/Math min (II)I
L143:   ireturn
L144:   
        .linenumbertable
            L0 195
            L2 196
            L39 197
            L52 198
            L64 200
            L67 201
            L86 202
            L90 203
            L110 204
            L129 206
            L138 209
        .end linenumbertable
    .end code
.end method

.method private tick : ()V
    .code stack 4 locals 7
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/effect/WebwalkerService showIcon ()Z
L4:     istore_1
L5:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L8:     invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L13:    astore_2

        .stack append Integer Object java/util/Iterator
L14:    aload_2
L15:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L20:    ifeq L266
L23:    aload_2
L24:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L29:    checkcast org/bukkit/entity/Player
L32:    astore_3
L33:    aload_0
L34:    aload_3
L35:    invokevirtual Method com/season/abilities/effect/WebwalkerService lavaBoost (Lorg/bukkit/entity/Player;)V
L38:    aload_0
L39:    aload_3
L40:    invokevirtual Method com/season/abilities/effect/WebwalkerService level (Lorg/bukkit/entity/Player;)I
L43:    ifgt L52
L46:    aload_0
L47:    aload_3
L48:    iconst_0
L49:    invokevirtual Method com/season/abilities/effect/WebwalkerService setGroundBoost (Lorg/bukkit/entity/Player;I)V

        .stack append Object org/bukkit/entity/Player
L52:    invokestatic Method org/bukkit/Bukkit getCurrentTick ()I
L55:    bipush 10
L57:    irem
L58:    ifne L66
L61:    aload_0
L62:    aload_3
L63:    invokevirtual Method com/season/abilities/effect/WebwalkerService waterSpeed (Lorg/bukkit/entity/Player;)V

        .stack same
L66:    aload_0
L67:    aload_3
L68:    invokevirtual Method com/season/abilities/effect/WebwalkerService level (Lorg/bukkit/entity/Player;)I
L71:    istore 4
L73:    iload 4
L75:    ifgt L104
L78:    aload_0
L79:    getfield Field com/season/abilities/effect/WebwalkerService boosted Ljava/util/Set;
L82:    aload_3
L83:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L88:    invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L93:    ifeq L14
L96:    aload_0
L97:    aload_3
L98:    invokevirtual Method com/season/abilities/effect/WebwalkerService clearWeaving (Lorg/bukkit/entity/Player;)V
L101:   goto L14

        .stack append Integer
L104:   aload_3
L105:   invokestatic Method com/season/abilities/effect/WebwalkerService inCobweb (Lorg/bukkit/entity/Player;)Z
L108:   ifeq L133
L111:   aload_3
L112:   invokeinterface InterfaceMethod org/bukkit/entity/Player isFlying ()Z 1
L117:   ifne L133
L120:   aload_3
L121:   invokeinterface InterfaceMethod org/bukkit/entity/Player isInsideVehicle ()Z 1
L126:   ifne L133
L129:   iconst_1
L130:   goto L134

        .stack same
L133:   iconst_0

        .stack stack_1 Integer
L134:   istore 5
L136:   iload 5
L138:   ifeq L163
L141:   aload_0
L142:   getfield Field com/season/abilities/effect/WebwalkerService lastInWeb Ljava/util/Map;
L145:   aload_3
L146:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L151:   invokestatic Method java/lang/System currentTimeMillis ()J
L154:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L157:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L162:   pop

        .stack append Integer
L163:   iload_1
L164:   ifne L172
L167:   iload 5
L169:   ifeq L183

        .stack same
L172:   aload_0
L173:   aload_3
L174:   iload 4
L176:   iload_1
L177:   invokevirtual Method com/season/abilities/effect/WebwalkerService giveWeaving (Lorg/bukkit/entity/Player;IZ)V
L180:   goto L206

        .stack same
L183:   aload_0
L184:   getfield Field com/season/abilities/effect/WebwalkerService boosted Ljava/util/Set;
L187:   aload_3
L188:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L193:   invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L198:   ifeq L206
L201:   aload_0
L202:   aload_3
L203:   invokevirtual Method com/season/abilities/effect/WebwalkerService clearWeaving (Lorg/bukkit/entity/Player;)V

        .stack same
L206:   iload 5
L208:   ifeq L224
L211:   aload_3
L212:   invokeinterface InterfaceMethod org/bukkit/entity/Player isOnGround ()Z 1
L217:   ifeq L224
L220:   iconst_1
L221:   goto L225

        .stack same
L224:   iconst_0

        .stack stack_1 Integer
L225:   istore 6
L227:   aload_0
L228:   aload_3
L229:   iload 6
L231:   ifeq L239
L234:   iload 4
L236:   goto L240

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Integer Object java/util/Iterator Object org/bukkit/entity/Player Integer Integer Integer
            stack Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player
        .end stack
L239:   iconst_0

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Integer Object java/util/Iterator Object org/bukkit/entity/Player Integer Integer Integer
            stack Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Integer
        .end stack
L240:   invokevirtual Method com/season/abilities/effect/WebwalkerService setGroundBoost (Lorg/bukkit/entity/Player;I)V
L243:   iload 5
L245:   ifeq L263
L248:   iload 4
L250:   iconst_1
L251:   if_icmplt L263
L254:   aload_0
L255:   aload_3
L256:   iload 4
L258:   iload 6
L260:   invokevirtual Method com/season/abilities/effect/WebwalkerService push (Lorg/bukkit/entity/Player;IZ)V

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Integer Object java/util/Iterator
            stack
        .end stack
L263:   goto L14

        .stack chop 1
L266:   return
L267:   
        .linenumbertable
            L0 215
            L5 216
            L33 217
            L38 218
            L52 219
            L66 220
            L73 221
            L78 222
            L96 223
            L104 227
            L136 228
            L141 229
            L163 235
            L172 236
            L183 237
            L201 238
            L206 243
            L227 244
            L243 245
            L254 246
            L263 248
            L266 249
        .end linenumbertable
    .end code
.end method

.method private giveWeaving : (Lorg/bukkit/entity/Player;IZ)V
    .code stack 9 locals 8
L0:     aload_1
L1:     getstatic Field org/bukkit/potion/PotionEffectType WEAVING Lorg/bukkit/potion/PotionEffectType;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Lorg/bukkit/potion/PotionEffect; 2
L9:     astore 4
L11:    aload_0
L12:    getfield Field com/season/abilities/effect/WebwalkerService boosted Ljava/util/Set;
L15:    aload_1
L16:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L21:    invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L26:    istore 5
L28:    aload 4
L30:    ifnull L39
L33:    iload 5
L35:    ifne L39
L38:    return

        .stack append Object org/bukkit/potion/PotionEffect Integer
L39:    iload_3
L40:    ifeq L49
L43:    iload_2
L44:    iconst_1
L45:    isub
L46:    goto L50

        .stack same
L49:    iconst_0

        .stack stack_1 Integer
L50:    istore 6
L52:    iload_3
L53:    ifeq L60
L56:    iconst_m1
L57:    goto L62

        .stack append Integer
L60:    bipush 10

        .stack stack_1 Integer
L62:    istore 7
L64:    aload 4
L66:    ifnull L113
L69:    aload 4
L71:    invokevirtual Method org/bukkit/potion/PotionEffect getAmplifier ()I
L74:    iload 6
L76:    if_icmpne L113
L79:    aload 4
L81:    invokevirtual Method org/bukkit/potion/PotionEffect hasIcon ()Z
L84:    iload_3
L85:    if_icmpne L113
L88:    iload_3
L89:    ifeq L103
L92:    aload 4
L94:    invokevirtual Method org/bukkit/potion/PotionEffect isInfinite ()Z
L97:    ifeq L113
L100:   goto L112

        .stack append Integer
L103:   aload 4
L105:   invokevirtual Method org/bukkit/potion/PotionEffect getDuration ()I
L108:   iconst_5
L109:   if_icmple L113

        .stack same
L112:   return

        .stack same
L113:   aload_1
L114:   new org/bukkit/potion/PotionEffect
L117:   dup
L118:   getstatic Field org/bukkit/potion/PotionEffectType WEAVING Lorg/bukkit/potion/PotionEffectType;
L121:   iload 7
L123:   iload 6
L125:   iconst_1
L126:   iconst_0
L127:   iload_3
L128:   invokespecial Method org/bukkit/potion/PotionEffect <init> (Lorg/bukkit/potion/PotionEffectType;IIZZZ)V
L131:   invokeinterface InterfaceMethod org/bukkit/entity/Player addPotionEffect (Lorg/bukkit/potion/PotionEffect;)Z 2
L136:   pop
L137:   aload_0
L138:   getfield Field com/season/abilities/effect/WebwalkerService boosted Ljava/util/Set;
L141:   aload_1
L142:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L147:   invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L152:   pop
L153:   return
L154:   
        .linenumbertable
            L0 252
            L11 253
            L28 254
            L38 255
            L39 257
            L52 258
            L64 259
            L94 260
            L112 261
            L113 263
            L137 264
            L153 265
        .end linenumbertable
    .end code
.end method

.method private setGroundBoost : (Lorg/bukkit/entity/Player;I)V
    .code stack 7 locals 7
L0:     aload_1
L1:     getstatic Field org/bukkit/attribute/Attribute MOVEMENT_SPEED Lorg/bukkit/attribute/Attribute;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L9:     astore_3
L10:    aload_3
L11:    ifnonnull L15
L14:    return

        .stack append Object org/bukkit/attribute/AttributeInstance
L15:    dconst_0
L16:    dstore 4
L18:    iload_2
L19:    ifle L90
L22:    aload_0
L23:    invokevirtual Method com/season/abilities/effect/WebwalkerService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L26:    iload_2
L27:    invokedynamic [_482]
L32:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L37:    astore 6
L39:    aload 6
L41:    ifnonnull L60
L44:    iload_2
L45:    iconst_2
L46:    if_icmplt L54
L49:    bipush 93
L51:    goto L56

        .stack append Double Object org/bukkit/configuration/ConfigurationSection
L54:    bipush 76

        .stack stack_1 Integer
L56:    i2d
L57:    goto L84

        .stack same
L60:    aload 6
L62:    ldc_w "ground-bonus"
L65:    iload_2
L66:    iconst_2
L67:    if_icmplt L76
L70:    ldc2_w 9.3e1
L73:    goto L79

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Integer Object org/bukkit/attribute/AttributeInstance Double Object org/bukkit/configuration/ConfigurationSection
            stack Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
        .end stack
L76:    ldc2_w 7.6e1

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Integer Object org/bukkit/attribute/AttributeInstance Double Object org/bukkit/configuration/ConfigurationSection
            stack Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Double
        .end stack
L79:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L84:    ldc2_w 1e2
L87:    ddiv
L88:    dstore 4

        .stack chop 1
L90:    aload_3
L91:    aload_0
L92:    getfield Field com/season/abilities/effect/WebwalkerService speedKey Lorg/bukkit/NamespacedKey;
L95:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getModifier (Lnet/kyori/adventure/key/Key;)Lorg/bukkit/attribute/AttributeModifier; 2
L100:   astore 6
L102:   dload 4
L104:   dconst_0
L105:   dcmpg
L106:   ifgt L125
L109:   aload 6
L111:   ifnull L124
L114:   aload_3
L115:   aload_0
L116:   getfield Field com/season/abilities/effect/WebwalkerService speedKey Lorg/bukkit/NamespacedKey;
L119:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack append Object org/bukkit/attribute/AttributeModifier
L124:   return

        .stack same
L125:   aload 6
L127:   ifnull L149
L130:   aload 6
L132:   invokevirtual Method org/bukkit/attribute/AttributeModifier getAmount ()D
L135:   dload 4
L137:   dsub
L138:   invokestatic Method java/lang/Math abs (D)D
L141:   ldc2_w 1e-6
L144:   dcmpg
L145:   ifge L149
L148:   return

        .stack same
L149:   aload 6
L151:   ifnull L164
L154:   aload_3
L155:   aload_0
L156:   getfield Field com/season/abilities/effect/WebwalkerService speedKey Lorg/bukkit/NamespacedKey;
L159:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack same
L164:   aload_3
L165:   new org/bukkit/attribute/AttributeModifier
L168:   dup
L169:   aload_0
L170:   getfield Field com/season/abilities/effect/WebwalkerService speedKey Lorg/bukkit/NamespacedKey;
L173:   dload 4
L175:   getstatic Field org/bukkit/attribute/AttributeModifier$Operation MULTIPLY_SCALAR_1 Lorg/bukkit/attribute/AttributeModifier$Operation;
L178:   invokespecial Method org/bukkit/attribute/AttributeModifier <init> (Lorg/bukkit/NamespacedKey;DLorg/bukkit/attribute/AttributeModifier$Operation;)V
L181:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance addTransientModifier (Lorg/bukkit/attribute/AttributeModifier;)V 2
L186:   return
L187:   
        .linenumbertable
            L0 271
            L10 272
            L15 273
            L18 274
            L22 275
            L39 276
            L90 278
            L102 279
            L125 280
            L149 281
            L164 282
            L186 284
        .end linenumbertable
    .end code
.end method

.method private push : (Lorg/bukkit/entity/Player;IZ)V
    .code stack 9 locals 27
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/effect/WebwalkerService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     iload_2
L5:     invokedynamic [_482]
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L15:    astore 4
L17:    aload 4
L19:    ifnonnull L39
L22:    iload_2
L23:    iconst_2
L24:    if_icmplt L33
L27:    ldc2_w 1.32e-1
L30:    goto L52

        .stack append Object org/bukkit/configuration/ConfigurationSection
L33:    ldc2_w 1.2e-1
L36:    goto L52

        .stack same
L39:    aload 4
L41:    ldc_w "speed"
L44:    ldc2_w 1.2e-1
L47:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L52:    dstore 5
L54:    aload 4
L56:    ifnonnull L76
L59:    iload_2
L60:    iconst_2
L61:    if_icmplt L70
L64:    ldc2_w 6.6e-2
L67:    goto L89

        .stack append Double
L70:    ldc2_w 6e-2
L73:    goto L89

        .stack same
L76:    aload 4
L78:    ldc_w "vertical"
L81:    ldc2_w 6e-2
L84:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L89:    dstore 7
L91:    aload_1
L92:    invokeinterface InterfaceMethod org/bukkit/entity/Player getCurrentInput ()Lorg/bukkit/Input; 1
L97:    astore 9
L99:    aload 9
L101:   invokeinterface InterfaceMethod org/bukkit/Input isForward ()Z 1
L106:   ifeq L113
L109:   iconst_1
L110:   goto L114

        .stack append Double Object org/bukkit/Input
L113:   iconst_0

        .stack stack_1 Integer
L114:   aload 9
L116:   invokeinterface InterfaceMethod org/bukkit/Input isBackward ()Z 1
L121:   ifeq L128
L124:   iconst_1
L125:   goto L129

        .stack stack_1 Integer
L128:   iconst_0

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Integer Integer Object org/bukkit/configuration/ConfigurationSection Double Double Object org/bukkit/Input
            stack Integer Integer
        .end stack
L129:   isub
L130:   i2d
L131:   dstore 10
L133:   aload 9
L135:   invokeinterface InterfaceMethod org/bukkit/Input isLeft ()Z 1
L140:   ifeq L147
L143:   iconst_1
L144:   goto L148

        .stack append Double
L147:   iconst_0

        .stack stack_1 Integer
L148:   aload 9
L150:   invokeinterface InterfaceMethod org/bukkit/Input isRight ()Z 1
L155:   ifeq L162
L158:   iconst_1
L159:   goto L163

        .stack stack_1 Integer
L162:   iconst_0

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Integer Integer Object org/bukkit/configuration/ConfigurationSection Double Double Object org/bukkit/Input Double
            stack Integer Integer
        .end stack
L163:   isub
L164:   i2d
L165:   dstore 12
L167:   aload 9
L169:   invokeinterface InterfaceMethod org/bukkit/Input isJump ()Z 1
L174:   ifeq L181
L177:   dconst_1
L178:   goto L197

        .stack append Double
L181:   aload 9
L183:   invokeinterface InterfaceMethod org/bukkit/Input isSneak ()Z 1
L188:   ifeq L195
L191:   iconst_m1
L192:   goto L196

        .stack same
L195:   iconst_0

        .stack stack_1 Integer
L196:   i2d

        .stack stack_1 Double
L197:   dstore 14
L199:   iload_3
L200:   ifeq L211
L203:   dload 14
L205:   dconst_0
L206:   dcmpg
L207:   ifgt L211
L210:   return

        .stack append Double
L211:   dload 10
L213:   dconst_0
L214:   dcmpl
L215:   ifne L269
L218:   dload 12
L220:   dconst_0
L221:   dcmpl
L222:   ifne L269
L225:   dload 14
L227:   dconst_0
L228:   dcmpl
L229:   ifne L269
L232:   aload_1
L233:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L238:   invokevirtual Method org/bukkit/Location clone ()Lorg/bukkit/Location;
L241:   dconst_0
L242:   ldc2_w -5e-2
L245:   dconst_0
L246:   invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L249:   invokevirtual Method org/bukkit/Location getBlock ()Lorg/bukkit/block/Block;
L252:   invokeinterface InterfaceMethod org/bukkit/block/Block getType ()Lorg/bukkit/Material; 1
L257:   invokevirtual Method org/bukkit/Material isSolid ()Z
L260:   ifeq L264
L263:   return

        .stack same
L264:   ldc2_w -1e0
L267:   dstore 14

        .stack same
L269:   aload_1
L270:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L275:   invokevirtual Method org/bukkit/Location getYaw ()F
L278:   f2d
L279:   invokestatic Method java/lang/Math toRadians (D)D
L282:   dstore 16
L284:   dload 16
L286:   invokestatic Method java/lang/Math sin (D)D
L289:   dneg
L290:   dload 10
L292:   dmul
L293:   dload 16
L295:   invokestatic Method java/lang/Math cos (D)D
L298:   dload 12
L300:   dmul
L301:   dadd
L302:   dstore 18
L304:   dload 16
L306:   invokestatic Method java/lang/Math cos (D)D
L309:   dload 10
L311:   dmul
L312:   dload 16
L314:   invokestatic Method java/lang/Math sin (D)D
L317:   dload 12
L319:   dmul
L320:   dadd
L321:   dstore 20
L323:   dload 18
L325:   dload 18
L327:   dmul
L328:   dload 20
L330:   dload 20
L332:   dmul
L333:   dadd
L334:   invokestatic Method java/lang/Math sqrt (D)D
L337:   dstore 22
L339:   dload 22
L341:   dconst_0
L342:   dcmpl
L343:   ifle L400
L346:   dload 18
L348:   dload 22
L350:   ddiv
L351:   dload 5
L353:   dmul
L354:   ldc2_w 5e-1
L357:   ddiv
L358:   dstore 18
L360:   dload 20
L362:   dload 22
L364:   ddiv
L365:   dload 5
L367:   dmul
L368:   ldc2_w 5e-1
L371:   ddiv
L372:   dstore 20
L374:   aload 9
L376:   invokeinterface InterfaceMethod org/bukkit/Input isSprint ()Z 1
L381:   ifeq L400
L384:   dload 18
L386:   ldc2_w 1.15e0
L389:   dmul
L390:   dstore 18
L392:   dload 20
L394:   ldc2_w 1.15e0
L397:   dmul
L398:   dstore 20

        .stack full
            locals Object com/season/abilities/effect/WebwalkerService Object org/bukkit/entity/Player Integer Integer Object org/bukkit/configuration/ConfigurationSection Double Double Object org/bukkit/Input Double Double Double Double Double Double Double
            stack
        .end stack
L400:   dload 14
L402:   dload 7
L404:   dmul
L405:   ldc2_w 2.5e-1
L408:   ddiv
L409:   dstore 24
L411:   iload_3
L412:   ifeq L449
L415:   aload_1
L416:   invokeinterface InterfaceMethod org/bukkit/entity/Player getVelocity ()Lorg/bukkit/util/Vector; 1
L421:   astore 26
L423:   aload_1
L424:   new org/bukkit/util/Vector
L427:   dup
L428:   aload 26
L430:   invokevirtual Method org/bukkit/util/Vector getX ()D
L433:   dload 24
L435:   aload 26
L437:   invokevirtual Method org/bukkit/util/Vector getZ ()D
L440:   invokespecial Method org/bukkit/util/Vector <init> (DDD)V
L443:   invokeinterface InterfaceMethod org/bukkit/entity/Player setVelocity (Lorg/bukkit/util/Vector;)V 2
L448:   return

        .stack append Double
L449:   aload_1
L450:   new org/bukkit/util/Vector
L453:   dup
L454:   dload 18
L456:   dload 24
L458:   dload 20
L460:   invokespecial Method org/bukkit/util/Vector <init> (DDD)V
L463:   invokeinterface InterfaceMethod org/bukkit/entity/Player setVelocity (Lorg/bukkit/util/Vector;)V 2
L468:   return
L469:   
        .linenumbertable
            L0 287
            L17 288
            L54 289
            L91 291
            L99 292
            L133 293
            L167 294
            L199 295
            L210 296
            L211 298
            L232 299
            L263 300
            L264 302
            L269 305
            L284 306
            L304 307
            L323 308
            L339 309
            L346 310
            L360 311
            L374 312
            L384 313
            L392 314
            L400 317
            L411 318
            L415 319
            L423 320
            L448 321
            L449 323
            L468 324
        .end linenumbertable
    .end code
.end method

.method private static inCobweb : (Lorg/bukkit/entity/Player;)Z
    .code stack 4 locals 12
L0:     aload_0
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getBoundingBox ()Lorg/bukkit/util/BoundingBox; 1
L6:     ldc2_w 5e-2
L9:     invokevirtual Method org/bukkit/util/BoundingBox expand (D)Lorg/bukkit/util/BoundingBox;
L12:    astore_1
L13:    aload_0
L14:    invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L19:    astore_2
L20:    aload_1
L21:    invokevirtual Method org/bukkit/util/BoundingBox getMinX ()D
L24:    invokestatic Method java/lang/Math floor (D)D
L27:    d2i
L28:    istore_3
L29:    aload_1
L30:    invokevirtual Method org/bukkit/util/BoundingBox getMaxX ()D
L33:    invokestatic Method java/lang/Math floor (D)D
L36:    d2i
L37:    istore 4
L39:    aload_1
L40:    invokevirtual Method org/bukkit/util/BoundingBox getMinY ()D
L43:    invokestatic Method java/lang/Math floor (D)D
L46:    d2i
L47:    istore 5
L49:    aload_1
L50:    invokevirtual Method org/bukkit/util/BoundingBox getMaxY ()D
L53:    invokestatic Method java/lang/Math floor (D)D
L56:    d2i
L57:    istore 6
L59:    aload_1
L60:    invokevirtual Method org/bukkit/util/BoundingBox getMinZ ()D
L63:    invokestatic Method java/lang/Math floor (D)D
L66:    d2i
L67:    istore 7
L69:    aload_1
L70:    invokevirtual Method org/bukkit/util/BoundingBox getMaxZ ()D
L73:    invokestatic Method java/lang/Math floor (D)D
L76:    d2i
L77:    istore 8
L79:    iload_3
L80:    istore 9

        .stack full
            locals Object org/bukkit/entity/Player Object org/bukkit/util/BoundingBox Object org/bukkit/World Integer Integer Integer Integer Integer Integer Integer
            stack
        .end stack
L82:    iload 9
L84:    iload 4
L86:    if_icmpgt L154
L89:    iload 5
L91:    istore 10

        .stack append Integer
L93:    iload 10
L95:    iload 6
L97:    if_icmpgt L148
L100:   iload 7
L102:   istore 11

        .stack append Integer
L104:   iload 11
L106:   iload 8
L108:   if_icmpgt L142
L111:   aload_2
L112:   iload 9
L114:   iload 10
L116:   iload 11
L118:   invokeinterface InterfaceMethod org/bukkit/World getBlockAt (III)Lorg/bukkit/block/Block; 4
L123:   invokeinterface InterfaceMethod org/bukkit/block/Block getType ()Lorg/bukkit/Material; 1
L128:   getstatic Field org/bukkit/Material COBWEB Lorg/bukkit/Material;
L131:   if_acmpne L136
L134:   iconst_1
L135:   ireturn

        .stack same
L136:   iinc 11 1
L139:   goto L104

        .stack chop 1
L142:   iinc 10 1
L145:   goto L93

        .stack chop 1
L148:   iinc 9 1
L151:   goto L82

        .stack chop 1
L154:   iconst_0
L155:   ireturn
L156:   
        .linenumbertable
            L0 331
            L13 332
            L20 333
            L29 334
            L39 335
            L49 336
            L59 337
            L69 338
            L79 339
            L89 340
            L100 341
            L111 342
            L134 343
            L136 341
            L142 340
            L148 339
            L154 348
        .end linenumbertable
    .end code
.end method

.method private clearWeaving : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/effect/WebwalkerService boosted Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L15:    ifeq L27
L18:    aload_1
L19:    getstatic Field org/bukkit/potion/PotionEffectType WEAVING Lorg/bukkit/potion/PotionEffectType;
L22:    invokeinterface InterfaceMethod org/bukkit/entity/Player removePotionEffect (Lorg/bukkit/potion/PotionEffectType;)V 2

        .stack same
L27:    return
L28:    
        .linenumbertable
            L0 353
            L18 354
            L27 356
        .end linenumbertable
    .end code
.end method

.method public onLethalDamage : (Lorg/bukkit/event/entity/EntityDamageEvent;)V
    .code stack 4 locals 4
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/entity/EntityDamageEvent getEntity ()Lorg/bukkit/entity/Entity;
L4:     astore_3
L5:     aload_3
L6:     instanceof org/bukkit/entity/Player
L9:     ifeq L56
L12:    aload_3
L13:    checkcast org/bukkit/entity/Player
L16:    astore_2
L17:    aload_0
L18:    getfield Field com/season/abilities/effect/WebwalkerService boosted Ljava/util/Set;
L21:    aload_2
L22:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L27:    invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L32:    ifeq L56
L35:    aload_2
L36:    invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L41:    aload_1
L42:    invokevirtual Method org/bukkit/event/entity/EntityDamageEvent getFinalDamage ()D
L45:    dsub
L46:    dconst_0
L47:    dcmpg
L48:    ifgt L56
L51:    aload_0
L52:    aload_2
L53:    invokevirtual Method com/season/abilities/effect/WebwalkerService clearWeaving (Lorg/bukkit/entity/Player;)V

        .stack same
L56:    return
L57:    
        .linenumbertable
            L0 361
            L36 362
            L51 363
            L56 365
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method public onQuit : (Lorg/bukkit/event/player/PlayerQuitEvent;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/effect/WebwalkerService timed Ljava/util/Map;
L4:     aload_1
L5:     invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L8:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L13:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L18:    pop
L19:    aload_0
L20:    getfield Field com/season/abilities/effect/WebwalkerService lastInWeb Ljava/util/Map;
L23:    aload_1
L24:    invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L27:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L32:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L37:    pop
L38:    aload_0
L39:    getfield Field com/season/abilities/effect/WebwalkerService lastLava Ljava/util/Map;
L42:    aload_1
L43:    invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L46:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L51:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L56:    pop
L57:    aload_0
L58:    aload_1
L59:    invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L62:    invokevirtual Method com/season/abilities/effect/WebwalkerService clearWeaving (Lorg/bukkit/entity/Player;)V
L65:    aload_0
L66:    aload_1
L67:    invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L70:    iconst_0
L71:    invokevirtual Method com/season/abilities/effect/WebwalkerService setGroundBoost (Lorg/bukkit/entity/Player;I)V
L74:    return
L75:    
        .linenumbertable
            L0 370
            L19 371
            L38 372
            L57 373
            L65 374
            L74 375
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method
.sourcefile "WebwalkerService.java"
.nestmembers com/season/abilities/effect/WebwalkerService$Timed
.bootstrapmethods
.innerclasses
    java/util/concurrent/ConcurrentHashMap$KeySetView java/util/concurrent/ConcurrentHashMap KeySetView public static final
    org/bukkit/attribute/AttributeModifier$Operation org/bukkit/attribute/AttributeModifier Operation public static final enum
    com/season/abilities/effect/WebwalkerService$Timed com/season/abilities/effect/WebwalkerService Timed private static final
    com/season/abilities/clazz/PlayerClass$EffectSpec com/season/abilities/clazz/PlayerClass EffectSpec public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_94] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_657] MethodType ()V : run (Lcom/season/abilities/effect/WebwalkerService;)Ljava/lang/Runnable;
.const [_482] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "levels.\u0001" : makeConcatWithConstants (I)Ljava/lang/String;
.const [_657] = MethodHandle invokeVirtual Method com/season/abilities/effect/WebwalkerService tick ()V
.end class
