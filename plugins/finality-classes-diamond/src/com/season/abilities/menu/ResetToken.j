.version 65 0
.class public final super com/season/abilities/menu/ResetToken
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
L6:     putfield Field com/season/abilities/menu/ResetToken plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/ResetToken classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_0
L15:    new org/bukkit/NamespacedKey
L18:    dup
L19:    aload_1
L20:    ldc "reset_token"
L22:    invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L25:    putfield Field com/season/abilities/menu/ResetToken key Lorg/bukkit/NamespacedKey;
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
L1:     getfield Field com/season/abilities/menu/ResetToken plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "reset-item"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/menu/ResetToken plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "reset-item"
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
L1:     invokevirtual Method com/season/abilities/menu/ResetToken cfg ()Lorg/bukkit/configuration/ConfigurationSection;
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

.method public consumeOnUse : ()Z
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ResetToken cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "consume"
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ireturn
L13:    
        .linenumbertable
            L0 41
        .end linenumbertable
    .end code
.end method

.method public create : (I)Lorg/bukkit/inventory/ItemStack;
    .code stack 6 locals 6
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ResetToken cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore_2
L5:     aload_0
L6:     getfield Field com/season/abilities/menu/ResetToken classManager Lcom/season/abilities/clazz/ClassManager;
L9:     aconst_null
L10:    aconst_null
L11:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L14:    astore_3
L15:    aload_2
L16:    ldc "material"
L18:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L23:    getstatic Field org/bukkit/Material BLAZE_POWDER Lorg/bukkit/Material;
L26:    invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L29:    aload_2
L30:    ldc "name"
L32:    ldc "Class Reset Token"
L34:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L39:    aload_3
L40:    invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L43:    aload_2
L44:    ldc "lore"
L46:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L51:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L56:    aload_3
L57:    invokedynamic [_107]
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
L101:   getfield Field com/season/abilities/menu/ResetToken key Lorg/bukkit/NamespacedKey;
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
            L0 45
            L5 46
            L15 47
            L18 48
            L34 49
            L46 50
            L76 51
            L81 47
            L86 52
            L93 53
            L116 54
            L124 55
            L142 56
        .end linenumbertable
    .end code
.end method

.method private recipeKey : ()Lorg/bukkit/NamespacedKey;
    .code stack 4 locals 1
L0:     new org/bukkit/NamespacedKey
L3:     dup
L4:     aload_0
L5:     getfield Field com/season/abilities/menu/ResetToken plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L8:     ldc "reset_token_recipe"
L10:    invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L13:    areturn
L14:    
        .linenumbertable
            L0 62
        .end linenumbertable
    .end code
.end method

.method public registerRecipe : ()V
    .code stack 5 locals 9
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ResetToken recipeKey ()Lorg/bukkit/NamespacedKey;
L4:     invokestatic Method org/bukkit/Bukkit removeRecipe (Lorg/bukkit/NamespacedKey;)Z
L7:     pop
L8:     aload_0
L9:     invokevirtual Method com/season/abilities/menu/ResetToken cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L12:    ldc "recipe"
L14:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L19:    astore_1
L20:    aload_0
L21:    invokevirtual Method com/season/abilities/menu/ResetToken isEnabled ()Z
L24:    ifeq L43
L27:    aload_1
L28:    ifnull L44
L31:    aload_1
L32:    ldc "enabled"
L34:    iconst_1
L35:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L40:    ifne L44

        .stack append Object org/bukkit/configuration/ConfigurationSection
L43:    return

        .stack same
L44:    aload_1
L45:    ifnull L75
L48:    aload_1
L49:    ldc "shape"
L51:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L56:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L61:    ifne L75
L64:    aload_1
L65:    ldc "shape"
L67:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L72:    goto L84

        .stack same
L75:    ldc "DBD"
L77:    ldc "BNB"
L79:    ldc "DBD"
L81:    invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

        .stack stack_1 Object java/util/List
L84:    astore_2
L85:    new java/util/LinkedHashMap
L88:    dup
L89:    invokespecial Method java/util/LinkedHashMap <init> ()V
L92:    astore_3
L93:    aload_1
L94:    ifnonnull L101
L97:    aconst_null
L98:    goto L109

        .stack append Object java/util/List Object java/util/Map
L101:   aload_1
L102:   ldc "ingredients"
L104:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L109:   astore 4
L111:   aload 4
L113:   ifnull L179
L116:   aload 4
L118:   iconst_0
L119:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L124:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L129:   astore 5

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L131:   aload 5
L133:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L138:   ifeq L176
L141:   aload 5
L143:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L148:   checkcast java/lang/String
L151:   astore 6
L153:   aload_3
L154:   aload 6
L156:   aload 4
L158:   aload 6
L160:   ldc ""
L162:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L167:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L172:   pop
L173:   goto L131

        .stack chop 1
L176:   goto L212

        .stack same
L179:   aload_3
L180:   ldc "D"
L182:   ldc "DIAMOND_BLOCK"
L184:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L189:   pop
L190:   aload_3
L191:   ldc "B"
L193:   ldc "BLAZE_ROD"
L195:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L200:   pop
L201:   aload_3
L202:   ldc "N"
L204:   ldc "NETHERITE_INGOT"
L206:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L211:   pop
        .catch java/lang/Exception from L212 to L352 using L355

        .stack same
L212:   new org/bukkit/inventory/ShapedRecipe
L215:   dup
L216:   aload_0
L217:   invokevirtual Method com/season/abilities/menu/ResetToken recipeKey ()Lorg/bukkit/NamespacedKey;
L220:   aload_0
L221:   iconst_1
L222:   invokevirtual Method com/season/abilities/menu/ResetToken create (I)Lorg/bukkit/inventory/ItemStack;
L225:   invokespecial Method org/bukkit/inventory/ShapedRecipe <init> (Lorg/bukkit/NamespacedKey;Lorg/bukkit/inventory/ItemStack;)V
L228:   astore 5
L230:   aload 5
L232:   aload_2
L233:   iconst_0
L234:   anewarray java/lang/String
L237:   invokeinterface InterfaceMethod java/util/List toArray ([Ljava/lang/Object;)[Ljava/lang/Object; 2
L242:   checkcast [Ljava/lang/String;
L245:   invokevirtual Method org/bukkit/inventory/ShapedRecipe shape ([Ljava/lang/String;)Lorg/bukkit/inventory/ShapedRecipe;
L248:   pop
L249:   aload_3
L250:   invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L255:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L260:   astore 6

        .stack append Object org/bukkit/inventory/ShapedRecipe Object java/util/Iterator
L262:   aload 6
L264:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L269:   ifeq L346
L272:   aload 6
L274:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L279:   checkcast java/util/Map$Entry
L282:   astore 7
L284:   aload 7
L286:   invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L291:   checkcast java/lang/String
L294:   invokestatic Method org/bukkit/Material matchMaterial (Ljava/lang/String;)Lorg/bukkit/Material;
L297:   astore 8
L299:   aload 8
L301:   ifnull L343
L304:   aload 7
L306:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L311:   checkcast java/lang/String
L314:   invokevirtual Method java/lang/String length ()I
L317:   iconst_1
L318:   if_icmpne L343
L321:   aload 5
L323:   aload 7
L325:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L330:   checkcast java/lang/String
L333:   iconst_0
L334:   invokevirtual Method java/lang/String charAt (I)C
L337:   aload 8
L339:   invokevirtual Method org/bukkit/inventory/ShapedRecipe setIngredient (CLorg/bukkit/Material;)Lorg/bukkit/inventory/ShapedRecipe;
L342:   pop

        .stack same_extended
L343:   goto L262

        .stack chop 1
L346:   aload 5
L348:   invokestatic Method org/bukkit/Bukkit addRecipe (Lorg/bukkit/inventory/Recipe;)Z
L351:   pop
L352:   goto L377

        .stack full
            locals Object com/season/abilities/menu/ResetToken Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/Map Object org/bukkit/configuration/ConfigurationSection
            stack Object java/lang/Exception
        .end stack
L355:   astore 5
L357:   aload_0
L358:   getfield Field com/season/abilities/menu/ResetToken plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L361:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L364:   aload 5
L366:   invokevirtual Method java/lang/Exception getMessage ()Ljava/lang/String;
L369:   invokedynamic [_315]
L374:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L377:   return
L378:   
        .linenumbertable
            L0 67
            L8 68
            L20 69
            L43 70
            L44 72
            L64 73
            L85 74
            L93 75
            L111 76
            L116 77
            L179 79
            L190 80
            L201 81
            L212 84
            L230 85
            L249 86
            L284 87
            L299 88
            L343 89
            L346 90
            L352 93
            L355 91
            L357 92
            L377 94
        .end linenumbertable
    .end code
.end method

.method public unregisterRecipe : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ResetToken recipeKey ()Lorg/bukkit/NamespacedKey;
L4:     invokestatic Method org/bukkit/Bukkit removeRecipe (Lorg/bukkit/NamespacedKey;)Z
L7:     pop
L8:     return
L9:     
        .linenumbertable
            L0 97
            L8 98
        .end linenumbertable
    .end code
.end method

.method public isToken : (Lorg/bukkit/inventory/ItemStack;)Z
    .code stack 3 locals 2
L0:     aload_1
L1:     ifnull L21
L4:     aload_1
L5:     invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L8:     invokevirtual Method org/bukkit/Material isAir ()Z
L11:    ifne L21
L14:    aload_1
L15:    invokevirtual Method org/bukkit/inventory/ItemStack hasItemMeta ()Z
L18:    ifne L23

        .stack same
L21:    iconst_0
L22:    ireturn

        .stack same
L23:    aload_1
L24:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L27:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta getPersistentDataContainer ()Lorg/bukkit/persistence/PersistentDataContainer; 1
L32:    aload_0
L33:    getfield Field com/season/abilities/menu/ResetToken key Lorg/bukkit/NamespacedKey;
L36:    getstatic Field org/bukkit/persistence/PersistentDataType BYTE Lorg/bukkit/persistence/PersistentDataType;
L39:    invokeinterface InterfaceMethod org/bukkit/persistence/PersistentDataContainer has (Lorg/bukkit/NamespacedKey;Lorg/bukkit/persistence/PersistentDataType;)Z 3
L44:    ireturn
L45:    
        .linenumbertable
            L0 101
            L21 102
            L23 104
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
L8:     invokevirtual Method com/season/abilities/menu/ResetToken create (I)Lorg/bukkit/inventory/ItemStack;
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
L45:    invokedynamic [_359]
L50:    invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L55:    goto L2

        .stack same
L58:    return
L59:    
        .linenumbertable
            L0 109
            L2 110
            L6 111
            L13 112
            L21 113
            L50 114
            L55 115
            L58 116
        .end linenumbertable
    .end code
.end method

.method public takeOne : (Lorg/bukkit/entity/Player;)Z
    .code stack 2 locals 7
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L6:     astore_2
L7:     aload_0
L8:     aload_2
L9:     invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L14:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L17:    ifeq L31
L20:    aload_2
L21:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L26:    invokestatic Method com/season/abilities/menu/ResetToken decrement (Lorg/bukkit/inventory/ItemStack;)V
L29:    iconst_1
L30:    ireturn

        .stack append Object org/bukkit/inventory/PlayerInventory
L31:    aload_0
L32:    aload_2
L33:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInOffHand ()Lorg/bukkit/inventory/ItemStack; 1
L38:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L41:    ifeq L55
L44:    aload_2
L45:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInOffHand ()Lorg/bukkit/inventory/ItemStack; 1
L50:    invokestatic Method com/season/abilities/menu/ResetToken decrement (Lorg/bukkit/inventory/ItemStack;)V
L53:    iconst_1
L54:    ireturn

        .stack same
L55:    aload_2
L56:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getContents ()[Lorg/bukkit/inventory/ItemStack; 1
L61:    astore_3
L62:    aload_3
L63:    arraylength
L64:    istore 4
L66:    iconst_0
L67:    istore 5

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
L69:    iload 5
L71:    iload 4
L73:    if_icmpge L104
L76:    aload_3
L77:    iload 5
L79:    aaload
L80:    astore 6
L82:    aload_0
L83:    aload 6
L85:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L88:    ifeq L98
L91:    aload 6
L93:    invokestatic Method com/season/abilities/menu/ResetToken decrement (Lorg/bukkit/inventory/ItemStack;)V
L96:    iconst_1
L97:    ireturn

        .stack same
L98:    iinc 5 1
L101:   goto L69

        .stack chop 3
L104:   iconst_0
L105:   ireturn
L106:   
        .linenumbertable
            L0 120
            L7 121
            L20 122
            L29 123
            L31 125
            L44 126
            L53 127
            L55 129
            L82 130
            L91 131
            L96 132
            L98 129
            L104 135
        .end linenumbertable
    .end code
.end method

.method private static decrement : (Lorg/bukkit/inventory/ItemStack;)V
    .code stack 3 locals 1
L0:     aload_0
L1:     aload_0
L2:     invokevirtual Method org/bukkit/inventory/ItemStack getAmount ()I
L5:     iconst_1
L6:     isub
L7:     invokevirtual Method org/bukkit/inventory/ItemStack setAmount (I)V
L10:    return
L11:    
        .linenumbertable
            L0 139
            L10 140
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
L33:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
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
            L0 143
            L30 144
            L39 145
            L41 143
            L47 148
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
            L0 114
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
.sourcefile "ResetToken.java"
.bootstrapmethods
.innerclasses
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_107] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_425] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_315] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Class Reset Token recipe is invalid: \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_359] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_434] MethodType (Lorg/bukkit/inventory/ItemStack;)V : accept (Lorg/bukkit/entity/Player;)Ljava/util/function/Consumer;
.const [_425] = MethodHandle invokeStatic Method com/season/abilities/menu/ResetToken lambda$create$0 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.const [_434] = MethodHandle invokeStatic Method com/season/abilities/menu/ResetToken lambda$give$1 (Lorg/bukkit/entity/Player;Lorg/bukkit/inventory/ItemStack;)V
.end class
