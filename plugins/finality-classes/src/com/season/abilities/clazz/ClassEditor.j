.version 65 0
.class public final super com/season/abilities/clazz/ClassEditor
.super java/lang/Object
.field public static final FIELDS Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/clazz/ClassEditor classManager Lcom/season/abilities/clazz/ClassManager;
L14:    return
L15:    
        .linenumbertable
            L0 31
            L4 32
            L9 33
            L14 34
        .end linenumbertable
    .end code
.end method

.method private classes : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "classes"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "classes"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 37
            L13 38
        .end linenumbertable
    .end code
.end method

.method private saveAndApply : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V
L7:     aload_0
L8:     getfield Field com/season/abilities/clazz/ClassEditor classManager Lcom/season/abilities/clazz/ClassManager;
L11:    invokevirtual Method com/season/abilities/clazz/ClassManager reloadClasses ()V
L14:    return
L15:    
        .linenumbertable
            L0 42
            L7 43
            L14 44
        .end linenumbertable
    .end code
.end method

.method private static send : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L5:     invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L8:     invokeinterface InterfaceMethod org/bukkit/command/CommandSender sendMessage (Lnet/kyori/adventure/text/Component;)V 2
L13:    return
L14:    
        .linenumbertable
            L0 47
            L13 48
        .end linenumbertable
    .end code
.end method

.method public create : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)V
    .code stack 4 locals 8
L0:     aload_3
L1:     arraylength
L2:     iconst_2
L3:     if_icmpge L23
L6:     aload_1
L7:     aload_2
L8:     invokedynamic [_60]
L13:    invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L16:    aload_1
L17:    ldc "&8Tip: hold the item you want as the icon."
L19:    invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L22:    return

        .stack same
L23:    aload_3
L24:    iconst_1
L25:    aaload
L26:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L29:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L32:    astore 4
L34:    aload 4
L36:    ldc "[a-z0-9_-]{1,32}"
L38:    invokevirtual Method java/lang/String matches (Ljava/lang/String;)Z
L41:    ifne L51
L44:    aload_1
L45:    ldc "&cThe id can only use letters, numbers, - and _ (e.g. &ftitan&c)."
L47:    invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L50:    return

        .stack append Object java/lang/String
L51:    aload_0
L52:    invokevirtual Method com/season/abilities/clazz/ClassEditor classes ()Lorg/bukkit/configuration/ConfigurationSection;
L55:    aload 4
L57:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L62:    ifne L83
L65:    aload_0
L66:    getfield Field com/season/abilities/clazz/ClassEditor classManager Lcom/season/abilities/clazz/ClassManager;
L69:    invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L72:    aload 4
L74:    invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L77:    invokevirtual Method java/util/Optional isPresent ()Z
L80:    ifeq L98

        .stack same
L83:    aload_1
L84:    aload 4
L86:    aload_2
L87:    aload 4
L89:    invokedynamic [_114]
L94:    invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L97:    return

        .stack same
L98:    aload_3
L99:    arraylength
L100:   iconst_3
L101:   if_icmplt L122
L104:   ldc " "
L106:   aload_3
L107:   iconst_2
L108:   aload_3
L109:   arraylength
L110:   invokestatic Method java/util/Arrays copyOfRange ([Ljava/lang/Object;II)[Ljava/lang/Object;
L113:   checkcast [Ljava/lang/CharSequence;
L116:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;
L119:   goto L127

        .stack same
L122:   aload 4
L124:   invokestatic Method com/season/abilities/util/Text titleCase (Ljava/lang/String;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L127:   astore 5
L129:   getstatic Field org/bukkit/Material PAPER Lorg/bukkit/Material;
L132:   astore 6
L134:   aload_1
L135:   instanceof org/bukkit/entity/Player
L138:   ifeq L185
L141:   aload_1
L142:   checkcast org/bukkit/entity/Player
L145:   astore 7
L147:   aload 7
L149:   invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L154:   invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L159:   invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L162:   invokevirtual Method org/bukkit/Material isAir ()Z
L165:   ifne L185
L168:   aload 7
L170:   invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L175:   invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L180:   invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L183:   astore 6

        .stack append Object java/lang/String Object org/bukkit/Material
L185:   aload 4
L187:   invokedynamic [_161]
L192:   astore 7
L194:   aload_0
L195:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L198:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L201:   aload 7
L203:   invokedynamic [_162]
L208:   aload 5
L210:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L213:   aload_0
L214:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L217:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L220:   aload 7
L222:   invokedynamic [_167]
L227:   ldc "&f"
L229:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L232:   aload_0
L233:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L236:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L239:   aload 7
L241:   invokedynamic [_170]
L246:   aload 6
L248:   invokevirtual Method org/bukkit/Material name ()Ljava/lang/String;
L251:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L254:   aload_0
L255:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L258:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L261:   aload 7
L263:   invokedynamic [_175]
L268:   new java/util/ArrayList
L271:   dup
L272:   invokespecial Method java/util/ArrayList <init> ()V
L275:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L278:   aload_0
L279:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L282:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L285:   aload 7
L287:   invokedynamic [_179]
L292:   ldc "&7A brand new class."
L294:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L297:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L300:   aload_0
L301:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L304:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L307:   aload 7
L309:   invokedynamic [_187]
L314:   ldc ""
L316:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L319:   aload_0
L320:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L323:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L326:   aload 7
L328:   invokedynamic [_190]
L333:   iconst_0
L334:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L337:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L340:   aload_0
L341:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L344:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L347:   aload 7
L349:   invokedynamic [_197]
L354:   iconst_1
L355:   invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L358:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L361:   aload_0
L362:   invokevirtual Method com/season/abilities/clazz/ClassEditor saveAndApply ()V
L365:   aload_1
L366:   aload 5
L368:   aload 4
L370:   invokedynamic [_206]
L375:   invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L378:   aload_1
L379:   aload_2
L380:   aload 4
L382:   invokedynamic [_209]
L387:   invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L390:   aload_1
L391:   aload_2
L392:   aload 4
L394:   invokedynamic [_210]
L399:   invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L402:   return
L403:   
        .linenumbertable
            L0 54
            L6 55
            L16 56
            L22 57
            L23 59
            L34 60
            L44 61
            L50 62
            L51 64
            L83 65
            L97 66
            L98 68
            L129 69
            L134 70
            L168 71
            L185 73
            L194 74
            L213 75
            L232 76
            L254 77
            L278 78
            L300 79
            L319 80
            L340 81
            L361 82
            L365 84
            L378 85
            L390 86
            L402 87
        .end linenumbertable
    .end code
.end method

.method public delete : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)V
    .code stack 3 locals 5
L0:     aload_3
L1:     arraylength
L2:     iconst_2
L3:     if_icmpge L17
L6:     aload_1
L7:     aload_2
L8:     invokedynamic [_211]
L13:    invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L16:    return

        .stack same
L17:    aload_3
L18:    iconst_1
L19:    aaload
L20:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L23:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L26:    astore 4
L28:    aload_0
L29:    invokevirtual Method com/season/abilities/clazz/ClassEditor classes ()Lorg/bukkit/configuration/ConfigurationSection;
L32:    aload 4
L34:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L39:    ifne L54
L42:    aload_1
L43:    aload 4
L45:    invokedynamic [_212]
L50:    invokestatic Method com/season/abilities/clazz/ClassEditor send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L53:    return

        .stack append Object java/lang/String
L54:    aload_3
L55:    arraylength
L56:    iconst_3
L57:    if_icmplt L71
L60:    aload_3
L61:    iconst_2
L62:    aaload
L63:    ldc "confirm"
L65:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L68:    ifne L113

        .stack same
L71:    aload_1
L72:    aload 4
L74:    invokedynamic [_218]
L79:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L82:    aload_1
L83:    ldc "&7Players who have it lose its effect and pick again on their next join."
L85:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L88:    aload_1
L89:    aload_2
L90:    aload 4
L92:    invokedynamic [_221]
L97:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L100:   aload_1
L101:   aload_2
L102:   aload 4
L104:   invokedynamic [_222]
L109:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L112:   return

        .stack same
L113:   aload_0
L114:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L117:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L120:   aload 4
L122:   invokedynamic [_161]
L127:   aconst_null
L128:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L131:   aload_0
L132:   invokevirtual Method com/season/abilities/clazz/ClassEditor saveAndApply ()V
L135:   aload_1
L136:   aload 4
L138:   invokedynamic [_223]
L143:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L146:   return
L147:   
        .linenumbertable
            L0 92
            L6 93
            L16 94
            L17 96
            L28 97
            L42 98
            L53 99
            L54 101
            L71 102
            L82 103
            L88 104
            L100 105
            L112 106
            L113 108
            L131 109
            L135 110
            L146 111
        .end linenumbertable
    .end code
.end method

.method public edit : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)V
    .code stack 6 locals 18
L0:     aload_3
L1:     arraylength
L2:     iconst_2
L3:     if_icmpge L41
L6:     aload_1
L7:     aload_2
L8:     invokedynamic [_224]
L13:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L16:    aload_1
L17:    ldc "&7, &f"
L19:    aload_0
L20:    invokevirtual Method com/season/abilities/clazz/ClassEditor classes ()Lorg/bukkit/configuration/ConfigurationSection;
L23:    iconst_0
L24:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L29:    invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L32:    invokedynamic [_234]
L37:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L40:    return

        .stack same
L41:    aload_3
L42:    iconst_1
L43:    aaload
L44:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L47:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L50:    astore 4
L52:    aload_0
L53:    invokevirtual Method com/season/abilities/clazz/ClassEditor classes ()Lorg/bukkit/configuration/ConfigurationSection;
L56:    aload 4
L58:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L63:    astore 5
L65:    aload 5
L67:    ifnonnull L85
L70:    aload_1
L71:    aload 4
L73:    aload_2
L74:    aload 4
L76:    invokedynamic [_236]
L81:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L84:    return

        .stack append Object java/lang/String Object org/bukkit/configuration/ConfigurationSection
L85:    aload_3
L86:    arraylength
L87:    iconst_3
L88:    if_icmpge L102
L91:    aload_0
L92:    aload_1
L93:    aload_2
L94:    aload 4
L96:    aload 5
L98:    invokevirtual Method com/season/abilities/clazz/ClassEditor show (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;Lorg/bukkit/configuration/ConfigurationSection;)V
L101:   return

        .stack same
L102:   aload_3
L103:   iconst_2
L104:   aaload
L105:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L108:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L111:   astore 6
L113:   aload_3
L114:   iconst_3
L115:   aload_3
L116:   arraylength
L117:   invokestatic Method java/util/Arrays copyOfRange ([Ljava/lang/Object;II)[Ljava/lang/Object;
L120:   checkcast [Ljava/lang/String;
L123:   astore 7
L125:   ldc " "
L127:   aload 7
L129:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;
L132:   astore 8
L134:   aload 4
L136:   invokedynamic [_161]
L141:   astore 9
L143:   aload 6
L145:   astore 10
L147:   iconst_m1
L148:   istore 11
L150:   aload 10
L152:   invokevirtual Method java/lang/String hashCode ()I
L155:   lookupswitch
            -1833928446 : L430
            -1724546052 : L447
            -1703827895 : L555
            -1609594047 : L591
            -1354842676 : L380
            -1306084975 : L413
            -1298848381 : L609
            -1097452790 : L627
            -907713938 : L699
            -858582988 : L681
            -517618225 : L501
            107876 : L537
            3079825 : L465
            3226745 : L396
            3327275 : L645
            3327734 : L483
            3373707 : L348
            3437296 : L519
            3533310 : L735
            3552645 : L717
            94842723 : L364
            102976443 : L573
            592437240 : L663
            default : L750

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer
            stack
        .end stack
L348:   aload 10
L350:   ldc "name"
L352:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L355:   ifeq L750
L358:   iconst_0
L359:   istore 11
L361:   goto L750

        .stack same
L364:   aload 10
L366:   ldc "color"
L368:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L371:   ifeq L750
L374:   iconst_1
L375:   istore 11
L377:   goto L750

        .stack same
L380:   aload 10
L382:   ldc "colour"
L384:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L387:   ifeq L750
L390:   iconst_2
L391:   istore 11
L393:   goto L750

        .stack same
L396:   aload 10
L398:   ldc_w "icon"
L401:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L404:   ifeq L750
L407:   iconst_3
L408:   istore 11
L410:   goto L750

        .stack same
L413:   aload 10
L415:   ldc_w "effect"
L418:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L421:   ifeq L750
L424:   iconst_4
L425:   istore 11
L427:   goto L750

        .stack same
L430:   aload 10
L432:   ldc_w "effects"
L435:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L438:   ifeq L750
L441:   iconst_5
L442:   istore 11
L444:   goto L750

        .stack same
L447:   aload 10
L449:   ldc_w "description"
L452:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L455:   ifeq L750
L458:   bipush 6
L460:   istore 11
L462:   goto L750

        .stack same
L465:   aload 10
L467:   ldc_w "desc"
L470:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L473:   ifeq L750
L476:   bipush 7
L478:   istore 11
L480:   goto L750

        .stack same
L483:   aload 10
L485:   ldc_w "lore"
L488:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L491:   ifeq L750
L494:   bipush 8
L496:   istore 11
L498:   goto L750

        .stack same
L501:   aload 10
L503:   ldc_w "permission"
L506:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L509:   ifeq L750
L512:   bipush 9
L514:   istore 11
L516:   goto L750

        .stack same
L519:   aload 10
L521:   ldc_w "perm"
L524:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L527:   ifeq L750
L530:   bipush 10
L532:   istore 11
L534:   goto L750

        .stack same
L537:   aload 10
L539:   ldc_w "max"
L542:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L545:   ifeq L750
L548:   bipush 11
L550:   istore 11
L552:   goto L750

        .stack same
L555:   aload 10
L557:   ldc_w "max-players"
L560:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L563:   ifeq L750
L566:   bipush 12
L568:   istore 11
L570:   goto L750

        .stack same
L573:   aload 10
L575:   ldc_w "limit"
L578:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L581:   ifeq L750
L584:   bipush 13
L586:   istore 11
L588:   goto L750

        .stack same
L591:   aload 10
L593:   ldc_w "enabled"
L596:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L599:   ifeq L750
L602:   bipush 14
L604:   istore 11
L606:   goto L750

        .stack same
L609:   aload 10
L611:   ldc_w "enable"
L614:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L617:   ifeq L750
L620:   bipush 15
L622:   istore 11
L624:   goto L750

        .stack same
L627:   aload 10
L629:   ldc_w "locked"
L632:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L635:   ifeq L750
L638:   bipush 16
L640:   istore 11
L642:   goto L750

        .stack same
L645:   aload 10
L647:   ldc_w "lock"
L650:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L653:   ifeq L750
L656:   bipush 17
L658:   istore 11
L660:   goto L750

        .stack same
L663:   aload 10
L665:   ldc_w "unlock-permission"
L668:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L671:   ifeq L750
L674:   bipush 18
L676:   istore 11
L678:   goto L750

        .stack same
L681:   aload 10
L683:   ldc_w "unlockperm"
L686:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L689:   ifeq L750
L692:   bipush 19
L694:   istore 11
L696:   goto L750

        .stack same
L699:   aload 10
L701:   ldc_w "unlock-task"
L704:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L707:   ifeq L750
L710:   bipush 20
L712:   istore 11
L714:   goto L750

        .stack same
L717:   aload 10
L719:   ldc_w "task"
L722:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L725:   ifeq L750
L728:   bipush 21
L730:   istore 11
L732:   goto L750

        .stack same
L735:   aload 10
L737:   ldc_w "slot"
L740:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L743:   ifeq L750
L746:   bipush 22
L748:   istore 11

        .stack same
L750:   iload 11
L752:   tableswitch 0
            L860
            L903
            L903
            L949
            L1084
            L1084
            L1100
            L1100
            L1100
            L1273
            L1273
            L1326
            L1326
            L1326
            L1376
            L1376
            L1439
            L1439
            L1554
            L1554
            L1600
            L1600
            L1728
            default : L1838

        .stack same_extended
L860:   aload 8
L862:   invokevirtual Method java/lang/String isBlank ()Z
L865:   ifeq L881
L868:   aload_1
L869:   aload_2
L870:   aload 4
L872:   invokedynamic [_299]
L877:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L880:   return

        .stack same
L881:   aload_0
L882:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L885:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L888:   aload 9
L890:   invokedynamic [_162]
L895:   aload 8
L897:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L900:   goto L1856

        .stack same
L903:   aload 8
L905:   invokevirtual Method java/lang/String isBlank ()Z
L908:   ifeq L924
L911:   aload_1
L912:   aload_2
L913:   aload 4
L915:   invokedynamic [_300]
L920:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L923:   return

        .stack same
L924:   aload_0
L925:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L928:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L931:   aload 9
L933:   invokedynamic [_167]
L938:   aload 8
L940:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L943:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L946:   goto L1856

        .stack same
L949:   aload 8
L951:   invokevirtual Method java/lang/String isBlank ()Z
L954:   ifeq L1024
L957:   aload_1
L958:   instanceof org/bukkit/entity/Player
L961:   ifeq L991
L964:   aload_1
L965:   checkcast org/bukkit/entity/Player
L968:   astore 13
L970:   aload 13
L972:   invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L977:   invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L982:   invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L985:   invokevirtual Method org/bukkit/Material isAir ()Z
L988:   ifeq L1004

        .stack same
L991:   aload_1
L992:   aload_2
L993:   aload 4
L995:   invokedynamic [_304]
L1000:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1003:  return

        .stack append Top Object org/bukkit/entity/Player
L1004:  aload 13
L1006:  invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L1011:  invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L1016:  invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L1019:  astore 12
L1021:  goto L1059

        .stack chop 2
L1024:  aload 8
L1026:  invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L1029:  invokestatic Method org/bukkit/Material matchMaterial (Ljava/lang/String;)Lorg/bukkit/Material;
L1032:  astore 12
L1034:  aload 12
L1036:  ifnull L1047
L1039:  aload 12
L1041:  invokevirtual Method org/bukkit/Material isItem ()Z
L1044:  ifne L1059

        .stack append Object org/bukkit/Material
L1047:  aload_1
L1048:  aload 8
L1050:  invokedynamic [_312]
L1055:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1058:  return

        .stack same
L1059:  aload_0
L1060:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1063:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1066:  aload 9
L1068:  invokedynamic [_170]
L1073:  aload 12
L1075:  invokevirtual Method org/bukkit/Material name ()Ljava/lang/String;
L1078:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1081:  goto L1856

        .stack chop 1
L1084:  aload_0
L1085:  aload_1
L1086:  aload_2
L1087:  aload 4
L1089:  aload 9
L1091:  aload 7
L1093:  invokevirtual Method com/season/abilities/clazz/ClassEditor editEffects (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
L1096:  ifne L1856
L1099:  return

        .stack same
L1100:  aload 8
L1102:  invokevirtual Method java/lang/String isBlank ()Z
L1105:  ifeq L1128
L1108:  aload_1
L1109:  aload_2
L1110:  aload 4
L1112:  invokedynamic [_317]
L1117:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1120:  aload_1
L1121:  ldc_w "&7Use &f|&7 for a new line, or &fclear&7 to remove it."
L1124:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1127:  return

        .stack same
L1128:  aload 8
L1130:  ldc_w "clear"
L1133:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L1136:  ifeq L1166
L1139:  aload_0
L1140:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1143:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1146:  aload 9
L1148:  invokedynamic [_179]
L1153:  new java/util/ArrayList
L1156:  dup
L1157:  invokespecial Method java/util/ArrayList <init> ()V
L1160:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1163:  goto L1856

        .stack same
L1166:  new java/util/ArrayList
L1169:  dup
L1170:  invokespecial Method java/util/ArrayList <init> ()V
L1173:  astore 12
L1175:  aload 8
L1177:  ldc_w "\\|"
L1180:  invokevirtual Method java/lang/String split (Ljava/lang/String;)[Ljava/lang/String;
L1183:  astore 13
L1185:  aload 13
L1187:  arraylength
L1188:  istore 14
L1190:  iconst_0
L1191:  istore 15

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Object [Ljava/lang/String; Integer Integer
            stack
        .end stack
L1193:  iload 15
L1195:  iload 14
L1197:  if_icmpge L1251
L1200:  aload 13
L1202:  iload 15
L1204:  aaload
L1205:  astore 16
L1207:  aload 16
L1209:  invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L1212:  astore 17
L1214:  aload 12
L1216:  aload 17
L1218:  ldc_w "&"
L1221:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L1224:  ifeq L1232
L1227:  aload 17
L1229:  goto L1239

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Object [Ljava/lang/String; Integer Integer Object java/lang/String Object java/lang/String
            stack Object java/util/List
        .end stack
L1232:  aload 17
L1234:  invokedynamic [_333]

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Object [Ljava/lang/String; Integer Integer Object java/lang/String Object java/lang/String
            stack Object java/util/List Object java/lang/String
        .end stack
L1239:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L1244:  pop
L1245:  iinc 15 1
L1248:  goto L1193

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List
            stack
        .end stack
L1251:  aload_0
L1252:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1255:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1258:  aload 9
L1260:  invokedynamic [_179]
L1265:  aload 12
L1267:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1270:  goto L1856

        .stack chop 1
L1273:  aload 8
L1275:  invokevirtual Method java/lang/String isBlank ()Z
L1278:  ifne L1292
L1281:  aload 8
L1283:  ldc_w "none"
L1286:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L1289:  ifeq L1297

        .stack same
L1292:  ldc ""
L1294:  goto L1302

        .stack same
L1297:  aload 8
L1299:  invokevirtual Method java/lang/String trim ()Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L1302:  astore 12
L1304:  aload_0
L1305:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1308:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1311:  aload 9
L1313:  invokedynamic [_187]
L1318:  aload 12
L1320:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1323:  goto L1856
        .catch java/lang/NumberFormatException from L1326 to L1358 using L1361

        .stack same
L1326:  aload_0
L1327:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1330:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1333:  aload 9
L1335:  invokedynamic [_190]
L1340:  iconst_0
L1341:  aload 8
L1343:  invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L1346:  invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L1349:  invokestatic Method java/lang/Math max (II)I
L1352:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1355:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1358:  goto L1856

        .stack stack_1 Object java/lang/NumberFormatException
L1361:  astore 12
L1363:  aload_1
L1364:  aload_2
L1365:  aload 4
L1367:  invokedynamic [_350]
L1372:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1375:  return

        .stack same
L1376:  aload 8
L1378:  ldc_w "true"
L1381:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L1384:  ifne L1411
L1387:  aload 8
L1389:  ldc_w "false"
L1392:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L1395:  ifne L1411
L1398:  aload_1
L1399:  aload_2
L1400:  aload 4
L1402:  invokedynamic [_355]
L1407:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1410:  return

        .stack same
L1411:  aload_0
L1412:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1415:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1418:  aload 9
L1420:  invokedynamic [_197]
L1425:  aload 8
L1427:  invokestatic Method java/lang/Boolean parseBoolean (Ljava/lang/String;)Z
L1430:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L1433:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1436:  goto L1856

        .stack same
L1439:  aload 8
L1441:  ldc_w "true"
L1444:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L1447:  ifne L1474
L1450:  aload 8
L1452:  ldc_w "false"
L1455:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L1458:  ifne L1474
L1461:  aload_1
L1462:  aload_2
L1463:  aload 4
L1465:  invokedynamic [_359]
L1470:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1473:  return

        .stack same
L1474:  aload_0
L1475:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1478:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1481:  aload 9
L1483:  invokedynamic [_360]
L1488:  aload 8
L1490:  invokestatic Method java/lang/Boolean parseBoolean (Ljava/lang/String;)Z
L1493:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L1496:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1499:  aload 8
L1501:  invokestatic Method java/lang/Boolean parseBoolean (Ljava/lang/String;)Z
L1504:  ifeq L1856
L1507:  aload_0
L1508:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1511:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1514:  aload 9
L1516:  invokedynamic [_361]
L1521:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;)Z
L1524:  ifne L1856
L1527:  aload_0
L1528:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1531:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1534:  aload 9
L1536:  invokedynamic [_361]
L1541:  aload 4
L1543:  invokedynamic [_365]
L1548:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1551:  goto L1856

        .stack same_extended
L1554:  aload 8
L1556:  invokevirtual Method java/lang/String isBlank ()Z
L1559:  ifeq L1575
L1562:  aload_1
L1563:  aload_2
L1564:  aload 4
L1566:  invokedynamic [_366]
L1571:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1574:  return

        .stack same
L1575:  aload_0
L1576:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1579:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1582:  aload 9
L1584:  invokedynamic [_361]
L1589:  aload 8
L1591:  invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L1594:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1597:  goto L1856

        .stack same
L1600:  aload 8
L1602:  invokevirtual Method java/lang/String isBlank ()Z
L1605:  ifeq L1621
L1608:  aload_1
L1609:  aload_2
L1610:  aload 4
L1612:  invokedynamic [_367]
L1617:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1620:  return

        .stack same
L1621:  new java/util/ArrayList
L1624:  dup
L1625:  invokespecial Method java/util/ArrayList <init> ()V
L1628:  astore 12
L1630:  aload 8
L1632:  ldc_w "\\|"
L1635:  invokevirtual Method java/lang/String split (Ljava/lang/String;)[Ljava/lang/String;
L1638:  astore 13
L1640:  aload 13
L1642:  arraylength
L1643:  istore 14
L1645:  iconst_0
L1646:  istore 15

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Object [Ljava/lang/String; Integer Integer
            stack
        .end stack
L1648:  iload 15
L1650:  iload 14
L1652:  if_icmpge L1706
L1655:  aload 13
L1657:  iload 15
L1659:  aaload
L1660:  astore 16
L1662:  aload 16
L1664:  invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L1667:  astore 17
L1669:  aload 12
L1671:  aload 17
L1673:  ldc_w "&"
L1676:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L1679:  ifeq L1687
L1682:  aload 17
L1684:  goto L1694

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Object [Ljava/lang/String; Integer Integer Object java/lang/String Object java/lang/String
            stack Object java/util/List
        .end stack
L1687:  aload 17
L1689:  invokedynamic [_333]

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Object [Ljava/lang/String; Integer Integer Object java/lang/String Object java/lang/String
            stack Object java/util/List Object java/lang/String
        .end stack
L1694:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L1699:  pop
L1700:  iinc 15 1
L1703:  goto L1648

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List
            stack
        .end stack
L1706:  aload_0
L1707:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1710:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1713:  aload 9
L1715:  invokedynamic [_368]
L1720:  aload 12
L1722:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1725:  goto L1856

        .stack chop 1
L1728:  aload 8
L1730:  ldc_w "auto"
L1733:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L1736:  ifne L1747
L1739:  aload 8
L1741:  invokevirtual Method java/lang/String isBlank ()Z
L1744:  ifeq L1768

        .stack same
L1747:  aload_0
L1748:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1751:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1754:  aload 9
L1756:  invokedynamic [_371]
L1761:  aconst_null
L1762:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1765:  goto L1856
        .catch java/lang/NumberFormatException from L1768 to L1820 using L1823

        .stack same
L1768:  aload 8
L1770:  invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L1773:  invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L1776:  istore 12
L1778:  iload 12
L1780:  iflt L1790
L1783:  iload 12
L1785:  bipush 53
L1787:  if_icmple L1798

        .stack append Integer
L1790:  new java/lang/NumberFormatException
L1793:  dup
L1794:  invokespecial Method java/lang/NumberFormatException <init> ()V
L1797:  athrow

        .stack same
L1798:  aload_0
L1799:  getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L1802:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L1805:  aload 9
L1807:  invokedynamic [_371]
L1812:  iload 12
L1814:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1817:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1820:  goto L1856

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/lang/String Object java/lang/String Integer
            stack Object java/lang/NumberFormatException
        .end stack
L1823:  astore 12
L1825:  aload_1
L1826:  aload_2
L1827:  aload 4
L1829:  invokedynamic [_373]
L1834:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1837:  return

        .stack same
L1838:  aload_1
L1839:  ldc "&7, &f"
L1841:  getstatic Field com/season/abilities/clazz/ClassEditor FIELDS Ljava/util/List;
L1844:  invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L1847:  invokedynamic [_378]
L1852:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1855:  return

        .stack chop 2
L1856:  aload_0
L1857:  invokevirtual Method com/season/abilities/clazz/ClassEditor saveAndApply ()V
L1860:  aload_1
L1861:  aload 4
L1863:  aload 6
L1865:  invokedynamic [_379]
L1870:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L1873:  aload_0
L1874:  invokevirtual Method com/season/abilities/clazz/ClassEditor classes ()Lorg/bukkit/configuration/ConfigurationSection;
L1877:  aload 4
L1879:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L1884:  astore 10
L1886:  aload 10
L1888:  ifnull L1926
L1891:  aload 6
L1893:  ldc_w "effect"
L1896:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L1899:  ifeq L1926
L1902:  aload_1
L1903:  ldc "&7, &f"
L1905:  aload 10
L1907:  ldc_w "effects"
L1910:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L1915:  invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L1918:  invokedynamic [_384]
L1923:  invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]

        .stack append Object org/bukkit/configuration/ConfigurationSection
L1926:  return
L1927:  
        .linenumbertable
            L0 116
            L6 117
            L16 118
            L40 119
            L41 121
            L52 122
            L65 123
            L70 124
            L84 125
            L85 127
            L91 128
            L101 129
            L102 131
            L113 132
            L125 133
            L134 134
            L143 136
            L860 138
            L868 139
            L880 140
            L881 142
            L900 143
            L903 145
            L911 146
            L923 147
            L924 149
            L946 150
            L949 153
            L957 154
            L991 155
            L1003 156
            L1004 158
            L1021 159
            L1024 160
            L1034 161
            L1047 162
            L1058 163
            L1059 166
            L1081 167
            L1084 169
            L1099 170
            L1100 174
            L1108 175
            L1120 176
            L1127 177
            L1128 179
            L1139 180
            L1166 182
            L1175 183
            L1207 184
            L1214 185
            L1245 183
            L1251 187
            L1270 189
            L1273 191
            L1304 192
            L1323 193
            L1326 196
            L1358 200
            L1361 197
            L1363 198
            L1375 199
            L1376 203
            L1398 204
            L1410 205
            L1411 207
            L1436 208
            L1439 210
            L1461 211
            L1473 212
            L1474 214
            L1499 215
            L1527 216
            L1554 220
            L1562 221
            L1574 222
            L1575 224
            L1597 225
            L1600 227
            L1608 228
            L1620 229
            L1621 231
            L1630 232
            L1662 233
            L1669 234
            L1700 232
            L1706 236
            L1725 237
            L1728 239
            L1747 240
            L1768 243
            L1778 244
            L1790 245
            L1798 247
            L1820 251
            L1823 248
            L1825 249
            L1837 250
            L1838 255
            L1855 256
            L1856 259
            L1860 260
            L1873 261
            L1886 262
            L1902 263
            L1926 265
        .end linenumbertable
    .end code
.end method

.method private editEffects : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    .code stack 4 locals 15
L0:     aload 5
L2:     arraylength
L3:     ifne L41
L6:     aload_1
L7:     aload_2
L8:     aload_3
L9:     invokedynamic [_385]
L14:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L17:    aload_1
L18:    aload_2
L19:    aload_3
L20:    invokedynamic [_386]
L25:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L28:    aload_1
L29:    aload_2
L30:    aload_3
L31:    invokedynamic [_387]
L36:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L39:    iconst_0
L40:    ireturn

        .stack same
L41:    new java/util/ArrayList
L44:    dup
L45:    aload_0
L46:    getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L49:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L52:    aload 4
L54:    invokedynamic [_175]
L59:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L62:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L65:    astore 6
L67:    aload 5
L69:    iconst_0
L70:    aaload
L71:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L74:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L77:    astore 7
L79:    aload 7
L81:    astore 8
L83:    iconst_m1
L84:    istore 9
L86:    aload 8
L88:    invokevirtual Method java/lang/String hashCode ()I
L91:    lookupswitch
            -934610812 : L191
            96417 : L157
            99339 : L208
            113762 : L174
            94746189 : L140
            default : L222

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String Object [Ljava/lang/String; Object java/util/List Object java/lang/String Object java/lang/String Integer
            stack
        .end stack
L140:   aload 8
L142:   ldc_w "clear"
L145:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L148:   ifeq L222
L151:   iconst_0
L152:   istore 9
L154:   goto L222

        .stack same
L157:   aload 8
L159:   ldc_w "add"
L162:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L165:   ifeq L222
L168:   iconst_1
L169:   istore 9
L171:   goto L222

        .stack same
L174:   aload 8
L176:   ldc_w "set"
L179:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L182:   ifeq L222
L185:   iconst_2
L186:   istore 9
L188:   goto L222

        .stack same
L191:   aload 8
L193:   ldc_w "remove"
L196:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L199:   ifeq L222
L202:   iconst_3
L203:   istore 9
L205:   goto L222

        .stack same
L208:   aload 8
L210:   ldc_w "del"
L213:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L216:   ifeq L222
L219:   iconst_4
L220:   istore 9

        .stack same
L222:   iload 9
L224:   tableswitch 0
            L260
            L270
            L270
            L608
            L608
            default : L761

        .stack same
L260:   aload 6
L262:   invokeinterface InterfaceMethod java/util/List clear ()V 1
L267:   goto L770

        .stack same
L270:   aload 5
L272:   arraylength
L273:   iconst_2
L274:   if_icmpge L290
L277:   aload_1
L278:   aload_2
L279:   aload_3
L280:   invokedynamic [_385]
L285:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L288:   iconst_0
L289:   ireturn

        .stack same
L290:   aload 5
L292:   iconst_1
L293:   aaload
L294:   invokestatic Method com/season/abilities/ability/Abilities id (Ljava/lang/String;)Ljava/lang/String;
L297:   astore 10
L299:   aload 10
L301:   ifnull L427
L304:   aload 10
L306:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L309:   invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L312:   astore 11
L314:   aload 6
L316:   aload 11
L318:   invokedynamic [_408]
L323:   invokeinterface InterfaceMethod java/util/List removeIf (Ljava/util/function/Predicate;)Z 2
L328:   pop
L329:   aload 10
L331:   invokestatic Method com/season/abilities/ability/Abilities needsValue (Ljava/lang/String;)Z
L334:   ifne L348
L337:   aload 10
L339:   ldc_w "berserk"
L342:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L345:   ifeq L414

        .stack append Object java/lang/String Object java/lang/String
L348:   aload 5
L350:   arraylength
L351:   iconst_3
L352:   if_icmplt L362
L355:   aload 5
L357:   iconst_2
L358:   aaload
L359:   goto L371

        .stack same
L362:   aload 10
L364:   invokestatic Method com/season/abilities/ability/Abilities defaultValue (Ljava/lang/String;)D
L367:   d2l
L368:   invokestatic Method java/lang/String valueOf (J)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L371:   astore 12
L373:   aload 12
L375:   invokestatic Method com/season/abilities/ability/Abilities parseValue (Ljava/lang/String;)Ljava/lang/Double;
L378:   ifnonnull L394
L381:   aload_1
L382:   aload 11
L384:   invokedynamic [_432]
L389:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L392:   iconst_0
L393:   ireturn

        .stack append Object java/lang/String
L394:   aload 6
L396:   aload 11
L398:   aload 12
L400:   invokedynamic [_433]
L405:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L410:   pop
L411:   goto L770

        .stack chop 1
L414:   aload 6
L416:   aload 11
L418:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L423:   pop
L424:   goto L770

        .stack chop 1
L427:   aload 5
L429:   iconst_1
L430:   aaload
L431:   invokestatic Method com/season/abilities/clazz/ClassRegistry isCustomEffect (Ljava/lang/String;)Z
L434:   istore 11
L436:   iload 11
L438:   ifeq L445
L441:   aconst_null
L442:   goto L452

        .stack append Integer
L445:   aload 5
L447:   iconst_1
L448:   aaload
L449:   invokestatic Method com/season/abilities/clazz/ClassRegistry resolveEffect (Ljava/lang/String;)Lorg/bukkit/potion/PotionEffectType;

        .stack stack_1 Object org/bukkit/potion/PotionEffectType
L452:   astore 12
L454:   aload 12
L456:   ifnonnull L479
L459:   iload 11
L461:   ifne L479
L464:   aload_1
L465:   aload 5
L467:   iconst_1
L468:   aaload
L469:   invokedynamic [_441]
L474:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L477:   iconst_0
L478:   ireturn

        .stack append Object org/bukkit/potion/PotionEffectType
L479:   iconst_1
L480:   istore 13
L482:   aload 5
L484:   arraylength
L485:   iconst_3
L486:   if_icmplt L522
        .catch java/lang/NumberFormatException from L489 to L508 using L511
L489:   iconst_1
L490:   sipush 255
L493:   aload 5
L495:   iconst_2
L496:   aaload
L497:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L500:   invokestatic Method java/lang/Math min (II)I
L503:   invokestatic Method java/lang/Math max (II)I
L506:   istore 13
L508:   goto L522

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String Object [Ljava/lang/String; Object java/util/List Object java/lang/String Object java/lang/String Integer Object java/lang/String Integer Object org/bukkit/potion/PotionEffectType Integer
            stack Object java/lang/NumberFormatException
        .end stack
L511:   astore 14
L513:   aload_1
L514:   ldc_w "&cLevel must be a number."
L517:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L520:   iconst_0
L521:   ireturn

        .stack same
L522:   iload 11
L524:   ifeq L535
L527:   iload 13
L529:   iconst_2
L530:   invokestatic Method java/lang/Math min (II)I
L533:   istore 13

        .stack same
L535:   iload 11
L537:   ifeq L546
L540:   ldc_w "WEBWALKER"
L543:   goto L560

        .stack same
L546:   aload 12
L548:   invokevirtual Method org/bukkit/potion/PotionEffectType getKey ()Lorg/bukkit/NamespacedKey;
L551:   invokevirtual Method org/bukkit/NamespacedKey getKey ()Ljava/lang/String;
L554:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L557:   invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L560:   astore 14
L562:   aload 6
L564:   aload 14
L566:   invokedynamic [_461]
L571:   invokeinterface InterfaceMethod java/util/List removeIf (Ljava/util/function/Predicate;)Z 2
L576:   pop
L577:   aload 6
L579:   iload 13
L581:   iconst_1
L582:   if_icmpne L590
L585:   aload 14
L587:   goto L599

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String Object [Ljava/lang/String; Object java/util/List Object java/lang/String Object java/lang/String Integer Object java/lang/String Integer Object org/bukkit/potion/PotionEffectType Integer Object java/lang/String
            stack Object java/util/List
        .end stack
L590:   aload 14
L592:   iload 13
L594:   invokedynamic [_462]

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String Object [Ljava/lang/String; Object java/util/List Object java/lang/String Object java/lang/String Integer Object java/lang/String Integer Object org/bukkit/potion/PotionEffectType Integer Object java/lang/String
            stack Object java/util/List Object java/lang/String
        .end stack
L599:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L604:   pop
L605:   goto L770

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String Object [Ljava/lang/String; Object java/util/List Object java/lang/String Object java/lang/String Integer
            stack
        .end stack
L608:   aload 5
L610:   arraylength
L611:   iconst_2
L612:   if_icmpge L628
L615:   aload_1
L616:   aload_2
L617:   aload_3
L618:   invokedynamic [_465]
L623:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L626:   iconst_0
L627:   ireturn

        .stack same
L628:   aload 5
L630:   iconst_1
L631:   aaload
L632:   invokestatic Method com/season/abilities/clazz/ClassRegistry isCustomEffect (Ljava/lang/String;)Z
L635:   ifeq L642
L638:   aconst_null
L639:   goto L649

        .stack same
L642:   aload 5
L644:   iconst_1
L645:   aaload
L646:   invokestatic Method com/season/abilities/clazz/ClassRegistry resolveEffect (Ljava/lang/String;)Lorg/bukkit/potion/PotionEffectType;

        .stack stack_1 Object org/bukkit/potion/PotionEffectType
L649:   astore 10
L651:   aload 5
L653:   iconst_1
L654:   aaload
L655:   invokestatic Method com/season/abilities/ability/Abilities id (Ljava/lang/String;)Ljava/lang/String;
L658:   ifnull L677
L661:   aload 5
L663:   iconst_1
L664:   aaload
L665:   invokestatic Method com/season/abilities/ability/Abilities id (Ljava/lang/String;)Ljava/lang/String;
L668:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L671:   invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L674:   goto L725

        .stack append Object org/bukkit/potion/PotionEffectType
L677:   aload 5
L679:   iconst_1
L680:   aaload
L681:   invokestatic Method com/season/abilities/clazz/ClassRegistry isCustomEffect (Ljava/lang/String;)Z
L684:   ifeq L693
L687:   ldc_w "WEBWALKER"
L690:   goto L725

        .stack same
L693:   aload 10
L695:   ifnull L715
L698:   aload 10
L700:   invokevirtual Method org/bukkit/potion/PotionEffectType getKey ()Lorg/bukkit/NamespacedKey;
L703:   invokevirtual Method org/bukkit/NamespacedKey getKey ()Ljava/lang/String;
L706:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L709:   invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L712:   goto L725

        .stack same
L715:   aload 5
L717:   iconst_1
L718:   aaload
L719:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L722:   invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L725:   astore 11
L727:   aload 6
L729:   aload 11
L731:   invokedynamic [_466]
L736:   invokeinterface InterfaceMethod java/util/List removeIf (Ljava/util/function/Predicate;)Z 2
L741:   ifne L758
L744:   aload_1
L745:   aload_3
L746:   aload 11
L748:   invokedynamic [_467]
L753:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L756:   iconst_0
L757:   ireturn

        .stack chop 1
L758:   goto L770

        .stack same
L761:   aload_1
L762:   ldc_w "&7Use &fadd&7, &fremove&7 or &fclear&7."
L765:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L768:   iconst_0
L769:   ireturn

        .stack chop 2
L770:   aload_0
L771:   getfield Field com/season/abilities/clazz/ClassEditor plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L774:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_22]
L777:   aload 4
L779:   invokedynamic [_175]
L784:   aload 6
L786:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L789:   iconst_1
L790:   ireturn
L791:   
        .linenumbertable
            L0 269
            L6 270
            L17 271
            L28 272
            L39 273
            L41 275
            L67 276
            L79 277
            L260 278
            L270 280
            L277 281
            L288 282
            L290 284
            L299 285
            L304 286
            L314 287
            L329 288
            L348 289
            L373 290
            L381 291
            L392 292
            L394 294
            L411 295
            L414 296
            L424 298
            L427 300
            L436 301
            L454 302
            L464 303
            L477 304
            L479 306
            L482 307
            L489 309
            L508 313
            L511 310
            L513 311
            L520 312
            L522 315
            L527 316
            L535 318
            L562 319
            L577 320
            L605 321
            L608 323
            L615 324
            L626 325
            L628 327
            L651 328
            L677 329
            L693 330
            L715 331
            L727 332
            L744 333
            L756 334
            L758 336
            L761 338
            L768 339
            L770 342
            L789 343
        .end linenumbertable
    .end code
.end method

.method private static effectKey : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 4
L0:     aload_0
L1:     invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L4:     astore_1
L5:     aload_1
L6:     bipush 58
L8:     invokevirtual Method java/lang/String lastIndexOf (I)I
L11:    istore_2
L12:    iload_2
L13:    ifle L51
L16:    aload_1
L17:    iload_2
L18:    iconst_1
L19:    iadd
L20:    invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L23:    ldc_w "\\d+"
L26:    invokevirtual Method java/lang/String matches (Ljava/lang/String;)Z
L29:    ifne L44
L32:    aload_1
L33:    iconst_0
L34:    iload_2
L35:    invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L38:    invokestatic Method com/season/abilities/ability/Abilities id (Ljava/lang/String;)Ljava/lang/String;
L41:    ifnull L51

        .stack append Object java/lang/String Integer
L44:    aload_1
L45:    iconst_0
L46:    iload_2
L47:    invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L50:    astore_1

        .stack same
L51:    aload_1
L52:    invokestatic Method com/season/abilities/ability/Abilities id (Ljava/lang/String;)Ljava/lang/String;
L55:    ifnull L69
L58:    aload_1
L59:    invokestatic Method com/season/abilities/ability/Abilities id (Ljava/lang/String;)Ljava/lang/String;
L62:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L65:    invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L68:    areturn

        .stack same
L69:    aload_1
L70:    invokestatic Method com/season/abilities/clazz/ClassRegistry isCustomEffect (Ljava/lang/String;)Z
L73:    ifeq L80
L76:    ldc_w "WEBWALKER"
L79:    areturn

        .stack same
L80:    aload_1
L81:    invokestatic Method com/season/abilities/clazz/ClassRegistry resolveEffect (Ljava/lang/String;)Lorg/bukkit/potion/PotionEffectType;
L84:    astore_3
L85:    aload_3
L86:    ifnull L105
L89:    aload_3
L90:    invokevirtual Method org/bukkit/potion/PotionEffectType getKey ()Lorg/bukkit/NamespacedKey;
L93:    invokevirtual Method org/bukkit/NamespacedKey getKey ()Ljava/lang/String;
L96:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L99:    invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L102:   goto L112

        .stack append Object org/bukkit/potion/PotionEffectType
L105:   aload_1
L106:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L109:   invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L112:   areturn
L113:   
        .linenumbertable
            L0 347
            L5 348
            L12 349
            L44 350
            L51 352
            L58 353
            L69 355
            L76 356
            L80 358
            L85 359
        .end linenumbertable
    .end code
.end method

.method private show : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;Lorg/bukkit/configuration/ConfigurationSection;)V
    .code stack 6 locals 11
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassEditor classManager Lcom/season/abilities/clazz/ClassManager;
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L7:     aload_3
L8:     invokevirtual Method com/season/abilities/clazz/ClassRegistry byId (Ljava/lang/String;)Ljava/util/Optional;
L11:    aconst_null
L12:    invokevirtual Method java/util/Optional orElse (Ljava/lang/Object;)Ljava/lang/Object;
L15:    checkcast com/season/abilities/clazz/PlayerClass
L18:    astore 5
L20:    aload 4
L22:    ldc "name"
L24:    aload_3
L25:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L30:    astore 6
L32:    aload 4
L34:    ldc "color"
L36:    ldc "&f"
L38:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L43:    astore 7
L45:    aload_1
L46:    aload 5
L48:    ifnull L59
L51:    aload 5
L53:    invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L56:    goto L61

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender
        .end stack
L59:    aload 6

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L61:    aload_3
L62:    aload 4
L64:    ldc_w "enabled"
L67:    iconst_1
L68:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L73:    ifeq L81
L76:    ldc ""
L78:    goto L84

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String
        .end stack
L81:    ldc_w " &c(disabled)"

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L84:    invokedynamic [_504]
L89:    invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L92:    aload_1
L93:    aload 6
L95:    aload 7
L97:    ldc_w "&"
L100:   ldc_w "&\u200B"
L103:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L106:   aload 7
L108:   invokedynamic [_511]
L113:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L116:   aload_1
L117:   aload 4
L119:   ldc_w "icon"
L122:   ldc_w "PAPER"
L125:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L130:   aload 4
L132:   ldc_w "slot"
L135:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection contains (Ljava/lang/String;)Z 2
L140:   ifeq L159
L143:   aload 4
L145:   ldc_w "slot"
L148:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;)I 2
L153:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L156:   goto L162

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L159:   ldc_w "auto"

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/io/Serializable
        .end stack
L162:   invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L165:   invokedynamic [_520]
L170:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L173:   aload_1
L174:   aload 5
L176:   ifnull L187
L179:   aload 5
L181:   invokevirtual Method com/season/abilities/clazz/PlayerClass getEffectLabel ()Ljava/lang/String;
L184:   goto L203

        .stack stack_1 Object org/bukkit/command/CommandSender
L187:   ldc_w ", "
L190:   aload 4
L192:   ldc_w "effects"
L195:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L200:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L203:   invokedynamic [_526]
L208:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L211:   aload_1
L212:   aload 4
L214:   ldc_w "permission"
L217:   ldc ""
L219:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L224:   invokevirtual Method java/lang/String isEmpty ()Z
L227:   ifeq L236
L230:   ldc_w "none"
L233:   goto L246

        .stack stack_1 Object org/bukkit/command/CommandSender
L236:   aload 4
L238:   ldc_w "permission"
L241:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L246:   aload 4
L248:   ldc_w "max-players"
L251:   iconst_0
L252:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L257:   ifne L266
L260:   ldc_w "unlimited"
L263:   goto L279

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L266:   aload 4
L268:   ldc_w "max-players"
L271:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;)I 2
L276:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/io/Serializable
        .end stack
L279:   invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L282:   invokedynamic [_537]
L287:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L290:   aload 4
L292:   ldc_w "locked"
L295:   iconst_0
L296:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L301:   ifeq L329
L304:   aload_1
L305:   aload 4
L307:   ldc_w "unlock-permission"
L310:   aload_3
L311:   invokedynamic [_365]
L316:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L321:   invokedynamic [_538]
L326:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]

        .stack same
L329:   aload 4
L331:   ldc_w "description"
L334:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L339:   astore 8
L341:   aload_1
L342:   aload 8
L344:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L349:   ifeq L358
L352:   ldc_w " &8none"
L355:   goto L360

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String Object java/util/List
            stack Object org/bukkit/command/CommandSender
        .end stack
L358:   ldc ""

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String Object java/util/List
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L360:   invokedynamic [_542]
L365:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L368:   aload 8
L370:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L375:   astore 9

        .stack append Object java/util/Iterator
L377:   aload 9
L379:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L384:   ifeq L413
L387:   aload 9
L389:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L394:   checkcast java/lang/String
L397:   astore 10
L399:   aload_1
L400:   aload 10
L402:   invokedynamic [_556]
L407:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L410:   goto L377

        .stack chop 1
L413:   aload_1
L414:   aload_2
L415:   aload_3
L416:   ldc_w "|"
L419:   getstatic Field com/season/abilities/clazz/ClassEditor FIELDS Ljava/util/List;
L422:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L425:   invokedynamic [_559]
L430:   invokestatic Method com/season/abilities/clazz/ClassEditor send [_67]
L433:   return
L434:   
        .linenumbertable
            L0 363
            L20 364
            L32 365
            L45 366
            L62 367
            L89 366
            L92 368
            L116 369
            L130 370
            L170 369
            L173 371
            L211 372
            L246 373
            L287 372
            L290 374
            L304 375
            L329 377
            L341 378
            L368 379
            L399 380
            L410 381
            L413 382
            L433 383
        .end linenumbertable
    .end code
.end method

.method public complete : ([Ljava/lang/String;)Ljava/util/List;
    .code stack 4 locals 6
L0:     aload_1
L1:     iconst_0
L2:     aaload
L3:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L6:     invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L9:     astore_2
L10:    aload_1
L11:    arraylength
L12:    iconst_2
L13:    if_icmpne L53
L16:    aload_2
L17:    ldc_w "create"
L20:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L23:    ifeq L35
L26:    ldc_w "<id>"
L29:    invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L32:    goto L52

        .stack append Object java/lang/String
L35:    new java/util/ArrayList
L38:    dup
L39:    aload_0
L40:    invokevirtual Method com/season/abilities/clazz/ClassEditor classes ()Lorg/bukkit/configuration/ConfigurationSection;
L43:    iconst_0
L44:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L49:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V

        .stack stack_1 Object java/util/List
L52:    areturn

        .stack same
L53:    aload_2
L54:    ldc_w "delete"
L57:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L60:    ifeq L75
L63:    aload_1
L64:    arraylength
L65:    iconst_3
L66:    if_icmpne L75
L69:    ldc "confirm"
L71:    invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L74:    areturn

        .stack same
L75:    aload_2
L76:    ldc_w "edit"
L79:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L82:    ifne L89
L85:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L88:    areturn

        .stack same
L89:    aload_1
L90:    arraylength
L91:    iconst_3
L92:    if_icmpne L99
L95:    getstatic Field com/season/abilities/clazz/ClassEditor FIELDS Ljava/util/List;
L98:    areturn

        .stack same
L99:    aload_1
L100:   iconst_2
L101:   aaload
L102:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L105:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L108:   astore_3
L109:   aload_1
L110:   arraylength
L111:   iconst_4
L112:   if_icmpne L727
L115:   aload_3
L116:   astore 4
L118:   iconst_m1
L119:   istore 5
L121:   aload 4
L123:   invokevirtual Method java/lang/String hashCode ()I
L126:   lookupswitch
            -1833928446 : L241
            -1609594047 : L258
            -1354842676 : L325
            -1306084975 : L224
            -1097452790 : L275
            -517618225 : L396
            107876 : L360
            3226745 : L342
            3533310 : L378
            94842723 : L309
            592437240 : L292
            default : L411

        .stack append Object java/lang/String Object java/lang/String Integer
L224:   aload 4
L226:   ldc_w "effect"
L229:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L232:   ifeq L411
L235:   iconst_0
L236:   istore 5
L238:   goto L411

        .stack same
L241:   aload 4
L243:   ldc_w "effects"
L246:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L249:   ifeq L411
L252:   iconst_1
L253:   istore 5
L255:   goto L411

        .stack same
L258:   aload 4
L260:   ldc_w "enabled"
L263:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L266:   ifeq L411
L269:   iconst_2
L270:   istore 5
L272:   goto L411

        .stack same
L275:   aload 4
L277:   ldc_w "locked"
L280:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L283:   ifeq L411
L286:   iconst_3
L287:   istore 5
L289:   goto L411

        .stack same
L292:   aload 4
L294:   ldc_w "unlock-permission"
L297:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L300:   ifeq L411
L303:   iconst_4
L304:   istore 5
L306:   goto L411

        .stack same
L309:   aload 4
L311:   ldc "color"
L313:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L316:   ifeq L411
L319:   iconst_5
L320:   istore 5
L322:   goto L411

        .stack same
L325:   aload 4
L327:   ldc "colour"
L329:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L332:   ifeq L411
L335:   bipush 6
L337:   istore 5
L339:   goto L411

        .stack same
L342:   aload 4
L344:   ldc_w "icon"
L347:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L350:   ifeq L411
L353:   bipush 7
L355:   istore 5
L357:   goto L411

        .stack same
L360:   aload 4
L362:   ldc_w "max"
L365:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L368:   ifeq L411
L371:   bipush 8
L373:   istore 5
L375:   goto L411

        .stack same
L378:   aload 4
L380:   ldc_w "slot"
L383:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L386:   ifeq L411
L389:   bipush 9
L391:   istore 5
L393:   goto L411

        .stack same
L396:   aload 4
L398:   ldc_w "permission"
L401:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L404:   ifeq L411
L407:   bipush 10
L409:   istore 5

        .stack same
L411:   iload 5
L413:   tableswitch 0
            L472
            L472
            L487
            L487
            L499
            L519
            L519
            L642
            L676
            L691
            L700
            default : L723

        .stack same
L472:   ldc_w "add"
L475:   ldc_w "remove"
L478:   ldc_w "clear"
L481:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L484:   goto L726

        .stack same
L487:   ldc_w "true"
L490:   ldc_w "false"
L493:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L496:   goto L726

        .stack same
L499:   aload_1
L500:   iconst_1
L501:   aaload
L502:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L505:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L508:   invokedynamic [_365]
L513:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L516:   goto L726

        .stack same
L519:   bipush 17
L521:   anewarray java/lang/String
L524:   dup
L525:   iconst_0
L526:   ldc_w "&0"
L529:   aastore
L530:   dup
L531:   iconst_1
L532:   ldc_w "&1"
L535:   aastore
L536:   dup
L537:   iconst_2
L538:   ldc_w "&2"
L541:   aastore
L542:   dup
L543:   iconst_3
L544:   ldc_w "&3"
L547:   aastore
L548:   dup
L549:   iconst_4
L550:   ldc_w "&4"
L553:   aastore
L554:   dup
L555:   iconst_5
L556:   ldc_w "&5"
L559:   aastore
L560:   dup
L561:   bipush 6
L563:   ldc_w "&6"
L566:   aastore
L567:   dup
L568:   bipush 7
L570:   ldc_w "&7"
L573:   aastore
L574:   dup
L575:   bipush 8
L577:   ldc_w "&8"
L580:   aastore
L581:   dup
L582:   bipush 9
L584:   ldc_w "&9"
L587:   aastore
L588:   dup
L589:   bipush 10
L591:   ldc_w "&a"
L594:   aastore
L595:   dup
L596:   bipush 11
L598:   ldc_w "&b"
L601:   aastore
L602:   dup
L603:   bipush 12
L605:   ldc_w "&c"
L608:   aastore
L609:   dup
L610:   bipush 13
L612:   ldc_w "&d"
L615:   aastore
L616:   dup
L617:   bipush 14
L619:   ldc_w "&e"
L622:   aastore
L623:   dup
L624:   bipush 15
L626:   ldc "&f"
L628:   aastore
L629:   dup
L630:   bipush 16
L632:   ldc_w "&#"
L635:   aastore
L636:   invokestatic InterfaceMethod java/util/List of ([Ljava/lang/Object;)Ljava/util/List;
L639:   goto L726

        .stack same_extended
L642:   invokestatic Method org/bukkit/Material values ()[Lorg/bukkit/Material;
L645:   invokestatic Method java/util/Arrays stream ([Ljava/lang/Object;)Ljava/util/stream/Stream;
L648:   invokedynamic [_620]
L653:   invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L658:   invokedynamic [_629]
L663:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L668:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L673:   goto L726

        .stack same
L676:   ldc_w "0"
L679:   ldc_w "5"
L682:   ldc_w "10"
L685:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L688:   goto L726

        .stack same
L691:   ldc_w "auto"
L694:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L697:   goto L726

        .stack same
L700:   ldc_w "none"
L703:   aload_1
L704:   iconst_1
L705:   aaload
L706:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L709:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L712:   invokedynamic [_646]
L717:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L720:   goto L726

        .stack same
L723:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;

        .stack full
            locals Object com/season/abilities/clazz/ClassEditor Object [Ljava/lang/String; Object java/lang/String Object java/lang/String
            stack Object java/util/List
        .end stack
L726:   areturn

        .stack same
L727:   aload_1
L728:   arraylength
L729:   iconst_5
L730:   if_icmpne L876
L733:   aload_3
L734:   ldc_w "effect"
L737:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L740:   ifne L753
L743:   aload_3
L744:   ldc_w "effects"
L747:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L750:   ifeq L876

        .stack same
L753:   aload_1
L754:   iconst_3
L755:   aaload
L756:   ldc_w "remove"
L759:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L762:   ifeq L827
L765:   aload_0
L766:   invokevirtual Method com/season/abilities/clazz/ClassEditor classes ()Lorg/bukkit/configuration/ConfigurationSection;
L769:   aload_1
L770:   iconst_1
L771:   aaload
L772:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L775:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L778:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L783:   astore 4
L785:   aload 4
L787:   ifnonnull L796
L790:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L793:   goto L826

        .stack append Object org/bukkit/configuration/ConfigurationSection
L796:   aload 4
L798:   ldc_w "effects"
L801:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L806:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L811:   invokedynamic [_650]
L816:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L821:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1

        .stack stack_1 Object java/util/List
L826:   areturn

        .stack chop 1
L827:   new java/util/ArrayList
L830:   dup
L831:   invokespecial Method java/util/ArrayList <init> ()V
L834:   astore 4
L836:   aload 4
L838:   ldc_w "WEBWALKER"
L841:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L846:   pop
L847:   aload 4
L849:   invokestatic Method com/season/abilities/ability/Abilities allIds ()Ljava/util/List;
L852:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L857:   pop
L858:   getstatic Field org/bukkit/Registry EFFECT Lorg/bukkit/Registry;
L861:   aload 4
L863:   invokedynamic [_664]
L868:   invokeinterface InterfaceMethod org/bukkit/Registry forEach (Ljava/util/function/Consumer;)V 2
L873:   aload 4
L875:   areturn

        .stack same
L876:   aload_1
L877:   arraylength
L878:   bipush 6
L880:   if_icmpne L928
L883:   aload_3
L884:   ldc_w "effect"
L887:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L890:   ifne L903
L893:   aload_3
L894:   ldc_w "effects"
L897:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L900:   ifeq L928

        .stack same
L903:   aload_1
L904:   iconst_3
L905:   aaload
L906:   ldc_w "add"
L909:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L912:   ifeq L928
L915:   ldc_w "1"
L918:   ldc_w "2"
L921:   ldc_w "3"
L924:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L927:   areturn

        .stack same
L928:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L931:   areturn
L932:   
        .linenumbertable
            L0 389
            L10 390
            L16 391
            L53 393
            L69 394
            L75 396
            L85 397
            L89 399
            L95 400
            L99 402
            L109 403
            L115 404
            L472 405
            L487 406
            L499 407
            L519 408
            L642 410
            L663 411
            L676 412
            L691 413
            L700 414
            L723 415
            L726 404
            L727 418
            L753 419
            L765 420
            L785 421
            L827 423
            L836 424
            L847 425
            L858 426
            L873 427
            L876 429
            L915 430
            L928 432
        .end linenumbertable
    .end code
    .signature ([Ljava/lang/String;)Ljava/util/List<Ljava/lang/String;>;
.end method

.method private static synthetic lambda$complete$4 : (Ljava/util/List;Lorg/bukkit/potion/PotionEffectType;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method org/bukkit/potion/PotionEffectType getKey ()Lorg/bukkit/NamespacedKey;
L5:     invokevirtual Method org/bukkit/NamespacedKey getKey ()Ljava/lang/String;
L8:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L11:    invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L14:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L19:    pop
L20:    return
L21:    
        .linenumbertable
            L0 426
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$complete$3 : (Lorg/bukkit/Material;)Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method org/bukkit/Material name ()Ljava/lang/String;
L4:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L7:     invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L10:    areturn
L11:    
        .linenumbertable
            L0 411
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$editEffects$2 : (Ljava/lang/String;Ljava/lang/String;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     invokestatic Method com/season/abilities/clazz/ClassEditor effectKey (Ljava/lang/String;)Ljava/lang/String;
L4:     aload_0
L5:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 332
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$editEffects$1 : (Ljava/lang/String;Ljava/lang/String;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     invokestatic Method com/season/abilities/clazz/ClassEditor effectKey (Ljava/lang/String;)Ljava/lang/String;
L4:     aload_0
L5:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 319
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$editEffects$0 : (Ljava/lang/String;Ljava/lang/String;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     invokestatic Method com/season/abilities/clazz/ClassEditor effectKey (Ljava/lang/String;)Ljava/lang/String;
L4:     aload_0
L5:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 287
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 4 locals 0
L0:     bipush 12
L2:     anewarray java/lang/String
L5:     dup
L6:     iconst_0
L7:     ldc "name"
L9:     aastore
L10:    dup
L11:    iconst_1
L12:    ldc "color"
L14:    aastore
L15:    dup
L16:    iconst_2
L17:    ldc_w "icon"
L20:    aastore
L21:    dup
L22:    iconst_3
L23:    ldc_w "effect"
L26:    aastore
L27:    dup
L28:    iconst_4
L29:    ldc_w "description"
L32:    aastore
L33:    dup
L34:    iconst_5
L35:    ldc_w "permission"
L38:    aastore
L39:    dup
L40:    bipush 6
L42:    ldc_w "max"
L45:    aastore
L46:    dup
L47:    bipush 7
L49:    ldc_w "enabled"
L52:    aastore
L53:    dup
L54:    bipush 8
L56:    ldc_w "slot"
L59:    aastore
L60:    dup
L61:    bipush 9
L63:    ldc_w "locked"
L66:    aastore
L67:    dup
L68:    bipush 10
L70:    ldc_w "unlock-permission"
L73:    aastore
L74:    dup
L75:    bipush 11
L77:    ldc_w "unlock-task"
L80:    aastore
L81:    invokestatic InterfaceMethod java/util/List of ([Ljava/lang/Object;)Ljava/util/List;
L84:    putstatic Field com/season/abilities/clazz/ClassEditor FIELDS Ljava/util/List;
L87:    return
L88:    
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassEditor.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_22] = Utf8 ()Lorg/bukkit/configuration/file/FileConfiguration;
.const [_60] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "&7Usage: &f/\u0001 create \\<id> [display name]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_67] = Utf8 (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
.const [_114] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "&cA class called &f\u0001&c already exists. Use &f/\u0001 edit \u0001&c." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_161] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_162] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.name" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_167] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.color" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_170] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.icon" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_175] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.effects" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_179] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.description" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_187] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.permission" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_190] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.max-players" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_197] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "\u0001.enabled" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_206] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&aCreated class &f\u0001 &8(\u0001)&a \u2014 it's already in the class menu." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_209] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Next, give it an effect: &f/\u0001 edit \u0001 effect add SPEED 1" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_210] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7See everything you can change: &f/\u0001 edit \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_211] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 delete \\<id> confirm" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_212] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&cNo class called &f\u0001&c." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_218] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&cThis deletes the class &f\u0001&c from config.yml." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_221] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Type &f/\u0001 delete \u0001 confirm &7to continue." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_222] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&8Tip: &7/\u0001 edit \u0001 enabled false &8hides it instead." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_223] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&aDeleted class &f\u0001&a." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_224] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \\<id> [setting] [value]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_234] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Classes: &f\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_236] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&cNo class called &f\u0001&c. Create it with &f/\u0001 create \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_299] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 name \\<display name>" : makeConcatWithConstants [_208]
.const [_300] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 color \\<&6 | &#E07A5F>" : makeConcatWithConstants [_208]
.const [_304] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Hold an item, or use &f/\u0001 edit \u0001 icon \\<item>" : makeConcatWithConstants [_208]
.const [_312] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&cUnknown item &f\u0001&c." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_317] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 description &7line one | line two" : makeConcatWithConstants [_208]
.const [_333] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_350] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 max \\<number> &8(0 = unlimited)" : makeConcatWithConstants [_208]
.const [_355] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 enabled \\<true|false>" : makeConcatWithConstants [_208]
.const [_359] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 locked \\<true|false>" : makeConcatWithConstants [_208]
.const [_360] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "\u0001.locked" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_361] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "\u0001.unlock-permission" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_365] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "finality.unlock.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_366] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 unlock-permission \\<permission>" : makeConcatWithConstants [_208]
.const [_367] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 unlock-task &7Win 10 duels | to unlock." : makeConcatWithConstants [_208]
.const [_368] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "\u0001.unlock-task" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_371] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "\u0001.slot" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_373] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 slot \\<0-53|auto>" : makeConcatWithConstants [_208]
.const [_378] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&cUnknown setting. Use one of: &f\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_379] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&aUpdated &f\u0001&a \u0001." : makeConcatWithConstants [_208]
.const [_384] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Effects: &f\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_385] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 effect add \\<effect> [level]" : makeConcatWithConstants [_208]
.const [_386] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7       &f/\u0001 edit \u0001 effect remove \\<effect>" : makeConcatWithConstants [_208]
.const [_387] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7       &f/\u0001 edit \u0001 effect clear" : makeConcatWithConstants [_208]
.const [_408] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_798] MethodType (Ljava/lang/String;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_432] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&cThat needs a number, e.g. &f\u0001 15%" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_433] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "\u0001:\u0001" : makeConcatWithConstants [_208]
.const [_441] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&cUnknown effect &f\u0001&c. Press TAB to see them." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_461] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_808] MethodType (Ljava/lang/String;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_462] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "\u0001:\u0001" : makeConcatWithConstants (Ljava/lang/String;I)Ljava/lang/String;
.const [_465] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&7Usage: &f/\u0001 edit \u0001 effect remove \\<effect>" : makeConcatWithConstants [_208]
.const [_466] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_813] MethodType (Ljava/lang/String;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_467] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&c\u0001 doesn't have &f\u0001&c." : makeConcatWithConstants [_208]
.const [_504] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&6Class &8\u00BB \u0001 &8(\u0001)\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_511] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String " &7Name: &f\u0001  &7Colour: &f\u0001 \u0001\u25A0\u25A0\u25A0" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_520] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String " &7Icon: &f\u0001  &7Slot: &f\u0001" : makeConcatWithConstants [_208]
.const [_526] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String " &7Effects: &f\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_537] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String " &7Permission: &f\u0001  &7Max players: &f\u0001" : makeConcatWithConstants [_208]
.const [_538] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String " &7Locked: &cyes &7\u2014 unlock permission: &f\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_542] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String " &7Description:\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_556] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "   \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_559] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "&8Change with &7/\u0001 edit \u0001 \\<\u0001> ..." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_620] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_836] MethodType (Lorg/bukkit/Material;)Z : test ()Ljava/util/function/Predicate;
.const [_629] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_840] MethodType (Lorg/bukkit/Material;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_646] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_860] String "seasonabilities.class.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_650] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_846] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_664] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_850] MethodType (Lorg/bukkit/potion/PotionEffectType;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_798] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassEditor lambda$editEffects$0 (Ljava/lang/String;Ljava/lang/String;)Z
.const [_808] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassEditor lambda$editEffects$1 (Ljava/lang/String;Ljava/lang/String;)Z
.const [_813] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassEditor lambda$editEffects$2 (Ljava/lang/String;Ljava/lang/String;)Z
.const [_836] = MethodHandle invokeVirtual Method org/bukkit/Material isItem ()Z
.const [_840] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassEditor lambda$complete$3 (Lorg/bukkit/Material;)Ljava/lang/String;
.const [_846] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassEditor effectKey (Ljava/lang/String;)Ljava/lang/String;
.const [_850] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassEditor lambda$complete$4 (Ljava/util/List;Lorg/bukkit/potion/PotionEffectType;)V
.const [_860] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;
.const [_208] = Utf8 (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end class
