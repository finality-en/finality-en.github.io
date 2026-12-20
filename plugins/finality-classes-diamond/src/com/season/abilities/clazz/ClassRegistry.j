.version 65 0
.class public final super com/season/abilities/clazz/ClassRegistry
.super java/lang/Object
.field private final logger Ljava/util/logging/Logger;
.field private final classes Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;>;
.end fieldattributes
.field private customName Ljava/lang/String;
.field private root Lorg/bukkit/configuration/ConfigurationSection;

.method public <init> : (Ljava/util/logging/Logger;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/LinkedHashMap
L8:     dup
L9:     invokespecial Method java/util/LinkedHashMap <init> ()V
L12:    putfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L15:    aload_0
L16:    ldc "Webwalker"
L18:    putfield Field com/season/abilities/clazz/ClassRegistry customName Ljava/lang/String;
L21:    aload_0
L22:    aload_1
L23:    putfield Field com/season/abilities/clazz/ClassRegistry logger Ljava/util/logging/Logger;
L26:    return
L27:    
        .linenumbertable
            L0 26
            L4 24
            L15 30
            L21 27
            L26 28
        .end linenumbertable
    .end code
.end method

.method public static isCustomEffect : (Ljava/lang/String;)Z
    .code stack 3 locals 2
L0:     aload_0
L1:     ifnonnull L6
L4:     iconst_0
L5:     ireturn

        .stack same
L6:     aload_0
L7:     invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L10:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L13:    invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L16:    bipush 32
L18:    bipush 95
L20:    invokevirtual Method java/lang/String replace (CC)Ljava/lang/String;
L23:    astore_1
L24:    aload_1
L25:    ldc "WEBWALKER"
L27:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L30:    ifne L51
L33:    aload_1
L34:    ldc "SEASONABILITIES:WEBWALKER"
L36:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L39:    ifne L51
L42:    aload_1
L43:    ldc "SILKSTRIDE"
L45:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L48:    ifeq L55

        .stack append Object java/lang/String
L51:    iconst_1
L52:    goto L56

        .stack same
L55:    iconst_0

        .stack stack_1 Integer
L56:    ireturn
L57:    
        .linenumbertable
            L0 34
            L4 35
            L6 37
            L24 38
            L45 39
            L56 38
        .end linenumbertable
    .end code
.end method

.method public load : (Lorg/bukkit/configuration/ConfigurationSection;)V
    .code stack 5 locals 6
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L4:     invokeinterface InterfaceMethod java/util/Map clear ()V 1
L9:     aload_1
L10:    ifnull L42
L13:    aload_0
L14:    invokestatic Method com/season/abilities/SeasonAbilitiesPlugin getInstance ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L17:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L20:    putfield Field com/season/abilities/clazz/ClassRegistry root Lorg/bukkit/configuration/ConfigurationSection;
L23:    aload_0
L24:    aload_1
L25:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getRoot ()Lorg/bukkit/configuration/Configuration; 1
L30:    ldc "webwalker.name"
L32:    ldc "Webwalker"
L34:    invokeinterface InterfaceMethod org/bukkit/configuration/Configuration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L39:    putfield Field com/season/abilities/clazz/ClassRegistry customName Ljava/lang/String;

        .stack same
L42:    aload_1
L43:    ifnonnull L56
L46:    aload_0
L47:    getfield Field com/season/abilities/clazz/ClassRegistry logger Ljava/util/logging/Logger;
L50:    ldc "No 'classes' section in config.yml \u2014 no classes are available!"
L52:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V
L55:    return

        .stack same
L56:    aload_1
L57:    iconst_0
L58:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L63:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L68:    astore_2

        .stack append Object java/util/Iterator
L69:    aload_2
L70:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L75:    ifeq L155
L78:    aload_2
L79:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L84:    checkcast java/lang/String
L87:    astore_3
L88:    aload_1
L89:    aload_3
L90:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L95:    astore 4
L97:    aload 4
L99:    ifnonnull L105
L102:   goto L69
        .catch java/lang/Exception from L105 to L129 using L132

        .stack append Object java/lang/String Object org/bukkit/configuration/ConfigurationSection
L105:   aload_0
L106:   getfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L109:   aload_3
L110:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L113:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L116:   aload_0
L117:   aload_3
L118:   aload 4
L120:   invokevirtual Method com/season/abilities/clazz/ClassRegistry parse (Ljava/lang/String;Lorg/bukkit/configuration/ConfigurationSection;)Lcom/season/abilities/clazz/PlayerClass;
L123:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L128:   pop
L129:   goto L152

        .stack stack_1 Object java/lang/Exception
L132:   astore 5
L134:   aload_0
L135:   getfield Field com/season/abilities/clazz/ClassRegistry logger Ljava/util/logging/Logger;
L138:   aload_3
L139:   aload 5
L141:   invokevirtual Method java/lang/Exception getMessage ()Ljava/lang/String;
L144:   invokedynamic [_73]
L149:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack chop 2
L152:   goto L69

        .stack chop 1
L155:   aload_0
L156:   getfield Field com/season/abilities/clazz/ClassRegistry logger Ljava/util/logging/Logger;
L159:   aload_0
L160:   getfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L163:   invokeinterface InterfaceMethod java/util/Map size ()I 1
L168:   ldc ", "
L170:   aload_0
L171:   getfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L174:   invokeinterface InterfaceMethod java/util/Map keySet ()Ljava/util/Set; 1
L179:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L182:   invokedynamic [_77]
L187:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L190:   return
L191:   
        .linenumbertable
            L0 45
            L9 46
            L13 47
            L23 48
            L42 50
            L46 51
            L55 52
            L56 54
            L88 55
            L97 56
            L102 57
            L105 60
            L129 63
            L132 61
            L134 62
            L152 64
            L155 65
            L190 66
        .end linenumbertable
    .end code
.end method

.method private parse : (Ljava/lang/String;Lorg/bukkit/configuration/ConfigurationSection;)Lcom/season/abilities/clazz/PlayerClass;
    .code stack 16 locals 23
L0:     aload_2
L1:     ldc "name"
L3:     aload_1
L4:     invokestatic Method com/season/abilities/util/Text titleCase (Ljava/lang/String;)Ljava/lang/String;
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L12:    astore_3
L13:    aload_2
L14:    ldc "color"
L16:    ldc "white"
L18:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L23:    astore 4
L25:    aload_2
L26:    ldc "aliases"
L28:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L33:    astore 5
L35:    aload_2
L36:    ldc "enabled"
L38:    iconst_1
L39:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L44:    istore 6
L46:    aload_2
L47:    ldc "permission"
L49:    ldc ""
L51:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L56:    astore 7
L58:    iconst_0
L59:    aload_2
L60:    ldc "max-players"
L62:    iconst_0
L63:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L68:    invokestatic Method java/lang/Math max (II)I
L71:    istore 8
L73:    new java/util/ArrayList
L76:    dup
L77:    invokespecial Method java/util/ArrayList <init> ()V
L80:    astore 9
L82:    aload_2
L83:    ldc "effects"
L85:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L88:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getList (Ljava/lang/String;Ljava/util/List;)Ljava/util/List; 3
L93:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L98:    astore 10

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String Object java/util/List Integer Object java/lang/String Integer Object java/util/List Object java/util/Iterator
            stack
        .end stack
L100:   aload 10
L102:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L107:   ifeq L146
L110:   aload 10
L112:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L117:   astore 11
L119:   aload_0
L120:   aload_1
L121:   aload 11
L123:   invokevirtual Method com/season/abilities/clazz/ClassRegistry parseEffect (Ljava/lang/String;Ljava/lang/Object;)Lcom/season/abilities/clazz/PlayerClass$EffectSpec;
L126:   astore 12
L128:   aload 12
L130:   ifnull L143
L133:   aload 9
L135:   aload 12
L137:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L142:   pop

        .stack same
L143:   goto L100

        .stack chop 1
L146:   aload_2
L147:   ldc "icon"
L149:   ldc "PAPER"
L151:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L156:   astore 10
L158:   aload 10
L160:   invokestatic Method org/bukkit/Material matchMaterial (Ljava/lang/String;)Lorg/bukkit/Material;
L163:   astore 11
L165:   aload 11
L167:   ifnull L178
L170:   aload 11
L172:   invokevirtual Method org/bukkit/Material isItem ()Z
L175:   ifne L198

        .stack append Object java/lang/String Object org/bukkit/Material
L178:   aload_0
L179:   getfield Field com/season/abilities/clazz/ClassRegistry logger Ljava/util/logging/Logger;
L182:   aload_1
L183:   aload 10
L185:   invokedynamic [_99]
L190:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V
L193:   getstatic Field org/bukkit/Material PAPER Lorg/bukkit/Material;
L196:   astore 11

        .stack same
L198:   aload_2
L199:   ldc "slot"
L201:   iconst_m1
L202:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L207:   istore 12
L209:   aload_2
L210:   ldc "description"
L212:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L217:   astore 13
L219:   aload_2
L220:   ldc "locked"
L222:   iconst_0
L223:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L228:   istore 14
L230:   aload_2
L231:   ldc "unlock-permission"
L233:   aload_1
L234:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L237:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L240:   invokedynamic [_101]
L245:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L250:   astore 15
L252:   aload_2
L253:   ldc "unlock-task"
L255:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isList (Ljava/lang/String;)Z 2
L260:   ifeq L274
L263:   aload_2
L264:   ldc "unlock-task"
L266:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L271:   goto L302

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String Object java/util/List Integer Object java/lang/String Integer Object java/util/List Object java/lang/String Object org/bukkit/Material Integer Object java/util/List Integer Object java/lang/String
            stack
        .end stack
L274:   aload_2
L275:   ldc "unlock-task"
L277:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L282:   ifnonnull L291
L285:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L288:   goto L302

        .stack same
L291:   aload_2
L292:   ldc "unlock-task"
L294:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L299:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;

        .stack stack_1 Object java/util/List
L302:   astore 16
L304:   new com/season/abilities/clazz/PlayerClass
L307:   dup
L308:   aload_1
L309:   aload_3
L310:   aload 4
L312:   aload 5
L314:   iload 6
L316:   aload 7
L318:   iload 8
L320:   aload 9
L322:   aload 11
L324:   iload 12
L326:   aload 13
L328:   iload 14
L330:   aload 15
L332:   aload 16
L334:   invokespecial Method com/season/abilities/clazz/PlayerClass <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;ILjava/util/List;Lorg/bukkit/Material;ILjava/util/List;ZLjava/lang/String;Ljava/util/List;)V
L337:   astore 17
L339:   aload 17
L341:   aload_2
L342:   ldc_w "special"
L345:   iconst_0
L346:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L351:   invokevirtual Method com/season/abilities/clazz/PlayerClass setSpecial (Z)V
L354:   aload 17
L356:   aload_2
L357:   ldc_w "tag"
L360:   iconst_1
L361:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection contains (Ljava/lang/String;Z)Z 3
L366:   ifeq L383
L369:   aload_2
L370:   ldc_w "tag"
L373:   ldc ""
L375:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L380:   goto L385

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String Object java/util/List Integer Object java/lang/String Integer Object java/util/List Object java/lang/String Object org/bukkit/Material Integer Object java/util/List Integer Object java/lang/String Object java/util/List Object com/season/abilities/clazz/PlayerClass
            stack Object com/season/abilities/clazz/PlayerClass
        .end stack
L383:   ldc ""

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String Object java/util/List Integer Object java/lang/String Integer Object java/util/List Object java/lang/String Object org/bukkit/Material Integer Object java/util/List Integer Object java/lang/String Object java/util/List Object com/season/abilities/clazz/PlayerClass
            stack Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L385:   invokevirtual Method com/season/abilities/clazz/PlayerClass setTag (Ljava/lang/String;)V
L388:   aload 17
L390:   aload_2
L391:   ldc_w "symbol"
L394:   iconst_1
L395:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection contains (Ljava/lang/String;Z)Z 3
L400:   ifeq L417
L403:   aload_2
L404:   ldc_w "symbol"
L407:   ldc ""
L409:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L414:   goto L419

        .stack stack_1 Object com/season/abilities/clazz/PlayerClass
L417:   ldc ""

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String Object java/util/List Integer Object java/lang/String Integer Object java/util/List Object java/lang/String Object org/bukkit/Material Integer Object java/util/List Integer Object java/lang/String Object java/util/List Object com/season/abilities/clazz/PlayerClass
            stack Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L419:   invokevirtual Method com/season/abilities/clazz/PlayerClass setSymbol (Ljava/lang/String;)V
L422:   aload_2
L423:   ldc_w "upgrade"
L426:   iconst_1
L427:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection contains (Ljava/lang/String;Z)Z 3
L432:   ifeq L447
L435:   aload_2
L436:   ldc_w "upgrade"
L439:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L444:   goto L448

        .stack same
L447:   aconst_null

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L448:   astore 18
L450:   aload 18
L452:   ifnull L545
L455:   new java/util/ArrayList
L458:   dup
L459:   invokespecial Method java/util/ArrayList <init> ()V
L462:   astore 19
L464:   aload 18
L466:   ldc "effects"
L468:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L471:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getList (Ljava/lang/String;Ljava/util/List;)Ljava/util/List; 3
L476:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L481:   astore 20

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/Iterator
L483:   aload 20
L485:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L490:   ifeq L529
L493:   aload 20
L495:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L500:   astore 21
L502:   aload_0
L503:   aload_1
L504:   aload 21
L506:   invokevirtual Method com/season/abilities/clazz/ClassRegistry parseEffect (Ljava/lang/String;Ljava/lang/Object;)Lcom/season/abilities/clazz/PlayerClass$EffectSpec;
L509:   astore 22
L511:   aload 22
L513:   ifnull L526
L516:   aload 19
L518:   aload 22
L520:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L525:   pop

        .stack same
L526:   goto L483

        .stack chop 1
L529:   aload 17
L531:   aload 19
L533:   aload 18
L535:   ldc "description"
L537:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L542:   invokevirtual Method com/season/abilities/clazz/PlayerClass setUpgrade (Ljava/util/List;Ljava/util/List;)V

        .stack chop 1
L545:   aload 17
L547:   aload_2
L548:   ldc_w "rarity"
L551:   ldc_w "common"
L554:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L559:   invokevirtual Method com/season/abilities/clazz/PlayerClass setRarity (Ljava/lang/String;)V
L562:   aload 17
L564:   areturn
L565:   
        .linenumbertable
            L0 69
            L13 70
            L25 71
            L35 72
            L46 73
            L58 74
            L73 76
            L82 77
            L119 78
            L128 79
            L133 80
            L143 82
            L146 84
            L158 85
            L165 86
            L178 87
            L193 88
            L198 90
            L209 91
            L219 92
            L230 93
            L252 94
            L274 95
            L304 96
            L339 98
            L354 99
            L388 100
            L422 101
            L450 102
            L455 103
            L464 104
            L502 105
            L511 106
            L516 107
            L526 109
            L529 110
            L545 112
            L562 113
        .end linenumbertable
    .end code
.end method

.method private parseEffect : (Ljava/lang/String;Ljava/lang/Object;)Lcom/season/abilities/clazz/PlayerClass$EffectSpec;
    .code stack 8 locals 12
L0:     iconst_1
L1:     istore 4
L3:     aconst_null
L4:     astore 5
L6:     aconst_null
L7:     astore 6
L9:     aload_2
L10:    instanceof java/util/Map
L13:    ifeq L139
L16:    aload_2
L17:    checkcast java/util/Map
L20:    astore 7
L22:    aload 7
L24:    ldc_w "type"
L27:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L32:    astore 8
L34:    aload 8
L36:    ifnonnull L43
L39:    aconst_null
L40:    goto L48

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object java/lang/Object Top Integer Object java/lang/String Object java/lang/String Object java/util/Map Object java/lang/Object
            stack
        .end stack
L43:    aload 8
L45:    invokevirtual Method java/lang/Object toString ()Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L48:    astore_3
L49:    aload 7
L51:    ldc_w "value"
L54:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L59:    astore 9
L61:    aload 9
L63:    ifnonnull L70
L66:    aconst_null
L67:    goto L75

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object java/lang/Object Object java/lang/String Integer Object java/lang/String Object java/lang/String Object java/util/Map Object java/lang/Object Object java/lang/Object
            stack
        .end stack
L70:    aload 9
L72:    invokevirtual Method java/lang/Object toString ()Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L75:    astore 6
L77:    aload 7
L79:    ldc_w "level"
L82:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L87:    astore 10
L89:    aload 10
L91:    ifnull L109
        .catch java/lang/NumberFormatException from L94 to L104 using L107
L94:    aload 10
L96:    invokevirtual Method java/lang/Object toString ()Ljava/lang/String;
L99:    invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L102:   istore 4
L104:   goto L109

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object java/lang/Object Object java/lang/String Integer Object java/lang/String Object java/lang/String Object java/util/Map Object java/lang/Object Object java/lang/Object Object java/lang/Object
            stack Object java/lang/NumberFormatException
        .end stack
L107:   astore 11

        .stack same
L109:   aload 7
L111:   ldc "name"
L113:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L118:   astore 11
L120:   aload 11
L122:   ifnonnull L129
L125:   aconst_null
L126:   goto L134

        .stack append Object java/lang/Object
L129:   aload 11
L131:   invokevirtual Method java/lang/Object toString ()Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L134:   astore 5
L136:   goto L268

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object java/lang/Object Top Integer Object java/lang/String Object java/lang/String
            stack
        .end stack
L139:   aload_2
L140:   ifnull L266
L143:   aload_2
L144:   invokevirtual Method java/lang/Object toString ()Ljava/lang/String;
L147:   astore 8
L149:   aload 8
L151:   bipush 58
L153:   invokevirtual Method java/lang/String lastIndexOf (I)I
L156:   istore 9
L158:   iload 9
L160:   ifle L218
L163:   aload 8
L165:   iload 9
L167:   iconst_1
L168:   iadd
L169:   invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L172:   ldc_w "\\d+"
L175:   invokevirtual Method java/lang/String matches (Ljava/lang/String;)Z
L178:   ifeq L218
L181:   aload 8
L183:   iconst_0
L184:   iload 9
L186:   invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L189:   astore_3
L190:   aload 8
L192:   iload 9
L194:   iconst_1
L195:   iadd
L196:   invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L199:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L202:   istore 4
L204:   aload 8
L206:   iload 9
L208:   iconst_1
L209:   iadd
L210:   invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L213:   astore 6
L215:   goto L263

        .stack append Top Object java/lang/String Integer
L218:   iload 9
L220:   ifle L260
L223:   aload 8
L225:   iconst_0
L226:   iload 9
L228:   invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L231:   invokestatic Method com/season/abilities/ability/Abilities id (Ljava/lang/String;)Ljava/lang/String;
L234:   ifnull L260
L237:   aload 8
L239:   iconst_0
L240:   iload 9
L242:   invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L245:   astore_3
L246:   aload 8
L248:   iload 9
L250:   iconst_1
L251:   iadd
L252:   invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L255:   astore 6
L257:   goto L263

        .stack same
L260:   aload 8
L262:   astore_3

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object java/lang/Object Object java/lang/String Integer Object java/lang/String Object java/lang/String
            stack
        .end stack
L263:   goto L268

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object java/lang/Object Top Integer Object java/lang/String Object java/lang/String
            stack
        .end stack
L266:   aconst_null
L267:   areturn

        .stack full
            locals Object com/season/abilities/clazz/ClassRegistry Object java/lang/String Object java/lang/Object Object java/lang/String Integer Object java/lang/String Object java/lang/String
            stack
        .end stack
L268:   aload_3
L269:   invokestatic Method com/season/abilities/ability/Abilities id (Ljava/lang/String;)Ljava/lang/String;
L272:   astore 7
L274:   aload 7
L276:   ifnull L370
L279:   aload 6
L281:   invokestatic Method com/season/abilities/ability/Abilities parseValue (Ljava/lang/String;)Ljava/lang/Double;
L284:   astore 8
L286:   aload 8
L288:   ifnonnull L322
L291:   aload 6
L293:   ifnull L312
L296:   aload_0
L297:   getfield Field com/season/abilities/clazz/ClassRegistry logger Ljava/util/logging/Logger;
L300:   aload_1
L301:   aload 6
L303:   aload_3
L304:   invokedynamic [_137]
L309:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack append Object java/lang/String Object java/lang/Double
L312:   aload 7
L314:   invokestatic Method com/season/abilities/ability/Abilities defaultValue (Ljava/lang/String;)D
L317:   invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L320:   astore 8

        .stack same
L322:   aload 5
L324:   ifnull L335
L327:   aload 5
L329:   invokevirtual Method java/lang/String isBlank ()Z
L332:   ifeq L351

        .stack same
L335:   aload 7
L337:   aload 8
L339:   invokevirtual Method java/lang/Double doubleValue ()D
L342:   aload_0
L343:   getfield Field com/season/abilities/clazz/ClassRegistry root Lorg/bukkit/configuration/ConfigurationSection;
L346:   invokestatic Method com/season/abilities/ability/Abilities label (Ljava/lang/String;DLorg/bukkit/configuration/ConfigurationSection;)Ljava/lang/String;
L349:   astore 5

        .stack same
L351:   new com/season/abilities/clazz/PlayerClass$EffectSpec
L354:   dup
L355:   aconst_null
L356:   iconst_0
L357:   aload 5
L359:   aload 7
L361:   aload 8
L363:   invokevirtual Method java/lang/Double doubleValue ()D
L366:   invokespecial Method com/season/abilities/clazz/PlayerClass$EffectSpec <init> (Lorg/bukkit/potion/PotionEffectType;ILjava/lang/String;Ljava/lang/String;D)V
L369:   areturn

        .stack chop 1
L370:   aload_3
L371:   invokestatic Method com/season/abilities/clazz/ClassRegistry isCustomEffect (Ljava/lang/String;)Z
L374:   ifeq L449
L377:   iconst_1
L378:   iconst_2
L379:   iload 4
L381:   invokestatic Method java/lang/Math min (II)I
L384:   invokestatic Method java/lang/Math max (II)I
L387:   istore 4
L389:   aload 5
L391:   ifnull L402
L394:   aload 5
L396:   invokevirtual Method java/lang/String isBlank ()Z
L399:   ifeq L431

        .stack same
L402:   iload 4
L404:   iconst_2
L405:   if_icmplt L420
L408:   aload_0
L409:   getfield Field com/season/abilities/clazz/ClassRegistry customName Ljava/lang/String;
L412:   invokedynamic [_147]
L417:   goto L429

        .stack same
L420:   aload_0
L421:   getfield Field com/season/abilities/clazz/ClassRegistry customName Ljava/lang/String;
L424:   invokedynamic [_148]

        .stack stack_1 Object java/lang/String
L429:   astore 5

        .stack same
L431:   new com/season/abilities/clazz/PlayerClass$EffectSpec
L434:   dup
L435:   aconst_null
L436:   iload 4
L438:   iconst_1
L439:   isub
L440:   aload 5
L442:   ldc_w "webwalker"
L445:   invokespecial Method com/season/abilities/clazz/PlayerClass$EffectSpec <init> (Lorg/bukkit/potion/PotionEffectType;ILjava/lang/String;Ljava/lang/String;)V
L448:   areturn

        .stack same
L449:   aload_3
L450:   invokestatic Method com/season/abilities/clazz/ClassRegistry resolveEffect (Ljava/lang/String;)Lorg/bukkit/potion/PotionEffectType;
L453:   astore 8
L455:   aload 8
L457:   ifnonnull L476
L460:   aload_0
L461:   getfield Field com/season/abilities/clazz/ClassRegistry logger Ljava/util/logging/Logger;
L464:   aload_1
L465:   aload_3
L466:   invokedynamic [_152]
L471:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V
L474:   aconst_null
L475:   areturn

        .stack append Object org/bukkit/potion/PotionEffectType
L476:   iconst_1
L477:   sipush 255
L480:   iload 4
L482:   invokestatic Method java/lang/Math min (II)I
L485:   invokestatic Method java/lang/Math max (II)I
L488:   istore 4
L490:   aload 5
L492:   ifnull L503
L495:   aload 5
L497:   invokevirtual Method java/lang/String isBlank ()Z
L500:   ifeq L526

        .stack same
L503:   aload 8
L505:   invokevirtual Method org/bukkit/potion/PotionEffectType getKey ()Lorg/bukkit/NamespacedKey;
L508:   invokevirtual Method org/bukkit/NamespacedKey getKey ()Ljava/lang/String;
L511:   invokestatic Method com/season/abilities/util/Text titleCase (Ljava/lang/String;)Ljava/lang/String;
L514:   iload 4
L516:   invokestatic Method com/season/abilities/util/Text roman (I)Ljava/lang/String;
L519:   invokedynamic [_156]
L524:   astore 5

        .stack same
L526:   new com/season/abilities/clazz/PlayerClass$EffectSpec
L529:   dup
L530:   aload 8
L532:   iload 4
L534:   iconst_1
L535:   isub
L536:   aload 5
L538:   invokespecial Method com/season/abilities/clazz/PlayerClass$EffectSpec <init> (Lorg/bukkit/potion/PotionEffectType;ILjava/lang/String;)V
L541:   areturn
L542:   
        .linenumbertable
            L0 119
            L3 120
            L6 121
            L9 122
            L22 123
            L34 124
            L49 125
            L61 126
            L77 127
            L89 128
            L94 130
            L104 133
            L107 131
            L109 135
            L120 136
            L136 137
            L143 138
            L149 139
            L158 140
            L181 141
            L190 142
            L204 143
            L218 144
            L237 145
            L246 146
            L260 148
            L263 150
            L266 151
            L268 153
            L274 154
            L279 155
            L286 156
            L291 157
            L296 158
            L312 160
            L322 162
            L335 163
            L351 165
            L370 167
            L377 168
            L389 169
            L402 170
            L431 172
            L449 175
            L455 176
            L460 177
            L474 178
            L476 180
            L490 181
            L503 182
            L526 184
        .end linenumbertable
    .end code
.end method

.method public static resolveEffect : (Ljava/lang/String;)Lorg/bukkit/potion/PotionEffectType;
    .code stack 2 locals 4
L0:     aload_0
L1:     ifnull L11
L4:     aload_0
L5:     invokevirtual Method java/lang/String isBlank ()Z
L8:     ifeq L13

        .stack same
L11:    aconst_null
L12:    areturn

        .stack same
L13:    aload_0
L14:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L17:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L20:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L23:    astore_1
L24:    aload_1
L25:    ldc_w ":"
L28:    invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L31:    ifeq L41
L34:    aload_1
L35:    invokestatic Method org/bukkit/NamespacedKey fromString (Ljava/lang/String;)Lorg/bukkit/NamespacedKey;
L38:    goto L45

        .stack append Object java/lang/String
L41:    aload_1
L42:    invokestatic Method org/bukkit/NamespacedKey minecraft (Ljava/lang/String;)Lorg/bukkit/NamespacedKey;

        .stack stack_1 Object org/bukkit/NamespacedKey
L45:    astore_2
L46:    aload_2
L47:    ifnonnull L54
L50:    aconst_null
L51:    goto L66

        .stack append Object org/bukkit/NamespacedKey
L54:    getstatic Field org/bukkit/Registry EFFECT Lorg/bukkit/Registry;
L57:    aload_2
L58:    invokeinterface InterfaceMethod org/bukkit/Registry get (Lorg/bukkit/NamespacedKey;)Lorg/bukkit/Keyed; 2
L63:    checkcast org/bukkit/potion/PotionEffectType

        .stack stack_1 Object org/bukkit/potion/PotionEffectType
L66:    astore_3
L67:    aload_3
L68:    ifnonnull L79
L71:    aload_0
L72:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L75:    invokestatic Method org/bukkit/potion/PotionEffectType getByName (Ljava/lang/String;)Lorg/bukkit/potion/PotionEffectType;
L78:    astore_3

        .stack append Object org/bukkit/potion/PotionEffectType
L79:    aload_3
L80:    areturn
L81:    
        .linenumbertable
            L0 189
            L11 190
            L13 192
            L24 193
            L46 194
            L67 195
            L71 196
            L79 198
        .end linenumbertable
    .end code
.end method

.method public all : ()Ljava/util/Collection;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L4:     invokeinterface InterfaceMethod java/util/Map values ()Ljava/util/Collection; 1
L9:     areturn
L10:    
        .linenumbertable
            L0 202
        .end linenumbertable
    .end code
    .signature ()Ljava/util/Collection<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public enabled : ()Ljava/util/List;
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L4:     invokeinterface InterfaceMethod java/util/Map values ()Ljava/util/Collection; 1
L9:     invokeinterface InterfaceMethod java/util/Collection stream ()Ljava/util/stream/Stream; 1
L14:    invokedynamic [_178]
L19:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L24:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L29:    areturn
L30:    
        .linenumbertable
            L0 206
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public enabledDefaults : ()Ljava/util/List;
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L9:     invokedynamic [_185]
L14:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L19:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L24:    areturn
L25:    
        .linenumbertable
            L0 210
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public byId : (Ljava/lang/String;)Ljava/util/Optional;
    .code stack 3 locals 3
L0:     aload_1
L1:     ifnonnull L8
L4:     invokestatic Method java/util/Optional empty ()Ljava/util/Optional;
L7:     areturn

        .stack same
L8:     aload_0
L9:     getfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L12:    aload_1
L13:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L16:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L19:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L24:    checkcast com/season/abilities/clazz/PlayerClass
L27:    astore_2
L28:    aload_2
L29:    ifnull L37
L32:    aload_2
L33:    invokestatic Method java/util/Optional of (Ljava/lang/Object;)Ljava/util/Optional;
L36:    areturn

        .stack append Object com/season/abilities/clazz/PlayerClass
L37:    aload_0
L38:    aload_1
L39:    invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L42:    areturn
L43:    
        .linenumbertable
            L0 215
            L4 216
            L8 218
            L28 219
            L32 220
            L37 222
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public resolve : (Ljava/lang/String;)Ljava/util/Optional;
    .code stack 2 locals 4
L0:     aload_1
L1:     ifnull L11
L4:     aload_1
L5:     invokevirtual Method java/lang/String isBlank ()Z
L8:     ifeq L15

        .stack same
L11:    invokestatic Method java/util/Optional empty ()Ljava/util/Optional;
L14:    areturn

        .stack same
L15:    aload_0
L16:    getfield Field com/season/abilities/clazz/ClassRegistry classes Ljava/util/Map;
L19:    invokeinterface InterfaceMethod java/util/Map values ()Ljava/util/Collection; 1
L24:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L29:    astore_2

        .stack append Object java/util/Iterator
L30:    aload_2
L31:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L36:    ifeq L65
L39:    aload_2
L40:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L45:    checkcast com/season/abilities/clazz/PlayerClass
L48:    astore_3
L49:    aload_3
L50:    aload_1
L51:    invokevirtual Method com/season/abilities/clazz/PlayerClass matches (Ljava/lang/String;)Z
L54:    ifeq L62
L57:    aload_3
L58:    invokestatic Method java/util/Optional of (Ljava/lang/Object;)Ljava/util/Optional;
L61:    areturn

        .stack same
L62:    goto L30

        .stack chop 1
L65:    invokestatic Method java/util/Optional empty ()Ljava/util/Optional;
L68:    areturn
L69:    
        .linenumbertable
            L0 227
            L11 228
            L15 230
            L49 231
            L57 232
            L62 234
            L65 235
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public idList : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     ldc_w "|"
L3:     aload_0
L4:     invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;
L7:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L12:    invokedynamic [_198]
L17:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L22:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L27:    invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L30:    areturn
L31:    
        .linenumbertable
            L0 240
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$enabledDefaults$0 : (Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 1 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L4:     ifne L11
L7:     iconst_1
L8:     goto L12

        .stack same
L11:    iconst_0

        .stack stack_1 Integer
L12:    ireturn
L13:    
        .linenumbertable
            L0 210
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassRegistry.java"
.bootstrapmethods
.innerclasses
    com/season/abilities/clazz/PlayerClass$EffectSpec com/season/abilities/clazz/PlayerClass EffectSpec public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_73] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Skipping class '\u0001': \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_77] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Loaded \u0001 class(es): \u0001" : makeConcatWithConstants (ILjava/lang/String;)Ljava/lang/String;
.const [_99] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Class '\u0001': unknown icon '\u0001', using PAPER" : makeConcatWithConstants [_308]
.const [_101] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "finality.unlock.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_137] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Class '\u0001': bad number '\u0001' for \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_147] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 II (10% faster in cobwebs)" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_148] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 I (faster in cobwebs)" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_152] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Class '\u0001': unknown effect '\u0001' (skipped)" : makeConcatWithConstants [_308]
.const [_156] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Permanent \u0001 \u0001" : makeConcatWithConstants [_308]
.const [_178] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_273] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test ()Ljava/util/function/Predicate;
.const [_185] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_256] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test ()Ljava/util/function/Predicate;
.const [_198] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_222] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_222] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
.const [_256] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassRegistry lambda$enabledDefaults$0 (Lcom/season/abilities/clazz/PlayerClass;)Z
.const [_273] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass isEnabled ()Z
.const [_308] = Utf8 (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end class
