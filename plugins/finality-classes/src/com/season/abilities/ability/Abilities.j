.version 65 0
.class public final super com/season/abilities/ability/Abilities
.super java/lang/Object
.field public static final WEAPONS Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field public static final DAMAGE Ljava/lang/String; = "damage"
.field public static final PROTECTION Ljava/lang/String; = "protection"
.field public static final MAX_HEALTH Ljava/lang/String; = "max_health"
.field public static final BERSERK Ljava/lang/String; = "berserk"
.field public static final HEALING_AURA Ljava/lang/String; = "healing_aura"
.field public static final VANISH_ON_KILL Ljava/lang/String; = "vanish_on_kill"
.field public static final THOR Ljava/lang/String; = "thor"
.field public static final BLOODLUST Ljava/lang/String; = "bloodlust"
.field public static final BACKSTAB Ljava/lang/String; = "backstab"
.field public static final BLEED Ljava/lang/String; = "bleed"
.field public static final MELEE_PROTECTION Ljava/lang/String; = "melee_protection"
.field public static final FALL_PROTECTION Ljava/lang/String; = "fall_protection"
.field public static final LAVA_SPEED Ljava/lang/String; = "lava_speed"
.field public static final WATER_SPEED Ljava/lang/String; = "water_speed"
.field public static final SANCTUARY Ljava/lang/String; = "sanctuary"
.field public static final EXECUTE Ljava/lang/String; = "execute"
.field public static final SMOKE_BOMB Ljava/lang/String; = "smoke_bomb"
.field private static final SIMPLE Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 61
            L4 62
        .end linenumbertable
    .end code
.end method

.method public static id : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 4
L0:     aload_0
L1:     ifnonnull L6
L4:     aconst_null
L5:     areturn

        .stack same
L6:     aload_0
L7:     invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L10:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L13:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L16:    bipush 32
L18:    bipush 95
L20:    invokevirtual Method java/lang/String replace (CC)Ljava/lang/String;
L23:    bipush 45
L25:    bipush 95
L27:    invokevirtual Method java/lang/String replace (CC)Ljava/lang/String;
L30:    astore_1
L31:    aload_1
L32:    ldc "finality:"
L34:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L37:    ifeq L47
L40:    aload_1
L41:    bipush 9
L43:    invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L46:    astore_1

        .stack append Object java/lang/String
L47:    aload_1
L48:    ldc "lightning"
L50:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L53:    ifeq L59
L56:    ldc "thor"
L58:    astore_1

        .stack same
L59:    getstatic Field com/season/abilities/ability/Abilities SIMPLE Ljava/util/List;
L62:    aload_1
L63:    invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L68:    ifeq L73
L71:    aload_1
L72:    areturn

        .stack same
L73:    getstatic Field com/season/abilities/ability/Abilities WEAPONS Ljava/util/List;
L76:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L81:    astore_2

        .stack append Object java/util/Iterator
L82:    aload_2
L83:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L88:    ifeq L132
L91:    aload_2
L92:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L97:    checkcast java/lang/String
L100:   astore_3
L101:   aload_1
L102:   aload_3
L103:   invokedynamic [_73]
L108:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L111:   ifne L127
L114:   aload_1
L115:   aload_3
L116:   invokedynamic [_77]
L121:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L124:   ifeq L129

        .stack append Object java/lang/String
L127:   aload_1
L128:   areturn

        .stack chop 1
L129:   goto L82

        .stack chop 1
L132:   aconst_null
L133:   areturn
L134:   
        .linenumbertable
            L0 66
            L4 67
            L6 69
            L31 70
            L40 71
            L47 73
            L56 74
            L59 76
            L71 77
            L73 79
            L101 80
            L127 81
            L129 83
            L132 84
        .end linenumbertable
    .end code
.end method

.method public static allIds : ()Ljava/util/List;
    .code stack 3 locals 3
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_0
L8:     getstatic Field com/season/abilities/ability/Abilities SIMPLE Ljava/util/List;
L11:    aload_0
L12:    invokedynamic [_81]
L17:    invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L22:    getstatic Field com/season/abilities/ability/Abilities WEAPONS Ljava/util/List;
L25:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L30:    astore_1

        .stack append Object java/util/List Object java/util/Iterator
L31:    aload_1
L32:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L37:    ifeq L91
L40:    aload_1
L41:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L46:    checkcast java/lang/String
L49:    astore_2
L50:    aload_0
L51:    aload_2
L52:    invokedynamic [_73]
L57:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L60:    invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L63:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L68:    pop
L69:    aload_0
L70:    aload_2
L71:    invokedynamic [_77]
L76:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L79:    invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L82:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L87:    pop
L88:    goto L31

        .stack chop 1
L91:    aload_0
L92:    areturn
L93:    
        .linenumbertable
            L0 89
            L8 90
            L22 91
            L50 92
            L69 93
            L88 94
            L91 95
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public static needsValue : (Ljava/lang/String;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     ldc "_damage"
L3:     invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L6:     ifne L81
L9:     aload_0
L10:    ldc "_protection"
L12:    invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L15:    ifne L81
L18:    aload_0
L19:    ldc "damage"
L21:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L24:    ifne L81
L27:    aload_0
L28:    ldc "protection"
L30:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L33:    ifne L81
L36:    aload_0
L37:    ldc "max_health"
L39:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L42:    ifne L81
L45:    aload_0
L46:    ldc "backstab"
L48:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L51:    ifne L81
L54:    aload_0
L55:    ldc "execute"
L57:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L60:    ifne L81
L63:    aload_0
L64:    ldc "lava_speed"
L66:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L69:    ifne L81
L72:    aload_0
L73:    ldc "water_speed"
L75:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L78:    ifeq L85

        .stack same_extended
L81:    iconst_1
L82:    goto L86

        .stack same
L85:    iconst_0

        .stack stack_1 Integer
L86:    ireturn
L87:    
        .linenumbertable
            L0 100
            L30 101
            L86 100
        .end linenumbertable
    .end code
.end method

.method public static defaultValue : (Ljava/lang/String;)D
    .code stack 2 locals 3
L0:     aload_0
L1:     astore_1
L2:     iconst_m1
L3:     istore_2
L4:     aload_1
L5:     invokevirtual Method java/lang/String hashCode ()I
L8:     lookupswitch
            -1319569547 : L110
            -761901528 : L124
            -218600166 : L68
            673692447 : L138
            996491671 : L82
            2121875369 : L96
            default : L149

        .stack append Object java/lang/String Integer
L68:    aload_1
L69:    ldc "berserk"
L71:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L74:    ifeq L149
L77:    iconst_0
L78:    istore_2
L79:    goto L149

        .stack same
L82:    aload_1
L83:    ldc "max_health"
L85:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L88:    ifeq L149
L91:    iconst_1
L92:    istore_2
L93:    goto L149

        .stack same
L96:    aload_1
L97:    ldc "backstab"
L99:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L102:   ifeq L149
L105:   iconst_2
L106:   istore_2
L107:   goto L149

        .stack same
L110:   aload_1
L111:   ldc "execute"
L113:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L116:   ifeq L149
L119:   iconst_3
L120:   istore_2
L121:   goto L149

        .stack same
L124:   aload_1
L125:   ldc "lava_speed"
L127:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L130:   ifeq L149
L133:   iconst_4
L134:   istore_2
L135:   goto L149

        .stack same
L138:   aload_1
L139:   ldc "water_speed"
L141:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L144:   ifeq L149
L147:   iconst_5
L148:   istore_2

        .stack same
L149:   iload_2
L150:   tableswitch 0
            L188
            L194
            L200
            L206
            L212
            L218
            default : L224

        .stack same
L188:   ldc2_w 5e-1
L191:   goto L238

        .stack same
L194:   ldc2_w -4e0
L197:   goto L238

        .stack same
L200:   ldc2_w 2e1
L203:   goto L238

        .stack same
L206:   ldc2_w 2.5e1
L209:   goto L238

        .stack same
L212:   ldc2_w 1e2
L215:   goto L238

        .stack same
L218:   ldc2_w 2e1
L221:   goto L238

        .stack same
L224:   aload_0
L225:   invokestatic Method com/season/abilities/ability/Abilities needsValue (Ljava/lang/String;)Z
L228:   ifeq L237
L231:   ldc2_w 1e1
L234:   goto L238

        .stack same
L237:   dconst_1

        .stack full
            locals Object java/lang/String
            stack Double
        .end stack
L238:   dreturn
L239:   
        .linenumbertable
            L0 106
            L188 107
            L194 108
            L200 109
            L206 110
            L212 111
            L218 112
            L224 113
            L238 106
        .end linenumbertable
    .end code
.end method

.method public static parseValue : (Ljava/lang/String;)Ljava/lang/Double;
    .code stack 3 locals 2
L0:     aload_0
L1:     ifnull L11
L4:     aload_0
L5:     invokevirtual Method java/lang/String isBlank ()Z
L8:     ifeq L13

        .stack same
L11:    aconst_null
L12:    areturn
        .catch java/lang/NumberFormatException from L13 to L37 using L38

        .stack same
L13:    aload_0
L14:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L17:    ldc "%"
L19:    ldc ""
L21:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L24:    ldc "+"
L26:    ldc ""
L28:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L31:    invokestatic Method java/lang/Double parseDouble (Ljava/lang/String;)D
L34:    invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L37:    areturn

        .stack stack_1 Object java/lang/NumberFormatException
L38:    astore_1
L39:    aconst_null
L40:    areturn
L41:    
        .linenumbertable
            L0 119
            L11 120
            L13 123
            L38 124
            L39 125
        .end linenumbertable
    .end code
.end method

.method private static num : (D)Ljava/lang/String;
    .code stack 4 locals 2
L0:     dload_0
L1:     dload_0
L2:     invokestatic Method java/lang/Math rint (D)D
L5:     dcmpl
L6:     ifne L17
L9:     dload_0
L10:    d2l
L11:    invokestatic Method java/lang/String valueOf (J)Ljava/lang/String;
L14:    goto L21

        .stack same
L17:    dload_0
L18:    invokestatic Method java/lang/String valueOf (D)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L21:    areturn
L22:    
        .linenumbertable
            L0 130
        .end linenumbertable
    .end code
.end method

.method public static hearts : (D)Ljava/lang/String;
    .code stack 4 locals 5
L0:     dload_0
L1:     invokestatic Method java/lang/Math floor (D)D
L4:     dstore_2
L5:     dload_0
L6:     dload_2
L7:     dsub
L8:     ldc2_w 5e-1
L11:    dsub
L12:    invokestatic Method java/lang/Math abs (D)D
L15:    ldc2_w 1e-2
L18:    dcmpg
L19:    ifge L26
L22:    iconst_1
L23:    goto L27

        .stack append Double
L26:    iconst_0

        .stack stack_1 Integer
L27:    istore 4
L29:    iload 4
L31:    ifeq L55
L34:    dload_2
L35:    dconst_0
L36:    dcmpl
L37:    ifne L45
L40:    ldc ""
L42:    goto L49

        .stack append Integer
L45:    dload_2
L46:    invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L49:    invokedynamic [_184]
L54:    areturn

        .stack same
L55:    dload_0
L56:    ldc2_w 1e1
L59:    dmul
L60:    invokestatic Method java/lang/Math round (D)J
L63:    l2d
L64:    ldc2_w 1e1
L67:    ddiv
L68:    invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L71:    areturn
L72:    
        .linenumbertable
            L0 135
            L5 136
            L29 137
            L34 138
            L55 140
        .end linenumbertable
    .end code
.end method

.method public static label : (Ljava/lang/String;DLorg/bukkit/configuration/ConfigurationSection;)Ljava/lang/String;
    .code stack 12 locals 19
L0:     aload_3
L1:     ifnonnull L8
L4:     aconst_null
L5:     goto L16

        .stack same
L8:     aload_3
L9:     ldc "abilities"
L11:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L16:    astore 4
L18:    aload_0
L19:    ldc "_damage"
L21:    invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L24:    ifne L36
L27:    aload_0
L28:    ldc "damage"
L30:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L33:    ifeq L90

        .stack append Object org/bukkit/configuration/ConfigurationSection
L36:    aload_0
L37:    ldc "damage"
L39:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L42:    ifeq L50
L45:    ldc "damage"
L47:    goto L63

        .stack same
L50:    aload_0
L51:    ldc "_damage"
L53:    ldc ""
L55:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L58:    invokedynamic [_197]

        .stack stack_1 Object java/lang/String
L63:    astore 5
L65:    dload_1
L66:    dconst_0
L67:    dcmpl
L68:    iflt L76
L71:    ldc "+"
L73:    goto L78

        .stack append Object java/lang/String
L76:    ldc ""

        .stack stack_1 Object java/lang/String
L78:    dload_1
L79:    invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L82:    aload 5
L84:    invokedynamic [_198]
L89:    areturn

        .stack chop 1
L90:    aload_0
L91:    ldc "melee_protection"
L93:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L96:    ifeq L109
L99:    dload_1
L100:   invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L103:   invokedynamic [_203]
L108:   areturn

        .stack same
L109:   aload_0
L110:   ldc "fall_protection"
L112:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L115:   ifeq L128
L118:   dload_1
L119:   invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L122:   invokedynamic [_206]
L127:   areturn

        .stack same
L128:   aload_0
L129:   ldc "_protection"
L131:   invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L134:   ifne L146
L137:   aload_0
L138:   ldc "protection"
L140:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L143:   ifeq L208

        .stack same
L146:   aload_0
L147:   ldc "protection"
L149:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L152:   ifeq L160
L155:   ldc ""
L157:   goto L173

        .stack same
L160:   aload_0
L161:   ldc "_protection"
L163:   ldc ""
L165:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L168:   invokedynamic [_207]

        .stack stack_1 Object java/lang/String
L173:   astore 5
L175:   dload_1
L176:   dconst_0
L177:   dcmpl
L178:   iflt L195
L181:   dload_1
L182:   invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L185:   aload 5
L187:   invokedynamic [_208]
L192:   goto L207

        .stack append Object java/lang/String
L195:   dload_1
L196:   dneg
L197:   invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L200:   aload 5
L202:   invokedynamic [_211]

        .stack stack_1 Object java/lang/String
L207:   areturn

        .stack chop 1
L208:   aload_0
L209:   astore 5
L211:   iconst_m1
L212:   istore 6
L214:   aload 5
L216:   invokevirtual Method java/lang/String hashCode ()I
L219:   lookupswitch
            -1319569547 : L462
            -1228884110 : L479
            -761901528 : L496
            -218600166 : L348
            3559255 : L396
            93822778 : L445
            109904264 : L364
            307433466 : L380
            673692447 : L513
            996491671 : L332
            1210259108 : L412
            1636198820 : L530
            2121875369 : L428
            default : L544

        .stack append Object java/lang/String Integer
L332:   aload 5
L334:   ldc "max_health"
L336:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L339:   ifeq L544
L342:   iconst_0
L343:   istore 6
L345:   goto L544

        .stack same
L348:   aload 5
L350:   ldc "berserk"
L352:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L355:   ifeq L544
L358:   iconst_1
L359:   istore 6
L361:   goto L544

        .stack same
L364:   aload 5
L366:   ldc "healing_aura"
L368:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L371:   ifeq L544
L374:   iconst_2
L375:   istore 6
L377:   goto L544

        .stack same
L380:   aload 5
L382:   ldc "vanish_on_kill"
L384:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L387:   ifeq L544
L390:   iconst_3
L391:   istore 6
L393:   goto L544

        .stack same
L396:   aload 5
L398:   ldc "thor"
L400:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L403:   ifeq L544
L406:   iconst_4
L407:   istore 6
L409:   goto L544

        .stack same
L412:   aload 5
L414:   ldc "bloodlust"
L416:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L419:   ifeq L544
L422:   iconst_5
L423:   istore 6
L425:   goto L544

        .stack same
L428:   aload 5
L430:   ldc "backstab"
L432:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L435:   ifeq L544
L438:   bipush 6
L440:   istore 6
L442:   goto L544

        .stack same
L445:   aload 5
L447:   ldc "bleed"
L449:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L452:   ifeq L544
L455:   bipush 7
L457:   istore 6
L459:   goto L544

        .stack same
L462:   aload 5
L464:   ldc "execute"
L466:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L469:   ifeq L544
L472:   bipush 8
L474:   istore 6
L476:   goto L544

        .stack same
L479:   aload 5
L481:   ldc "smoke_bomb"
L483:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L486:   ifeq L544
L489:   bipush 9
L491:   istore 6
L493:   goto L544

        .stack same
L496:   aload 5
L498:   ldc "lava_speed"
L500:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L503:   ifeq L544
L506:   bipush 10
L508:   istore 6
L510:   goto L544

        .stack same
L513:   aload 5
L515:   ldc "water_speed"
L517:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L520:   ifeq L544
L523:   bipush 11
L525:   istore 6
L527:   goto L544

        .stack same
L530:   aload 5
L532:   ldc "sanctuary"
L534:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L537:   ifeq L544
L540:   bipush 12
L542:   istore 6

        .stack same
L544:   iload 6
L546:   tableswitch 0
            L612
            L634
            L674
            L730
            L836
            L931
            L1249
            L1259
            L1393
            L1434
            L1576
            L1592
            L1602
            default : L1722

        .stack same_extended
L612:   ldc2_w 2e1
L615:   dload_1
L616:   dadd
L617:   ldc2_w 2e0
L620:   ddiv
L621:   dstore 7
L623:   dload 7
L625:   invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L628:   invokedynamic [_226]
L633:   areturn

        .stack same
L634:   aload 4
L636:   ifnonnull L645
L639:   ldc2_w 1.5e1
L642:   goto L657

        .stack same
L645:   aload 4
L647:   ldc "berserk.max-hearts"
L649:   ldc2_w 1.5e1
L652:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L657:   dstore 7
L659:   dload_1
L660:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L663:   dload 7
L665:   invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L668:   invokedynamic [_238]
L673:   areturn

        .stack same
L674:   aload 4
L676:   ifnonnull L684
L679:   bipush 6
L681:   goto L695

        .stack same
L684:   aload 4
L686:   ldc "healing-aura.radius"
L688:   bipush 6
L690:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L695:   istore 7
L697:   aload 4
L699:   ifnonnull L707
L702:   bipush 10
L704:   goto L718

        .stack append Integer
L707:   aload 4
L709:   ldc "healing-aura.every-seconds"
L711:   bipush 10
L713:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L718:   istore 8
L720:   iload 7
L722:   iload 8
L724:   invokedynamic [_247]
L729:   areturn

        .stack chop 1
L730:   aload 4
L732:   ifnonnull L739
L735:   iconst_3
L736:   goto L749

        .stack same
L739:   aload 4
L741:   ldc "vanish-on-kill.invisibility-seconds"
L743:   iconst_3
L744:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L749:   istore 7
L751:   aload 4
L753:   ifnonnull L760
L756:   iconst_3
L757:   goto L770

        .stack append Integer
L760:   aload 4
L762:   ldc "vanish-on-kill.speed-level"
L764:   iconst_3
L765:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L770:   istore 8
L772:   aload 4
L774:   ifnonnull L782
L777:   bipush 10
L779:   goto L793

        .stack append Integer
L782:   aload 4
L784:   ldc "vanish-on-kill.speed-seconds"
L786:   bipush 10
L788:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L793:   istore 9
L795:   aload 4
L797:   ifnonnull L805
L800:   bipush 40
L802:   goto L817

        .stack append Integer
L805:   aload 4
L807:   ldc_w "vanish-on-kill.cleanse-cooldown-seconds"
L810:   bipush 40
L812:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L817:   istore 10
L819:   iload 7
L821:   iload 8
L823:   invokestatic Method com/season/abilities/util/Text roman (I)Ljava/lang/String;
L826:   iload 9
L828:   iload 10
L830:   invokedynamic [_263]
L835:   areturn

        .stack chop 3
L836:   aload 4
L838:   ifnonnull L845
L841:   iconst_5
L842:   goto L856

        .stack same
L845:   aload 4
L847:   ldc_w "thor.every-hits"
L850:   iconst_5
L851:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L856:   istore 7
L858:   aload 4
L860:   ifnonnull L869
L863:   ldc2_w 4e0
L866:   goto L882

        .stack append Integer
L869:   aload 4
L871:   ldc_w "thor.true-damage"
L874:   ldc2_w 4e0
L877:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L882:   dstore 8
L884:   aload 4
L886:   ifnonnull L894
L889:   bipush 30
L891:   goto L906

        .stack append Double
L894:   aload 4
L896:   ldc_w "thor.cooldown-seconds"
L899:   bipush 30
L901:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L906:   istore 10
L908:   iload 7
L910:   dload 8
L912:   ldc2_w 2e0
L915:   ddiv
L916:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L919:   iload 10
L921:   i2d
L922:   invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L925:   invokedynamic [_274]
L930:   areturn

        .stack chop 2
L931:   aload 4
L933:   ifnonnull L941
L936:   bipush 20
L938:   goto L953

        .stack same
L941:   aload 4
L943:   ldc_w "bloodlust.damage-per-stack"
L946:   bipush 20
L948:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L953:   istore 7
L955:   aload 4
L957:   ifnonnull L964
L960:   iconst_5
L961:   goto L975

        .stack append Integer
L964:   aload 4
L966:   ldc_w "bloodlust.max-stacks"
L969:   iconst_5
L970:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L975:   istore 8
L977:   aload 4
L979:   ifnonnull L986
L982:   iconst_5
L983:   goto L997

        .stack append Integer
L986:   aload 4
L988:   ldc_w "bloodlust.attack-speed-per-kill"
L991:   iconst_5
L992:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L997:   istore 9
L999:   aload 4
L1001:  ifnonnull L1010
L1004:  ldc2_w 1e1
L1007:  goto L1023

        .stack append Integer
L1010:  aload 4
L1012:  ldc_w "bloodlust.chain.damage-per-hit"
L1015:  ldc2_w 1e1
L1018:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1023:  dstore 10
L1025:  aload 4
L1027:  ifnonnull L1034
L1030:  iconst_0
L1031:  goto L1045

        .stack append Double
L1034:  aload 4
L1036:  ldc_w "bloodlust.chain.max-hits"
L1039:  iconst_0
L1040:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1045:  istore 12
L1047:  aload 4
L1049:  ifnonnull L1057
L1052:  bipush 100
L1054:  goto L1069

        .stack append Integer
L1057:  aload 4
L1059:  ldc_w "bloodlust.max-bonus"
L1062:  bipush 100
L1064:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1069:  istore 13
L1071:  aload 4
L1073:  ifnonnull L1082
L1076:  ldc2_w 3e0
L1079:  goto L1095

        .stack append Integer
L1082:  aload 4
L1084:  ldc_w "bloodlust.chain.attack-speed-per-hit"
L1087:  ldc2_w 3e0
L1090:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1095:  dstore 14
L1097:  aload 4
L1099:  ifnonnull L1106
L1102:  iconst_2
L1103:  goto L1117

        .stack append Double
L1106:  aload 4
L1108:  ldc_w "bloodlust.chain.starts-after-hits"
L1111:  iconst_2
L1112:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1117:  iconst_1
L1118:  iadd
L1119:  istore 16
L1121:  aload 4
L1123:  ifnonnull L1131
L1126:  bipush 7
L1128:  goto L1143

        .stack append Integer
L1131:  aload 4
L1133:  ldc_w "bloodlust.chain.heavy-from-chain"
L1136:  bipush 7
L1138:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1143:  istore 17
L1145:  aload 4
L1147:  ifnonnull L1155
L1150:  bipush 15
L1152:  goto L1167

        .stack append Integer
L1155:  aload 4
L1157:  ldc_w "bloodlust.window-seconds"
L1160:  bipush 15
L1162:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1167:  istore 18
L1169:  iload 7
L1171:  iload 9
L1173:  iload 13
L1175:  iload 18
L1177:  iload 16
L1179:  dload 10
L1181:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1184:  iload 12
L1186:  ifle L1206
L1189:  dload 10
L1191:  iload 12
L1193:  i2d
L1194:  dmul
L1195:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1198:  invokedynamic [_299]
L1203:  goto L1209

        .stack full
            locals Object java/lang/String Double Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Integer Integer Integer Integer Double Integer Integer Double Integer Integer Integer
            stack Integer Integer Integer Integer Integer Object java/lang/String
        .end stack
L1206:  ldc_w "no limit"

        .stack full
            locals Object java/lang/String Double Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Integer Integer Integer Integer Double Integer Integer Double Integer Integer Integer
            stack Integer Integer Integer Integer Integer Object java/lang/String Object java/lang/String
        .end stack
L1209:  dload 14
L1211:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1214:  aload 4
L1216:  ifnonnull L1225
L1219:  ldc2_w 3e0
L1222:  goto L1238

        .stack full
            locals Object java/lang/String Double Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Integer Integer Integer Integer Double Integer Integer Double Integer Integer Integer
            stack Integer Integer Integer Integer Integer Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L1225:  aload 4
L1227:  ldc_w "bloodlust.chain.reset-seconds"
L1230:  ldc2_w 3e0
L1233:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack full
            locals Object java/lang/String Double Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Integer Integer Integer Integer Double Integer Integer Double Integer Integer Integer
            stack Integer Integer Integer Integer Integer Object java/lang/String Object java/lang/String Object java/lang/String Double
        .end stack
L1238:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1241:  iload 17
L1243:  invokedynamic [_304]
L1248:  areturn

        .stack full
            locals Object java/lang/String Double Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Integer
            stack
        .end stack
L1249:  dload_1
L1250:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1253:  invokedynamic [_307]
L1258:  areturn

        .stack same
L1259:  aload 4
L1261:  ifnonnull L1270
L1264:  ldc2_w 1.5e1
L1267:  goto L1283

        .stack same
L1270:  aload 4
L1272:  ldc_w "bleed.chance"
L1275:  ldc2_w 1.5e1
L1278:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1283:  dstore 7
L1285:  aload 4
L1287:  ifnonnull L1296
L1290:  ldc2_w 2e0
L1293:  goto L1309

        .stack append Double
L1296:  aload 4
L1298:  ldc_w "bleed.deep-wound-chance"
L1301:  ldc2_w 2e0
L1304:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1309:  dstore 9
L1311:  aload 4
L1313:  ifnonnull L1322
L1316:  ldc2_w 2e0
L1319:  goto L1335

        .stack append Double
L1322:  aload 4
L1324:  ldc_w "bleed.damage"
L1327:  ldc2_w 2e0
L1330:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1335:  dstore 11
L1337:  aload 4
L1339:  ifnonnull L1348
L1342:  ldc2_w 5e0
L1345:  goto L1361

        .stack append Double
L1348:  aload 4
L1350:  ldc_w "bleed.damage-every-seconds"
L1353:  ldc2_w 5e0
L1356:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1361:  dstore 13
L1363:  dload 7
L1365:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1368:  dload 11
L1370:  ldc2_w 2e0
L1373:  ddiv
L1374:  invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L1377:  dload 13
L1379:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1382:  dload 9
L1384:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1387:  invokedynamic [_318]
L1392:  areturn

        .stack chop 3
L1393:  aload 4
L1395:  ifnonnull L1404
L1398:  ldc2_w 3e1
L1401:  goto L1417

        .stack same
L1404:  aload 4
L1406:  ldc_w "execute.below-health-percent"
L1409:  ldc2_w 3e1
L1412:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1417:  dstore 7
L1419:  dload_1
L1420:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1423:  dload 7
L1425:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1428:  invokedynamic [_325]
L1433:  areturn

        .stack same
L1434:  aload 4
L1436:  ifnonnull L1445
L1439:  ldc2_w 4e0
L1442:  goto L1458

        .stack same
L1445:  aload 4
L1447:  ldc_w "smoke-bomb.below-hearts"
L1450:  ldc2_w 4e0
L1453:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1458:  dstore 7
L1460:  aload 4
L1462:  ifnonnull L1469
L1465:  iconst_3
L1466:  goto L1480

        .stack append Double
L1469:  aload 4
L1471:  ldc_w "smoke-bomb.invisibility-seconds"
L1474:  iconst_3
L1475:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1480:  istore 9
L1482:  aload 4
L1484:  ifnonnull L1491
L1487:  iconst_3
L1488:  goto L1502

        .stack append Integer
L1491:  aload 4
L1493:  ldc_w "smoke-bomb.speed-level"
L1496:  iconst_3
L1497:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1502:  istore 10
L1504:  aload 4
L1506:  ifnonnull L1513
L1509:  iconst_5
L1510:  goto L1524

        .stack append Integer
L1513:  aload 4
L1515:  ldc_w "smoke-bomb.speed-seconds"
L1518:  iconst_5
L1519:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1524:  istore 11
L1526:  aload 4
L1528:  ifnonnull L1536
L1531:  bipush 60
L1533:  goto L1548

        .stack append Integer
L1536:  aload 4
L1538:  ldc_w "smoke-bomb.cooldown-seconds"
L1541:  bipush 60
L1543:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1548:  istore 12
L1550:  dload 7
L1552:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1555:  iload 9
L1557:  iload 10
L1559:  invokestatic Method com/season/abilities/util/Text roman (I)Ljava/lang/String;
L1562:  iload 11
L1564:  iload 12
L1566:  i2d
L1567:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1570:  invokedynamic [_336]
L1575:  areturn

        .stack full
            locals Object java/lang/String Double Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Integer
            stack
        .end stack
L1576:  dconst_1
L1577:  dload_1
L1578:  ldc2_w 1e2
L1581:  ddiv
L1582:  dadd
L1583:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1586:  invokedynamic [_339]
L1591:  areturn

        .stack same
L1592:  dload_1
L1593:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1596:  invokedynamic [_340]
L1601:  areturn

        .stack same
L1602:  aload 4
L1604:  ifnonnull L1613
L1607:  ldc2_w 7.5e0
L1610:  goto L1626

        .stack same
L1613:  aload 4
L1615:  ldc_w "sanctuary.self-heal-multiplier"
L1618:  ldc2_w 7.5e0
L1621:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L1626:  dstore 7
L1628:  aload 4
L1630:  ifnonnull L1638
L1633:  bipush 10
L1635:  goto L1650

        .stack append Double
L1638:  aload 4
L1640:  ldc_w "sanctuary.duration-seconds"
L1643:  bipush 10
L1645:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1650:  istore 9
L1652:  aload 4
L1654:  ifnonnull L1663
L1657:  sipush 300
L1660:  goto L1676

        .stack append Integer
L1663:  aload 4
L1665:  ldc_w "sanctuary.cooldown-seconds"
L1668:  sipush 300
L1671:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1676:  bipush 60
L1678:  idiv
L1679:  istore 10
L1681:  aload 4
L1683:  ifnonnull L1691
L1686:  bipush 75
L1688:  goto L1703

        .stack append Integer
L1691:  aload 4
L1693:  ldc_w "sanctuary.damage-reduction"
L1696:  bipush 75
L1698:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L1703:  istore 11
L1705:  dload 7
L1707:  invokestatic Method com/season/abilities/ability/Abilities num (D)Ljava/lang/String;
L1710:  iload 11
L1712:  iload 9
L1714:  iload 10
L1716:  invokedynamic [_351]
L1721:  areturn

        .stack chop 3
L1722:  aload_0
L1723:  areturn
L1724:  
        .linenumbertable
            L0 145
            L18 146
            L36 147
            L65 148
            L90 150
            L99 151
            L109 153
            L118 154
            L128 156
            L146 157
            L175 158
            L208 161
            L612 163
            L623 164
            L634 167
            L659 168
            L674 172
            L697 173
            L720 174
            L730 177
            L751 178
            L772 179
            L795 180
            L819 181
            L823 183
            L835 181
            L836 187
            L858 188
            L884 189
            L908 190
            L916 191
            L922 193
            L930 190
            L931 196
            L955 197
            L977 198
            L999 199
            L1025 200
            L1047 201
            L1071 202
            L1097 203
            L1121 204
            L1145 205
            L1169 206
            L1181 209
            L1214 211
            L1248 206
            L1249 215
            L1259 218
            L1285 219
            L1311 220
            L1337 221
            L1363 222
            L1374 223
            L1384 224
            L1392 222
            L1393 227
            L1419 228
            L1434 231
            L1460 232
            L1482 233
            L1504 234
            L1526 235
            L1550 236
            L1559 237
            L1567 238
            L1575 236
            L1576 241
            L1592 244
            L1602 247
            L1628 248
            L1652 249
            L1681 250
            L1705 251
            L1722 258
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$allIds$0 : (Ljava/util/List;Ljava/lang/String;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     aload_1
L2:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L5:     invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L8:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L13:    pop
L14:    return
L15:    
        .linenumbertable
            L0 90
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 7 locals 0
L0:     ldc_w "sword"
L3:     ldc_w "axe"
L6:     ldc_w "mace"
L9:     ldc_w "spear"
L12:    ldc_w "trident"
L15:    ldc_w "bow"
L18:    ldc_w "crossbow"
L21:    invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L24:    putstatic Field com/season/abilities/ability/Abilities WEAPONS Ljava/util/List;
L27:    bipush 17
L29:    anewarray java/lang/String
L32:    dup
L33:    iconst_0
L34:    ldc "damage"
L36:    aastore
L37:    dup
L38:    iconst_1
L39:    ldc "protection"
L41:    aastore
L42:    dup
L43:    iconst_2
L44:    ldc "max_health"
L46:    aastore
L47:    dup
L48:    iconst_3
L49:    ldc "berserk"
L51:    aastore
L52:    dup
L53:    iconst_4
L54:    ldc "healing_aura"
L56:    aastore
L57:    dup
L58:    iconst_5
L59:    ldc "vanish_on_kill"
L61:    aastore
L62:    dup
L63:    bipush 6
L65:    ldc "thor"
L67:    aastore
L68:    dup
L69:    bipush 7
L71:    ldc "bloodlust"
L73:    aastore
L74:    dup
L75:    bipush 8
L77:    ldc "backstab"
L79:    aastore
L80:    dup
L81:    bipush 9
L83:    ldc "bleed"
L85:    aastore
L86:    dup
L87:    bipush 10
L89:    ldc "melee_protection"
L91:    aastore
L92:    dup
L93:    bipush 11
L95:    ldc "fall_protection"
L97:    aastore
L98:    dup
L99:    bipush 12
L101:   ldc "lava_speed"
L103:   aastore
L104:   dup
L105:   bipush 13
L107:   ldc "water_speed"
L109:   aastore
L110:   dup
L111:   bipush 14
L113:   ldc "sanctuary"
L115:   aastore
L116:   dup
L117:   bipush 15
L119:   ldc "execute"
L121:   aastore
L122:   dup
L123:   bipush 16
L125:   ldc "smoke_bomb"
L127:   aastore
L128:   invokestatic InterfaceMethod java/util/List of ([Ljava/lang/Object;)Ljava/util/List;
L131:   putstatic Field com/season/abilities/ability/Abilities SIMPLE Ljava/util/List;
L134:   return
L135:   
        .linenumbertable
            L0 37
            L27 57
        .end linenumbertable
    .end code
.end method
.sourcefile "Abilities.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_73] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001_damage" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_77] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001_protection" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_81] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_420] MethodType (Ljava/lang/String;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_184] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001\u00BD" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_197] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 damage" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_198] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001\u0001% \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_203] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001% less damage from other melee weapons" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_206] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001% less fall damage" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_207] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String " from \u0001s" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_208] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001% less damage\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_211] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001% more damage\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_226] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "Start with \u0001 hearts" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_238] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "+\u0001 heart per player kill (max \u0001 hearts)\u000ABonus hearts reset when you die" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_247] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "Heals teammates within \u0001 blocks every \u0001s" : makeConcatWithConstants (II)Ljava/lang/String;
.const [_263] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "On kill: completely invisible for \u0001s\u000AYour armour and weapon are hidden too\u000AOn kill: Speed \u0001 for \u0001s\u000AOn kill: removes bad effects, fire and bleeding (\u0001s cooldown)" : makeConcatWithConstants (ILjava/lang/String;II)Ljava/lang/String;
.const [_274] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "Every \u0001th hit (sword, axe, mace or bow): lightning\u000ALightning deals \u0001 hearts true damage\u000AA mace smash calls it instantly\u000A\u0001s cooldown between strikes" : makeConcatWithConstants (ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_299] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "max +\u0001%" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_304] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String [_454] : makeConcatWithConstants (IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
.const [_307] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "+\u0001% melee damage when hitting from behind" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_318] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "\u0001% chance per sword hit to cause bleeding\u000ABleeding: \u0001 heart every \u0001s + brief slowness\u000A\u0001% chance of a 30s deep wound" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_325] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "+\u0001% damage to players below \u0001% health" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_336] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "Smoke Bomb: drop below \u0001 hearts in a fight to vanish\u000AInvisible for \u0001s + Speed \u0001 for \u0001s\u000A\u0001s cooldown" : makeConcatWithConstants (Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;
.const [_339] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "\u0001x speed in lava (swimming up too)" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_340] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "\u0001% faster in water" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_351] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_474] String "Sneak: heal \u0001x faster and repair your armour\u000ATeammates nearby heal and repair at half\u000AWhile active: Slowness IV, \u0001% less damage dealt\u000ALasts \u0001s in total (or until healed and repaired)\u000A\u0001 minute cooldown after that" : makeConcatWithConstants (Ljava/lang/String;III)Ljava/lang/String;
.const [_420] = MethodHandle invokeStatic Method com/season/abilities/ability/Abilities lambda$allIds$0 (Ljava/util/List;Ljava/lang/String;)V
.const [_454] = Utf8 "Per kill: +\u0001% damage, +\u0001% attack speed (max +\u0001%, \u0001s)\u000AKills only count on players in full armour, once per 2 min each\u000AHit the same player \u0001 times in a row to start a chain\u000AEach chain hit: +\u0001% damage (\u0001), +\u0001% attack speed\u000AThe chain only works on that player\u000AIt breaks if they hit you back, or after \u0001s without a hit\u000AEach chain hit costs you \u00BD heart (1 heart from chain \u0001)"
.const [_474] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;
.end class
