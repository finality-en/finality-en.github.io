.version 65 0
.class public final super com/season/abilities/upgrade/UpgradeService
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final effects Lcom/season/abilities/ability/ClassEffectService;
.field private final key Lorg/bukkit/NamespacedKey;
.field private final recipeKey Lorg/bukkit/NamespacedKey;
.field private final lastWarn Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;
.end fieldattributes

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/ability/ClassEffectService;)V
    .code stack 5 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/HashMap
L8:     dup
L9:     invokespecial Method java/util/HashMap <init> ()V
L12:    putfield Field com/season/abilities/upgrade/UpgradeService lastWarn Ljava/util/Map;
L15:    aload_0
L16:    aload_1
L17:    putfield Field com/season/abilities/upgrade/UpgradeService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    aload_0
L21:    aload_2
L22:    putfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L25:    aload_0
L26:    aload_3
L27:    putfield Field com/season/abilities/upgrade/UpgradeService effects Lcom/season/abilities/ability/ClassEffectService;
L30:    aload_0
L31:    new org/bukkit/NamespacedKey
L34:    dup
L35:    aload_1
L36:    ldc "upgrade_token"
L38:    invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L41:    putfield Field com/season/abilities/upgrade/UpgradeService key Lorg/bukkit/NamespacedKey;
L44:    aload_0
L45:    new org/bukkit/NamespacedKey
L48:    dup
L49:    aload_1
L50:    ldc "class_upgrade_token"
L52:    invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L55:    putfield Field com/season/abilities/upgrade/UpgradeService recipeKey Lorg/bukkit/NamespacedKey;
L58:    return
L59:    
        .linenumbertable
            L0 58
            L4 215
            L15 59
            L20 60
            L25 61
            L30 62
            L44 63
            L58 64
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/upgrade/UpgradeService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "upgrade"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/upgrade/UpgradeService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "upgrade"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 67
            L13 68
        .end linenumbertable
    .end code
.end method

.method public isEnabled : ()Z
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "enabled"
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ireturn
L13:    
        .linenumbertable
            L0 72
        .end linenumbertable
    .end code
.end method

.method public cost : ()J
    .code stack 6 locals 1
L0:     lconst_0
L1:     aload_0
L2:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L5:     ldc "xp-cost"
L7:     ldc2_w 35000L
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getLong (Ljava/lang/String;J)J 4
L15:    invokestatic Method java/lang/Math max (JJ)J
L18:    lreturn
L19:    
        .linenumbertable
            L0 76
        .end linenumbertable
    .end code
.end method

.method public tokenName : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "item.name"
L6:     ldc "&6&lClass Upgrade Token"
L8:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L13:    areturn
L14:    
        .linenumbertable
            L0 80
        .end linenumbertable
    .end code
.end method

.method private static fmt : (J)Ljava/lang/String;
    .code stack 3 locals 2
L0:     getstatic Field java/util/Locale UK Ljava/util/Locale;
L3:     invokestatic Method java/text/NumberFormat getIntegerInstance (Ljava/util/Locale;)Ljava/text/NumberFormat;
L6:     lload_0
L7:     invokevirtual Method java/text/NumberFormat format (J)Ljava/lang/String;
L10:    areturn
L11:    
        .linenumbertable
            L0 84
        .end linenumbertable
    .end code
.end method

.method public upgradable : ()Ljava/util/List;
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L7:     invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;
L10:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L15:    invokedynamic [_128]
L20:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L25:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L30:    areturn
L31:    
        .linenumbertable
            L0 89
            L20 90
            L30 89
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method private ph : (Lorg/bukkit/entity/Player;)Ljava/util/Map;
    .code stack 5 locals 3
L0:     new java/util/HashMap
L3:     dup
L4:     aload_0
L5:     getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L8:     aload_1
L9:     aconst_null
L10:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L13:    invokespecial Method java/util/HashMap <init> (Ljava/util/Map;)V
L16:    astore_2
L17:    aload_2
L18:    ldc "cost"
L20:    aload_0
L21:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L24:    invokestatic Method com/season/abilities/upgrade/UpgradeService fmt (J)Ljava/lang/String;
L27:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L32:    pop
L33:    aload_2
L34:    ldc "cost_level"
L36:    aload_0
L37:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L40:    invokestatic Method com/season/abilities/util/Xp levelFor (J)I
L43:    invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L46:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L51:    pop
L52:    aload_2
L53:    ldc "token"
L55:    aload_0
L56:    invokevirtual Method com/season/abilities/upgrade/UpgradeService tokenName ()Ljava/lang/String;
L59:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L64:    pop
L65:    aload_2
L66:    ldc "classes"
L68:    ldc "&7, &f"
L70:    aload_0
L71:    invokevirtual Method com/season/abilities/upgrade/UpgradeService upgradable ()Ljava/util/List;
L74:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L79:    invokedynamic [_189]
L84:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L89:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L94:    invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L97:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L102:   pop
L103:   aload_2
L104:   areturn
L105:   
        .linenumbertable
            L0 94
            L17 95
            L33 96
            L52 97
            L65 98
            L103 99
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
.end method

.method public create : (I)Lorg/bukkit/inventory/ItemStack;
    .code stack 6 locals 7
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore_2
L5:     aload_0
L6:     aconst_null
L7:     invokevirtual Method com/season/abilities/upgrade/UpgradeService ph (Lorg/bukkit/entity/Player;)Ljava/util/Map;
L10:    astore_3
L11:    aload_3
L12:    ldc "chance"
L14:    iload_1
L15:    ifge L23
L18:    ldc "??"
L20:    goto L27

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map
            stack Object java/util/Map Object java/lang/String
        .end stack
L23:    iload_1
L24:    invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map
            stack Object java/util/Map Object java/lang/String Object java/lang/String
        .end stack
L27:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L32:    pop
L33:    new java/util/ArrayList
L36:    dup
L37:    invokespecial Method java/util/ArrayList <init> ()V
L40:    astore 4
L42:    aload_2
L43:    ldc "item.lore"
L45:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L50:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L55:    astore 5

        .stack append Object java/util/List Object java/util/Iterator
L57:    aload 5
L59:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L64:    ifeq L122
L67:    aload 5
L69:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L74:    checkcast java/lang/String
L77:    astore 6
L79:    iload_1
L80:    ifge L105
L83:    aload 6
L85:    ldc "{chance}"
L87:    invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L90:    ifeq L105
L93:    aload_2
L94:    ldc "item.preview-chance-line"
L96:    ldc "&8Success chance: &7rolled when crafted"
L98:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L103:   astore 6

        .stack append Object java/lang/String
L105:   aload 4
L107:   aload 6
L109:   aload_3
L110:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L113:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L118:   pop
L119:   goto L57

        .stack chop 2
L122:   aload_2
L123:   ldc "item.material"
L125:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L130:   getstatic Field org/bukkit/Material HEART_OF_THE_SEA Lorg/bukkit/Material;
L133:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L136:   aload_0
L137:   invokevirtual Method com/season/abilities/upgrade/UpgradeService tokenName ()Ljava/lang/String;
L140:   aload_3
L141:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L144:   aload 4
L146:   aload_2
L147:   ldc_w "item.glow"
L150:   iconst_1
L151:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L156:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L159:   astore 5
L161:   aload 5
L163:   invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L166:   astore 6
L168:   aload 6
L170:   invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta getPersistentDataContainer ()Lorg/bukkit/persistence/PersistentDataContainer; 1
L175:   aload_0
L176:   getfield Field com/season/abilities/upgrade/UpgradeService key Lorg/bukkit/NamespacedKey;
L179:   getstatic Field org/bukkit/persistence/PersistentDataType INTEGER Lorg/bukkit/persistence/PersistentDataType;
L182:   iload_1
L183:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L186:   invokeinterface InterfaceMethod org/bukkit/persistence/PersistentDataContainer set (Lorg/bukkit/NamespacedKey;Lorg/bukkit/persistence/PersistentDataType;Ljava/lang/Object;)V 4
L191:   aload 5
L193:   aload 6
L195:   invokevirtual Method org/bukkit/inventory/ItemStack setItemMeta (Lorg/bukkit/inventory/meta/ItemMeta;)Z
L198:   pop
L199:   aload 5
L201:   areturn
L202:   
        .linenumbertable
            L0 106
            L5 107
            L11 108
            L33 109
            L42 110
            L79 111
            L93 112
            L105 114
            L119 115
            L122 116
            L137 117
            L156 116
            L161 118
            L168 119
            L191 120
            L199 121
        .end linenumbertable
    .end code
.end method

.method public roll : (II)I
    .code stack 4 locals 3
L0:     iconst_0
L1:     bipush 100
L3:     iload_1
L4:     invokestatic Method java/lang/Math min (II)I
L7:     invokestatic Method java/lang/Math max (II)I
L10:    istore_1
L11:    iload_1
L12:    bipush 100
L14:    iload_2
L15:    invokestatic Method java/lang/Math min (II)I
L18:    invokestatic Method java/lang/Math max (II)I
L21:    istore_2
L22:    invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L25:    iload_1
L26:    iload_2
L27:    iconst_1
L28:    iadd
L29:    invokevirtual Method java/util/concurrent/ThreadLocalRandom nextInt (II)I
L32:    ireturn
L33:    
        .linenumbertable
            L0 126
            L11 127
            L22 128
        .end linenumbertable
    .end code
.end method

.method public rollDefault : ()I
    .code stack 5 locals 1
L0:     aload_0
L1:     aload_0
L2:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L5:     ldc_w "chance.min"
L8:     bipush 50
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L15:    aload_0
L16:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L19:    ldc_w "chance.max"
L22:    bipush 100
L24:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L29:    invokevirtual Method com/season/abilities/upgrade/UpgradeService roll (II)I
L32:    ireturn
L33:    
        .linenumbertable
            L0 132
        .end linenumbertable
    .end code
.end method

.method public isToken : (Lorg/bukkit/inventory/ItemStack;)Z
    .code stack 3 locals 2
L0:     aload_1
L1:     ifnull L49
L4:     aload_1
L5:     invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L8:     invokevirtual Method org/bukkit/Material isAir ()Z
L11:    ifne L49
L14:    aload_1
L15:    invokevirtual Method org/bukkit/inventory/ItemStack hasItemMeta ()Z
L18:    ifeq L49
L21:    aload_1
L22:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L25:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta getPersistentDataContainer ()Lorg/bukkit/persistence/PersistentDataContainer; 1
L30:    aload_0
L31:    getfield Field com/season/abilities/upgrade/UpgradeService key Lorg/bukkit/NamespacedKey;
L34:    getstatic Field org/bukkit/persistence/PersistentDataType INTEGER Lorg/bukkit/persistence/PersistentDataType;
L37:    invokeinterface InterfaceMethod org/bukkit/persistence/PersistentDataContainer has (Lorg/bukkit/NamespacedKey;Lorg/bukkit/persistence/PersistentDataType;)Z 3
L42:    ifeq L49
L45:    iconst_1
L46:    goto L50

        .stack same
L49:    iconst_0

        .stack stack_1 Integer
L50:    ireturn
L51:    
        .linenumbertable
            L0 136
            L22 137
            L50 136
        .end linenumbertable
    .end code
.end method

.method public chanceOf : (Lorg/bukkit/inventory/ItemStack;)I
    .code stack 3 locals 3
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/upgrade/UpgradeService isToken (Lorg/bukkit/inventory/ItemStack;)Z
L5:     ifne L10
L8:     iconst_m1
L9:     ireturn

        .stack same
L10:    aload_1
L11:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L14:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta getPersistentDataContainer ()Lorg/bukkit/persistence/PersistentDataContainer; 1
L19:    aload_0
L20:    getfield Field com/season/abilities/upgrade/UpgradeService key Lorg/bukkit/NamespacedKey;
L23:    getstatic Field org/bukkit/persistence/PersistentDataType INTEGER Lorg/bukkit/persistence/PersistentDataType;
L26:    invokeinterface InterfaceMethod org/bukkit/persistence/PersistentDataContainer get (Lorg/bukkit/NamespacedKey;Lorg/bukkit/persistence/PersistentDataType;)Ljava/lang/Object; 3
L31:    checkcast java/lang/Integer
L34:    astore_2
L35:    aload_2
L36:    ifnonnull L43
L39:    iconst_m1
L40:    goto L47

        .stack append Object java/lang/Integer
L43:    aload_2
L44:    invokevirtual Method java/lang/Integer intValue ()I

        .stack stack_1 Integer
L47:    ireturn
L48:    
        .linenumbertable
            L0 141
            L8 142
            L10 144
            L35 145
        .end linenumbertable
    .end code
.end method

.method public give : (Lorg/bukkit/entity/Player;III)V
    .code stack 5 locals 7
L0:     iconst_0
L1:     istore 5

        .stack append Integer
L3:     iload 5
L5:     iload_2
L6:     if_icmpge L62
L9:     aload_0
L10:    aload_0
L11:    iload_3
L12:    iload 4
L14:    invokevirtual Method com/season/abilities/upgrade/UpgradeService roll (II)I
L17:    invokevirtual Method com/season/abilities/upgrade/UpgradeService create (I)Lorg/bukkit/inventory/ItemStack;
L20:    astore 6
L22:    aload_1
L23:    invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L28:    iconst_1
L29:    anewarray org/bukkit/inventory/ItemStack
L32:    dup
L33:    iconst_0
L34:    aload 6
L36:    aastore
L37:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory addItem ([Lorg/bukkit/inventory/ItemStack;)Ljava/util/HashMap; 2
L42:    invokevirtual Method java/util/HashMap values ()Ljava/util/Collection;
L45:    aload_1
L46:    invokedynamic [_380]
L51:    invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L56:    iinc 5 1
L59:    goto L3

        .stack chop 1
L62:    return
L63:    
        .linenumbertable
            L0 150
            L9 151
            L22 152
            L51 153
            L56 150
            L62 155
        .end linenumbertable
    .end code
.end method

.method public hasToken : (Lorg/bukkit/entity/Player;)Z
    .code stack 2 locals 6
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L6:     invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getContents ()[Lorg/bukkit/inventory/ItemStack; 1
L11:    astore_2
L12:    aload_2
L13:    arraylength
L14:    istore_3
L15:    iconst_0
L16:    istore 4

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
L18:    iload 4
L20:    iload_3
L21:    if_icmpge L56
L24:    aload_2
L25:    iload 4
L27:    aaload
L28:    astore 5
L30:    aload_0
L31:    aload 5
L33:    invokevirtual Method com/season/abilities/upgrade/UpgradeService isToken (Lorg/bukkit/inventory/ItemStack;)Z
L36:    ifeq L50
L39:    aload_0
L40:    aload 5
L42:    invokevirtual Method com/season/abilities/upgrade/UpgradeService chanceOf (Lorg/bukkit/inventory/ItemStack;)I
L45:    iflt L50
L48:    iconst_1
L49:    ireturn

        .stack same
L50:    iinc 4 1
L53:    goto L18

        .stack chop 3
L56:    iconst_0
L57:    ireturn
L58:    
        .linenumbertable
            L0 158
            L30 159
            L48 160
            L50 158
            L56 163
        .end linenumbertable
    .end code
.end method

.method private takeToken : (Lorg/bukkit/entity/Player;I)Z
    .code stack 3 locals 9
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L6:     astore_3
L7:     new java/util/ArrayList
L10:    dup
L11:    invokespecial Method java/util/ArrayList <init> ()V
L14:    astore 4
L16:    aload 4
L18:    aload_3
L19:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L24:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L29:    pop
L30:    aload 4
L32:    aload_3
L33:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInOffHand ()Lorg/bukkit/inventory/ItemStack; 1
L38:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L43:    pop
L44:    aload_3
L45:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getContents ()[Lorg/bukkit/inventory/ItemStack; 1
L50:    astore 5
L52:    aload 5
L54:    arraylength
L55:    istore 6
L57:    iconst_0
L58:    istore 7

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Integer Object org/bukkit/inventory/PlayerInventory Object java/util/List Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
            stack
        .end stack
L60:    iload 7
L62:    iload 6
L64:    if_icmpge L90
L67:    aload 5
L69:    iload 7
L71:    aaload
L72:    astore 8
L74:    aload 4
L76:    aload 8
L78:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L83:    pop
L84:    iinc 7 1
L87:    goto L60

        .stack chop 3
L90:    aload 4
L92:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L97:    astore 5

        .stack append Object java/util/Iterator
L99:    aload 5
L101:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L106:   ifeq L157
L109:   aload 5
L111:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L116:   checkcast org/bukkit/inventory/ItemStack
L119:   astore 6
L121:   aload_0
L122:   aload 6
L124:   invokevirtual Method com/season/abilities/upgrade/UpgradeService isToken (Lorg/bukkit/inventory/ItemStack;)Z
L127:   ifeq L154
L130:   aload_0
L131:   aload 6
L133:   invokevirtual Method com/season/abilities/upgrade/UpgradeService chanceOf (Lorg/bukkit/inventory/ItemStack;)I
L136:   iload_2
L137:   if_icmpne L154
L140:   aload 6
L142:   aload 6
L144:   invokevirtual Method org/bukkit/inventory/ItemStack getAmount ()I
L147:   iconst_1
L148:   isub
L149:   invokevirtual Method org/bukkit/inventory/ItemStack setAmount (I)V
L152:   iconst_1
L153:   ireturn

        .stack same
L154:   goto L99

        .stack chop 1
L157:   iconst_0
L158:   ireturn
L159:   
        .linenumbertable
            L0 168
            L7 169
            L16 170
            L30 171
            L44 172
            L74 173
            L84 172
            L90 175
            L121 176
            L140 177
            L152 178
            L154 180
            L157 181
        .end linenumbertable
    .end code
.end method

.method public registerRecipe : ()V
    .code stack 5 locals 8
L0:     aload_0
L1:     getfield Field com/season/abilities/upgrade/UpgradeService recipeKey Lorg/bukkit/NamespacedKey;
L4:     invokestatic Method org/bukkit/Bukkit removeRecipe (Lorg/bukkit/NamespacedKey;)Z
L7:     pop
L8:     aload_0
L9:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L12:    ldc_w "recipe"
L15:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L20:    astore_1
L21:    aload_0
L22:    invokevirtual Method com/season/abilities/upgrade/UpgradeService isEnabled ()Z
L25:    ifeq L44
L28:    aload_1
L29:    ifnull L44
L32:    aload_1
L33:    ldc "enabled"
L35:    iconst_1
L36:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L41:    ifne L45

        .stack append Object org/bukkit/configuration/ConfigurationSection
L44:    return
        .catch java/lang/Exception from L45 to L195 using L198

        .stack same
L45:    new org/bukkit/inventory/ShapedRecipe
L48:    dup
L49:    aload_0
L50:    getfield Field com/season/abilities/upgrade/UpgradeService recipeKey Lorg/bukkit/NamespacedKey;
L53:    aload_0
L54:    iconst_m1
L55:    invokevirtual Method com/season/abilities/upgrade/UpgradeService create (I)Lorg/bukkit/inventory/ItemStack;
L58:    invokespecial Method org/bukkit/inventory/ShapedRecipe <init> (Lorg/bukkit/NamespacedKey;Lorg/bukkit/inventory/ItemStack;)V
L61:    astore_2
L62:    aload_1
L63:    ldc_w "shape"
L66:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L71:    astore_3
L72:    aload_2
L73:    aload_3
L74:    iconst_0
L75:    anewarray java/lang/String
L78:    invokeinterface InterfaceMethod java/util/List toArray ([Ljava/lang/Object;)[Ljava/lang/Object; 2
L83:    checkcast [Ljava/lang/String;
L86:    invokevirtual Method org/bukkit/inventory/ShapedRecipe shape ([Ljava/lang/String;)Lorg/bukkit/inventory/ShapedRecipe;
L89:    pop
L90:    aload_1
L91:    ldc_w "ingredients"
L94:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L99:    astore 4
L101:   aload 4
L103:   ifnull L190
L106:   aload 4
L108:   iconst_0
L109:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L114:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L119:   astore 5

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/inventory/ShapedRecipe Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
            stack
        .end stack
L121:   aload 5
L123:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L128:   ifeq L190
L131:   aload 5
L133:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L138:   checkcast java/lang/String
L141:   astore 6
L143:   aload 4
L145:   aload 6
L147:   ldc_w ""
L150:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L155:   invokestatic Method org/bukkit/Material matchMaterial (Ljava/lang/String;)Lorg/bukkit/Material;
L158:   astore 7
L160:   aload 7
L162:   ifnull L187
L165:   aload 6
L167:   invokevirtual Method java/lang/String length ()I
L170:   iconst_1
L171:   if_icmpne L187
L174:   aload_2
L175:   aload 6
L177:   iconst_0
L178:   invokevirtual Method java/lang/String charAt (I)C
L181:   aload 7
L183:   invokevirtual Method org/bukkit/inventory/ShapedRecipe setIngredient (CLorg/bukkit/Material;)Lorg/bukkit/inventory/ShapedRecipe;
L186:   pop

        .stack same_extended
L187:   goto L121

        .stack chop 1
L190:   aload_2
L191:   invokestatic Method org/bukkit/Bukkit addRecipe (Lorg/bukkit/inventory/Recipe;)Z
L194:   pop
L195:   goto L218

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/configuration/ConfigurationSection
            stack Object java/lang/Exception
        .end stack
L198:   astore_2
L199:   aload_0
L200:   getfield Field com/season/abilities/upgrade/UpgradeService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L203:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L206:   aload_2
L207:   invokevirtual Method java/lang/Exception getMessage ()Ljava/lang/String;
L210:   invokedynamic [_479]
L215:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L218:   return
L219:   
        .linenumbertable
            L0 187
            L8 188
            L21 189
            L44 190
            L45 193
            L62 194
            L72 195
            L90 196
            L101 197
            L106 198
            L143 199
            L160 200
            L174 201
            L187 203
            L190 205
            L195 208
            L198 206
            L199 207
            L218 209
        .end linenumbertable
    .end code
.end method

.method public unregisterRecipe : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/upgrade/UpgradeService recipeKey Lorg/bukkit/NamespacedKey;
L4:     invokestatic Method org/bukkit/Bukkit removeRecipe (Lorg/bukkit/NamespacedKey;)Z
L7:     pop
L8:     return
L9:     
        .linenumbertable
            L0 212
            L8 213
        .end linenumbertable
    .end code
.end method

.method private static isCustom : (Lorg/bukkit/inventory/ItemStack;)Z
    .code stack 2 locals 4
L0:     aload_0
L1:     ifnull L11
L4:     aload_0
L5:     invokevirtual Method org/bukkit/inventory/ItemStack hasItemMeta ()Z
L8:     ifne L13

        .stack same
L11:    iconst_0
L12:    ireturn

        .stack same
L13:    aload_0
L14:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L17:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta getPersistentDataContainer ()Lorg/bukkit/persistence/PersistentDataContainer; 1
L22:    invokeinterface InterfaceMethod org/bukkit/persistence/PersistentDataContainer getKeys ()Ljava/util/Set; 1
L27:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L32:    astore_1

        .stack append Object java/util/Iterator
L33:    aload_1
L34:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L39:    ifeq L92
L42:    aload_1
L43:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L48:    checkcast org/bukkit/NamespacedKey
L51:    astore_2
L52:    aload_2
L53:    invokevirtual Method org/bukkit/NamespacedKey getNamespace ()Ljava/lang/String;
L56:    astore_3
L57:    aload_3
L58:    ldc_w "nexo"
L61:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L64:    ifne L87
L67:    aload_3
L68:    ldc_w "finality"
L71:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L74:    ifne L87
L77:    aload_3
L78:    ldc_w "season"
L81:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L84:    ifeq L89

        .stack append Object org/bukkit/NamespacedKey Object java/lang/String
L87:    iconst_1
L88:    ireturn

        .stack chop 2
L89:    goto L33

        .stack chop 1
L92:    iconst_0
L93:    ireturn
L94:    
        .linenumbertable
            L0 222
            L13 223
            L52 224
            L57 225
            L89 226
            L92 227
        .end linenumbertable
    .end code
.end method

.method public onPrepare : (Lorg/bukkit/event/inventory/PrepareItemCraftEvent;)V
    .code stack 6 locals 9
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L5:     invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory getResult ()Lorg/bukkit/inventory/ItemStack; 1
L10:    invokevirtual Method com/season/abilities/upgrade/UpgradeService isToken (Lorg/bukkit/inventory/ItemStack;)Z
L13:    ifne L17
L16:    return

        .stack same
L17:    aload_1
L18:    invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L21:    invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory getMatrix ()[Lorg/bukkit/inventory/ItemStack; 1
L26:    astore_2
L27:    aload_2
L28:    arraylength
L29:    istore_3
L30:    iconst_0
L31:    istore 4

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
L33:    iload 4
L35:    iload_3
L36:    if_icmpge L200
L39:    aload_2
L40:    iload 4
L42:    aaload
L43:    astore 5
L45:    aload 5
L47:    invokestatic Method com/season/abilities/upgrade/UpgradeService isCustom (Lorg/bukkit/inventory/ItemStack;)Z
L50:    ifeq L194
L53:    aload_1
L54:    invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L57:    aconst_null
L58:    invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory setResult (Lorg/bukkit/inventory/ItemStack;)V 2
L63:    aload_1
L64:    invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getView ()Lorg/bukkit/inventory/InventoryView;
L67:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getPlayer ()Lorg/bukkit/entity/HumanEntity; 1
L72:    astore 7
L74:    aload 7
L76:    instanceof org/bukkit/entity/Player
L79:    ifeq L193
L82:    aload 7
L84:    checkcast org/bukkit/entity/Player
L87:    astore 6
L89:    invokestatic Method java/lang/System currentTimeMillis ()J
L92:    lstore 7
L94:    lload 7
L96:    aload_0
L97:    getfield Field com/season/abilities/upgrade/UpgradeService lastWarn Ljava/util/Map;
L100:   aload 6
L102:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L107:   lconst_0
L108:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L111:   invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L116:   checkcast java/lang/Long
L119:   invokevirtual Method java/lang/Long longValue ()J
L122:   lsub
L123:   ldc2_w 3000L
L126:   lcmp
L127:   ifle L193
L130:   aload_0
L131:   getfield Field com/season/abilities/upgrade/UpgradeService lastWarn Ljava/util/Map;
L134:   aload 6
L136:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L141:   lload 7
L143:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L146:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L151:   pop
L152:   aload 6
L154:   invokestatic InterfaceMethod net/kyori/adventure/text/serializer/legacy/LegacyComponentSerializer legacyAmpersand ()Lnet/kyori/adventure/text/serializer/legacy/LegacyComponentSerializer;
L157:   aload 5
L159:   invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L162:   invokevirtual Method org/bukkit/Material name ()Ljava/lang/String;
L165:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L168:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L171:   bipush 95
L173:   bipush 32
L175:   invokevirtual Method java/lang/String replace (CC)Ljava/lang/String;
L178:   invokedynamic [_576]
L183:   invokeinterface InterfaceMethod net/kyori/adventure/text/serializer/legacy/LegacyComponentSerializer deserialize (Ljava/lang/String;)Lnet/kyori/adventure/text/TextComponent; 2
L188:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendActionBar (Lnet/kyori/adventure/text/Component;)V 2

        .stack append Object org/bukkit/inventory/ItemStack
L193:   return

        .stack chop 1
L194:   iinc 4 1
L197:   goto L33

        .stack chop 3
L200:   return
L201:   
        .linenumbertable
            L0 233
            L16 234
            L17 236
            L45 237
            L53 238
            L63 239
            L89 240
            L94 241
            L130 242
            L152 243
            L159 244
            L188 243
            L193 247
            L194 236
            L200 250
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
        .end annotation
    .end runtime
.end method

.method public onCraft : (Lorg/bukkit/event/inventory/CraftItemEvent;)V
    .code stack 7 locals 5
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method org/bukkit/event/inventory/CraftItemEvent getRecipe ()Lorg/bukkit/inventory/Recipe;
L5:     invokeinterface InterfaceMethod org/bukkit/inventory/Recipe getResult ()Lorg/bukkit/inventory/ItemStack; 1
L10:    invokevirtual Method com/season/abilities/upgrade/UpgradeService isToken (Lorg/bukkit/inventory/ItemStack;)Z
L13:    ifne L28
L16:    aload_0
L17:    aload_1
L18:    invokevirtual Method org/bukkit/event/inventory/CraftItemEvent getCurrentItem ()Lorg/bukkit/inventory/ItemStack;
L21:    invokevirtual Method com/season/abilities/upgrade/UpgradeService isToken (Lorg/bukkit/inventory/ItemStack;)Z
L24:    ifne L28
L27:    return

        .stack same
L28:    aload_1
L29:    invokevirtual Method org/bukkit/event/inventory/CraftItemEvent isShiftClick ()Z
L32:    ifne L45
L35:    aload_1
L36:    invokevirtual Method org/bukkit/event/inventory/CraftItemEvent getClick ()Lorg/bukkit/event/inventory/ClickType;
L39:    invokevirtual Method org/bukkit/event/inventory/ClickType isKeyboardClick ()Z
L42:    ifeq L81

        .stack same
L45:    aload_1
L46:    iconst_1
L47:    invokevirtual Method org/bukkit/event/inventory/CraftItemEvent setCancelled (Z)V
L50:    aload_1
L51:    invokevirtual Method org/bukkit/event/inventory/CraftItemEvent getWhoClicked ()Lorg/bukkit/entity/HumanEntity;
L54:    astore_3
L55:    aload_3
L56:    instanceof org/bukkit/entity/Player
L59:    ifeq L80
L62:    aload_3
L63:    checkcast org/bukkit/entity/Player
L66:    astore_2
L67:    aload_0
L68:    getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L71:    aload_2
L72:    ldc_w "upgrade-craft-one"
L75:    aload_2
L76:    aconst_null
L77:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V

        .stack same
L80:    return

        .stack same
L81:    aload_0
L82:    invokevirtual Method com/season/abilities/upgrade/UpgradeService rollDefault ()I
L85:    istore_2
L86:    aload_1
L87:    aload_0
L88:    iload_2
L89:    invokevirtual Method com/season/abilities/upgrade/UpgradeService create (I)Lorg/bukkit/inventory/ItemStack;
L92:    invokevirtual Method org/bukkit/event/inventory/CraftItemEvent setCurrentItem (Lorg/bukkit/inventory/ItemStack;)V
L95:    aload_1
L96:    invokevirtual Method org/bukkit/event/inventory/CraftItemEvent getWhoClicked ()Lorg/bukkit/entity/HumanEntity;
L99:    astore 4
L101:   aload 4
L103:   instanceof org/bukkit/entity/Player
L106:   ifeq L137
L109:   aload 4
L111:   checkcast org/bukkit/entity/Player
L114:   astore_3
L115:   aload_0
L116:   getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L119:   aload_3
L120:   ldc_w "upgrade-crafted"
L123:   aload_3
L124:   aconst_null
L125:   ldc "chance"
L127:   iload_2
L128:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L131:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L134:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V

        .stack append Integer
L137:   return
L138:   
        .linenumbertable
            L0 255
            L27 256
            L28 258
            L45 259
            L50 260
            L67 261
            L80 263
            L81 265
            L86 266
            L95 267
            L115 268
            L137 270
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method public onUse : (Lorg/bukkit/event/player/PlayerInteractEvent;)V
    .code stack 3 locals 3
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
L22:    aload_1
L23:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getItem ()Lorg/bukkit/inventory/ItemStack;
L26:    invokevirtual Method com/season/abilities/upgrade/UpgradeService isToken (Lorg/bukkit/inventory/ItemStack;)Z
L29:    ifne L33
L32:    return

        .stack same
L33:    aload_1
L34:    getstatic Field org/bukkit/event/Event$Result DENY Lorg/bukkit/event/Event$Result;
L37:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setUseItemInHand (Lorg/bukkit/event/Event$Result;)V
L40:    aload_1
L41:    getstatic Field org/bukkit/event/Event$Result DENY Lorg/bukkit/event/Event$Result;
L44:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setUseInteractedBlock (Lorg/bukkit/event/Event$Result;)V
L47:    aload_1
L48:    iconst_1
L49:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setCancelled (Z)V
L52:    aload_0
L53:    aload_1
L54:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getItem ()Lorg/bukkit/inventory/ItemStack;
L57:    invokevirtual Method com/season/abilities/upgrade/UpgradeService chanceOf (Lorg/bukkit/inventory/ItemStack;)I
L60:    istore_2
L61:    aload_0
L62:    invokevirtual Method com/season/abilities/upgrade/UpgradeService isEnabled ()Z
L65:    ifeq L72
L68:    iload_2
L69:    ifge L73

        .stack append Integer
L72:    return

        .stack same
L73:    aload_0
L74:    aload_1
L75:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getPlayer ()Lorg/bukkit/entity/Player;
L78:    iload_2
L79:    invokevirtual Method com/season/abilities/upgrade/UpgradeService "open" (Lorg/bukkit/entity/Player;I)V
L82:    return
L83:    
        .linenumbertable
            L0 287
            L20 288
            L21 290
            L32 291
            L33 293
            L40 294
            L47 295
            L52 296
            L61 297
            L72 298
            L73 300
            L82 301
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
        .end annotation
    .end runtime
.end method

.method public "open" : (Lorg/bukkit/entity/Player;I)V
    .code stack 7 locals 13
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc_w "menu"
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L12:    astore_3
L13:    aload_3
L14:    ifnonnull L30
L17:    aload_0
L18:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L21:    ldc_w "menu"
L24:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L29:    astore_3

        .stack append Object org/bukkit/configuration/ConfigurationSection
L30:    new com/season/abilities/upgrade/UpgradeService$Holder
L33:    dup
L34:    invokespecial Method com/season/abilities/upgrade/UpgradeService$Holder <init> ()V
L37:    astore 4
L39:    aload 4
L41:    iload_2
L42:    putfield Field com/season/abilities/upgrade/UpgradeService$Holder chance I
L45:    aload_0
L46:    aload_1
L47:    invokevirtual Method com/season/abilities/upgrade/UpgradeService ph (Lorg/bukkit/entity/Player;)Ljava/util/Map;
L50:    astore 5
L52:    aload 5
L54:    ldc "chance"
L56:    iload_2
L57:    invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L60:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L65:    pop
L66:    aload 4
L68:    bipush 27
L70:    aload_3
L71:    ldc_w "title"
L74:    ldc_w "&8Upgrade a Class"
L77:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L82:    aload 5
L84:    invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L87:    invokestatic Method org/bukkit/Bukkit createInventory (Lorg/bukkit/inventory/InventoryHolder;ILnet/kyori/adventure/text/Component;)Lorg/bukkit/inventory/Inventory;
L90:    astore 6
L92:    aload 4
L94:    aload 6
L96:    putfield Field com/season/abilities/upgrade/UpgradeService$Holder inventory Lorg/bukkit/inventory/Inventory;
L99:    aload_3
L100:   ldc_w "filler"
L103:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L108:   getstatic Field org/bukkit/Material BLACK_STAINED_GLASS_PANE Lorg/bukkit/Material;
L111:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L114:   invokestatic InterfaceMethod net/kyori/adventure/text/Component empty ()Lnet/kyori/adventure/text/TextComponent;
L117:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L120:   iconst_0
L121:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L124:   astore 7
L126:   iconst_0
L127:   istore 8

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Integer Object org/bukkit/configuration/ConfigurationSection Object com/season/abilities/upgrade/UpgradeService$Holder Object java/util/Map Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Integer
            stack
        .end stack
L129:   iload 8
L131:   bipush 27
L133:   if_icmpge L153
L136:   aload 6
L138:   iload 8
L140:   aload 7
L142:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L147:   iinc 8 1
L150:   goto L129

        .stack chop 1
L153:   new java/util/ArrayList
L156:   dup
L157:   invokespecial Method java/util/ArrayList <init> ()V
L160:   astore 8
L162:   aload_3
L163:   ldc_w "info.lore"
L166:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L171:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L176:   astore 9

        .stack append Object java/util/List Object java/util/Iterator
L178:   aload 9
L180:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L185:   ifeq L218
L188:   aload 9
L190:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L195:   checkcast java/lang/String
L198:   astore 10
L200:   aload 8
L202:   aload 10
L204:   aload 5
L206:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L209:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L214:   pop
L215:   goto L178

        .stack chop 1
L218:   aload 6
L220:   iconst_4
L221:   aload_0
L222:   invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L225:   ldc "item.material"
L227:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L232:   getstatic Field org/bukkit/Material HEART_OF_THE_SEA Lorg/bukkit/Material;
L235:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L238:   aload_3
L239:   ldc_w "info.name"
L242:   ldc_w "{token}"
L245:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L250:   aload 5
L252:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L255:   aload 8
L257:   iconst_1
L258:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L261:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L266:   aload_0
L267:   invokevirtual Method com/season/abilities/upgrade/UpgradeService upgradable ()Ljava/util/List;
L270:   astore 9
L272:   aload 9
L274:   invokeinterface InterfaceMethod java/util/List size ()I 1
L279:   tableswitch 1
            L312
            L323
            L339
            L360
            L386
            default : L417

        .stack append Object java/util/List
L312:   iconst_1
L313:   newarray int
L315:   dup
L316:   iconst_0
L317:   bipush 13
L319:   iastore
L320:   goto L469

        .stack same
L323:   iconst_2
L324:   newarray int
L326:   dup
L327:   iconst_0
L328:   bipush 12
L330:   iastore
L331:   dup
L332:   iconst_1
L333:   bipush 14
L335:   iastore
L336:   goto L469

        .stack same
L339:   iconst_3
L340:   newarray int
L342:   dup
L343:   iconst_0
L344:   bipush 11
L346:   iastore
L347:   dup
L348:   iconst_1
L349:   bipush 13
L351:   iastore
L352:   dup
L353:   iconst_2
L354:   bipush 15
L356:   iastore
L357:   goto L469

        .stack same
L360:   iconst_4
L361:   newarray int
L363:   dup
L364:   iconst_0
L365:   bipush 10
L367:   iastore
L368:   dup
L369:   iconst_1
L370:   bipush 12
L372:   iastore
L373:   dup
L374:   iconst_2
L375:   bipush 14
L377:   iastore
L378:   dup
L379:   iconst_3
L380:   bipush 16
L382:   iastore
L383:   goto L469

        .stack same
L386:   iconst_5
L387:   newarray int
L389:   dup
L390:   iconst_0
L391:   bipush 9
L393:   iastore
L394:   dup
L395:   iconst_1
L396:   bipush 11
L398:   iastore
L399:   dup
L400:   iconst_2
L401:   bipush 13
L403:   iastore
L404:   dup
L405:   iconst_3
L406:   bipush 15
L408:   iastore
L409:   dup
L410:   iconst_4
L411:   bipush 17
L413:   iastore
L414:   goto L469

        .stack same
L417:   bipush 9
L419:   newarray int
L421:   dup
L422:   iconst_0
L423:   bipush 9
L425:   iastore
L426:   dup
L427:   iconst_1
L428:   bipush 10
L430:   iastore
L431:   dup
L432:   iconst_2
L433:   bipush 11
L435:   iastore
L436:   dup
L437:   iconst_3
L438:   bipush 12
L440:   iastore
L441:   dup
L442:   iconst_4
L443:   bipush 13
L445:   iastore
L446:   dup
L447:   iconst_5
L448:   bipush 14
L450:   iastore
L451:   dup
L452:   bipush 6
L454:   bipush 15
L456:   iastore
L457:   dup
L458:   bipush 7
L460:   bipush 16
L462:   iastore
L463:   dup
L464:   bipush 8
L466:   bipush 17
L468:   iastore

        .stack stack_1 Object [I
L469:   astore 10
L471:   iconst_0
L472:   istore 11

        .stack append Object [I Integer
L474:   iload 11
L476:   aload 9
L478:   invokeinterface InterfaceMethod java/util/List size ()I 1
L483:   if_icmpge L559
L486:   iload 11
L488:   aload 10
L490:   arraylength
L491:   if_icmpge L559
L494:   aload 9
L496:   iload 11
L498:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L503:   checkcast com/season/abilities/clazz/PlayerClass
L506:   astore 12
L508:   aload 6
L510:   aload 10
L512:   iload 11
L514:   iaload
L515:   aload_0
L516:   aload_1
L517:   aload 12
L519:   iload_2
L520:   aload_3
L521:   invokevirtual Method com/season/abilities/upgrade/UpgradeService classIcon (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;ILorg/bukkit/configuration/ConfigurationSection;)Lorg/bukkit/inventory/ItemStack;
L524:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L529:   aload 4
L531:   getfield Field com/season/abilities/upgrade/UpgradeService$Holder classSlots Ljava/util/Map;
L534:   aload 10
L536:   iload 11
L538:   iaload
L539:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L542:   aload 12
L544:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L547:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L552:   pop
L553:   iinc 11 1
L556:   goto L474

        .stack chop 1
L559:   aload_1
L560:   aload 6
L562:   invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L567:   pop
L568:   return
L569:   
        .linenumbertable
            L0 304
            L13 305
            L17 306
            L30 308
            L39 309
            L45 310
            L52 311
            L66 312
            L92 313
            L99 314
            L114 315
            L121 314
            L126 316
            L136 317
            L147 316
            L153 320
            L162 321
            L200 322
            L215 323
            L218 324
            L245 325
            L258 324
            L266 327
            L272 328
            L312 329
            L323 330
            L339 331
            L360 332
            L386 333
            L417 334
            L471 336
            L494 337
            L508 338
            L529 339
            L553 336
            L559 341
            L568 342
        .end linenumbertable
    .end code
.end method

.method private status : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;
    .code stack 4 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    aload_2
L11:    invokevirtual Method com/season/abilities/clazz/ClassManager getLevel (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)I
L14:    aload_2
L15:    invokevirtual Method com/season/abilities/clazz/PlayerClass maxLevel ()I
L18:    if_icmplt L25
L21:    ldc_w "maxed"
L24:    areturn

        .stack same
L25:    aload_1
L26:    invokestatic Method com/season/abilities/util/Xp total (Lorg/bukkit/entity/Player;)J
L29:    aload_0
L30:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L33:    lcmp
L34:    ifge L41
L37:    ldc_w "need-xp"
L40:    areturn

        .stack same
L41:    ldc_w "ready"
L44:    areturn
L45:    
        .linenumbertable
            L0 345
            L21 346
            L25 348
            L37 349
            L41 351
        .end linenumbertable
    .end code
.end method

.method private lore : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc_w "lore"
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L25:    ldc_w "lore"
L28:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 355
            L13 356
        .end linenumbertable
    .end code
.end method

.method private lorePh : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)Ljava/util/Map;
    .code stack 8 locals 7
L0:     aload_1
L1:     invokestatic Method com/season/abilities/util/Xp total (Lorg/bukkit/entity/Player;)J
L4:     lstore 4
L6:     new java/util/HashMap
L9:     dup
L10:    invokespecial Method java/util/HashMap <init> ()V
L13:    astore 6
L15:    aload 6
L17:    ldc_w "level"
L20:    aload_0
L21:    getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L24:    aload_1
L25:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L30:    aload_2
L31:    invokevirtual Method com/season/abilities/clazz/ClassManager getLevel (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)I
L34:    invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L37:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L42:    pop
L43:    aload 6
L45:    ldc_w "max"
L48:    aload_2
L49:    invokevirtual Method com/season/abilities/clazz/PlayerClass maxLevel ()I
L52:    invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L55:    invokeinterface InterfaceMethod java/util/Map put [_161] 3
L60:    pop
L61:    aload 6
L63:    ldc_w "xp"
L66:    lload 4
L68:    aload_0
L69:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L72:    invokestatic Method java/lang/Math min (JJ)J
L75:    invokestatic Method com/season/abilities/upgrade/UpgradeService fmt (J)Ljava/lang/String;
L78:    invokeinterface InterfaceMethod java/util/Map put [_161] 3
L83:    pop
L84:    aload 6
L86:    ldc_w "missing"
L89:    lconst_0
L90:    aload_0
L91:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L94:    lload 4
L96:    lsub
L97:    invokestatic Method java/lang/Math max (JJ)J
L100:   invokestatic Method com/season/abilities/upgrade/UpgradeService fmt (J)Ljava/lang/String;
L103:   invokeinterface InterfaceMethod java/util/Map put [_161] 3
L108:   pop
L109:   aload 6
L111:   ldc "cost"
L113:   aload_0
L114:   invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L117:   invokestatic Method com/season/abilities/upgrade/UpgradeService fmt (J)Ljava/lang/String;
L120:   invokeinterface InterfaceMethod java/util/Map put [_161] 3
L125:   pop
L126:   aload 6
L128:   ldc_w "bar"
L131:   aload_0
L132:   lload 4
L134:   invokevirtual Method com/season/abilities/upgrade/UpgradeService bar (J)Ljava/lang/String;
L137:   invokeinterface InterfaceMethod java/util/Map put [_161] 3
L142:   pop
L143:   aload 6
L145:   ldc "token"
L147:   aload_0
L148:   invokevirtual Method com/season/abilities/upgrade/UpgradeService tokenName ()Ljava/lang/String;
L151:   invokeinterface InterfaceMethod java/util/Map put [_161] 3
L156:   pop
L157:   aload 6
L159:   ldc "chance"
L161:   iload_3
L162:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L165:   invokeinterface InterfaceMethod java/util/Map put [_161] 3
L170:   pop
L171:   aload 6
L173:   areturn
L174:   
        .linenumbertable
            L0 360
            L6 361
            L15 362
            L43 363
            L61 364
            L84 365
            L109 366
            L126 367
            L143 368
            L157 369
            L171 370
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
.end method

.method public levelLines : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/List;
    .code stack 5 locals 13
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService lore ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore_3
L5:     aload_0
L6:     getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L9:     aload_1
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L15:    aload_2
L16:    invokevirtual Method com/season/abilities/clazz/ClassManager getLevel (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)I
L19:    istore 4
L21:    aload_3
L22:    ldc_w "effect-line"
L25:    ldc_w "&8 \u00B7 &7{effect}"
L28:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L33:    astore 5
L35:    new java/util/ArrayList
L38:    dup
L39:    invokespecial Method java/util/ArrayList <init> ()V
L42:    astore 6
L44:    aload 6
L46:    aload_3
L47:    ldc_w "level-1"
L50:    ldc_w "&fLevel I"
L53:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L58:    iload 4
L60:    iconst_1
L61:    if_icmpne L79
L64:    aload_3
L65:    ldc_w "current"
L68:    ldc_w " &a\u25CF current"
L71:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L76:    goto L82

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/String Object java/util/List
            stack Object java/util/List Object java/lang/String
        .end stack
L79:    ldc_w ""

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/String Object java/util/List
            stack Object java/util/List Object java/lang/String Object java/lang/String
        .end stack
L82:    invokedynamic [_789]
L87:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L92:    pop
L93:    aload_2
L94:    iconst_1
L95:    invokevirtual Method com/season/abilities/clazz/PlayerClass effectsAt (I)Ljava/util/List;
L98:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L103:   astore 7

        .stack append Object java/util/Iterator
L105:   aload 7
L107:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L112:   ifeq L189
L115:   aload 7
L117:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L122:   checkcast com/season/abilities/clazz/PlayerClass$EffectSpec
L125:   astore 8
L127:   aload 8
L129:   invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec label ()Ljava/lang/String;
L132:   ldc_w "\u000A"
L135:   invokevirtual Method java/lang/String split (Ljava/lang/String;)[Ljava/lang/String;
L138:   astore 9
L140:   aload 9
L142:   arraylength
L143:   istore 10
L145:   iconst_0
L146:   istore 11

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/String Object java/util/List Object java/util/Iterator Object com/season/abilities/clazz/PlayerClass$EffectSpec Object [Ljava/lang/String; Integer Integer
            stack
        .end stack
L148:   iload 11
L150:   iload 10
L152:   if_icmpge L186
L155:   aload 9
L157:   iload 11
L159:   aaload
L160:   astore 12
L162:   aload 6
L164:   aload 5
L166:   ldc_w "{effect}"
L169:   aload 12
L171:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L174:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L179:   pop
L180:   iinc 11 1
L183:   goto L148

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/String Object java/util/List Object java/util/Iterator
            stack
        .end stack
L186:   goto L105

        .stack chop 1
L189:   aload 6
L191:   ldc_w ""
L194:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L199:   pop
L200:   aload 6
L202:   aload_3
L203:   ldc_w "level-2"
L206:   ldc_w "&6Level II"
L209:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L214:   iload 4
L216:   iconst_2
L217:   if_icmplt L235
L220:   aload_3
L221:   ldc_w "current"
L224:   ldc_w " &a\u25CF current"
L227:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L232:   goto L247

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/String Object java/util/List
            stack Object java/util/List Object java/lang/String
        .end stack
L235:   aload_3
L236:   ldc_w "locked"
L239:   ldc_w " &8(not unlocked)"
L242:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/String Object java/util/List
            stack Object java/util/List Object java/lang/String Object java/lang/String
        .end stack
L247:   invokedynamic [_789]
L252:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L257:   pop
L258:   aload_2
L259:   iconst_2
L260:   invokevirtual Method com/season/abilities/clazz/PlayerClass effectsAt (I)Ljava/util/List;
L263:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L268:   astore 7

        .stack append Object java/util/Iterator
L270:   aload 7
L272:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L277:   ifeq L354
L280:   aload 7
L282:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L287:   checkcast com/season/abilities/clazz/PlayerClass$EffectSpec
L290:   astore 8
L292:   aload 8
L294:   invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec label ()Ljava/lang/String;
L297:   ldc_w "\u000A"
L300:   invokevirtual Method java/lang/String split (Ljava/lang/String;)[Ljava/lang/String;
L303:   astore 9
L305:   aload 9
L307:   arraylength
L308:   istore 10
L310:   iconst_0
L311:   istore 11

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/String Object java/util/List Object java/util/Iterator Object com/season/abilities/clazz/PlayerClass$EffectSpec Object [Ljava/lang/String; Integer Integer
            stack
        .end stack
L313:   iload 11
L315:   iload 10
L317:   if_icmpge L351
L320:   aload 9
L322:   iload 11
L324:   aaload
L325:   astore 12
L327:   aload 6
L329:   aload 5
L331:   ldc_w "{effect}"
L334:   aload 12
L336:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L339:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L344:   pop
L345:   iinc 11 1
L348:   goto L313

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/String Object java/util/List Object java/util/Iterator
            stack
        .end stack
L351:   goto L270

        .stack chop 1
L354:   aload 6
L356:   areturn
L357:   
        .linenumbertable
            L0 378
            L5 379
            L21 380
            L35 381
            L44 382
            L93 383
            L127 384
            L162 385
            L180 384
            L186 387
            L189 388
            L200 389
            L235 390
            L252 389
            L258 391
            L292 392
            L327 393
            L345 392
            L351 395
            L354 396
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/List<Ljava/lang/String;>;
.end method

.method public footerLines : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)Ljava/util/List;
    .code stack 4 locals 13
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService lore ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore 4
L6:     aload_0
L7:     aload_1
L8:     aload_2
L9:     iload_3
L10:    invokevirtual Method com/season/abilities/upgrade/UpgradeService lorePh (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)Ljava/util/Map;
L13:    astore 5
L15:    aload_0
L16:    getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L19:    aload_1
L20:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L25:    aload_2
L26:    invokevirtual Method com/season/abilities/clazz/ClassManager getLevel (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)I
L29:    istore 6
L31:    new java/util/ArrayList
L34:    dup
L35:    invokespecial Method java/util/ArrayList <init> ()V
L38:    astore 7
L40:    aload 7
L42:    ldc_w ""
L45:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L50:    pop
L51:    iload 6
L53:    aload_2
L54:    invokevirtual Method com/season/abilities/clazz/PlayerClass maxLevel ()I
L57:    if_icmplt L89
L60:    aload 7
L62:    aload 4
L64:    ldc_w "maxed"
L67:    ldc_w "&a\u2714 Fully upgraded"
L70:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3
L75:    aload 5
L77:    invokestatic Method com/season/abilities/upgrade/UpgradeService fill (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L80:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L85:    pop
L86:    aload 7
L88:    areturn

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Integer Object java/util/List
            stack
        .end stack
L89:    aload 7
L91:    aload 4
L93:    ldc_w "upgrade-header"
L96:    ldc_w "&8How to upgrade"
L99:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3
L104:   aload 5
L106:   invokestatic Method com/season/abilities/upgrade/UpgradeService fill (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L109:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L114:   pop
L115:   aload 7
L117:   aload 4
L119:   ldc_w "cost-line"
L122:   ldc_w "&8 \u00B7 &7Use a {token}"
L125:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3
L130:   aload 5
L132:   invokestatic Method com/season/abilities/upgrade/UpgradeService fill (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L135:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L140:   pop
L141:   aload 7
L143:   aload 4
L145:   ldc_w "xp-line"
L148:   ldc_w "&8 \u00B7 &7XP {bar} &f{xp}&8/&f{cost}"
L151:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3
L156:   aload 5
L158:   invokestatic Method com/season/abilities/upgrade/UpgradeService fill (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L161:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L166:   pop
L167:   iload_3
L168:   iflt L197
L171:   aload 7
L173:   aload 4
L175:   ldc_w "chance-line"
L178:   ldc_w "&8 \u00B7 &7Success chance: &a{chance}%"
L181:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3
L186:   aload 5
L188:   invokestatic Method com/season/abilities/upgrade/UpgradeService fill (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L191:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L196:   pop

        .stack same_extended
L197:   aload 7
L199:   ldc_w ""
L202:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L207:   pop
L208:   aload_1
L209:   invokestatic Method com/season/abilities/util/Xp total (Lorg/bukkit/entity/Player;)J
L212:   aload_0
L213:   invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L216:   lcmp
L217:   iflt L224
L220:   iconst_1
L221:   goto L225

        .stack same
L224:   iconst_0

        .stack stack_1 Integer
L225:   istore 8
L227:   iload_3
L228:   iflt L313
L231:   iload 8
L233:   ifeq L242
L236:   ldc_w "ready"
L239:   goto L245

        .stack append Integer
L242:   ldc_w "need-xp"

        .stack stack_1 Object java/lang/String
L245:   astore 9
L247:   aload_0
L248:   invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L251:   aload 9
L253:   invokedynamic [_845]
L258:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L263:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L268:   astore 10

        .stack append Object java/lang/String Object java/util/Iterator
L270:   aload 10
L272:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L277:   ifeq L310
L280:   aload 10
L282:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L287:   checkcast java/lang/String
L290:   astore 11
L292:   aload 7
L294:   aload 11
L296:   aload 5
L298:   invokestatic Method com/season/abilities/upgrade/UpgradeService fill (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L301:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L306:   pop
L307:   goto L270

        .stack chop 1
L310:   aload 7
L312:   areturn

        .stack chop 1
L313:   aload_0
L314:   aload_1
L315:   invokevirtual Method com/season/abilities/upgrade/UpgradeService hasToken (Lorg/bukkit/entity/Player;)Z
L318:   istore 10
L320:   iload 8
L322:   ifeq L336
L325:   iload 10
L327:   ifeq L336
L330:   ldc_w "ready"
L333:   goto L361

        .stack append Top Integer
L336:   iload 8
L338:   ifeq L347
L341:   ldc_w "need-token"
L344:   goto L361

        .stack same
L347:   iload 10
L349:   ifeq L358
L352:   ldc_w "need-xp"
L355:   goto L361

        .stack same
L358:   ldc_w "need-both"

        .stack stack_1 Object java/lang/String
L361:   astore 9
L363:   aload_0
L364:   invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L367:   aload 9
L369:   invokedynamic [_854]
L374:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L379:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L384:   astore 11

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Integer Object java/util/List Integer Object java/lang/String Integer Object java/util/Iterator
            stack
        .end stack
L386:   aload 11
L388:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L393:   ifeq L426
L396:   aload 11
L398:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L403:   checkcast java/lang/String
L406:   astore 12
L408:   aload 7
L410:   aload 12
L412:   aload 5
L414:   invokestatic Method com/season/abilities/upgrade/UpgradeService fill (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L417:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L422:   pop
L423:   goto L386

        .stack chop 1
L426:   aload 7
L428:   areturn
L429:   
        .linenumbertable
            L0 401
            L6 402
            L15 403
            L31 404
            L40 405
            L51 406
            L60 407
            L86 408
            L89 410
            L115 411
            L141 412
            L167 413
            L171 414
            L197 416
            L208 417
            L227 419
            L231 420
            L247 421
            L292 422
            L307 423
            L310 424
            L313 426
            L320 427
            L363 428
            L408 429
            L423 430
            L426 431
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)Ljava/util/List<Ljava/lang/String;>;
.end method

.method private classIcon : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;ILorg/bukkit/configuration/ConfigurationSection;)Lorg/bukkit/inventory/ItemStack;
    .code stack 6 locals 11
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/upgrade/UpgradeService ph (Lorg/bukkit/entity/Player;)Ljava/util/Map;
L5:     astore 5
L7:     aload 5
L9:     aload_0
L10:    getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L13:    aload_1
L14:    aload_2
L15:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L18:    invokeinterface InterfaceMethod java/util/Map putAll (Ljava/util/Map;)V 2
L23:    aload 5
L25:    aload_0
L26:    aload_1
L27:    aload_2
L28:    iload_3
L29:    invokevirtual Method com/season/abilities/upgrade/UpgradeService lorePh (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)Ljava/util/Map;
L32:    invokeinterface InterfaceMethod java/util/Map putAll (Ljava/util/Map;)V 2
L37:    aload 5
L39:    ldc_w "color"
L42:    aload_2
L43:    invokevirtual Method com/season/abilities/clazz/PlayerClass colorCode ()Ljava/lang/String;
L46:    invokeinterface InterfaceMethod java/util/Map put [_161] 3
L51:    pop
L52:    aload 5
L54:    ldc_w "name"
L57:    aload_2
L58:    invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L61:    invokeinterface InterfaceMethod java/util/Map put [_161] 3
L66:    pop
L67:    aload 5
L69:    ldc_w "symbol"
L72:    aload_0
L73:    getfield Field com/season/abilities/upgrade/UpgradeService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L76:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L79:    ifnonnull L88
L82:    ldc_w ""
L85:    goto L99

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map
            stack Object java/util/Map Object java/lang/String
        .end stack
L88:    aload_0
L89:    getfield Field com/season/abilities/upgrade/UpgradeService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L92:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L95:    aload_2
L96:    invokevirtual Method com/season/abilities/hook/Nametags menuSymbol (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map
            stack Object java/util/Map Object java/lang/String Object java/lang/String
        .end stack
L99:    invokeinterface InterfaceMethod java/util/Map put [_161] 3
L104:   pop
L105:   new java/util/HashMap
L108:   dup
L109:   invokespecial Method java/util/HashMap <init> ()V
L112:   astore 6
L114:   aload 6
L116:   ldc_w "{levels}"
L119:   aload_0
L120:   aload_1
L121:   aload_2
L122:   invokevirtual Method com/season/abilities/upgrade/UpgradeService levelLines (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/List;
L125:   invokeinterface InterfaceMethod java/util/Map put [_161] 3
L130:   pop
L131:   aload 6
L133:   ldc_w "{footer}"
L136:   aload_0
L137:   aload_1
L138:   aload_2
L139:   iload_3
L140:   invokevirtual Method com/season/abilities/upgrade/UpgradeService footerLines (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)Ljava/util/List;
L143:   invokeinterface InterfaceMethod java/util/Map put [_161] 3
L148:   pop
L149:   aload 6
L151:   ldc_w "{description}"
L154:   aload_2
L155:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDescription ()Ljava/util/List;
L158:   invokeinterface InterfaceMethod java/util/Map put [_161] 3
L163:   pop
L164:   new java/util/ArrayList
L167:   dup
L168:   invokespecial Method java/util/ArrayList <init> ()V
L171:   astore 7
L173:   aload 4
L175:   ldc_w "class-lore"
L178:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L183:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L188:   astore 8

        .stack append Object java/util/Map Object java/util/List Object java/util/Iterator
L190:   aload 8
L192:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L197:   ifeq L271
L200:   aload 8
L202:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L207:   checkcast java/lang/String
L210:   astore 9
L212:   aload 6
L214:   aload 9
L216:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L219:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L224:   checkcast java/util/List
L227:   astore 10
L229:   aload 10
L231:   ifnull L253
L234:   aload 10
L236:   aload 7
L238:   aload 5
L240:   invokedynamic [_904]
L245:   invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L250:   goto L268

        .stack append Object java/lang/String Object java/util/List
L253:   aload 7
L255:   aload 9
L257:   aload 5
L259:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L262:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L267:   pop

        .stack chop 2
L268:   goto L190

        .stack chop 1
L271:   ldc_w "ready"
L274:   aload_0
L275:   aload_1
L276:   aload_2
L277:   invokevirtual Method com/season/abilities/upgrade/UpgradeService status (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;
L280:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L283:   istore 8
L285:   aload_2
L286:   invokevirtual Method com/season/abilities/clazz/PlayerClass getIcon ()Lorg/bukkit/Material;
L289:   aload 4
L291:   ldc_w "class-name"
L294:   ldc_w "{color}{name}{symbol}"
L297:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3
L302:   aload 5
L304:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L307:   aload 7
L309:   iload 8
L311:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L314:   areturn
L315:   
        .linenumbertable
            L0 435
            L7 436
            L23 437
            L37 438
            L52 439
            L67 440
            L105 441
            L114 442
            L131 443
            L149 444
            L164 445
            L173 446
            L212 447
            L229 448
            L234 449
            L253 451
            L268 453
            L271 454
            L285 455
        .end linenumbertable
    .end code
.end method

.method public bar : (J)Ljava/lang/String;
    .code stack 9 locals 6
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc_w "bar"
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L12:    astore_3
L13:    aload_0
L14:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L17:    lconst_0
L18:    lcmp
L19:    ifgt L26
L22:    dconst_1
L23:    goto L34

        .stack append Object org/bukkit/configuration/ConfigurationSection
L26:    lload_1
L27:    l2d
L28:    aload_0
L29:    invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L32:    l2d
L33:    ddiv

        .stack stack_1 Double
L34:    dstore 4
L36:    dload 4
L38:    aload_3
L39:    ifnonnull L47
L42:    bipush 20
L44:    goto L58

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double
        .end stack
L47:    aload_3
L48:    ldc_w "length"
L51:    bipush 20
L53:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer
        .end stack
L58:    aload_3
L59:    ifnonnull L68
L62:    ldc_w "|"
L65:    goto L80

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer
        .end stack
L68:    aload_3
L69:    ldc_w "symbol"
L72:    ldc_w "|"
L75:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer Object java/lang/String
        .end stack
L80:    aload_3
L81:    ifnonnull L90
L84:    ldc_w "|"
L87:    goto L102

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer Object java/lang/String
        .end stack
L90:    aload_3
L91:    ldc_w "symbol"
L94:    ldc_w "|"
L97:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer Object java/lang/String Object java/lang/String
        .end stack
L102:   aload_3
L103:   ifnonnull L112
L106:   ldc_w "&a"
L109:   goto L124

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer Object java/lang/String Object java/lang/String
        .end stack
L112:   aload_3
L113:   ldc_w "filled"
L116:   ldc_w "&a"
L119:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L124:   aload_3
L125:   ifnonnull L134
L128:   ldc_w "&8"
L131:   goto L146

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L134:   aload_3
L135:   ldc_w "empty"
L138:   ldc_w "&8"
L141:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Long Object org/bukkit/configuration/ConfigurationSection Double
            stack Double Integer Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L146:   invokestatic Method com/season/abilities/util/Xp bar (DILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L149:   areturn
L150:   
        .linenumbertable
            L0 459
            L13 460
            L36 461
            L80 462
            L124 463
            L146 461
        .end linenumbertable
    .end code
.end method

.method public shows : (Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 1 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService isEnabled ()Z
L4:     ifeq L25
L7:     aload_1
L8:     invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L11:    ifne L25
L14:    aload_1
L15:    invokevirtual Method com/season/abilities/clazz/PlayerClass isUpgradable ()Z
L18:    ifeq L25
L21:    iconst_1
L22:    goto L26

        .stack same
L25:    iconst_0

        .stack stack_1 Integer
L26:    ireturn
L27:    
        .linenumbertable
            L0 468
        .end linenumbertable
    .end code
.end method

.method private static fill : (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .code stack 3 locals 4
L0:     aload_1
L1:     invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L6:     invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L11:    astore_2

        .stack append Object java/util/Iterator
L12:    aload_2
L13:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L18:    ifeq L62
L21:    aload_2
L22:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L27:    checkcast java/util/Map$Entry
L30:    astore_3
L31:    aload_0
L32:    aload_3
L33:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L38:    checkcast java/lang/String
L41:    invokedynamic [_949]
L46:    aload_3
L47:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L52:    checkcast java/lang/CharSequence
L55:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L58:    astore_0
L59:    goto L12

        .stack chop 1
L62:    aload_0
L63:    areturn
L64:    
        .linenumbertable
            L0 472
            L31 473
            L59 474
            L62 475
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Ljava/lang/String;
.end method

.method public onClick : (Lorg/bukkit/event/inventory/InventoryClickEvent;)V
    .code stack 12 locals 12
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L9:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L14:    astore_3
L15:    aload_3
L16:    instanceof com/season/abilities/upgrade/UpgradeService$Holder
L19:    ifeq L30
L22:    aload_3
L23:    checkcast com/season/abilities/upgrade/UpgradeService$Holder
L26:    astore_2
L27:    goto L31

        .stack same
L30:    return

        .stack append Object com/season/abilities/upgrade/UpgradeService$Holder
L31:    aload_1
L32:    iconst_1
L33:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent setCancelled (Z)V
L36:    aload_1
L37:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getWhoClicked ()Lorg/bukkit/entity/HumanEntity;
L40:    astore 4
L42:    aload 4
L44:    instanceof org/bukkit/entity/Player
L47:    ifeq L72
L50:    aload 4
L52:    checkcast org/bukkit/entity/Player
L55:    astore_3
L56:    aload_1
L57:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getClickedInventory ()Lorg/bukkit/inventory/Inventory;
L60:    aload_1
L61:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L64:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L69:    if_acmpeq L73

        .stack same
L72:    return

        .stack append Object org/bukkit/entity/Player
L73:    aload_2
L74:    getfield Field com/season/abilities/upgrade/UpgradeService$Holder classSlots Ljava/util/Map;
L77:    aload_1
L78:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getRawSlot ()I
L81:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L84:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L89:    checkcast java/lang/String
L92:    astore 4
L94:    aload 4
L96:    ifnonnull L100
L99:    return

        .stack append Object java/lang/String
L100:   aload_0
L101:   getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L104:   invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L107:   aload 4
L109:   invokevirtual Method com/season/abilities/clazz/ClassRegistry byId (Ljava/lang/String;)Ljava/util/Optional;
L112:   aconst_null
L113:   invokevirtual Method java/util/Optional orElse (Ljava/lang/Object;)Ljava/lang/Object;
L116:   checkcast com/season/abilities/clazz/PlayerClass
L119:   astore 5
L121:   aload 5
L123:   ifnonnull L127
L126:   return

        .stack append Object com/season/abilities/clazz/PlayerClass
L127:   aload_0
L128:   aload_3
L129:   aload 5
L131:   invokevirtual Method com/season/abilities/upgrade/UpgradeService status (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;
L134:   astore 6
L136:   ldc_w "missing"
L139:   lconst_0
L140:   aload_0
L141:   invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L144:   aload_3
L145:   invokestatic Method com/season/abilities/util/Xp total (Lorg/bukkit/entity/Player;)J
L148:   lsub
L149:   invokestatic Method java/lang/Math max (JJ)J
L152:   invokestatic Method com/season/abilities/upgrade/UpgradeService fmt (J)Ljava/lang/String;
L155:   ldc "cost"
L157:   aload_0
L158:   invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L161:   invokestatic Method com/season/abilities/upgrade/UpgradeService fmt (J)Ljava/lang/String;
L164:   ldc "chance"
L166:   aload_2
L167:   getfield Field [_679] chance I
L170:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L173:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L176:   astore 7
L178:   aload 6
L180:   astore 8
L182:   iconst_m1
L183:   istore 9
L185:   aload 8
L187:   invokevirtual Method java/lang/String hashCode ()I
L190:   lookupswitch
            103672067 : L216
            1829003151 : L233
            default : L247

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/event/inventory/InventoryClickEvent Object [_679] Object org/bukkit/entity/Player Object java/lang/String Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/Map Object java/lang/String Integer
            stack
        .end stack
L216:   aload 8
L218:   ldc_w "maxed"
L221:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L224:   ifeq L247
L227:   iconst_0
L228:   istore 9
L230:   goto L247

        .stack same
L233:   aload 8
L235:   ldc_w "need-xp"
L238:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L241:   ifeq L247
L244:   iconst_1
L245:   istore 9

        .stack same
L247:   iload 9
L249:   lookupswitch
            0 : L276
            1 : L301
            default : L326

        .stack same
L276:   aload_0
L277:   getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L280:   aload_3
L281:   ldc_w "upgrade-maxed"
L284:   aload_3
L285:   aload 5
L287:   aload 7
L289:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L292:   aload_0
L293:   aload_3
L294:   ldc_w "deny"
L297:   invokevirtual Method com/season/abilities/upgrade/UpgradeService sound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L300:   return

        .stack same
L301:   aload_0
L302:   getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L305:   aload_3
L306:   ldc_w "upgrade-need-xp"
L309:   aload_3
L310:   aload 5
L312:   aload 7
L314:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L317:   aload_0
L318:   aload_3
L319:   ldc_w "deny"
L322:   invokevirtual Method com/season/abilities/upgrade/UpgradeService sound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L325:   return

        .stack same
L326:   aload_0
L327:   aload_3
L328:   aload_2
L329:   getfield Field [_679] chance I
L332:   invokevirtual Method com/season/abilities/upgrade/UpgradeService takeToken (Lorg/bukkit/entity/Player;I)Z
L335:   ifne L345
L338:   aload_3
L339:   invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L344:   return

        .stack chop 2
L345:   aload_3
L346:   invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L351:   invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L354:   bipush 100
L356:   invokevirtual Method java/util/concurrent/ThreadLocalRandom nextInt (I)I
L359:   aload_2
L360:   getfield Field [_679] chance I
L363:   if_icmpge L370
L366:   iconst_1
L367:   goto L371

        .stack same
L370:   iconst_0

        .stack stack_1 Integer
L371:   istore 8
L373:   iload 8
L375:   ifeq L593
L378:   aload_3
L379:   aload_0
L380:   invokevirtual Method com/season/abilities/upgrade/UpgradeService cost ()J
L383:   invokestatic Method com/season/abilities/util/Xp take (Lorg/bukkit/entity/Player;J)V
L386:   aload_0
L387:   getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L390:   aload_3
L391:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L396:   aload 5
L398:   iconst_2
L399:   invokevirtual Method com/season/abilities/clazz/ClassManager setLevel (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;I)V
L402:   aload_0
L403:   getfield Field com/season/abilities/upgrade/UpgradeService effects Lcom/season/abilities/ability/ClassEffectService;
L406:   aload_3
L407:   invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V
L410:   aload_0
L411:   aload_3
L412:   ldc_w "success"
L415:   invokevirtual Method com/season/abilities/upgrade/UpgradeService sound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L418:   aload_3
L419:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L424:   getstatic Field org/bukkit/Particle TOTEM_OF_UNDYING Lorg/bukkit/Particle;
L427:   aload_3
L428:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L433:   dconst_0
L434:   dconst_1
L435:   dconst_0
L436:   invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L439:   bipush 50
L441:   ldc2_w 5e-1
L444:   ldc2_w 8e-1
L447:   ldc2_w 5e-1
L450:   ldc2_w 2.5e-1
L453:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12
L458:   aload_0
L459:   getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L462:   aload_3
L463:   ldc_w "upgrade-success"
L466:   aload_3
L467:   aload 5
L469:   aload 7
L471:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L474:   ldc_w "upgrade-success"
L477:   ldc_w "player"
L480:   aload_3
L481:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L486:   ldc_w "uuid"
L489:   aload_3
L490:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L495:   invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L498:   ldc_w "class"
L501:   aload 5
L503:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L506:   ldc "chance"
L508:   aload_2
L509:   getfield Field [_679] chance I
L512:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L515:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L518:   ldc "upgrade"
L520:   invokestatic Method com/season/abilities/hook/DiscordWebhook post (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V
L523:   aload_0
L524:   getfield Field com/season/abilities/upgrade/UpgradeService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L527:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L530:   ldc_w "messages.upgrade-broadcast"
L533:   ldc_w ""
L536:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString [_94]
L539:   astore 9
L541:   aload 9
L543:   ifnull L590
L546:   aload 9
L548:   invokevirtual Method java/lang/String isBlank ()Z
L551:   ifne L590
L554:   aload_0
L555:   getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L558:   aload_3
L559:   aload 5
L561:   invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L564:   astore 10
L566:   aload 9
L568:   aload 10
L570:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L573:   astore 11
L575:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L578:   aload 11
L580:   invokedynamic [_1092]
L585:   invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2

        .stack append Integer
L590:   goto L707

        .stack same
L593:   aload_0
L594:   aload_3
L595:   ldc_w "fail"
L598:   invokevirtual Method com/season/abilities/upgrade/UpgradeService sound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L601:   aload_3
L602:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L607:   getstatic Field org/bukkit/Particle SMOKE Lorg/bukkit/Particle;
L610:   aload_3
L611:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L616:   dconst_0
L617:   dconst_1
L618:   dconst_0
L619:   invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L622:   bipush 30
L624:   ldc2_w 4e-1
L627:   ldc2_w 6e-1
L630:   ldc2_w 4e-1
L633:   ldc2_w 2e-2
L636:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12
L641:   aload_0
L642:   getfield Field com/season/abilities/upgrade/UpgradeService classManager Lcom/season/abilities/clazz/ClassManager;
L645:   aload_3
L646:   ldc_w "upgrade-failed"
L649:   aload_3
L650:   aload 5
L652:   aload 7
L654:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L657:   ldc_w "upgrade-failed"
L660:   ldc_w "player"
L663:   aload_3
L664:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L669:   ldc_w "uuid"
L672:   aload_3
L673:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L678:   invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L681:   ldc_w "class"
L684:   aload 5
L686:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L689:   ldc "chance"
L691:   aload_2
L692:   getfield Field [_679] chance I
L695:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L698:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L701:   ldc_w "fail"
L704:   invokestatic Method com/season/abilities/hook/DiscordWebhook post (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V

        .stack same_extended
L707:   aload_0
L708:   getfield Field com/season/abilities/upgrade/UpgradeService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L711:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L714:   aload_3
L715:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L720:   aload_2
L721:   getfield Field [_679] chance I
L724:   aload 5
L726:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L729:   iload 8
L731:   ifeq L740
L734:   ldc_w "success"
L737:   goto L743

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/event/inventory/InventoryClickEvent Object [_679] Object org/bukkit/entity/Player Object java/lang/String Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/Map Integer
            stack Object java/util/logging/Logger Object java/lang/String Integer Object java/lang/String
        .end stack
L740:   ldc_w "failed"

        .stack full
            locals Object com/season/abilities/upgrade/UpgradeService Object org/bukkit/event/inventory/InventoryClickEvent Object [_679] Object org/bukkit/entity/Player Object java/lang/String Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/Map Integer
            stack Object java/util/logging/Logger Object java/lang/String Integer Object java/lang/String Object java/lang/String
        .end stack
L743:   invokedynamic [_1110]
L748:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L751:   return
L752:   
        .linenumbertable
            L0 480
            L30 481
            L31 483
            L36 484
            L72 485
            L73 487
            L94 488
            L99 489
            L100 491
            L121 492
            L126 493
            L127 495
            L136 496
            L158 497
            L173 496
            L178 498
            L276 500
            L292 501
            L300 502
            L301 505
            L317 506
            L325 507
            L326 512
            L338 513
            L344 514
            L345 516
            L351 517
            L373 518
            L378 519
            L386 520
            L402 521
            L410 522
            L418 523
            L458 524
            L474 525
            L490 526
            L515 525
            L523 527
            L541 528
            L554 529
            L566 530
            L575 531
            L590 533
            L593 534
            L601 535
            L641 536
            L657 537
            L673 538
            L698 537
            L707 540
            L726 541
            L748 540
            L751 542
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
L14:    instanceof [_679]
L17:    ifeq L25
L20:    aload_1
L21:    iconst_1
L22:    invokevirtual Method org/bukkit/event/inventory/InventoryDragEvent setCancelled (Z)V

        .stack same
L25:    return
L26:    
        .linenumbertable
            L0 546
            L20 547
            L25 549
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGHEST
        .end annotation
    .end runtime
.end method

.method private sound : (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
    .code stack 8 locals 6
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/upgrade/UpgradeService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_2
L5:     invokedynamic [_1120]
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L15:    astore_3
L16:    aload_3
L17:    ifnonnull L21
L20:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_3
L22:    ldc_w "sound"
L25:    ldc_w ""
L28:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_94] 3
L33:    astore 4
L35:    aload 4
L37:    ifnull L48
L40:    aload 4
L42:    invokevirtual Method java/lang/String isBlank ()Z
L45:    ifeq L49

        .stack append Object java/lang/String
L48:    return
        .catch java/lang/Exception from L49 to L91 using L94

        .stack same
L49:    aload_1
L50:    aload_1
L51:    invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L56:    aload 4
L58:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L61:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L64:    aload_3
L65:    ldc_w "volume"
L68:    dconst_1
L69:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L74:    d2f
L75:    aload_3
L76:    ldc_w "pitch"
L79:    dconst_1
L80:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L85:    d2f
L86:    invokeinterface InterfaceMethod org/bukkit/entity/Player playSound (Lorg/bukkit/Location;Ljava/lang/String;FF)V 5
L91:    goto L96

        .stack stack_1 Object java/lang/Exception
L94:    astore 5

        .stack same
L96:    return
L97:    
        .linenumbertable
            L0 552
            L16 553
            L20 554
            L21 556
            L35 557
            L48 558
            L49 561
            L69 562
            L86 561
            L91 565
            L94 563
            L96 566
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$onClick$3 : (Lnet/kyori/adventure/text/Component;Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player sendMessage (Lnet/kyori/adventure/text/Component;)V 2
L7:     return
L8:     
        .linenumbertable
            L0 531
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$classIcon$2 : (Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V
    .code stack 3 locals 3
L0:     aload_0
L1:     aload_2
L2:     aload_1
L3:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L6:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L11:    pop
L12:    return
L13:    
        .linenumbertable
            L0 449
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$give$1 : (Lorg/bukkit/entity/Player;Lorg/bukkit/inventory/ItemStack;)V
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
            L0 153
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$upgradable$0 : (Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 1 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L4:     ifne L18
L7:     aload_0
L8:     invokevirtual Method com/season/abilities/clazz/PlayerClass isUpgradable ()Z
L11:    ifeq L18
L14:    iconst_1
L15:    goto L19

        .stack same
L18:    iconst_0

        .stack stack_1 Integer
L19:    ireturn
L20:    
        .linenumbertable
            L0 90
        .end linenumbertable
    .end code
.end method
.sourcefile "UpgradeService.java"
.nestmembers [_679]
.bootstrapmethods
.innerclasses
    org/bukkit/event/Event$Result org/bukkit/event/Event Result public static final enum
    [_679] com/season/abilities/upgrade/UpgradeService Holder public static final
    com/season/abilities/clazz/PlayerClass$EffectSpec com/season/abilities/clazz/PlayerClass EffectSpec public static final
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_94] = Utf8 (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_128] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1195] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test ()Ljava/util/function/Predicate;
.const [_161] = Utf8 (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.const [_189] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_1200] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_380] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1204] MethodType (Lorg/bukkit/inventory/ItemStack;)V : accept (Lorg/bukkit/entity/Player;)Ljava/util/function/Consumer;
.const [_479] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Class Upgrade Token recipe is invalid: \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_576] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "&cUse plain \u0001 - custom items can't be used for this recipe." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_679] = Class [_680]
.const [_680] = Utf8 com/season/abilities/upgrade/UpgradeService$Holder
.const [_789] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001\u0001" : makeConcatWithConstants [_94]
.const [_845] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "menu.status.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_854] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "class-menu.status.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_904] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1218] MethodType (Ljava/lang/String;)V : accept (Ljava/util/List;Ljava/util/Map;)Ljava/util/function/Consumer;
.const [_949] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "{\u0001}" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_1092] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1224] MethodType (Lorg/bukkit/entity/Player;)V : accept (Lnet/kyori/adventure/text/Component;)Ljava/util/function/Consumer;
.const [_1110] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 used a Class Upgrade Token (\u0001%) on \u0001: \u0001" : makeConcatWithConstants (Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_1120] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "sounds.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_1195] = MethodHandle invokeStatic Method com/season/abilities/upgrade/UpgradeService lambda$upgradable$0 (Lcom/season/abilities/clazz/PlayerClass;)Z
.const [_1200] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
.const [_1204] = MethodHandle invokeStatic Method com/season/abilities/upgrade/UpgradeService lambda$give$1 (Lorg/bukkit/entity/Player;Lorg/bukkit/inventory/ItemStack;)V
.const [_1218] = MethodHandle invokeStatic Method com/season/abilities/upgrade/UpgradeService lambda$classIcon$2 (Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V
.const [_1224] = MethodHandle invokeStatic Method com/season/abilities/upgrade/UpgradeService lambda$onClick$3 (Lnet/kyori/adventure/text/Component;Lorg/bukkit/entity/Player;)V
.end class
