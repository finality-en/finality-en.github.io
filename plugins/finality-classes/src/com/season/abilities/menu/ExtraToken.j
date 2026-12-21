.version 65 0
.class public final super com/season/abilities/menu/ExtraToken
.super java/lang/Object
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final key Lorg/bukkit/NamespacedKey;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
    .code stack 5 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/menu/ExtraToken plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/ExtraToken classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_0
L15:    new org/bukkit/NamespacedKey
L18:    dup
L19:    aload_1
L20:    ldc "extra_token"
L22:    invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L25:    putfield Field com/season/abilities/menu/ExtraToken key Lorg/bukkit/NamespacedKey;
L28:    return
L29:    
        .linenumbertable
            L0 25
            L4 26
            L9 27
            L14 28
            L28 29
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ExtraToken plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "extra-item"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/menu/ExtraToken plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "extra-item"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 32
            L13 33
        .end linenumbertable
    .end code
.end method

.method public isEnabled : ()Z
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ExtraToken cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "enabled"
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ireturn
L13:    
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method public name : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ExtraToken cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "name"
L6:     ldc "&bExtra Class Token"
L8:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L13:    areturn
L14:    
        .linenumbertable
            L0 41
        .end linenumbertable
    .end code
.end method

.method public create : (I)Lorg/bukkit/inventory/ItemStack;
    .code stack 6 locals 6
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ExtraToken cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore_2
L5:     aload_0
L6:     getfield Field com/season/abilities/menu/ExtraToken classManager Lcom/season/abilities/clazz/ClassManager;
L9:     aconst_null
L10:    aconst_null
L11:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L14:    astore_3
L15:    aload_2
L16:    ldc "material"
L18:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L23:    getstatic Field org/bukkit/Material AMETHYST_SHARD Lorg/bukkit/Material;
L26:    invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L29:    aload_0
L30:    invokevirtual Method com/season/abilities/menu/ExtraToken name ()Ljava/lang/String;
L33:    aload_3
L34:    invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L37:    aload_2
L38:    ldc "lore"
L40:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L45:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L50:    aload_3
L51:    invokedynamic [_108]
L56:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L61:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L66:    aload_2
L67:    ldc "glow"
L69:    iconst_1
L70:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L75:    invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L78:    astore 4
L80:    aload 4
L82:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L85:    astore 5
L87:    aload 5
L89:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta getPersistentDataContainer ()Lorg/bukkit/persistence/PersistentDataContainer; 1
L94:    aload_0
L95:    getfield Field com/season/abilities/menu/ExtraToken key Lorg/bukkit/NamespacedKey;
L98:    getstatic Field org/bukkit/persistence/PersistentDataType BYTE Lorg/bukkit/persistence/PersistentDataType;
L101:   iconst_1
L102:   invokestatic Method java/lang/Byte valueOf (B)Ljava/lang/Byte;
L105:   invokeinterface InterfaceMethod org/bukkit/persistence/PersistentDataContainer set (Lorg/bukkit/NamespacedKey;Lorg/bukkit/persistence/PersistentDataType;Ljava/lang/Object;)V 4
L110:   aload 4
L112:   aload 5
L114:   invokevirtual Method org/bukkit/inventory/ItemStack setItemMeta (Lorg/bukkit/inventory/meta/ItemMeta;)Z
L117:   pop
L118:   aload 4
L120:   iconst_1
L121:   aload 4
L123:   invokevirtual Method org/bukkit/inventory/ItemStack getMaxStackSize ()I
L126:   iload_1
L127:   invokestatic Method java/lang/Math min (II)I
L130:   invokestatic Method java/lang/Math max (II)I
L133:   invokevirtual Method org/bukkit/inventory/ItemStack setAmount (I)V
L136:   aload 4
L138:   areturn
L139:   
        .linenumbertable
            L0 45
            L5 46
            L15 47
            L18 48
            L30 49
            L40 50
            L70 51
            L75 47
            L80 52
            L87 53
            L110 54
            L118 55
            L136 56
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
L31:    getfield Field com/season/abilities/menu/ExtraToken key Lorg/bukkit/NamespacedKey;
L34:    getstatic Field org/bukkit/persistence/PersistentDataType BYTE Lorg/bukkit/persistence/PersistentDataType;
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
            L0 60
            L22 61
            L50 60
        .end linenumbertable
    .end code
.end method

.method public give : (Lorg/bukkit/entity/Player;I)V
    .code stack 5 locals 5
L0:     iload_2
L1:     istore_3

        .stack append Integer
L2:     iload_3
L3:     ifle L58
L6:     aload_0
L7:     iload_3
L8:     invokevirtual Method com/season/abilities/menu/ExtraToken create (I)Lorg/bukkit/inventory/ItemStack;
L11:    astore 4
L13:    iload_3
L14:    aload 4
L16:    invokevirtual Method org/bukkit/inventory/ItemStack getAmount ()I
L19:    isub
L20:    istore_3
L21:    aload_1
L22:    invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L27:    iconst_1
L28:    anewarray org/bukkit/inventory/ItemStack
L31:    dup
L32:    iconst_0
L33:    aload 4
L35:    aastore
L36:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory addItem ([Lorg/bukkit/inventory/ItemStack;)Ljava/util/HashMap; 2
L41:    invokevirtual Method java/util/HashMap values ()Ljava/util/Collection;
L44:    aload_1
L45:    invokedynamic [_219]
L50:    invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L55:    goto L2

        .stack same
L58:    return
L59:    
        .linenumbertable
            L0 65
            L2 66
            L6 67
            L13 68
            L21 69
            L50 70
            L55 71
            L58 72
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
L21:    if_icmpge L47
L24:    aload_2
L25:    iload 4
L27:    aaload
L28:    astore 5
L30:    aload_0
L31:    aload 5
L33:    invokevirtual Method com/season/abilities/menu/ExtraToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L36:    ifeq L41
L39:    iconst_1
L40:    ireturn

        .stack same
L41:    iinc 4 1
L44:    goto L18

        .stack chop 3
L47:    iconst_0
L48:    ireturn
L49:    
        .linenumbertable
            L0 75
            L30 76
            L39 77
            L41 75
            L47 80
        .end linenumbertable
    .end code
.end method

.method public takeOne : (Lorg/bukkit/entity/Player;)Z
    .code stack 4 locals 7
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L6:     astore_2
L7:     iconst_2
L8:     anewarray org/bukkit/inventory/ItemStack
L11:    dup
L12:    iconst_0
L13:    aload_2
L14:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L19:    aastore
L20:    dup
L21:    iconst_1
L22:    aload_2
L23:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInOffHand ()Lorg/bukkit/inventory/ItemStack; 1
L28:    aastore
L29:    astore_3
L30:    aload_3
L31:    arraylength
L32:    istore 4
L34:    iconst_0
L35:    istore 5

        .stack full
            locals Object com/season/abilities/menu/ExtraToken Object org/bukkit/entity/Player Object org/bukkit/inventory/PlayerInventory Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
            stack
        .end stack
L37:    iload 5
L39:    iload 4
L41:    if_icmpge L79
L44:    aload_3
L45:    iload 5
L47:    aaload
L48:    astore 6
L50:    aload_0
L51:    aload 6
L53:    invokevirtual Method com/season/abilities/menu/ExtraToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L56:    ifeq L73
L59:    aload 6
L61:    aload 6
L63:    invokevirtual Method org/bukkit/inventory/ItemStack getAmount ()I
L66:    iconst_1
L67:    isub
L68:    invokevirtual Method org/bukkit/inventory/ItemStack setAmount (I)V
L71:    iconst_1
L72:    ireturn

        .stack same
L73:    iinc 5 1
L76:    goto L37

        .stack chop 3
L79:    aload_2
L80:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getContents ()[Lorg/bukkit/inventory/ItemStack; 1
L85:    astore_3
L86:    aload_3
L87:    arraylength
L88:    istore 4
L90:    iconst_0
L91:    istore 5

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
L93:    iload 5
L95:    iload 4
L97:    if_icmpge L135
L100:   aload_3
L101:   iload 5
L103:   aaload
L104:   astore 6
L106:   aload_0
L107:   aload 6
L109:   invokevirtual Method com/season/abilities/menu/ExtraToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L112:   ifeq L129
L115:   aload 6
L117:   aload 6
L119:   invokevirtual Method org/bukkit/inventory/ItemStack getAmount ()I
L122:   iconst_1
L123:   isub
L124:   invokevirtual Method org/bukkit/inventory/ItemStack setAmount (I)V
L127:   iconst_1
L128:   ireturn

        .stack same
L129:   iinc 5 1
L132:   goto L93

        .stack chop 3
L135:   iconst_0
L136:   ireturn
L137:   
        .linenumbertable
            L0 84
            L7 85
            L50 86
            L59 87
            L71 88
            L73 85
            L79 91
            L106 92
            L115 93
            L127 94
            L129 91
            L135 97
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
            L0 70
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$create$0 : (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L5:     areturn
L6:     
        .linenumbertable
            L0 50
        .end linenumbertable
    .end code
.end method
.sourcefile "ExtraToken.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_108] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_279] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_219] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_286] MethodType (Lorg/bukkit/inventory/ItemStack;)V : accept (Lorg/bukkit/entity/Player;)Ljava/util/function/Consumer;
.const [_279] = MethodHandle invokeStatic Method com/season/abilities/menu/ExtraToken lambda$create$0 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.const [_286] = MethodHandle invokeStatic Method com/season/abilities/menu/ExtraToken lambda$give$1 (Lorg/bukkit/entity/Player;Lorg/bukkit/inventory/ItemStack;)V
.end class
