.version 65 0
.class final super com/season/abilities/SplitConfig
.super java/lang/Object
.field static final OWNER Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
.end fieldattributes
.field static final FILES Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final files Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/String;Lorg/bukkit/configuration/file/YamlConfiguration;>;
.end fieldattributes
.field private merged Lorg/bukkit/configuration/file/YamlConfiguration;

.method <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/LinkedHashMap
L8:     dup
L9:     invokespecial Method java/util/LinkedHashMap <init> ()V
L12:    putfield Field com/season/abilities/SplitConfig files Ljava/util/Map;
L15:    aload_0
L16:    aload_1
L17:    putfield Field com/season/abilities/SplitConfig plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    return
L21:    
        .linenumbertable
            L0 53
            L4 50
            L15 54
            L20 55
        .end linenumbertable
    .end code
.end method

.method static fileFor : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 1
L0:     getstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L3:     aload_0
L4:     ldc "config.yml"
L6:     invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L11:    checkcast java/lang/String
L14:    areturn
L15:    
        .linenumbertable
            L0 58
        .end linenumbertable
    .end code
.end method

.method private file : (Ljava/lang/String;)Ljava/io/File;
    .code stack 4 locals 2
L0:     new java/io/File
L3:     dup
L4:     aload_0
L5:     getfield Field com/season/abilities/SplitConfig plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L8:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L11:    aload_1
L12:    invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L15:    areturn
L16:    
        .linenumbertable
            L0 62
        .end linenumbertable
    .end code
.end method

.method bundled : (Ljava/lang/String;)Lorg/bukkit/configuration/file/YamlConfiguration;
    .code stack 4 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/SplitConfig plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     aload_1
L5:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getResource (Ljava/lang/String;)Ljava/io/InputStream;
L8:     astore_2
L9:     aload_2
L10:    ifnonnull L21
L13:    new org/bukkit/configuration/file/YamlConfiguration
L16:    dup
L17:    invokespecial Method org/bukkit/configuration/file/YamlConfiguration <init> ()V
L20:    areturn

        .stack append Object java/io/InputStream
L21:    new java/io/InputStreamReader
L24:    dup
L25:    aload_2
L26:    getstatic Field java/nio/charset/StandardCharsets UTF_8 Ljava/nio/charset/Charset;
L29:    invokespecial Method java/io/InputStreamReader <init> (Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
L32:    invokestatic Method org/bukkit/configuration/file/YamlConfiguration loadConfiguration (Ljava/io/Reader;)Lorg/bukkit/configuration/file/YamlConfiguration;
L35:    areturn
L36:    
        .linenumbertable
            L0 66
            L9 67
            L13 68
            L21 70
        .end linenumbertable
    .end code
.end method

.method bundledMerged : ()Lorg/bukkit/configuration/file/YamlConfiguration;
    .code stack 4 locals 7
L0:     new org/bukkit/configuration/file/YamlConfiguration
L3:     dup
L4:     invokespecial Method org/bukkit/configuration/file/YamlConfiguration <init> ()V
L7:     astore_1
L8:     getstatic Field com/season/abilities/SplitConfig FILES Ljava/util/List;
L11:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L16:    astore_2

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator
L17:    aload_2
L18:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L23:    ifeq L107
L26:    aload_2
L27:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L32:    checkcast java/lang/String
L35:    astore_3
L36:    aload_0
L37:    aload_3
L38:    invokevirtual Method com/season/abilities/SplitConfig bundled (Ljava/lang/String;)Lorg/bukkit/configuration/file/YamlConfiguration;
L41:    astore 4
L43:    aload 4
L45:    iconst_1
L46:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getKeys (Z)Ljava/util/Set;
L49:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L54:    astore 5

        .stack append Object java/lang/String Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator
L56:    aload 5
L58:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L63:    ifeq L104
L66:    aload 5
L68:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L73:    checkcast java/lang/String
L76:    astore 6
L78:    aload 4
L80:    aload 6
L82:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isConfigurationSection (Ljava/lang/String;)Z
L85:    ifne L101
L88:    aload_1
L89:    aload 6
L91:    aload 4
L93:    aload 6
L95:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration get (Ljava/lang/String;)Ljava/lang/Object;
L98:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L101:   goto L56

        .stack chop 3
L104:   goto L17

        .stack chop 1
L107:   aload_1
L108:   areturn
L109:   
        .linenumbertable
            L0 75
            L8 76
            L36 77
            L43 78
            L78 79
            L88 80
            L101 82
            L104 83
            L107 84
        .end linenumbertable
    .end code
.end method

.method saveDefaults : ()V
    .code stack 3 locals 3
L0:     getstatic Field com/season/abilities/SplitConfig FILES Ljava/util/List;
L3:     invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L8:     astore_1

        .stack append Object java/util/Iterator
L9:     aload_1
L10:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L15:    ifeq L51
L18:    aload_1
L19:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L24:    checkcast java/lang/String
L27:    astore_2
L28:    aload_0
L29:    aload_2
L30:    invokevirtual Method com/season/abilities/SplitConfig file (Ljava/lang/String;)Ljava/io/File;
L33:    invokevirtual Method java/io/File exists ()Z
L36:    ifne L48
L39:    aload_0
L40:    getfield Field com/season/abilities/SplitConfig plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L43:    aload_2
L44:    iconst_0
L45:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveResource (Ljava/lang/String;Z)V

        .stack same
L48:    goto L9

        .stack chop 1
L51:    return
L52:    
        .linenumbertable
            L0 88
            L28 89
            L39 90
            L48 92
            L51 93
        .end linenumbertable
    .end code
.end method

.method splitLegacy : ()V
    .code stack 6 locals 14
L0:     aload_0
L1:     ldc "config.yml"
L3:     invokevirtual Method com/season/abilities/SplitConfig file (Ljava/lang/String;)Ljava/io/File;
L6:     astore_1
L7:     aload_1
L8:     invokevirtual Method java/io/File exists ()Z
L11:    ifeq L26
L14:    aload_0
L15:    ldc "classes.yml"
L17:    invokevirtual Method com/season/abilities/SplitConfig file (Ljava/lang/String;)Ljava/io/File;
L20:    invokevirtual Method java/io/File exists ()Z
L23:    ifeq L27

        .stack append Object java/io/File
L26:    return

        .stack same
L27:    aload_1
L28:    invokestatic Method org/bukkit/configuration/file/YamlConfiguration loadConfiguration (Ljava/io/File;)Lorg/bukkit/configuration/file/YamlConfiguration;
L31:    astore_2
L32:    aload_2
L33:    ldc "classes"
L35:    iconst_1
L36:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration contains (Ljava/lang/String;Z)Z
L39:    ifne L53
L42:    aload_2
L43:    ldc "messages"
L45:    iconst_1
L46:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration contains (Ljava/lang/String;Z)Z
L49:    ifne L53
L52:    return
        .catch java/io/IOException from L53 to L80 using L83

        .stack append Object org/bukkit/configuration/file/YamlConfiguration
L53:    aload_1
L54:    invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L57:    aload_0
L58:    ldc "config-before-split.yml"
L60:    invokevirtual Method com/season/abilities/SplitConfig file (Ljava/lang/String;)Ljava/io/File;
L63:    invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L66:    iconst_1
L67:    anewarray java/nio/file/CopyOption
L70:    dup
L71:    iconst_0
L72:    getstatic Field java/nio/file/StandardCopyOption REPLACE_EXISTING Ljava/nio/file/StandardCopyOption;
L75:    aastore
L76:    invokestatic Method java/nio/file/Files copy (Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
L79:    pop
L80:    goto L100

        .stack stack_1 Object java/io/IOException
L83:    astore_3
L84:    aload_0
L85:    getfield Field com/season/abilities/SplitConfig plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L88:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L91:    getstatic Field java/util/logging/Level WARNING Ljava/util/logging/Level;
L94:    ldc "Could not back up config.yml before splitting it"
L96:    aload_3
L97:    invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack same
L100:   getstatic Field com/season/abilities/SplitConfig FILES Ljava/util/List;
L103:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L108:   astore_3

        .stack append Object java/util/Iterator
L109:   aload_3
L110:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L115:   ifeq L573
L118:   aload_3
L119:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L124:   checkcast java/lang/String
L127:   astore 4
L129:   aload_0
L130:   aload 4
L132:   invokevirtual Method com/season/abilities/SplitConfig bundled (Ljava/lang/String;)Lorg/bukkit/configuration/file/YamlConfiguration;
L135:   astore 5
L137:   aload_2
L138:   iconst_0
L139:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getKeys (Z)Ljava/util/Set;
L142:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L147:   astore 6

        .stack append Object java/lang/String Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator
L149:   aload 6
L151:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L156:   ifeq L532
L159:   aload 6
L161:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L166:   checkcast java/lang/String
L169:   astore 7
L171:   aload 7
L173:   invokestatic Method com/season/abilities/SplitConfig fileFor (Ljava/lang/String;)Ljava/lang/String;
L176:   aload 4
L178:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L181:   ifne L187
L184:   goto L149

        .stack append Object java/lang/String
L187:   aload_2
L188:   aload 7
L190:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration get (Ljava/lang/String;)Ljava/lang/Object;
L193:   astore 8
L195:   aload 7
L197:   ldc "classes"
L199:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L202:   ifeq L427
L205:   aload_2
L206:   ldc "classes"
L208:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L211:   astore 10
L213:   aload 5
L215:   ldc "classes"
L217:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L220:   astore 11
L222:   aload 11
L224:   ifnull L277
L227:   aload 11
L229:   iconst_0
L230:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L235:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L240:   astore 12

        .stack full
            locals Object com/season/abilities/SplitConfig Object java/io/File Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator Object java/lang/String Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator Object java/lang/String Object java/lang/Object Top Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
            stack
        .end stack
L242:   aload 12
L244:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L249:   ifeq L277
L252:   aload 12
L254:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L259:   checkcast java/lang/String
L262:   astore 13
L264:   aload 11
L266:   aload 13
L268:   aconst_null
L269:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L274:   goto L242

        .stack chop 1
L277:   aload 10
L279:   ifnull L424
L282:   aload 10
L284:   iconst_1
L285:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L290:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L295:   astore 12

        .stack append Object java/util/Iterator
L297:   aload 12
L299:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L304:   ifeq L355
L307:   aload 12
L309:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L314:   checkcast java/lang/String
L317:   astore 13
L319:   aload 10
L321:   aload 13
L323:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L328:   ifne L352
L331:   aload 5
L333:   aload 13
L335:   invokedynamic [_190]
L340:   aload 10
L342:   aload 13
L344:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection get (Ljava/lang/String;)Ljava/lang/Object; 2
L349:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L352:   goto L297

        .stack chop 1
L355:   aload 10
L357:   iconst_0
L358:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L363:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L368:   astore 12

        .stack append Object java/util/Iterator
L370:   aload 12
L372:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L377:   ifeq L424
L380:   aload 12
L382:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L387:   checkcast java/lang/String
L390:   astore 13
L392:   aload 5
L394:   aload 13
L396:   invokedynamic [_190]
L401:   iconst_1
L402:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration contains (Ljava/lang/String;Z)Z
L405:   ifne L421
L408:   aload 5
L410:   aload 13
L412:   invokedynamic [_190]
L417:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L420:   pop

        .stack same
L421:   goto L370

        .stack full
            locals Object com/season/abilities/SplitConfig Object java/io/File Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator Object java/lang/String Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator Object java/lang/String Object java/lang/Object
            stack
        .end stack
L424:   goto L529

        .stack same
L427:   aload 8
L429:   instanceof org/bukkit/configuration/ConfigurationSection
L432:   ifeq L520
L435:   aload 8
L437:   checkcast org/bukkit/configuration/ConfigurationSection
L440:   astore 9
L442:   aload 9
L444:   iconst_1
L445:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L450:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L455:   astore 10

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L457:   aload 10
L459:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L464:   ifeq L517
L467:   aload 10
L469:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L474:   checkcast java/lang/String
L477:   astore 11
L479:   aload 9
L481:   aload 11
L483:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L488:   ifne L514
L491:   aload 5
L493:   aload 7
L495:   aload 11
L497:   invokedynamic [_197]
L502:   aload 9
L504:   aload 11
L506:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection get (Ljava/lang/String;)Ljava/lang/Object; 2
L511:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L514:   goto L457

        .stack chop 1
L517:   goto L529

        .stack chop 1
L520:   aload 5
L522:   aload 7
L524:   aload 8
L526:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 2
L529:   goto L149
        .catch java/io/IOException from L532 to L543 using L546

        .stack chop 1
L532:   aload 5
L534:   aload_0
L535:   aload 4
L537:   invokevirtual Method com/season/abilities/SplitConfig file (Ljava/lang/String;)Ljava/io/File;
L540:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration save (Ljava/io/File;)V
L543:   goto L570

        .stack stack_1 Object java/io/IOException
L546:   astore 6
L548:   aload_0
L549:   getfield Field com/season/abilities/SplitConfig plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L552:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L555:   getstatic Field java/util/logging/Level SEVERE Ljava/util/logging/Level;
L558:   aload 4
L560:   invokedynamic [_207]
L565:   aload 6
L567:   invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack chop 2
L570:   goto L109

        .stack chop 1
L573:   aload_0
L574:   getfield Field com/season/abilities/SplitConfig plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L577:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L580:   ldc "Split config.yml into config.yml, classes.yml, abilities.yml, items.yml, menus.yml and messages.yml (old file kept as config-before-split.yml)."
L582:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L585:   return
L586:   
        .linenumbertable
            L0 100
            L7 101
            L26 102
            L27 104
            L32 105
            L52 106
            L53 109
            L80 112
            L83 110
            L84 111
            L100 113
            L129 114
            L137 115
            L171 116
            L184 117
            L187 119
            L195 120
            L205 122
            L213 123
            L222 124
            L227 125
            L264 126
            L274 127
            L277 129
            L282 130
            L319 131
            L331 132
            L352 134
            L355 135
            L392 136
            L408 137
            L421 139
            L424 141
            L442 142
            L479 143
            L491 144
            L514 146
            L520 148
            L529 150
            L532 152
            L543 155
            L546 153
            L548 154
            L570 156
            L573 157
            L585 159
        .end linenumbertable
    .end code
.end method

.method load : ()Lorg/bukkit/configuration/file/YamlConfiguration;
    .code stack 4 locals 6
L0:     aload_0
L1:     getfield Field com/season/abilities/SplitConfig files Ljava/util/Map;
L4:     invokeinterface InterfaceMethod java/util/Map clear ()V 1
L9:     aload_0
L10:    new org/bukkit/configuration/file/YamlConfiguration
L13:    dup
L14:    invokespecial Method org/bukkit/configuration/file/YamlConfiguration <init> ()V
L17:    putfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L20:    getstatic Field com/season/abilities/SplitConfig FILES Ljava/util/List;
L23:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L28:    astore_1

        .stack append Object java/util/Iterator
L29:    aload_1
L30:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L35:    ifeq L133
L38:    aload_1
L39:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L44:    checkcast java/lang/String
L47:    astore_2
L48:    aload_0
L49:    aload_2
L50:    invokevirtual Method com/season/abilities/SplitConfig file (Ljava/lang/String;)Ljava/io/File;
L53:    invokestatic Method org/bukkit/configuration/file/YamlConfiguration loadConfiguration (Ljava/io/File;)Lorg/bukkit/configuration/file/YamlConfiguration;
L56:    astore_3
L57:    aload_3
L58:    aload_0
L59:    aload_2
L60:    invokevirtual Method com/season/abilities/SplitConfig bundled (Ljava/lang/String;)Lorg/bukkit/configuration/file/YamlConfiguration;
L63:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration setDefaults (Lorg/bukkit/configuration/Configuration;)V
L66:    aload_0
L67:    getfield Field com/season/abilities/SplitConfig files Ljava/util/Map;
L70:    aload_2
L71:    aload_3
L72:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L77:    pop
L78:    aload_3
L79:    iconst_0
L80:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getKeys (Z)Ljava/util/Set;
L83:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L88:    astore 4

        .stack append Object java/lang/String Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator
L90:    aload 4
L92:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L97:    ifeq L130
L100:   aload 4
L102:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L107:   checkcast java/lang/String
L110:   astore 5
L112:   aload_0
L113:   getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L116:   aload 5
L118:   aload_3
L119:   aload 5
L121:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration get (Ljava/lang/String;)Ljava/lang/Object;
L124:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L127:   goto L90

        .stack chop 3
L130:   goto L29

        .stack chop 1
L133:   aload_0
L134:   getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L137:   aload_0
L138:   invokevirtual Method com/season/abilities/SplitConfig bundledMerged ()Lorg/bukkit/configuration/file/YamlConfiguration;
L141:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration setDefaults (Lorg/bukkit/configuration/Configuration;)V
L144:   aload_0
L145:   getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L148:   areturn
L149:   
        .linenumbertable
            L0 162
            L9 163
            L20 164
            L48 165
            L57 166
            L66 167
            L78 168
            L112 169
            L127 170
            L130 171
            L133 172
            L144 173
        .end linenumbertable
    .end code
.end method

.method get : ()Lorg/bukkit/configuration/file/FileConfiguration;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L4:     ifnonnull L12
L7:     aload_0
L8:     invokevirtual Method com/season/abilities/SplitConfig load ()Lorg/bukkit/configuration/file/YamlConfiguration;
L11:    pop

        .stack same
L12:    aload_0
L13:    getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L16:    areturn
L17:    
        .linenumbertable
            L0 177
            L7 178
            L12 180
        .end linenumbertable
    .end code
.end method

.method save : ()V
    .code stack 4 locals 5
L0:     aload_0
L1:     getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L4:     ifnonnull L8
L7:     return

        .stack same
L8:     aload_0
L9:     getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L12:    iconst_0
L13:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getKeys (Z)Ljava/util/Set;
L16:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L21:    astore_1

        .stack append Object java/util/Iterator
L22:    aload_1
L23:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L28:    ifeq L95
L31:    aload_1
L32:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L37:    checkcast java/lang/String
L40:    astore_2
L41:    aload_0
L42:    getfield Field com/season/abilities/SplitConfig files Ljava/util/Map;
L45:    aload_2
L46:    invokestatic Method com/season/abilities/SplitConfig fileFor (Ljava/lang/String;)Ljava/lang/String;
L49:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L54:    checkcast org/bukkit/configuration/file/YamlConfiguration
L57:    astore_3
L58:    aload_3
L59:    ifnonnull L65
L62:    goto L22

        .stack append Object java/lang/String Object org/bukkit/configuration/file/YamlConfiguration
L65:    aload_0
L66:    getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L69:    aload_2
L70:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration get (Ljava/lang/String;)Ljava/lang/Object;
L73:    astore 4
L75:    aload_3
L76:    aload_2
L77:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration get (Ljava/lang/String;)Ljava/lang/Object;
L80:    aload 4
L82:    if_acmpeq L92
L85:    aload_3
L86:    aload_2
L87:    aload 4
L89:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 2
L92:    goto L22

        .stack chop 1
L95:    aload_0
L96:    getfield Field com/season/abilities/SplitConfig files Ljava/util/Map;
L99:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L104:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L109:   astore_1

        .stack append Object java/util/Iterator
L110:   aload_1
L111:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L116:   ifeq L202
L119:   aload_1
L120:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L125:   checkcast java/util/Map$Entry
L128:   astore_2
L129:   aload_2
L130:   invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L135:   checkcast org/bukkit/configuration/file/YamlConfiguration
L138:   iconst_0
L139:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getKeys (Z)Ljava/util/Set;
L142:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L147:   astore_3

        .stack append Object java/util/Map$Entry Object java/util/Iterator
L148:   aload_3
L149:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L154:   ifeq L199
L157:   aload_3
L158:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L163:   checkcast java/lang/String
L166:   astore 4
L168:   aload_0
L169:   getfield Field com/season/abilities/SplitConfig merged Lorg/bukkit/configuration/file/YamlConfiguration;
L172:   aload 4
L174:   iconst_1
L175:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration contains (Ljava/lang/String;Z)Z
L178:   ifne L196
L181:   aload_2
L182:   invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L187:   checkcast org/bukkit/configuration/file/YamlConfiguration
L190:   aload 4
L192:   aconst_null
L193:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L196:   goto L148

        .stack chop 2
L199:   goto L110

        .stack chop 1
L202:   aload_0
L203:   getfield Field com/season/abilities/SplitConfig files Ljava/util/Map;
L206:   invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L211:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L216:   astore_1

        .stack append Object java/util/Iterator
L217:   aload_1
L218:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L223:   ifeq L296
L226:   aload_1
L227:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L232:   checkcast java/util/Map$Entry
L235:   astore_2
        .catch java/io/IOException from L236 to L261 using L264
L236:   aload_2
L237:   invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L242:   checkcast org/bukkit/configuration/file/YamlConfiguration
L245:   aload_0
L246:   aload_2
L247:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L252:   checkcast java/lang/String
L255:   invokevirtual Method com/season/abilities/SplitConfig file (Ljava/lang/String;)Ljava/io/File;
L258:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration save (Ljava/io/File;)V
L261:   goto L293

        .stack full
            locals Object com/season/abilities/SplitConfig Object java/util/Iterator Object java/util/Map$Entry
            stack Object java/io/IOException
        .end stack
L264:   astore_3
L265:   aload_0
L266:   getfield Field com/season/abilities/SplitConfig plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L269:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L272:   getstatic Field java/util/logging/Level SEVERE Ljava/util/logging/Level;
L275:   aload_2
L276:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L281:   checkcast java/lang/String
L284:   invokedynamic [_250]
L289:   aload_3
L290:   invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack chop 1
L293:   goto L217

        .stack chop 1
L296:   return
L297:   
        .linenumbertable
            L0 184
            L7 185
            L8 188
            L41 189
            L58 190
            L62 191
            L65 193
            L75 194
            L85 195
            L92 197
            L95 199
            L129 200
            L168 201
            L181 202
            L196 204
            L199 205
            L202 206
            L236 208
            L261 211
            L264 209
            L265 210
            L293 212
            L296 213
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 6 locals 2
L0:     new java/util/LinkedHashMap
L3:     dup
L4:     invokespecial Method java/util/LinkedHashMap <init> ()V
L7:     putstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L10:    ldc "config.yml"
L12:    ldc "classes.yml"
L14:    ldc "abilities.yml"
L16:    ldc "items.yml"
L18:    ldc "menus.yml"
L20:    ldc_w "messages.yml"
L23:    invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L26:    putstatic Field com/season/abilities/SplitConfig FILES Ljava/util/List;
L29:    bipush 11
L31:    anewarray java/lang/String
L34:    dup
L35:    iconst_0
L36:    ldc_w "config-version"
L39:    aastore
L40:    dup
L41:    iconst_1
L42:    ldc_w "season-id"
L45:    aastore
L46:    dup
L47:    iconst_2
L48:    ldc_w "season-name"
L51:    aastore
L52:    dup
L53:    iconst_3
L54:    ldc_w "join-mode"
L57:    aastore
L58:    dup
L59:    iconst_4
L60:    ldc_w "special"
L63:    aastore
L64:    dup
L65:    iconst_5
L66:    ldc_w "bypass"
L69:    aastore
L70:    dup
L71:    bipush 6
L73:    ldc_w "teams"
L76:    aastore
L77:    dup
L78:    bipush 7
L80:    ldc_w "anticheat"
L83:    aastore
L84:    dup
L85:    bipush 8
L87:    ldc_w "discord"
L90:    aastore
L91:    dup
L92:    bipush 9
L94:    ldc_w "guide"
L97:    aastore
L98:    dup
L99:    bipush 10
L101:   ldc_w "world-hide"
L104:   aastore
L105:   invokestatic InterfaceMethod java/util/List of ([Ljava/lang/Object;)Ljava/util/List;
L108:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L113:   astore_0

        .stack append Object java/util/Iterator
L114:   aload_0
L115:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L120:   ifeq L148
L123:   aload_0
L124:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L129:   checkcast java/lang/String
L132:   astore_1
L133:   getstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L136:   aload_1
L137:   ldc "config.yml"
L139:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L144:   pop
L145:   goto L114

        .stack chop 1
L148:   getstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L151:   ldc "classes"
L153:   ldc "classes.yml"
L155:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L160:   pop
L161:   getstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L164:   ldc_w "abilities"
L167:   ldc "abilities.yml"
L169:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L174:   pop
L175:   getstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L178:   ldc_w "webwalker"
L181:   ldc "abilities.yml"
L183:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L188:   pop
L189:   ldc_w "menu"
L192:   ldc_w "players-menu"
L195:   ldc_w "roster"
L198:   ldc_w "reset-menu"
L201:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L204:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L209:   astore_0

        .stack append Object java/util/Iterator
L210:   aload_0
L211:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L216:   ifeq L244
L219:   aload_0
L220:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L225:   checkcast java/lang/String
L228:   astore_1
L229:   getstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L232:   aload_1
L233:   ldc "menus.yml"
L235:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L240:   pop
L241:   goto L210

        .stack chop 1
L244:   ldc_w "roll"
L247:   ldc_w "extra-item"
L250:   ldc_w "reset-item"
L253:   ldc_w "upgrade"
L256:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L259:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L264:   astore_0

        .stack append Object java/util/Iterator
L265:   aload_0
L266:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L271:   ifeq L299
L274:   aload_0
L275:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L280:   checkcast java/lang/String
L283:   astore_1
L284:   getstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L287:   aload_1
L288:   ldc "items.yml"
L290:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L295:   pop
L296:   goto L265

        .stack chop 1
L299:   getstatic Field com/season/abilities/SplitConfig OWNER Ljava/util/Map;
L302:   ldc "messages"
L304:   ldc_w "messages.yml"
L307:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L312:   pop
L313:   return
L314:   
        .linenumbertable
            L0 28
            L10 29
            L29 33
            L133 35
            L145 36
            L148 37
            L161 38
            L175 39
            L189 40
            L229 41
            L241 42
            L244 43
            L284 44
            L296 45
            L299 46
            L313 47
        .end linenumbertable
    .end code
.end method
.sourcefile "SplitConfig.java"
.bootstrapmethods
.innerclasses
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_190] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_197] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_207] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Could not write \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_250] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Could not save \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.end class
