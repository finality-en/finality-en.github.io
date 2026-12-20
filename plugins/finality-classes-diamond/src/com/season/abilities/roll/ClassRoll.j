.version 65 0
.class public final super com/season/abilities/roll/ClassRoll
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
L6:     putfield Field com/season/abilities/roll/ClassRoll plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/roll/ClassRoll classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_0
L15:    new org/bukkit/NamespacedKey
L18:    dup
L19:    aload_1
L20:    ldc "class_roll"
L22:    invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L25:    putfield Field com/season/abilities/roll/ClassRoll key Lorg/bukkit/NamespacedKey;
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
L1:     getfield Field com/season/abilities/roll/ClassRoll plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "roll.item"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/roll/ClassRoll plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "roll.item"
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
L1:     getfield Field com/season/abilities/roll/ClassRoll plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "roll.enabled"
L9:     iconst_1
L10:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getBoolean (Ljava/lang/String;Z)Z
L13:    ireturn
L14:    
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method public create : (I)Lorg/bukkit/inventory/ItemStack;
    .code stack 6 locals 6
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/roll/ClassRoll cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore_2
L5:     aload_0
L6:     getfield Field com/season/abilities/roll/ClassRoll classManager Lcom/season/abilities/clazz/ClassManager;
L9:     aconst_null
L10:    aconst_null
L11:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L14:    astore_3
L15:    aload_2
L16:    ldc "material"
L18:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L23:    getstatic Field org/bukkit/Material NETHER_STAR Lorg/bukkit/Material;
L26:    invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L29:    aload_2
L30:    ldc "name"
L32:    ldc "&6Special Class Roll"
L34:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L39:    aload_3
L40:    invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L43:    aload_2
L44:    ldc "lore"
L46:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L51:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L56:    aload_3
L57:    invokedynamic [_105]
L62:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L67:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L72:    aload_2
L73:    ldc "glow"
L75:    iconst_1
L76:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L81:    invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L84:    astore 4
L86:    aload 4
L88:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L91:    astore 5
L93:    aload 5
L95:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta getPersistentDataContainer ()Lorg/bukkit/persistence/PersistentDataContainer; 1
L100:   aload_0
L101:   getfield Field com/season/abilities/roll/ClassRoll key Lorg/bukkit/NamespacedKey;
L104:   getstatic Field org/bukkit/persistence/PersistentDataType BYTE Lorg/bukkit/persistence/PersistentDataType;
L107:   iconst_1
L108:   invokestatic Method java/lang/Byte valueOf (B)Ljava/lang/Byte;
L111:   invokeinterface InterfaceMethod org/bukkit/persistence/PersistentDataContainer set (Lorg/bukkit/NamespacedKey;Lorg/bukkit/persistence/PersistentDataType;Ljava/lang/Object;)V 4
L116:   aload 4
L118:   aload 5
L120:   invokevirtual Method org/bukkit/inventory/ItemStack setItemMeta (Lorg/bukkit/inventory/meta/ItemMeta;)Z
L123:   pop
L124:   aload 4
L126:   iconst_1
L127:   aload 4
L129:   invokevirtual Method org/bukkit/inventory/ItemStack getMaxStackSize ()I
L132:   iload_1
L133:   invokestatic Method java/lang/Math min (II)I
L136:   invokestatic Method java/lang/Math max (II)I
L139:   invokevirtual Method org/bukkit/inventory/ItemStack setAmount (I)V
L142:   aload 4
L144:   areturn
L145:   
        .linenumbertable
            L0 41
            L5 42
            L15 43
            L18 44
            L34 45
            L46 46
            L76 47
            L81 43
            L86 48
            L93 49
            L116 50
            L124 51
            L142 52
        .end linenumbertable
    .end code
.end method

.method public isRoll : (Lorg/bukkit/inventory/ItemStack;)Z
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
L31:    getfield Field com/season/abilities/roll/ClassRoll key Lorg/bukkit/NamespacedKey;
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
            L0 56
            L22 57
            L50 56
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
L8:     invokevirtual Method com/season/abilities/roll/ClassRoll create (I)Lorg/bukkit/inventory/ItemStack;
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
L45:    invokedynamic [_217]
L50:    invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L55:    goto L2

        .stack same
L58:    return
L59:    
        .linenumbertable
            L0 61
            L2 62
            L6 63
            L13 64
            L21 65
            L50 66
            L55 67
            L58 68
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
            locals Object com/season/abilities/roll/ClassRoll Object org/bukkit/entity/Player Object org/bukkit/inventory/PlayerInventory Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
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
L53:    invokevirtual Method com/season/abilities/roll/ClassRoll isRoll (Lorg/bukkit/inventory/ItemStack;)Z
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
L109:   invokevirtual Method com/season/abilities/roll/ClassRoll isRoll (Lorg/bukkit/inventory/ItemStack;)Z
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
            L0 72
            L7 73
            L50 74
            L59 75
            L71 76
            L73 73
            L79 79
            L106 80
            L115 81
            L127 82
            L129 79
            L135 85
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
            L0 66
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
            L0 46
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassRoll.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_105] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_276] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_217] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_283] MethodType (Lorg/bukkit/inventory/ItemStack;)V : accept (Lorg/bukkit/entity/Player;)Ljava/util/function/Consumer;
.const [_276] = MethodHandle invokeStatic Method com/season/abilities/roll/ClassRoll lambda$create$0 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.const [_283] = MethodHandle invokeStatic Method com/season/abilities/roll/ClassRoll lambda$give$1 (Lorg/bukkit/entity/Player;Lorg/bukkit/inventory/ItemStack;)V
.end class
