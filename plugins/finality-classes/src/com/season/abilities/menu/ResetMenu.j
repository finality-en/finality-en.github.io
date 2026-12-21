.version 65 0
.class public final super com/season/abilities/menu/ResetMenu
.super java/lang/Object
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final token Lcom/season/abilities/menu/ResetToken;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/ResetToken;)V
    .code stack 2 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/menu/ResetMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/menu/ResetMenu token Lcom/season/abilities/menu/ResetToken;
L19:    return
L20:    
        .linenumbertable
            L0 30
            L4 31
            L9 32
            L14 33
            L19 34
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ResetMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "reset-menu"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/menu/ResetMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "reset-menu"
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

.method public "open" : (Lorg/bukkit/entity/Player;)V
    .code stack 8 locals 12
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L4:     aload_1
L5:     invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
L8:     astore_2
L9:     aload_2
L10:    invokevirtual Method java/util/Optional isEmpty ()Z
L13:    ifeq L29
L16:    aload_0
L17:    getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L20:    aload_1
L21:    ldc "reset-no-class"
L23:    aload_1
L24:    aconst_null
L25:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L28:    return

        .stack append Object java/util/Optional
L29:    aload_0
L30:    invokevirtual Method com/season/abilities/menu/ResetMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L33:    astore_3
L34:    iconst_1
L35:    bipush 6
L37:    aload_3
L38:    ldc "rows"
L40:    iconst_3
L41:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L46:    invokestatic Method java/lang/Math min (II)I
L49:    invokestatic Method java/lang/Math max (II)I
L52:    istore 4
L54:    iload 4
L56:    bipush 9
L58:    imul
L59:    istore 5
L61:    aload_0
L62:    getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L65:    aload_1
L66:    aload_2
L67:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L70:    checkcast com/season/abilities/clazz/PlayerClass
L73:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L76:    astore 6
L78:    aload 6
L80:    ldc "defaults"
L82:    ldc "&7, "
L84:    aload_0
L85:    getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L88:    aload_1
L89:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L94:    invokevirtual Method com/season/abilities/clazz/ClassManager getDefaults (Ljava/util/UUID;)Ljava/util/List;
L97:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L102:   invokedynamic [_107]
L107:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L112:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L117:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L120:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L125:   pop
L126:   new com/season/abilities/menu/ResetMenu$Holder
L129:   dup
L130:   invokespecial Method com/season/abilities/menu/ResetMenu$Holder <init> ()V
L133:   astore 7
L135:   aload 7
L137:   iload 5
L139:   aload_3
L140:   ldc "title"
L142:   ldc "Reset Your Class"
L144:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L149:   aload 6
L151:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L154:   invokestatic Method org/bukkit/Bukkit createInventory (Lorg/bukkit/inventory/InventoryHolder;ILnet/kyori/adventure/text/Component;)Lorg/bukkit/inventory/Inventory;
L157:   astore 8
L159:   aload 7
L161:   aload 8
L163:   putfield Field com/season/abilities/menu/ResetMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L166:   aload_3
L167:   ldc "filler"
L169:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L174:   astore 9
L176:   aload 9
L178:   ifnull L194
L181:   aload 9
L183:   ldc "enabled"
L185:   iconst_1
L186:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L191:   ifeq L257

        .stack full
            locals Object com/season/abilities/menu/ResetMenu Object org/bukkit/entity/Player Object java/util/Optional Object org/bukkit/configuration/ConfigurationSection Integer Integer Object java/util/Map Object com/season/abilities/menu/ResetMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection
            stack
        .end stack
L194:   aload 9
L196:   ifnonnull L203
L199:   aconst_null
L200:   goto L212

        .stack same
L203:   aload 9
L205:   ldc "material"
L207:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack stack_1 Object java/lang/String
L212:   getstatic Field org/bukkit/Material BLACK_STAINED_GLASS_PANE Lorg/bukkit/Material;
L215:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L218:   invokestatic InterfaceMethod net/kyori/adventure/text/Component empty ()Lnet/kyori/adventure/text/TextComponent;
L221:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L224:   iconst_0
L225:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L228:   astore 10
L230:   iconst_0
L231:   istore 11

        .stack append Object org/bukkit/inventory/ItemStack Integer
L233:   iload 11
L235:   iload 5
L237:   if_icmpge L257
L240:   aload 8
L242:   iload 11
L244:   aload 10
L246:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L251:   iinc 11 1
L254:   goto L233

        .stack chop 2
L257:   aload 7
L259:   aload_0
L260:   aload 8
L262:   ldc "confirm"
L264:   getstatic Field org/bukkit/Material LIME_STAINED_GLASS_PANE Lorg/bukkit/Material;
L267:   bipush 11
L269:   aload 6
L271:   iload 5
L273:   invokevirtual Method com/season/abilities/menu/ResetMenu place (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;I)I
L276:   putfield Field com/season/abilities/menu/ResetMenu$Holder confirmSlot I
L279:   aload 7
L281:   aload_0
L282:   aload 8
L284:   ldc "back"
L286:   getstatic Field org/bukkit/Material RED_STAINED_GLASS_PANE Lorg/bukkit/Material;
L289:   bipush 15
L291:   aload 6
L293:   iload 5
L295:   invokevirtual Method com/season/abilities/menu/ResetMenu place (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;I)I
L298:   putfield Field com/season/abilities/menu/ResetMenu$Holder backSlot I
L301:   aload_0
L302:   aload 8
L304:   ldc "info"
L306:   getstatic Field org/bukkit/Material BLAZE_POWDER Lorg/bukkit/Material;
L309:   bipush 13
L311:   aload 6
L313:   iload 5
L315:   invokevirtual Method com/season/abilities/menu/ResetMenu place (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;I)I
L318:   pop
L319:   aload_1
L320:   aload 8
L322:   invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L327:   pop
L328:   aload_0
L329:   aload_1
L330:   ldc "open"
L332:   invokevirtual Method com/season/abilities/menu/ResetMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L335:   return
L336:   
        .linenumbertable
            L0 42
            L9 43
            L16 44
            L28 45
            L29 47
            L34 48
            L54 49
            L61 50
            L78 51
            L107 52
            L117 51
            L126 54
            L135 55
            L159 56
            L166 58
            L176 59
            L194 60
            L218 61
            L225 60
            L230 62
            L240 63
            L251 62
            L257 66
            L279 67
            L301 68
            L319 70
            L328 71
            L335 72
        .end linenumbertable
    .end code
.end method

.method private place : (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;I)I
    .code stack 6 locals 13
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ResetMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_2
L5:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L10:    astore 7
L12:    aload 7
L14:    ifnull L32
L17:    aload 7
L19:    ldc "enabled"
L21:    iconst_1
L22:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L27:    ifne L32
L30:    iconst_m1
L31:    ireturn

        .stack append Object org/bukkit/configuration/ConfigurationSection
L32:    aload 7
L34:    ifnonnull L42
L37:    iload 4
L39:    goto L53

        .stack same
L42:    aload 7
L44:    ldc "slot"
L46:    iload 4
L48:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L53:    istore 8
L55:    iload 8
L57:    iflt L67
L60:    iload 8
L62:    iload 6
L64:    if_icmplt L69

        .stack append Integer
L67:    iconst_m1
L68:    ireturn

        .stack same
L69:    aload 7
L71:    ifnonnull L78
L74:    aconst_null
L75:    goto L87

        .stack same
L78:    aload 7
L80:    ldc "material"
L82:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack stack_1 Object java/lang/String
L87:    aload_3
L88:    invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L91:    astore 9
L93:    aload 7
L95:    ifnonnull L102
L98:    aload_2
L99:    goto L112

        .stack append Object org/bukkit/Material
L102:   aload 7
L104:   ldc "name"
L106:   aload_2
L107:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack stack_1 Object java/lang/String
L112:   astore 10
L114:   aload 7
L116:   ifnonnull L125
L119:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L122:   goto L134

        .stack append Object java/lang/String
L125:   aload 7
L127:   ldc "lore"
L129:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2

        .stack stack_1 Object java/util/List
L134:   astore 11
L136:   aload 7
L138:   ifnull L158
L141:   aload 7
L143:   ldc "glow"
L145:   iconst_0
L146:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L151:   ifeq L158
L154:   iconst_1
L155:   goto L159

        .stack append Object java/util/List
L158:   iconst_0

        .stack stack_1 Integer
L159:   istore 12
L161:   aload_1
L162:   iload 8
L164:   aload 9
L166:   aload 10
L168:   aload 5
L170:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L173:   aload 11
L175:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L180:   aload 5
L182:   invokedynamic [_252]
L187:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L192:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L197:   iload 12
L199:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L202:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L207:   iload 8
L209:   ireturn
L210:   
        .linenumbertable
            L0 75
            L12 76
            L30 77
            L32 79
            L55 80
            L67 81
            L69 83
            L93 84
            L114 85
            L136 86
            L161 87
            L175 88
            L199 87
            L207 89
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map<Ljava/lang/String;Ljava/lang/String;>;I)I
.end method

.method public handleClick : (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/ResetMenu$Holder;I)V
    .code stack 5 locals 6
L0:     iload_3
L1:     aload_2
L2:     getfield Field com/season/abilities/menu/ResetMenu$Holder backSlot I
L5:     if_icmpne L22
L8:     aload_0
L9:     aload_1
L10:    ldc "back"
L12:    invokevirtual Method com/season/abilities/menu/ResetMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L15:    aload_1
L16:    invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L21:    return

        .stack same
L22:    iload_3
L23:    aload_2
L24:    getfield Field com/season/abilities/menu/ResetMenu$Holder confirmSlot I
L27:    if_icmpeq L31
L30:    return

        .stack same
L31:    aload_0
L32:    getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L35:    aload_1
L36:    invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
L39:    astore 4
L41:    aload 4
L43:    invokevirtual Method java/util/Optional isEmpty ()Z
L46:    ifeq L68
L49:    aload_1
L50:    invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L55:    aload_0
L56:    getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L59:    aload_1
L60:    ldc "reset-no-class"
L62:    aload_1
L63:    aconst_null
L64:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L67:    return

        .stack append Object java/util/Optional
L68:    aload_0
L69:    getfield Field com/season/abilities/menu/ResetMenu token Lcom/season/abilities/menu/ResetToken;
L72:    invokevirtual Method com/season/abilities/menu/ResetToken consumeOnUse ()Z
L75:    ifeq L109
L78:    aload_0
L79:    getfield Field com/season/abilities/menu/ResetMenu token Lcom/season/abilities/menu/ResetToken;
L82:    aload_1
L83:    invokevirtual Method com/season/abilities/menu/ResetToken takeOne (Lorg/bukkit/entity/Player;)Z
L86:    ifne L109
L89:    aload_1
L90:    invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L95:    aload_0
L96:    getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L99:    aload_1
L100:   ldc_w "reset-no-token"
L103:   aload_1
L104:   aconst_null
L105:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L108:   return

        .stack same
L109:   aload 4
L111:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L114:   checkcast com/season/abilities/clazz/PlayerClass
L117:   astore 5
L119:   aload_0
L120:   getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L123:   aload_1
L124:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L129:   invokevirtual Method com/season/abilities/clazz/ClassManager resetDefaults (Ljava/util/UUID;)V
L132:   aload_0
L133:   getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L136:   aload_1
L137:   ldc_w "reset-self"
L140:   aload_1
L141:   aload 5
L143:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L146:   aload_0
L147:   getfield Field com/season/abilities/menu/ResetMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L150:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L153:   aload_1
L154:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L159:   aload 5
L161:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L164:   invokedynamic [_286]
L169:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L172:   aload_0
L173:   aload_1
L174:   ldc "confirm"
L176:   invokevirtual Method com/season/abilities/menu/ResetMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L179:   invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L182:   aload_0
L183:   getfield Field com/season/abilities/menu/ResetMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L186:   aload_0
L187:   aload_1
L188:   invokedynamic [_298]
L193:   invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTask (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;)Lorg/bukkit/scheduler/BukkitTask; 3
L198:   pop
L199:   return
L200:   
        .linenumbertable
            L0 93
            L8 94
            L15 95
            L21 96
            L22 98
            L30 99
            L31 101
            L41 102
            L49 103
            L55 104
            L67 105
            L68 107
            L89 108
            L95 109
            L108 110
            L109 112
            L119 113
            L132 114
            L146 115
            L172 116
            L179 118
            L199 123
        .end linenumbertable
    .end code
.end method

.method private playSound : (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
    .code stack 8 locals 6
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ResetMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_2
L5:     invokedynamic [_308]
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L15:    astore_3
L16:    aload_3
L17:    ifnonnull L21
L20:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_3
L22:    ldc_w "sound"
L25:    ldc_w ""
L28:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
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
            L0 126
            L16 127
            L20 128
            L21 130
            L35 131
            L48 132
            L49 135
            L69 136
            L86 135
            L91 139
            L94 137
            L96 140
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$handleClick$1 : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L28
L9:     aload_0
L10:    getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L13:    aload_1
L14:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L17:    ifne L28
L20:    aload_0
L21:    getfield Field com/season/abilities/menu/ResetMenu classManager Lcom/season/abilities/clazz/ClassManager;
L24:    aload_1
L25:    invokevirtual Method com/season/abilities/clazz/ClassManager openMenu (Lorg/bukkit/entity/Player;)V

        .stack same
L28:    return
L29:    
        .linenumbertable
            L0 119
            L20 120
            L28 122
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$place$0 : (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L5:     areturn
L6:     
        .linenumbertable
            L0 88
        .end linenumbertable
    .end code
.end method
.sourcefile "ResetMenu.java"
.nestmembers com/season/abilities/menu/ResetMenu$Holder
.bootstrapmethods
.innerclasses
    com/season/abilities/menu/ResetMenu$Holder com/season/abilities/menu/ResetMenu Holder public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_107] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_373] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_252] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_379] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_286] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 used a reset token (was \u0001)" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_298] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_387] MethodType ()V : run (Lcom/season/abilities/menu/ResetMenu;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_308] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "sounds.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_373] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
.const [_379] = MethodHandle invokeStatic Method com/season/abilities/menu/ResetMenu lambda$place$0 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.const [_387] = MethodHandle invokeVirtual Method com/season/abilities/menu/ResetMenu lambda$handleClick$1 (Lorg/bukkit/entity/Player;)V
.end class
