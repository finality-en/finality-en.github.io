.version 65 0
.class public final super com/season/abilities/roll/RollMenu
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private static final STRIP_START I = 9
.field private static final CENTER I = 13
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final roll Lcom/season/abilities/roll/ClassRoll;
.field private final spinning Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Lcom/season/abilities/roll/RollMenu$Spin;>;
.end fieldattributes

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/roll/ClassRoll;)V
    .code stack 3 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/concurrent/ConcurrentHashMap
L8:     dup
L9:     invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L12:    putfield Field com/season/abilities/roll/RollMenu spinning Ljava/util/Map;
L15:    aload_0
L16:    aload_1
L17:    putfield Field com/season/abilities/roll/RollMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    aload_0
L21:    aload_2
L22:    putfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L25:    aload_0
L26:    aload_3
L27:    putfield Field com/season/abilities/roll/RollMenu roll Lcom/season/abilities/roll/ClassRoll;
L30:    return
L31:    
        .linenumbertable
            L0 55
            L4 53
            L15 56
            L20 57
            L25 58
            L30 59
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "roll"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/roll/RollMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "roll"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 62
            L13 63
        .end linenumbertable
    .end code
.end method

.method private weight : (Ljava/lang/String;)D
    .code stack 6 locals 2
L0:     dconst_0
L1:     aload_0
L2:     invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L5:     aload_1
L6:     invokedynamic [_48]
L11:    dconst_1
L12:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L17:    invokestatic Method java/lang/Math max (DD)D
L20:    dreturn
L21:    
        .linenumbertable
            L0 69
        .end linenumbertable
    .end code
.end method

.method private rarityName : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 5 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_1
L5:     invokedynamic [_64]
L10:    aload_1
L11:    iconst_0
L12:    iconst_1
L13:    invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L16:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L19:    invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L22:    aload_1
L23:    iconst_1
L24:    invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L27:    invokedynamic [_84]
L32:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L37:    areturn
L38:    
        .linenumbertable
            L0 73
        .end linenumbertable
    .end code
.end method

.method private pool : ()Ljava/util/List;
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L7:     invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;
L10:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L15:    invokedynamic [_108]
L20:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L25:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L30:    areturn
L31:    
        .linenumbertable
            L0 77
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method private trashChance : ()D
    .code stack 8 locals 1
L0:     dconst_0
L1:     ldc2_w 1e2
L4:     aload_0
L5:     invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L8:     ldc "trash.chance"
L10:    ldc2_w 5e1
L13:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L18:    invokestatic Method java/lang/Math min (DD)D
L21:    invokestatic Method java/lang/Math max (DD)D
L24:    dreturn
L25:    
        .linenumbertable
            L0 92
        .end linenumbertable
    .end code
.end method

.method private trashItems : ()Ljava/util/List;
    .code stack 10 locals 12
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_1
L8:     aload_0
L9:     invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L12:    ldc "trash.items"
L14:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getMapList (Ljava/lang/String;)Ljava/util/List; 2
L19:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L24:    astore_2

        .stack append Object java/util/List Object java/util/Iterator
L25:    aload_2
L26:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L31:    ifeq L228
L34:    aload_2
L35:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L40:    checkcast java/util/Map
L43:    astore_3
L44:    aload_3
L45:    ldc "material"
L47:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L52:    astore 4
L54:    aload_3
L55:    ldc "name"
L57:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L62:    astore 5
L64:    aload_3
L65:    ldc "lore"
L67:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L72:    astore 6
L74:    aload_3
L75:    ldc "weight"
L77:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L82:    astore 7
L84:    new java/util/ArrayList
L87:    dup
L88:    invokespecial Method java/util/ArrayList <init> ()V
L91:    astore 8
L93:    aload 6
L95:    instanceof java/util/List
L98:    ifeq L125
L101:   aload 6
L103:   checkcast java/util/List
L106:   astore 9
L108:   aload 9
L110:   aload 8
L112:   invokedynamic [_167]
L117:   invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L122:   goto L143

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object java/util/List Object java/util/Iterator Object java/util/Map Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/util/List
            stack
        .end stack
L125:   aload 6
L127:   ifnull L143
L130:   aload 8
L132:   aload 6
L134:   invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L137:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L142:   pop

        .stack same
L143:   dconst_1
L144:   dstore 9
L146:   aload 7
L148:   instanceof java/lang/Number
L151:   ifeq L168
L154:   aload 7
L156:   checkcast java/lang/Number
L159:   astore 11
L161:   aload 11
L163:   invokevirtual Method java/lang/Number doubleValue ()D
L166:   dstore 9

        .stack append Double
L168:   aload_1
L169:   new com/season/abilities/roll/RollMenu$Trash
L172:   dup
L173:   aload 4
L175:   ifnonnull L182
L178:   aconst_null
L179:   goto L187

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object java/util/List Object java/util/Iterator Object java/util/Map Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/util/List Double
            stack Object java/util/List Uninitialized L169 Uninitialized L169
        .end stack
L182:   aload 4
L184:   invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object java/util/List Object java/util/Iterator Object java/util/Map Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/util/List Double
            stack Object java/util/List Uninitialized L169 Uninitialized L169 Object java/lang/String
        .end stack
L187:   getstatic Field org/bukkit/Material STICK Lorg/bukkit/Material;
L190:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L193:   aload 5
L195:   ifnonnull L203
L198:   ldc "&7Junk"
L200:   goto L208

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object java/util/List Object java/util/Iterator Object java/util/Map Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/util/List Double
            stack Object java/util/List Uninitialized L169 Uninitialized L169 Object org/bukkit/Material
        .end stack
L203:   aload 5
L205:   invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object java/util/List Object java/util/Iterator Object java/util/Map Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/lang/Object Object java/util/List Double
            stack Object java/util/List Uninitialized L169 Uninitialized L169 Object org/bukkit/Material Object java/lang/String
        .end stack
L208:   aload 8
L210:   dconst_0
L211:   dload 9
L213:   invokestatic Method java/lang/Math max (DD)D
L216:   invokespecial Method com/season/abilities/roll/RollMenu$Trash <init> (Lorg/bukkit/Material;Ljava/lang/String;Ljava/util/List;D)V
L219:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L224:   pop
L225:   goto L25

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object java/util/List
            stack
        .end stack
L228:   aload_1
L229:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L234:   ifeq L262
L237:   aload_1
L238:   new com/season/abilities/roll/RollMenu$Trash
L241:   dup
L242:   getstatic Field org/bukkit/Material STICK Lorg/bukkit/Material;
L245:   ldc "&7Wet Stick"
L247:   ldc "&8Still dripping."
L249:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L252:   dconst_1
L253:   invokespecial Method com/season/abilities/roll/RollMenu$Trash <init> (Lorg/bukkit/Material;Ljava/lang/String;Ljava/util/List;D)V
L256:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L261:   pop

        .stack same
L262:   aload_1
L263:   areturn
L264:   
        .linenumbertable
            L0 96
            L8 97
            L44 98
            L54 99
            L64 100
            L74 101
            L84 102
            L93 103
            L108 104
            L125 105
            L130 106
            L143 108
            L146 109
            L161 110
            L168 112
            L193 113
            L219 112
            L225 114
            L228 115
            L237 116
            L262 118
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/roll/RollMenu$Trash;>;
.end method

.method private pickTrash : (Ljava/util/List;)Lcom/season/abilities/roll/RollMenu$Trash;
    .code stack 4 locals 8
L0:     aload_1
L1:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L6:     invokedynamic [_218]
L11:    invokeinterface InterfaceMethod java/util/stream/Stream mapToDouble (Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream; 2
L16:    invokeinterface InterfaceMethod java/util/stream/DoubleStream sum ()D 1
L21:    dstore_2
L22:    dload_2
L23:    dconst_0
L24:    dcmpg
L25:    ifgt L50
L28:    aload_1
L29:    invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L32:    aload_1
L33:    invokeinterface InterfaceMethod java/util/List size ()I 1
L38:    invokevirtual Method java/util/concurrent/ThreadLocalRandom nextInt (I)I
L41:    invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L46:    checkcast com/season/abilities/roll/RollMenu$Trash
L49:    areturn

        .stack append Double
L50:    invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L53:    dload_2
L54:    invokevirtual Method java/util/concurrent/ThreadLocalRandom nextDouble (D)D
L57:    dstore 4
L59:    aload_1
L60:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L65:    astore 6

        .stack append Double Object java/util/Iterator
L67:    aload 6
L69:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L74:    ifeq L112
L77:    aload 6
L79:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L84:    checkcast com/season/abilities/roll/RollMenu$Trash
L87:    astore 7
L89:    dload 4
L91:    aload 7
L93:    invokevirtual Method com/season/abilities/roll/RollMenu$Trash weight ()D
L96:    dsub
L97:    dstore 4
L99:    dload 4
L101:   dconst_0
L102:   dcmpg
L103:   ifge L109
L106:   aload 7
L108:   areturn

        .stack same
L109:   goto L67

        .stack chop 1
L112:   aload_1
L113:   aload_1
L114:   invokeinterface InterfaceMethod java/util/List size ()I 1
L119:   iconst_1
L120:   isub
L121:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L126:   checkcast com/season/abilities/roll/RollMenu$Trash
L129:   areturn
L130:   
        .linenumbertable
            L0 122
            L22 123
            L28 124
            L50 126
            L59 127
            L89 128
            L99 129
            L106 130
            L109 132
            L112 133
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Lcom/season/abilities/roll/RollMenu$Trash;>;)Lcom/season/abilities/roll/RollMenu$Trash;
.end method

.method private pickTile : (Ljava/util/List;Ljava/util/List;)Lcom/season/abilities/roll/RollMenu$Tile;
    .code stack 5 locals 3
L0:     invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L3:     ldc2_w 1e2
L6:     invokevirtual Method java/util/concurrent/ThreadLocalRandom nextDouble (D)D
L9:     aload_0
L10:    invokevirtual Method com/season/abilities/roll/RollMenu trashChance ()D
L13:    dcmpg
L14:    ifge L31
L17:    new com/season/abilities/roll/RollMenu$Tile
L20:    dup
L21:    aconst_null
L22:    aload_0
L23:    aload_2
L24:    invokevirtual Method com/season/abilities/roll/RollMenu pickTrash (Ljava/util/List;)Lcom/season/abilities/roll/RollMenu$Trash;
L27:    invokespecial Method com/season/abilities/roll/RollMenu$Tile <init> (Lcom/season/abilities/clazz/PlayerClass;Lcom/season/abilities/roll/RollMenu$Trash;)V
L30:    areturn

        .stack same
L31:    new com/season/abilities/roll/RollMenu$Tile
L34:    dup
L35:    aload_0
L36:    aload_1
L37:    invokevirtual Method com/season/abilities/roll/RollMenu pick (Ljava/util/List;)Lcom/season/abilities/clazz/PlayerClass;
L40:    aconst_null
L41:    invokespecial Method com/season/abilities/roll/RollMenu$Tile <init> (Lcom/season/abilities/clazz/PlayerClass;Lcom/season/abilities/roll/RollMenu$Trash;)V
L44:    areturn
L45:    
        .linenumbertable
            L0 137
            L17 138
            L31 140
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;Ljava/util/List<Lcom/season/abilities/roll/RollMenu$Trash;>;)Lcom/season/abilities/roll/RollMenu$Tile;
.end method

.method private nearMiss : (Ljava/util/List;)Lcom/season/abilities/clazz/PlayerClass;
    .code stack 3 locals 4
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc_w "near-miss.enabled"
L7:     iconst_1
L8:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L13:    ifne L18
L16:    aconst_null
L17:    areturn

        .stack same
L18:    aload_0
L19:    invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L22:    ldc_w "near-miss.classes"
L25:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L30:    astore_2
L31:    aload_1
L32:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L37:    aload_2
L38:    invokedynamic [_281]
L43:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L48:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L53:    astore_3
L54:    aload_3
L55:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L60:    ifeq L65
L63:    aconst_null
L64:    areturn

        .stack append Object java/util/List Object java/util/List
L65:    aload_3
L66:    invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L69:    aload_3
L70:    invokeinterface InterfaceMethod java/util/List size ()I 1
L75:    invokevirtual Method java/util/concurrent/ThreadLocalRandom nextInt (I)I
L78:    invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L83:    checkcast com/season/abilities/clazz/PlayerClass
L86:    areturn
L87:    
        .linenumbertable
            L0 145
            L16 146
            L18 148
            L31 149
            L43 150
            L48 151
            L54 152
            L63 153
            L65 155
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;)Lcom/season/abilities/clazz/PlayerClass;
.end method

.method private pick : (Ljava/util/List;)Lcom/season/abilities/clazz/PlayerClass;
    .code stack 4 locals 8
L0:     aload_1
L1:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L6:     aload_0
L7:     invokedynamic [_286]
L12:    invokeinterface InterfaceMethod java/util/stream/Stream mapToDouble (Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream; 2
L17:    invokeinterface InterfaceMethod java/util/stream/DoubleStream sum ()D 1
L22:    dstore_2
L23:    dload_2
L24:    dconst_0
L25:    dcmpg
L26:    ifgt L51
L29:    aload_1
L30:    invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L33:    aload_1
L34:    invokeinterface InterfaceMethod java/util/List size ()I 1
L39:    invokevirtual Method java/util/concurrent/ThreadLocalRandom nextInt (I)I
L42:    invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L47:    checkcast com/season/abilities/clazz/PlayerClass
L50:    areturn

        .stack append Double
L51:    invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L54:    dload_2
L55:    invokevirtual Method java/util/concurrent/ThreadLocalRandom nextDouble (D)D
L58:    dstore 4
L60:    aload_1
L61:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L66:    astore 6

        .stack append Double Object java/util/Iterator
L68:    aload 6
L70:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L75:    ifeq L117
L78:    aload 6
L80:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L85:    checkcast com/season/abilities/clazz/PlayerClass
L88:    astore 7
L90:    dload 4
L92:    aload_0
L93:    aload 7
L95:    invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L98:    invokevirtual Method com/season/abilities/roll/RollMenu weight (Ljava/lang/String;)D
L101:   dsub
L102:   dstore 4
L104:   dload 4
L106:   dconst_0
L107:   dcmpg
L108:   ifge L114
L111:   aload 7
L113:   areturn

        .stack same
L114:   goto L68

        .stack chop 1
L117:   aload_1
L118:   aload_1
L119:   invokeinterface InterfaceMethod java/util/List size ()I 1
L124:   iconst_1
L125:   isub
L126:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L131:   checkcast com/season/abilities/clazz/PlayerClass
L134:   areturn
L135:   
        .linenumbertable
            L0 159
            L23 160
            L29 161
            L51 163
            L60 164
            L90 165
            L104 166
            L111 167
            L114 169
            L117 170
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;)Lcom/season/abilities/clazz/PlayerClass;
.end method

.method public odds : ()Ljava/util/List;
    .code stack 10 locals 11
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/roll/RollMenu pool ()Ljava/util/List;
L4:     astore_1
L5:     aload_1
L6:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L11:    aload_0
L12:    invokedynamic [_299]
L17:    invokeinterface InterfaceMethod java/util/stream/Stream mapToDouble (Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream; 2
L22:    invokeinterface InterfaceMethod java/util/stream/DoubleStream sum ()D 1
L27:    dstore_2
L28:    ldc2_w 1e2
L31:    aload_0
L32:    invokevirtual Method com/season/abilities/roll/RollMenu trashChance ()D
L35:    dsub
L36:    ldc2_w 1e2
L39:    ddiv
L40:    dstore 4
L42:    new java/util/ArrayList
L45:    dup
L46:    invokespecial Method java/util/ArrayList <init> ()V
L49:    astore 6
L51:    aload 6
L53:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L56:    ldc_w "%.1f"
L59:    iconst_1
L60:    anewarray java/lang/Object
L63:    dup
L64:    iconst_0
L65:    aload_0
L66:    invokevirtual Method com/season/abilities/roll/RollMenu trashChance ()D
L69:    invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L72:    aastore
L73:    invokestatic Method java/lang/String format (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
L76:    invokedynamic [_311]
L81:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L86:    pop
L87:    aload_1
L88:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L93:    astore 7

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object java/util/List Double Double Object java/util/List Object java/util/Iterator
            stack
        .end stack
L95:    aload 7
L97:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L102:   ifeq L208
L105:   aload 7
L107:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L112:   checkcast com/season/abilities/clazz/PlayerClass
L115:   astore 8
L117:   dload_2
L118:   dconst_0
L119:   dcmpg
L120:   ifgt L137
L123:   ldc2_w 1e2
L126:   aload_1
L127:   invokeinterface InterfaceMethod java/util/List size ()I 1
L132:   i2d
L133:   ddiv
L134:   goto L152

        .stack append Object com/season/abilities/clazz/PlayerClass
L137:   aload_0
L138:   aload 8
L140:   invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L143:   invokevirtual Method com/season/abilities/roll/RollMenu weight (Ljava/lang/String;)D
L146:   ldc2_w 1e2
L149:   dmul
L150:   dload_2
L151:   ddiv

        .stack stack_1 Double
L152:   dload 4
L154:   dmul
L155:   dstore 9
L157:   aload 6
L159:   aload 8
L161:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L164:   aload_0
L165:   aload 8
L167:   invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L170:   invokevirtual Method com/season/abilities/roll/RollMenu rarityName (Ljava/lang/String;)Ljava/lang/String;
L173:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L176:   ldc_w "%.1f"
L179:   iconst_1
L180:   anewarray java/lang/Object
L183:   dup
L184:   iconst_0
L185:   dload 9
L187:   invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L190:   aastore
L191:   invokestatic Method java/lang/String format (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
L194:   invokedynamic [_318]
L199:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L204:   pop
L205:   goto L95

        .stack chop 2
L208:   aload 6
L210:   areturn
L211:   
        .linenumbertable
            L0 175
            L5 176
            L28 177
            L42 178
            L51 179
            L87 180
            L117 181
            L157 182
            L187 183
            L199 182
            L205 184
            L208 185
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public onUse : (Lorg/bukkit/event/player/PlayerInteractEvent;)V
    .code stack 5 locals 5
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getAction ()Lorg/bukkit/event/block/Action;
L4:     getstatic Field org/bukkit/event/block/Action RIGHT_CLICK_AIR Lorg/bukkit/event/block/Action;
L7:     if_acmpeq L21
L10:    aload_1
L11:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getAction ()Lorg/bukkit/event/block/Action;
L14:    getstatic Field org/bukkit/event/block/Action RIGHT_CLICK_BLOCK Lorg/bukkit/event/block/Action;
L17:    if_acmpeq L21
L20:    return

        .stack same
L21:    aload_0
L22:    getfield Field com/season/abilities/roll/RollMenu roll Lcom/season/abilities/roll/ClassRoll;
L25:    aload_1
L26:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getItem ()Lorg/bukkit/inventory/ItemStack;
L29:    invokevirtual Method com/season/abilities/roll/ClassRoll isRoll (Lorg/bukkit/inventory/ItemStack;)Z
L32:    ifne L36
L35:    return

        .stack same
L36:    aload_1
L37:    getstatic Field org/bukkit/event/Event$Result DENY Lorg/bukkit/event/Event$Result;
L40:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setUseItemInHand (Lorg/bukkit/event/Event$Result;)V
L43:    aload_1
L44:    getstatic Field org/bukkit/event/Event$Result DENY Lorg/bukkit/event/Event$Result;
L47:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setUseInteractedBlock (Lorg/bukkit/event/Event$Result;)V
L50:    aload_1
L51:    iconst_1
L52:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setCancelled (Z)V
L55:    aload_1
L56:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getPlayer ()Lorg/bukkit/entity/Player;
L59:    astore_2
L60:    aload_0
L61:    getfield Field com/season/abilities/roll/RollMenu roll Lcom/season/abilities/roll/ClassRoll;
L64:    invokevirtual Method com/season/abilities/roll/ClassRoll isEnabled ()Z
L67:    ifeq L88
L70:    aload_0
L71:    getfield Field com/season/abilities/roll/RollMenu spinning Ljava/util/Map;
L74:    aload_2
L75:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L80:    invokeinterface InterfaceMethod java/util/Map containsKey (Ljava/lang/Object;)Z 2
L85:    ifeq L89

        .stack append Object org/bukkit/entity/Player
L88:    return

        .stack same
L89:    aload_0
L90:    invokevirtual Method com/season/abilities/roll/RollMenu pool ()Ljava/util/List;
L93:    astore_3
L94:    aload_3
L95:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L100:   ifeq L117
L103:   aload_0
L104:   getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L107:   aload_2
L108:   ldc_w "roll-none"
L111:   aload_2
L112:   aconst_null
L113:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L116:   return

        .stack append Object java/util/List
L117:   aload_3
L118:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L123:   aload_0
L124:   aload_2
L125:   invokedynamic [_385]
L130:   invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L135:   istore 4
L137:   iload 4
L139:   ifeq L156
L142:   aload_0
L143:   getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L146:   aload_2
L147:   ldc_w "roll-all-owned"
L150:   aload_2
L151:   aconst_null
L152:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L155:   return

        .stack append Integer
L156:   aload_0
L157:   getfield Field com/season/abilities/roll/RollMenu roll Lcom/season/abilities/roll/ClassRoll;
L160:   aload_2
L161:   invokevirtual Method com/season/abilities/roll/ClassRoll takeOne (Lorg/bukkit/entity/Player;)Z
L164:   ifne L168
L167:   return

        .stack same
L168:   aload_0
L169:   aload_2
L170:   aload_3
L171:   invokevirtual Method com/season/abilities/roll/RollMenu start (Lorg/bukkit/entity/Player;Ljava/util/List;)V
L174:   return
L175:   
        .linenumbertable
            L0 192
            L20 193
            L21 195
            L35 196
            L36 198
            L43 199
            L50 200
            L55 201
            L60 202
            L88 203
            L89 205
            L94 206
            L103 207
            L116 208
            L117 210
            L137 211
            L142 212
            L155 213
            L156 215
            L167 216
            L168 218
            L174 219
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
        .end annotation
    .end runtime
.end method

.method private hasUnlock : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 3 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    aload_2
L11:    invokevirtual Method com/season/abilities/clazz/ClassManager hasSeasonUnlock (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
L14:    ifne L44
L17:    aload_2
L18:    invokevirtual Method com/season/abilities/clazz/PlayerClass isLocked ()Z
L21:    ifeq L37
L24:    aload_1
L25:    aload_2
L26:    invokevirtual Method com/season/abilities/clazz/PlayerClass getUnlockPermission ()Ljava/lang/String;
L29:    invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L34:    ifne L44

        .stack same
L37:    aload_2
L38:    invokevirtual Method com/season/abilities/clazz/PlayerClass isLocked ()Z
L41:    ifne L48

        .stack same
L44:    iconst_1
L45:    goto L49

        .stack same
L48:    iconst_0

        .stack stack_1 Integer
L49:    ireturn
L50:    
        .linenumbertable
            L0 222
            L18 223
            L38 224
            L49 222
        .end linenumbertable
    .end code
.end method

.method public onCraft : (Lorg/bukkit/event/inventory/PrepareItemCraftEvent;)V
    .code stack 2 locals 6
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory getMatrix ()[Lorg/bukkit/inventory/ItemStack; 1
L9:     astore_2
L10:    aload_2
L11:    arraylength
L12:    istore_3
L13:    iconst_0
L14:    istore 4

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
L16:    iload 4
L18:    iload_3
L19:    if_icmpge L57
L22:    aload_2
L23:    iload 4
L25:    aaload
L26:    astore 5
L28:    aload_0
L29:    getfield Field com/season/abilities/roll/RollMenu roll Lcom/season/abilities/roll/ClassRoll;
L32:    aload 5
L34:    invokevirtual Method com/season/abilities/roll/ClassRoll isRoll (Lorg/bukkit/inventory/ItemStack;)Z
L37:    ifeq L51
L40:    aload_1
L41:    invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L44:    aconst_null
L45:    invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory setResult (Lorg/bukkit/inventory/ItemStack;)V 2
L50:    return

        .stack same
L51:    iinc 4 1
L54:    goto L16

        .stack chop 3
L57:    return
L58:    
        .linenumbertable
            L0 230
            L28 231
            L40 232
            L50 233
            L51 230
            L57 236
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method

.method private start : (Lorg/bukkit/entity/Player;Ljava/util/List;)V
    .code stack 6 locals 10
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore_3
L5:     new com/season/abilities/roll/RollMenu$Holder
L8:     dup
L9:     invokespecial Method com/season/abilities/roll/RollMenu$Holder <init> ()V
L12:    astore 4
L14:    aload_0
L15:    getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L18:    aload_1
L19:    aconst_null
L20:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L23:    astore 5
L25:    aload 4
L27:    bipush 27
L29:    aload_3
L30:    ldc_w "menu.title"
L33:    ldc_w "&8Rolling..."
L36:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L41:    aload 5
L43:    invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L46:    invokestatic Method org/bukkit/Bukkit createInventory (Lorg/bukkit/inventory/InventoryHolder;ILnet/kyori/adventure/text/Component;)Lorg/bukkit/inventory/Inventory;
L49:    astore 6
L51:    aload 4
L53:    aload 6
L55:    putfield Field com/season/abilities/roll/RollMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L58:    aload_3
L59:    ldc_w "menu.filler"
L62:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L67:    getstatic Field org/bukkit/Material BLACK_STAINED_GLASS_PANE Lorg/bukkit/Material;
L70:    invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L73:    invokestatic InterfaceMethod net/kyori/adventure/text/Component empty ()Lnet/kyori/adventure/text/TextComponent;
L76:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L79:    iconst_0
L80:    invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L83:    astore 7
L85:    iconst_0
L86:    istore 8

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object org/bukkit/entity/Player Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/roll/RollMenu$Holder Object java/util/Map Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Integer
            stack
        .end stack
L88:    iload 8
L90:    bipush 27
L92:    if_icmpge L112
L95:    aload 6
L97:    iload 8
L99:    aload 7
L101:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L106:   iinc 8 1
L109:   goto L88

        .stack chop 1
L112:   aload_3
L113:   ldc_w "menu.marker"
L116:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L121:   getstatic Field org/bukkit/Material YELLOW_STAINED_GLASS_PANE Lorg/bukkit/Material;
L124:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L127:   aload_3
L128:   ldc_w "menu.marker-name"
L131:   ldc_w "&e\u25BC"
L134:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L139:   aload 5
L141:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L144:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L147:   iconst_0
L148:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L151:   astore 8
L153:   aload 6
L155:   iconst_4
L156:   aload 8
L158:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L163:   aload 6
L165:   bipush 22
L167:   aload_3
L168:   ldc_w "menu.marker"
L171:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L176:   getstatic Field org/bukkit/Material YELLOW_STAINED_GLASS_PANE Lorg/bukkit/Material;
L179:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L182:   aload_3
L183:   ldc_w "menu.marker-name-bottom"
L186:   ldc_w "&e\u25B2"
L189:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L194:   aload 5
L196:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L199:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L202:   iconst_0
L203:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L206:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L211:   new com/season/abilities/roll/RollMenu$Spin
L214:   dup
L215:   aload_0
L216:   aload_1
L217:   aload 4
L219:   aload_2
L220:   invokespecial Method com/season/abilities/roll/RollMenu$Spin <init> (Lcom/season/abilities/roll/RollMenu;Lorg/bukkit/entity/Player;Lcom/season/abilities/roll/RollMenu$Holder;Ljava/util/List;)V
L223:   astore 9
L225:   aload_0
L226:   getfield Field com/season/abilities/roll/RollMenu spinning Ljava/util/Map;
L229:   aload_1
L230:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L235:   aload 9
L237:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L242:   pop
L243:   aload_0
L244:   aload 9
L246:   invokevirtual Method com/season/abilities/roll/RollMenu draw (Lcom/season/abilities/roll/RollMenu$Spin;)V
L249:   aload_1
L250:   aload 6
L252:   invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L257:   pop
L258:   aload_0
L259:   aload 9
L261:   invokevirtual Method com/season/abilities/roll/RollMenu step (Lcom/season/abilities/roll/RollMenu$Spin;)V
L264:   return
L265:   
        .linenumbertable
            L0 270
            L5 271
            L14 272
            L25 273
            L51 274
            L58 276
            L73 277
            L80 276
            L85 278
            L95 279
            L106 278
            L112 281
            L134 282
            L148 281
            L153 283
            L163 284
            L189 285
            L203 284
            L211 287
            L225 288
            L243 289
            L249 290
            L258 291
            L264 292
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;)V
.end method

.method private draw : (Lcom/season/abilities/roll/RollMenu$Spin;)V
    .code stack 6 locals 3
L0:     iconst_0
L1:     istore_2

        .stack append Integer
L2:     iload_2
L3:     bipush 9
L5:     if_icmpge L53
L8:     aload_1
L9:     getfield Field com/season/abilities/roll/RollMenu$Spin holder Lcom/season/abilities/roll/RollMenu$Holder;
L12:    getfield Field com/season/abilities/roll/RollMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L15:    bipush 9
L17:    iload_2
L18:    iadd
L19:    aload_0
L20:    aload_1
L21:    getfield Field com/season/abilities/roll/RollMenu$Spin strip Ljava/util/List;
L24:    aload_1
L25:    getfield Field com/season/abilities/roll/RollMenu$Spin pos I
L28:    iload_2
L29:    iadd
L30:    invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L35:    checkcast com/season/abilities/roll/RollMenu$Tile
L38:    iconst_0
L39:    invokevirtual Method com/season/abilities/roll/RollMenu icon (Lcom/season/abilities/roll/RollMenu$Tile;Z)Lorg/bukkit/inventory/ItemStack;
L42:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L47:    iinc 2 1
L50:    goto L2

        .stack chop 1
L53:    return
L54:    
        .linenumbertable
            L0 295
            L8 296
            L47 295
            L53 298
        .end linenumbertable
    .end code
.end method

.method private icon : (Lcom/season/abilities/roll/RollMenu$Tile;Z)Lorg/bukkit/inventory/ItemStack;
    .code stack 4 locals 7
L0:     aload_1
L1:     invokevirtual Method com/season/abilities/roll/RollMenu$Tile isTrash ()Z
L4:     ifeq L140
L7:     aload_1
L8:     invokevirtual Method com/season/abilities/roll/RollMenu$Tile trash ()Lcom/season/abilities/roll/RollMenu$Trash;
L11:    astore_3
L12:    new java/util/ArrayList
L15:    dup
L16:    invokespecial Method java/util/ArrayList <init> ()V
L19:    astore 4
L21:    aload_3
L22:    invokevirtual Method com/season/abilities/roll/RollMenu$Trash lore ()Ljava/util/List;
L25:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L30:    astore 5

        .stack append Object com/season/abilities/roll/RollMenu$Trash Object java/util/List Object java/util/Iterator
L32:    aload 5
L34:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L39:    ifeq L73
L42:    aload 5
L44:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L49:    checkcast java/lang/String
L52:    astore 6
L54:    aload 4
L56:    aload 6
L58:    invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L61:    invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L64:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L69:    pop
L70:    goto L32

        .stack chop 1
L73:    aload_0
L74:    invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L77:    ldc_w "trash.icon-lore"
L80:    ldc_w "&8Trash"
L83:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L88:    astore 5
L90:    aload 5
L92:    ifnull L119
L95:    aload 5
L97:    invokevirtual Method java/lang/String isBlank ()Z
L100:   ifne L119
L103:   aload 4
L105:   aload 5
L107:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L110:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L113:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L118:   pop

        .stack append Object java/lang/String
L119:   aload_3
L120:   invokevirtual Method com/season/abilities/roll/RollMenu$Trash material ()Lorg/bukkit/Material;
L123:   aload_3
L124:   invokevirtual Method com/season/abilities/roll/RollMenu$Trash name ()Ljava/lang/String;
L127:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L130:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L133:   aload 4
L135:   iconst_0
L136:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L139:   areturn

        .stack chop 3
L140:   aload_0
L141:   aload_1
L142:   invokevirtual Method com/season/abilities/roll/RollMenu$Tile pc ()Lcom/season/abilities/clazz/PlayerClass;
L145:   iload_2
L146:   invokevirtual Method com/season/abilities/roll/RollMenu icon (Lcom/season/abilities/clazz/PlayerClass;Z)Lorg/bukkit/inventory/ItemStack;
L149:   areturn
L150:   
        .linenumbertable
            L0 301
            L7 302
            L12 303
            L21 304
            L54 305
            L70 306
            L73 307
            L90 308
            L103 309
            L119 311
            L140 313
        .end linenumbertable
    .end code
.end method

.method private icon : (Lcom/season/abilities/clazz/PlayerClass;Z)Lorg/bukkit/inventory/ItemStack;
    .code stack 4 locals 7
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L4:     aconst_null
L5:     aload_1
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L9:     astore_3
L10:    aload_3
L11:    ldc_w "rarity"
L14:    aload_0
L15:    aload_1
L16:    invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L19:    invokevirtual Method com/season/abilities/roll/RollMenu rarityName (Ljava/lang/String;)Ljava/lang/String;
L22:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L27:    pop
L28:    new java/util/ArrayList
L31:    dup
L32:    invokespecial Method java/util/ArrayList <init> ()V
L35:    astore 4
L37:    aload_0
L38:    invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L41:    ldc_w "menu.icon-lore"
L44:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L49:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L54:    astore 5

        .stack append Object java/util/Map Object java/util/List Object java/util/Iterator
L56:    aload 5
L58:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L63:    ifeq L95
L66:    aload 5
L68:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L73:    checkcast java/lang/String
L76:    astore 6
L78:    aload 4
L80:    aload 6
L82:    aload_3
L83:    invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L86:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L91:    pop
L92:    goto L56

        .stack chop 1
L95:    aload_1
L96:    invokevirtual Method com/season/abilities/clazz/PlayerClass getIcon ()Lorg/bukkit/Material;
L99:    aload_1
L100:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L103:   aload_3
L104:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L107:   aload 4
L109:   iload_2
L110:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L113:   areturn
L114:   
        .linenumbertable
            L0 317
            L10 318
            L28 319
            L37 320
            L78 321
            L92 322
            L95 323
        .end linenumbertable
    .end code
.end method

.method private step : (Lcom/season/abilities/roll/RollMenu$Spin;)V
    .code stack 9 locals 6
L0:     aload_1
L1:     getfield Field com/season/abilities/roll/RollMenu$Spin done Z
L4:     ifeq L8
L7:     return

        .stack same
L8:     aload_1
L9:     getfield Field com/season/abilities/roll/RollMenu$Spin pos I
L12:    aload_1
L13:    getfield Field com/season/abilities/roll/RollMenu$Spin steps I
L16:    if_icmplt L25
L19:    aload_0
L20:    aload_1
L21:    invokevirtual Method com/season/abilities/roll/RollMenu finish (Lcom/season/abilities/roll/RollMenu$Spin;)V
L24:    return

        .stack same
L25:    aload_1
L26:    dup
L27:    getfield Field com/season/abilities/roll/RollMenu$Spin pos I
L30:    iconst_1
L31:    iadd
L32:    putfield Field com/season/abilities/roll/RollMenu$Spin pos I
L35:    aload_0
L36:    aload_1
L37:    invokevirtual Method com/season/abilities/roll/RollMenu draw (Lcom/season/abilities/roll/RollMenu$Spin;)V
L40:    aload_1
L41:    getfield Field com/season/abilities/roll/RollMenu$Spin pos I
L44:    i2d
L45:    aload_1
L46:    getfield Field com/season/abilities/roll/RollMenu$Spin steps I
L49:    i2d
L50:    ddiv
L51:    dstore_2
L52:    aload_0
L53:    aload_1
L54:    getfield Field com/season/abilities/roll/RollMenu$Spin player Lorg/bukkit/entity/Player;
L57:    ldc_w "tick"
L60:    ldc2_w 8e-1
L63:    dload_2
L64:    ldc2_w 8e-1
L67:    dmul
L68:    dadd
L69:    d2f
L70:    invokevirtual Method com/season/abilities/roll/RollMenu sound (Lorg/bukkit/entity/Player;Ljava/lang/String;F)Ljava/lang/Object;
L73:    pop
L74:    lconst_1
L75:    dload_2
L76:    ldc2_w 3e0
L79:    invokestatic Method java/lang/Math pow (DD)D
L82:    aload_0
L83:    invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L86:    ldc_w "spin.slowest-ticks"
L89:    bipush 9
L91:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L96:    i2d
L97:    dmul
L98:    invokestatic Method java/lang/Math round (D)J
L101:   ladd
L102:   lstore 4
L104:   aload_1
L105:   invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L108:   aload_0
L109:   getfield Field com/season/abilities/roll/RollMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L112:   aload_0
L113:   aload_1
L114:   invokedynamic [_612]
L119:   lload 4
L121:   invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L126:   putfield Field com/season/abilities/roll/RollMenu$Spin task Lorg/bukkit/scheduler/BukkitTask;
L129:   return
L130:   
        .linenumbertable
            L0 328
            L7 329
            L8 331
            L19 332
            L24 333
            L25 335
            L35 336
            L40 337
            L52 338
            L74 339
            L104 340
            L129 341
        .end linenumbertable
    .end code
.end method

.method private finish : (Lcom/season/abilities/roll/RollMenu$Spin;)V
    .code stack 7 locals 4
L0:     aload_1
L1:     getfield Field com/season/abilities/roll/RollMenu$Spin done Z
L4:     ifeq L8
L7:     return

        .stack same
L8:     aload_1
L9:     iconst_1
L10:    putfield Field com/season/abilities/roll/RollMenu$Spin done Z
L13:    aload_1
L14:    getfield Field com/season/abilities/roll/RollMenu$Spin task Lorg/bukkit/scheduler/BukkitTask;
L17:    ifnull L29
L20:    aload_1
L21:    getfield Field com/season/abilities/roll/RollMenu$Spin task Lorg/bukkit/scheduler/BukkitTask;
L24:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitTask cancel ()V 1

        .stack same
L29:    aload_0
L30:    getfield Field com/season/abilities/roll/RollMenu spinning Ljava/util/Map;
L33:    aload_1
L34:    getfield Field com/season/abilities/roll/RollMenu$Spin player Lorg/bukkit/entity/Player;
L37:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L42:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L47:    pop
L48:    aload_1
L49:    getfield Field com/season/abilities/roll/RollMenu$Spin player Lorg/bukkit/entity/Player;
L52:    astore_2
L53:    aload_1
L54:    getfield Field com/season/abilities/roll/RollMenu$Spin result Lcom/season/abilities/roll/RollMenu$Tile;
L57:    astore_3
L58:    aload_1
L59:    getfield Field com/season/abilities/roll/RollMenu$Spin holder Lcom/season/abilities/roll/RollMenu$Holder;
L62:    getfield Field com/season/abilities/roll/RollMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L65:    bipush 13
L67:    aload_0
L68:    aload_3
L69:    iconst_1
L70:    invokevirtual Method com/season/abilities/roll/RollMenu icon (Lcom/season/abilities/roll/RollMenu$Tile;Z)Lorg/bukkit/inventory/ItemStack;
L73:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L78:    aload_1
L79:    getfield Field com/season/abilities/roll/RollMenu$Spin near Lcom/season/abilities/clazz/PlayerClass;
L82:    ifnull L108
L85:    aload_1
L86:    getfield Field com/season/abilities/roll/RollMenu$Spin holder Lcom/season/abilities/roll/RollMenu$Holder;
L89:    getfield Field com/season/abilities/roll/RollMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L92:    bipush 14
L94:    aload_0
L95:    aload_1
L96:    getfield Field com/season/abilities/roll/RollMenu$Spin near Lcom/season/abilities/clazz/PlayerClass;
L99:    iconst_1
L100:   invokevirtual Method com/season/abilities/roll/RollMenu icon (Lcom/season/abilities/clazz/PlayerClass;Z)Lorg/bukkit/inventory/ItemStack;
L103:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3

        .stack append Object org/bukkit/entity/Player Object com/season/abilities/roll/RollMenu$Tile
L108:   aload_3
L109:   invokevirtual Method com/season/abilities/roll/RollMenu$Tile isTrash ()Z
L112:   ifeq L131
L115:   aload_0
L116:   aload_2
L117:   aload_3
L118:   invokevirtual Method com/season/abilities/roll/RollMenu$Tile trash ()Lcom/season/abilities/roll/RollMenu$Trash;
L121:   aload_1
L122:   getfield Field com/season/abilities/roll/RollMenu$Spin near Lcom/season/abilities/clazz/PlayerClass;
L125:   invokevirtual Method com/season/abilities/roll/RollMenu trash (Lorg/bukkit/entity/Player;Lcom/season/abilities/roll/RollMenu$Trash;Lcom/season/abilities/clazz/PlayerClass;)V
L128:   goto L140

        .stack same
L131:   aload_0
L132:   aload_2
L133:   aload_3
L134:   invokevirtual Method com/season/abilities/roll/RollMenu$Tile pc ()Lcom/season/abilities/clazz/PlayerClass;
L137:   invokevirtual Method com/season/abilities/roll/RollMenu win (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V

        .stack same
L140:   invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L143:   aload_0
L144:   getfield Field com/season/abilities/roll/RollMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L147:   aload_2
L148:   aload_1
L149:   invokedynamic [_649]
L154:   iconst_1
L155:   aload_0
L156:   invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L159:   ldc_w "spin.show-result-ticks"
L162:   bipush 50
L164:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L169:   invokestatic Method java/lang/Math max (II)I
L172:   i2l
L173:   invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L178:   pop
L179:   return
L180:   
        .linenumbertable
            L0 345
            L7 346
            L8 348
            L13 349
            L20 350
            L29 352
            L48 353
            L53 354
            L58 355
            L78 356
            L85 357
            L108 359
            L115 360
            L131 362
            L140 365
            L156 369
            L173 365
            L179 370
        .end linenumbertable
    .end code
.end method

.method private trash : (Lorg/bukkit/entity/Player;Lcom/season/abilities/roll/RollMenu$Trash;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 11 locals 9
L0:     aload_0
L1:     aload_1
L2:     ldc_w "trash"
L5:     fconst_1
L6:     invokevirtual Method com/season/abilities/roll/RollMenu sound (Lorg/bukkit/entity/Player;Ljava/lang/String;F)Ljava/lang/Object;
L9:     pop
L10:    aload_3
L11:    ifnull L21
L14:    aload_3
L15:    invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L18:    goto L24

        .stack same
L21:    ldc_w "&ea special class"

        .stack stack_1 Object java/lang/String
L24:    astore 4
L26:    ldc_w "item"
L29:    aload_2
L30:    invokevirtual Method com/season/abilities/roll/RollMenu$Trash name ()Ljava/lang/String;
L33:    ldc_w "near"
L36:    aload 4
L38:    invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L41:    astore 5
L43:    aload_0
L44:    getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L47:    aload_1
L48:    ldc_w "roll-trash"
L51:    aload_1
L52:    aload_3
L53:    aload 5
L55:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L58:    aload_0
L59:    invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L62:    ldc_w "trash.give-item"
L65:    iconst_1
L66:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L71:    ifeq L191
L74:    new java/util/ArrayList
L77:    dup
L78:    invokespecial Method java/util/ArrayList <init> ()V
L81:    astore 6
L83:    aload_2
L84:    invokevirtual Method com/season/abilities/roll/RollMenu$Trash lore ()Ljava/util/List;
L87:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L92:    astore 7

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object org/bukkit/entity/Player Object com/season/abilities/roll/RollMenu$Trash Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/Map Object java/util/List Object java/util/Iterator
            stack
        .end stack
L94:    aload 7
L96:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L101:   ifeq L135
L104:   aload 7
L106:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L111:   checkcast java/lang/String
L114:   astore 8
L116:   aload 6
L118:   aload 8
L120:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L123:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L126:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L131:   pop
L132:   goto L94

        .stack chop 1
L135:   aload_2
L136:   invokevirtual Method com/season/abilities/roll/RollMenu$Trash material ()Lorg/bukkit/Material;
L139:   aload_2
L140:   invokevirtual Method com/season/abilities/roll/RollMenu$Trash name ()Ljava/lang/String;
L143:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L146:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L149:   aload 6
L151:   iconst_0
L152:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L155:   astore 7
L157:   aload_1
L158:   invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L163:   iconst_1
L164:   anewarray org/bukkit/inventory/ItemStack
L167:   dup
L168:   iconst_0
L169:   aload 7
L171:   aastore
L172:   invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory addItem ([Lorg/bukkit/inventory/ItemStack;)Ljava/util/HashMap; 2
L177:   invokevirtual Method java/util/HashMap values ()Ljava/util/Collection;
L180:   aload_1
L181:   invokedynamic [_689]
L186:   invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2

        .stack chop 1
L191:   ldc_w "roll-trash"
L194:   ldc_w "player"
L197:   aload_1
L198:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L203:   ldc_w "uuid"
L206:   aload_1
L207:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L212:   invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L215:   ldc_w "item"
L218:   aload_2
L219:   invokevirtual Method com/season/abilities/roll/RollMenu$Trash name ()Ljava/lang/String;
L222:   ldc_w "near"
L225:   aload_3
L226:   ifnull L236
L229:   aload_3
L230:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L233:   goto L239

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object org/bukkit/entity/Player Object com/season/abilities/roll/RollMenu$Trash Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/Map
            stack Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L236:   ldc_w "a special class"

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object org/bukkit/entity/Player Object com/season/abilities/roll/RollMenu$Trash Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/Map
            stack Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L239:   ldc_w "season"
L242:   aload_0
L243:   getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L246:   invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L249:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L252:   ldc_w "trash"
L255:   invokestatic Method com/season/abilities/hook/DiscordWebhook post (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V
L258:   aload_0
L259:   getfield Field com/season/abilities/roll/RollMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L262:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L265:   aload_1
L266:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L271:   aload_2
L272:   invokevirtual Method com/season/abilities/roll/RollMenu$Trash name ()Ljava/lang/String;
L275:   invokestatic Method com/season/abilities/hook/DiscordWebhook plain (Ljava/lang/String;)Ljava/lang/String;
L278:   invokedynamic [_732]
L283:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L286:   return
L287:   
        .linenumbertable
            L0 373
            L10 374
            L26 375
            L43 376
            L58 377
            L74 378
            L83 379
            L116 380
            L132 381
            L135 382
            L157 383
            L186 384
            L191 386
            L198 387
            L225 388
            L246 389
            L249 386
            L258 390
            L286 391
        .end linenumbertable
    .end code
.end method

.method private win : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 12 locals 8
L0:     ldc_w "rarity"
L3:     aload_0
L4:     aload_2
L5:     invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L8:     invokevirtual Method com/season/abilities/roll/RollMenu rarityName (Ljava/lang/String;)Ljava/lang/String;
L11:    invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L14:    astore_3
L15:    aload_0
L16:    getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L19:    aload_1
L20:    aload_2
L21:    invokevirtual Method com/season/abilities/clazz/ClassManager isLockedFor (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L24:    ifne L40
L27:    aload_0
L28:    aload_1
L29:    aload_2
L30:    invokevirtual Method com/season/abilities/roll/RollMenu hasUnlock (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L33:    ifeq L40
L36:    iconst_1
L37:    goto L41

        .stack append Object java/util/Map
L40:    iconst_0

        .stack stack_1 Integer
L41:    istore 4
L43:    iload 4
L45:    ifeq L75
L48:    aload_0
L49:    aload_1
L50:    ldc_w "duplicate"
L53:    fconst_1
L54:    invokevirtual Method com/season/abilities/roll/RollMenu sound (Lorg/bukkit/entity/Player;Ljava/lang/String;F)Ljava/lang/Object;
L57:    pop
L58:    aload_0
L59:    getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L62:    aload_1
L63:    ldc_w "roll-duplicate"
L66:    aload_1
L67:    aload_2
L68:    aload_3
L69:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L72:    goto L270

        .stack append Integer
L75:    aload_0
L76:    getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L79:    aload_1
L80:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L85:    aload_2
L86:    iconst_1
L87:    invokevirtual Method com/season/abilities/clazz/ClassManager setSeasonUnlock (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;Z)V
L90:    aload_0
L91:    aload_1
L92:    aload_2
L93:    invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L96:    invokedynamic [_757]
L101:   fconst_1
L102:   invokevirtual Method com/season/abilities/roll/RollMenu sound (Lorg/bukkit/entity/Player;Ljava/lang/String;F)Ljava/lang/Object;
L105:   ifnonnull L118
L108:   aload_0
L109:   aload_1
L110:   ldc_w "win"
L113:   fconst_1
L114:   invokevirtual Method com/season/abilities/roll/RollMenu sound (Lorg/bukkit/entity/Player;Ljava/lang/String;F)Ljava/lang/Object;
L117:   pop

        .stack same
L118:   aload_1
L119:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L124:   getstatic Field org/bukkit/Particle TOTEM_OF_UNDYING Lorg/bukkit/Particle;
L127:   aload_1
L128:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L133:   dconst_0
L134:   dconst_1
L135:   dconst_0
L136:   invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L139:   bipush 60
L141:   ldc2_w 5e-1
L144:   ldc2_w 8e-1
L147:   ldc2_w 5e-1
L150:   ldc2_w 2.5e-1
L153:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12
L158:   aload_0
L159:   getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L162:   aload_1
L163:   ldc_w "roll-unlocked"
L166:   aload_1
L167:   aload_2
L168:   aload_3
L169:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L172:   aload_0
L173:   getfield Field com/season/abilities/roll/RollMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L176:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L179:   ldc_w "messages.roll-broadcast"
L182:   ldc_w ""
L185:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L188:   astore 5
L190:   aload 5
L192:   ifnull L270
L195:   aload 5
L197:   invokevirtual Method java/lang/String isBlank ()Z
L200:   ifne L270
L203:   aload_0
L204:   invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L207:   ldc_w "broadcast-rarities"
L210:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L215:   aload_2
L216:   invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L219:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L224:   ifeq L270
L227:   aload_0
L228:   getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L231:   aload_1
L232:   aload_2
L233:   invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L236:   astore 6
L238:   aload 6
L240:   aload_3
L241:   invokeinterface InterfaceMethod java/util/Map putAll (Ljava/util/Map;)V 2
L246:   aload 5
L248:   aload 6
L250:   invokestatic Method com/season/abilities/util/Text chat [_448]
L253:   astore 7
L255:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L258:   aload 7
L260:   invokedynamic [_810]
L265:   invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2

        .stack same_extended
L270:   iload 4
L272:   ifeq L281
L275:   ldc_w "roll-duplicate"
L278:   goto L284

        .stack same
L281:   ldc_w "roll-unlocked"

        .stack stack_1 Object java/lang/String
L284:   ldc_w "player"
L287:   aload_1
L288:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L293:   ldc_w "uuid"
L296:   aload_1
L297:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L302:   invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L305:   ldc_w "class"
L308:   aload_2
L309:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L312:   ldc_w "rarity"
L315:   aload_0
L316:   aload_2
L317:   invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L320:   invokevirtual Method com/season/abilities/roll/RollMenu rarityName (Ljava/lang/String;)Ljava/lang/String;
L323:   ldc_w "season"
L326:   aload_0
L327:   getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L330:   invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L333:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L336:   aload_2
L337:   invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L340:   invokestatic Method com/season/abilities/hook/DiscordWebhook post (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V
L343:   aload_0
L344:   getfield Field com/season/abilities/roll/RollMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L347:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L350:   aload_1
L351:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L356:   aload_2
L357:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L360:   iload 4
L362:   ifeq L371
L365:   ldc_w " (duplicate)"
L368:   goto L374

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/Map Integer
            stack Object java/util/logging/Logger Object java/lang/String Object java/lang/String
        .end stack
L371:   ldc_w " (unlocked)"

        .stack full
            locals Object com/season/abilities/roll/RollMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/Map Integer
            stack Object java/util/logging/Logger Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L374:   invokedynamic [_819]
L379:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L382:   return
L383:   
        .linenumbertable
            L0 394
            L15 395
            L43 396
            L48 397
            L58 398
            L75 400
            L90 401
            L108 402
            L118 404
            L158 406
            L172 407
            L190 408
            L204 409
            L227 410
            L238 411
            L246 412
            L255 413
            L270 416
            L288 417
            L317 418
            L333 416
            L337 418
            L340 416
            L343 419
            L360 420
            L379 419
            L382 421
        .end linenumbertable
    .end code
.end method

.method private sound : (Lorg/bukkit/entity/Player;Ljava/lang/String;F)Ljava/lang/Object;
    .code stack 8 locals 7
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_2
L5:     invokedynamic [_820]
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L15:    astore 4
L17:    aload 4
L19:    ifnonnull L24
L22:    aconst_null
L23:    areturn

        .stack append Object org/bukkit/configuration/ConfigurationSection
L24:    aload 4
L26:    ldc_w "sound"
L29:    ldc_w ""
L32:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L37:    astore 5
L39:    aload 5
L41:    ifnull L52
L44:    aload 5
L46:    invokevirtual Method java/lang/String isBlank ()Z
L49:    ifeq L56

        .stack append Object java/lang/String
L52:    getstatic Field java/lang/Boolean TRUE Ljava/lang/Boolean;
L55:    areturn
        .catch java/lang/Exception from L56 to L103 using L106

        .stack same
L56:    aload_1
L57:    aload_1
L58:    invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L63:    aload 5
L65:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L68:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L71:    aload 4
L73:    ldc_w "volume"
L76:    dconst_1
L77:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L82:    d2f
L83:    aload 4
L85:    ldc_w "pitch"
L88:    dconst_1
L89:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L94:    fload_3
L95:    f2d
L96:    dmul
L97:    d2f
L98:    invokeinterface InterfaceMethod org/bukkit/entity/Player playSound (Lorg/bukkit/Location;Ljava/lang/String;FF)V 5
L103:   goto L108

        .stack stack_1 Object java/lang/Exception
L106:   astore 6

        .stack same
L108:   getstatic Field java/lang/Boolean TRUE Ljava/lang/Boolean;
L111:   areturn
L112:   
        .linenumbertable
            L0 425
            L17 426
            L22 427
            L24 429
            L39 430
            L52 431
            L56 434
            L77 435
            L98 434
            L103 438
            L106 436
            L108 439
        .end linenumbertable
    .end code
.end method

.method public onClick : (Lorg/bukkit/event/inventory/InventoryClickEvent;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L9:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L14:    instanceof com/season/abilities/roll/RollMenu$Holder
L17:    ifeq L25
L20:    aload_1
L21:    iconst_1
L22:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent setCancelled (Z)V

        .stack same
L25:    return
L26:    
        .linenumbertable
            L0 446
            L20 447
            L25 449
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGHEST
        .end annotation
    .end runtime
.end method

.method public onDrag : (Lorg/bukkit/event/inventory/InventoryDragEvent;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryDragEvent getView ()Lorg/bukkit/inventory/InventoryView;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L9:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L14:    instanceof com/season/abilities/roll/RollMenu$Holder
L17:    ifeq L25
L20:    aload_1
L21:    iconst_1
L22:    invokevirtual Method org/bukkit/event/inventory/InventoryDragEvent setCancelled (Z)V

        .stack same
L25:    return
L26:    
        .linenumbertable
            L0 453
            L20 454
            L25 456
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGHEST
        .end annotation
    .end runtime
.end method

.method public onClose : (Lorg/bukkit/event/inventory/InventoryCloseEvent;)V
    .code stack 2 locals 4
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryCloseEvent getInventory ()Lorg/bukkit/inventory/Inventory;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L9:     instanceof com/season/abilities/roll/RollMenu$Holder
L12:    ifeq L60
L15:    aload_1
L16:    invokevirtual Method org/bukkit/event/inventory/InventoryCloseEvent getPlayer ()Lorg/bukkit/entity/HumanEntity;
L19:    astore_3
L20:    aload_3
L21:    instanceof org/bukkit/entity/Player
L24:    ifeq L60
L27:    aload_3
L28:    checkcast org/bukkit/entity/Player
L31:    astore_2
L32:    aload_0
L33:    getfield Field com/season/abilities/roll/RollMenu spinning Ljava/util/Map;
L36:    aload_2
L37:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L42:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L47:    checkcast com/season/abilities/roll/RollMenu$Spin
L50:    astore_3
L51:    aload_3
L52:    ifnull L60
L55:    aload_0
L56:    aload_3
L57:    invokevirtual Method com/season/abilities/roll/RollMenu finish (Lcom/season/abilities/roll/RollMenu$Spin;)V

        .stack same
L60:    return
L61:    
        .linenumbertable
            L0 461
            L32 462
            L51 463
            L55 464
            L60 467
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method

.method public onQuit : (Lorg/bukkit/event/player/PlayerQuitEvent;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu spinning Ljava/util/Map;
L4:     aload_1
L5:     invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L8:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L13:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L18:    checkcast com/season/abilities/roll/RollMenu$Spin
L21:    astore_2
L22:    aload_2
L23:    ifnull L31
L26:    aload_0
L27:    aload_2
L28:    invokevirtual Method com/season/abilities/roll/RollMenu finish (Lcom/season/abilities/roll/RollMenu$Spin;)V

        .stack append Object com/season/abilities/roll/RollMenu$Spin
L31:    return
L32:    
        .linenumbertable
            L0 471
            L22 472
            L26 473
            L31 475
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method

.method public finishAll : ()V
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu spinning Ljava/util/Map;
L4:     invokeinterface InterfaceMethod java/util/Map values ()Ljava/util/Collection; 1
L9:     invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L12:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L17:    astore_1

        .stack append Object java/util/Iterator
L18:    aload_1
L19:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L24:    ifeq L45
L27:    aload_1
L28:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L33:    checkcast com/season/abilities/roll/RollMenu$Spin
L36:    astore_2
L37:    aload_0
L38:    aload_2
L39:    invokevirtual Method com/season/abilities/roll/RollMenu finish (Lcom/season/abilities/roll/RollMenu$Spin;)V
L42:    goto L18

        .stack chop 1
L45:    return
L46:    
        .linenumbertable
            L0 478
            L37 479
            L42 480
            L45 481
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$win$9 : (Lnet/kyori/adventure/text/Component;Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player sendMessage (Lnet/kyori/adventure/text/Component;)V 2
L7:     return
L8:     
        .linenumbertable
            L0 413
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$trash$8 : (Lorg/bukkit/entity/Player;Lorg/bukkit/inventory/ItemStack;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L6:     aload_0
L7:     invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L12:    aload_1
L13:    invokeinterface InterfaceMethod org/bukkit/World dropItemNaturally (Lorg/bukkit/Location;Lorg/bukkit/inventory/ItemStack;)Lorg/bukkit/entity/Item; 3
L18:    pop
L19:    return
L20:    
        .linenumbertable
            L0 384
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$finish$7 : (Lorg/bukkit/entity/Player;Lcom/season/abilities/roll/RollMenu$Spin;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L38
L9:     aload_0
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player getOpenInventory ()Lorg/bukkit/inventory/InventoryView; 1
L15:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L20:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L25:    aload_1
L26:    getfield Field com/season/abilities/roll/RollMenu$Spin holder Lcom/season/abilities/roll/RollMenu$Holder;
L29:    if_acmpne L38
L32:    aload_0
L33:    invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1

        .stack same
L38:    return
L39:    
        .linenumbertable
            L0 366
            L32 367
            L38 369
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$step$6 : (Lcom/season/abilities/roll/RollMenu$Spin;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/roll/RollMenu step (Lcom/season/abilities/roll/RollMenu$Spin;)V
L5:     return
L6:     
        .linenumbertable
            L0 340
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$onUse$5 : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 3 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu classManager Lcom/season/abilities/clazz/ClassManager;
L4:     aload_1
L5:     aload_2
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager isLockedFor (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L9:     ifne L21
L12:    aload_0
L13:    aload_1
L14:    aload_2
L15:    invokevirtual Method com/season/abilities/roll/RollMenu hasUnlock (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L18:    ifne L25

        .stack same
L21:    iconst_1
L22:    goto L26

        .stack same
L25:    iconst_0

        .stack stack_1 Integer
L26:    ireturn
L27:    
        .linenumbertable
            L0 210
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$odds$4 : (Lcom/season/abilities/clazz/PlayerClass;)D
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L5:     invokevirtual Method com/season/abilities/roll/RollMenu weight (Ljava/lang/String;)D
L8:     dreturn
L9:     
        .linenumbertable
            L0 176
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$pick$3 : (Lcom/season/abilities/clazz/PlayerClass;)D
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass getRarity ()Ljava/lang/String;
L5:     invokevirtual Method com/season/abilities/roll/RollMenu weight (Ljava/lang/String;)D
L8:     dreturn
L9:     
        .linenumbertable
            L0 159
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$nearMiss$2 : (Ljava/util/List;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L6:     ifne L29
L9:     aload_0
L10:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L15:    aload_1
L16:    invokedynamic [_895]
L21:    invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L26:    ifeq L33

        .stack same
L29:    iconst_1
L30:    goto L34

        .stack same
L33:    iconst_0

        .stack stack_1 Integer
L34:    ireturn
L35:    
        .linenumbertable
            L0 150
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$nearMiss$1 : (Lcom/season/abilities/clazz/PlayerClass;Ljava/lang/String;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L5:     invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 150
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$trashItems$0 : (Ljava/util/List;Ljava/lang/Object;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L5:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L10:    pop
L11:    return
L12:    
        .linenumbertable
            L0 104
        .end linenumbertable
    .end code
.end method
.sourcefile "RollMenu.java"
.nestmembers com/season/abilities/roll/RollMenu$Holder com/season/abilities/roll/RollMenu$Spin com/season/abilities/roll/RollMenu$Tile com/season/abilities/roll/RollMenu$Trash
.bootstrapmethods
.innerclasses
    com/season/abilities/roll/RollMenu$Trash com/season/abilities/roll/RollMenu Trash private static final
    com/season/abilities/roll/RollMenu$Tile com/season/abilities/roll/RollMenu Tile private static final
    org/bukkit/event/Event$Result org/bukkit/event/Event Result public static final enum
    com/season/abilities/roll/RollMenu$Holder com/season/abilities/roll/RollMenu Holder public static final
    com/season/abilities/roll/RollMenu$Spin com/season/abilities/roll/RollMenu Spin private final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_48] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "rarities.\u0001.weight" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_64] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "rarities.\u0001.name" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_84] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_108] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_981] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test ()Ljava/util/function/Predicate;
.const [_167] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_989] MethodType (Ljava/lang/Object;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_218] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)D [_994] MethodType (Lcom/season/abilities/roll/RollMenu$Trash;)D : applyAsDouble ()Ljava/util/function/ToDoubleFunction;
.const [_281] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_997] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test (Ljava/util/List;)Ljava/util/function/Predicate;
.const [_286] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)D [_1000] MethodType (Lcom/season/abilities/clazz/PlayerClass;)D : applyAsDouble (Lcom/season/abilities/roll/RollMenu;)Ljava/util/function/ToDoubleFunction;
.const [_299] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)D [_1004] MethodType (Lcom/season/abilities/clazz/PlayerClass;)D : applyAsDouble (Lcom/season/abilities/roll/RollMenu;)Ljava/util/function/ToDoubleFunction;
.const [_311] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "&7Trash &8\u00B7 &8junk item &8\u00B7 &f\u0001%" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_318] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 &8\u00B7 \u0001 &8\u00B7 &f\u0001%" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_385] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1011] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test (Lcom/season/abilities/roll/RollMenu;Lorg/bukkit/entity/Player;)Ljava/util/function/Predicate;
.const [_448] = Utf8 (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
.const [_612] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_1015] MethodType ()V : run (Lcom/season/abilities/roll/RollMenu;Lcom/season/abilities/roll/RollMenu$Spin;)Ljava/lang/Runnable;
.const [_649] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_1018] MethodType ()V : run (Lorg/bukkit/entity/Player;Lcom/season/abilities/roll/RollMenu$Spin;)Ljava/lang/Runnable;
.const [_689] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1021] MethodType (Lorg/bukkit/inventory/ItemStack;)V : accept (Lorg/bukkit/entity/Player;)Ljava/util/function/Consumer;
.const [_732] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 rolled trash (\u0001)" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_757] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "win-\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_810] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1054] MethodType (Ljava/lang/Object;)V [_1029] MethodType (Lorg/bukkit/entity/Player;)V : accept (Lnet/kyori/adventure/text/Component;)Ljava/util/function/Consumer;
.const [_819] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 rolled \u0001\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_820] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "sounds.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_895] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1054] MethodType (Ljava/lang/Object;)Z [_1038] MethodType (Ljava/lang/String;)Z : test (Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/function/Predicate;
.const [_981] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
.const [_989] = MethodHandle invokeStatic Method com/season/abilities/roll/RollMenu lambda$trashItems$0 (Ljava/util/List;Ljava/lang/Object;)V
.const [_994] = MethodHandle invokeVirtual Method com/season/abilities/roll/RollMenu$Trash weight ()D
.const [_997] = MethodHandle invokeStatic Method com/season/abilities/roll/RollMenu lambda$nearMiss$2 (Ljava/util/List;Lcom/season/abilities/clazz/PlayerClass;)Z
.const [_1000] = MethodHandle invokeVirtual Method com/season/abilities/roll/RollMenu lambda$pick$3 (Lcom/season/abilities/clazz/PlayerClass;)D
.const [_1004] = MethodHandle invokeVirtual Method com/season/abilities/roll/RollMenu lambda$odds$4 (Lcom/season/abilities/clazz/PlayerClass;)D
.const [_1011] = MethodHandle invokeVirtual Method com/season/abilities/roll/RollMenu lambda$onUse$5 (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
.const [_1015] = MethodHandle invokeVirtual Method com/season/abilities/roll/RollMenu lambda$step$6 (Lcom/season/abilities/roll/RollMenu$Spin;)V
.const [_1018] = MethodHandle invokeStatic Method com/season/abilities/roll/RollMenu lambda$finish$7 (Lorg/bukkit/entity/Player;Lcom/season/abilities/roll/RollMenu$Spin;)V
.const [_1021] = MethodHandle invokeStatic Method com/season/abilities/roll/RollMenu lambda$trash$8 (Lorg/bukkit/entity/Player;Lorg/bukkit/inventory/ItemStack;)V
.const [_1029] = MethodHandle invokeStatic Method com/season/abilities/roll/RollMenu lambda$win$9 (Lnet/kyori/adventure/text/Component;Lorg/bukkit/entity/Player;)V
.const [_1038] = MethodHandle invokeStatic Method com/season/abilities/roll/RollMenu lambda$nearMiss$1 (Lcom/season/abilities/clazz/PlayerClass;Ljava/lang/String;)Z
.const [_1054] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;
.end class
