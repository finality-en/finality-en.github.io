.version 65 0
.class public final super com/season/abilities/ability/ClassEffectService
.super java/lang/Object
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final suppressing Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Ljava/util/UUID;>;
.end fieldattributes
.field private watchdogTask Lorg/bukkit/scheduler/BukkitTask;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     invokestatic Method java/util/concurrent/ConcurrentHashMap newKeySet ()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
L8:     putfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L11:    aload_0
L12:    aload_1
L13:    putfield Field com/season/abilities/ability/ClassEffectService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L16:    aload_0
L17:    aload_2
L18:    putfield Field com/season/abilities/ability/ClassEffectService classManager Lcom/season/abilities/clazz/ClassManager;
L21:    return
L22:    
        .linenumbertable
            L0 30
            L4 27
            L11 31
            L16 32
            L21 33
        .end linenumbertable
    .end code
.end method

.method public startWatchdog : ()V
    .code stack 8 locals 1
L0:     aload_0
L1:     invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L4:     aload_0
L5:     getfield Field com/season/abilities/ability/ClassEffectService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L8:     aload_0
L9:     invokedynamic [_33]
L14:    ldc2_w 20L
L17:    ldc2_w 20L
L20:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskTimer (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;JJ)Lorg/bukkit/scheduler/BukkitTask; 7
L25:    putfield Field com/season/abilities/ability/ClassEffectService watchdogTask Lorg/bukkit/scheduler/BukkitTask;
L28:    return
L29:    
        .linenumbertable
            L0 37
            L28 42
        .end linenumbertable
    .end code
.end method

.method public stopWatchdog : ()V
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/ClassEffectService watchdogTask Lorg/bukkit/scheduler/BukkitTask;
L4:     ifnull L21
L7:     aload_0
L8:     getfield Field com/season/abilities/ability/ClassEffectService watchdogTask Lorg/bukkit/scheduler/BukkitTask;
L11:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitTask cancel ()V 1
L16:    aload_0
L17:    aconst_null
L18:    putfield Field com/season/abilities/ability/ClassEffectService watchdogTask Lorg/bukkit/scheduler/BukkitTask;

        .stack same
L21:    return
L22:    
        .linenumbertable
            L0 45
            L7 46
            L16 47
            L21 49
        .end linenumbertable
    .end code
.end method

.method private allClassEffectTypes : ()Ljava/util/Set;
    .code stack 3 locals 7
L0:     new java/util/HashSet
L3:     dup
L4:     invokespecial Method java/util/HashSet <init> ()V
L7:     astore_1
L8:     aload_0
L9:     getfield Field com/season/abilities/ability/ClassEffectService classManager Lcom/season/abilities/clazz/ClassManager;
L12:    invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L15:    invokevirtual Method com/season/abilities/clazz/ClassRegistry all ()Ljava/util/Collection;
L18:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L23:    astore_2

        .stack append Object java/util/Set Object java/util/Iterator
L24:    aload_2
L25:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L30:    ifeq L125
L33:    aload_2
L34:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L39:    checkcast com/season/abilities/clazz/PlayerClass
L42:    astore_3
L43:    new java/util/ArrayList
L46:    dup
L47:    aload_3
L48:    invokevirtual Method com/season/abilities/clazz/PlayerClass getEffects ()Ljava/util/List;
L51:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L54:    astore 4
L56:    aload 4
L58:    aload_3
L59:    invokevirtual Method com/season/abilities/clazz/PlayerClass getUpgradeEffects ()Ljava/util/List;
L62:    invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L67:    pop
L68:    aload 4
L70:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L75:    astore 5

        .stack append Object com/season/abilities/clazz/PlayerClass Object java/util/List Object java/util/Iterator
L77:    aload 5
L79:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L84:    ifeq L122
L87:    aload 5
L89:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L94:    checkcast com/season/abilities/clazz/PlayerClass$EffectSpec
L97:    astore 6
L99:    aload 6
L101:   invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec isVanilla ()Z
L104:   ifeq L119
L107:   aload_1
L108:   aload 6
L110:   invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec type ()Lorg/bukkit/potion/PotionEffectType;
L113:   invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L118:   pop

        .stack same
L119:   goto L77

        .stack chop 3
L122:   goto L24

        .stack chop 1
L125:   aload_1
L126:   areturn
L127:   
        .linenumbertable
            L0 53
            L8 54
            L43 55
            L56 56
            L68 57
            L99 58
            L107 59
            L119 61
            L122 62
            L125 63
        .end linenumbertable
    .end code
    .signature ()Ljava/util/Set<Lorg/bukkit/potion/PotionEffectType;>;
.end method

.method private required : (Lorg/bukkit/entity/Player;)Ljava/util/List;
    .code stack 4 locals 5
L0:     new java/util/LinkedHashMap
L3:     dup
L4:     invokespecial Method java/util/LinkedHashMap <init> ()V
L7:     astore_2
L8:     aload_0
L9:     getfield Field com/season/abilities/ability/ClassEffectService classManager Lcom/season/abilities/clazz/ClassManager;
L12:    aload_1
L13:    invokevirtual Method com/season/abilities/clazz/ClassManager classSet (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L16:    invokevirtual Method com/season/abilities/clazz/ClassSet effects ()Ljava/util/List;
L19:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L24:    astore_3

        .stack append Object java/util/Map Object java/util/Iterator
L25:    aload_3
L26:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L31:    ifeq L75
L34:    aload_3
L35:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L40:    checkcast com/season/abilities/clazz/PlayerClass$EffectSpec
L43:    astore 4
L45:    aload 4
L47:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec isVanilla ()Z
L50:    ifeq L72
L53:    aload_2
L54:    aload 4
L56:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec type ()Lorg/bukkit/potion/PotionEffectType;
L59:    aload 4
L61:    invokedynamic [_133]
L66:    invokeinterface InterfaceMethod java/util/Map merge (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object; 4
L71:    pop

        .stack same
L72:    goto L25

        .stack chop 1
L75:    aload_2
L76:    invokeinterface InterfaceMethod java/util/Map values ()Ljava/util/Collection; 1
L81:    invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L84:    areturn
L85:    
        .linenumbertable
            L0 69
            L8 70
            L45 71
            L53 72
            L72 74
            L75 75
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;)Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;
.end method

.method public apply : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 8
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/ability/ClassEffectService required (Lorg/bukkit/entity/Player;)Ljava/util/List;
L5:     astore_2
L6:     aload_2
L7:     invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L12:    ifeq L21
L15:    aload_0
L16:    aload_1
L17:    invokevirtual Method com/season/abilities/ability/ClassEffectService clearClassEffects (Lorg/bukkit/entity/Player;)V
L20:    return

        .stack append Object java/util/List
L21:    new java/util/HashSet
L24:    dup
L25:    invokespecial Method java/util/HashSet <init> ()V
L28:    astore_3
L29:    aload_2
L30:    aload_3
L31:    invokedynamic [_161]
L36:    invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L41:    aload_0
L42:    getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L45:    aload_1
L46:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L51:    invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L56:    pop
        .catch [0] from L57 to L174 using L193
L57:    aload_0
L58:    invokevirtual Method com/season/abilities/ability/ClassEffectService allClassEffectTypes ()Ljava/util/Set;
L61:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L66:    astore 4

        .stack append Object java/util/Set Object java/util/Iterator
L68:    aload 4
L70:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L75:    ifeq L135
L78:    aload 4
L80:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L85:    checkcast org/bukkit/potion/PotionEffectType
L88:    astore 5
L90:    aload_3
L91:    aload 5
L93:    invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L98:    ifne L132
L101:   aload_1
L102:   aload 5
L104:   invokeinterface InterfaceMethod org/bukkit/entity/Player getPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Lorg/bukkit/potion/PotionEffect; 2
L109:   astore 6
L111:   aload 6
L113:   ifnull L132
L116:   aload 6
L118:   invokevirtual Method org/bukkit/potion/PotionEffect isInfinite ()Z
L121:   ifeq L132
L124:   aload_1
L125:   aload 5
L127:   invokeinterface InterfaceMethod org/bukkit/entity/Player removePotionEffect (Lorg/bukkit/potion/PotionEffectType;)V 2

        .stack same
L132:   goto L68

        .stack chop 1
L135:   aload_2
L136:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L141:   astore 4

        .stack append Object java/util/Iterator
L143:   aload 4
L145:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L150:   ifeq L174
L153:   aload 4
L155:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L160:   checkcast com/season/abilities/clazz/PlayerClass$EffectSpec
L163:   astore 5
L165:   aload_1
L166:   aload 5
L168:   invokestatic Method com/season/abilities/ability/ClassEffectService give (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)V
L171:   goto L143

        .stack chop 1
L174:   aload_0
L175:   getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L178:   aload_1
L179:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L184:   invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L189:   pop
L190:   goto L214
        .catch [0] from L193 to L195 using L193

        .stack stack_1 Object java/lang/Throwable
L193:   astore 7
L195:   aload_0
L196:   getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L199:   aload_1
L200:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L205:   invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L210:   pop
L211:   aload 7
L213:   athrow

        .stack same
L214:   return
L215:   
        .linenumbertable
            L0 80
            L6 81
            L15 82
            L20 83
            L21 85
            L29 86
            L41 88
            L57 90
            L90 91
            L101 92
            L111 93
            L124 94
            L132 97
            L135 98
            L165 99
            L171 100
            L174 102
            L190 103
            L193 102
            L211 103
            L214 104
        .end linenumbertable
    .end code
.end method

.method public ensure : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 6
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/ability/ClassEffectService required (Lorg/bukkit/entity/Player;)Ljava/util/List;
L5:     invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L10:    astore_2

        .stack append Object java/util/Iterator
L11:    aload_2
L12:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L17:    ifeq L123
L20:    aload_2
L21:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L26:    checkcast com/season/abilities/clazz/PlayerClass$EffectSpec
L29:    astore_3
L30:    aload_1
L31:    aload_3
L32:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec type ()Lorg/bukkit/potion/PotionEffectType;
L35:    invokeinterface InterfaceMethod org/bukkit/entity/Player getPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Lorg/bukkit/potion/PotionEffect; 2
L40:    astore 4
L42:    aload 4
L44:    ifnull L59
L47:    aload 4
L49:    invokevirtual Method org/bukkit/potion/PotionEffect getAmplifier ()I
L52:    aload_3
L53:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec amplifier ()I
L56:    if_icmpge L120

        .stack append Object com/season/abilities/clazz/PlayerClass$EffectSpec Object org/bukkit/potion/PotionEffect
L59:    aload_0
L60:    getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L63:    aload_1
L64:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L69:    invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L74:    pop
        .catch [0] from L75 to L80 using L99
L75:    aload_1
L76:    aload_3
L77:    invokestatic Method com/season/abilities/ability/ClassEffectService give (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)V
L80:    aload_0
L81:    getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L84:    aload_1
L85:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L90:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L95:    pop
L96:    goto L120
        .catch [0] from L99 to L101 using L99

        .stack stack_1 Object java/lang/Throwable
L99:    astore 5
L101:   aload_0
L102:   getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L105:   aload_1
L106:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L111:   invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L116:   pop
L117:   aload 5
L119:   athrow

        .stack chop 2
L120:   goto L11

        .stack chop 1
L123:   return
L124:   
        .linenumbertable
            L0 108
            L30 109
            L42 110
            L59 111
            L75 113
            L80 115
            L96 116
            L99 115
            L117 116
            L120 118
            L123 119
        .end linenumbertable
    .end code
.end method

.method private static give : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)V
    .code stack 9 locals 3
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec type ()Lorg/bukkit/potion/PotionEffectType;
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Lorg/bukkit/potion/PotionEffect; 2
L10:    astore_2
L11:    aload_2
L12:    ifnull L34
L15:    aload_2
L16:    invokevirtual Method org/bukkit/potion/PotionEffect isInfinite ()Z
L19:    ifeq L34
L22:    aload_2
L23:    invokevirtual Method org/bukkit/potion/PotionEffect getAmplifier ()I
L26:    aload_1
L27:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec amplifier ()I
L30:    if_icmpne L34
L33:    return

        .stack append Object org/bukkit/potion/PotionEffect
L34:    aload_2
L35:    ifnull L57
L38:    aload_2
L39:    invokevirtual Method org/bukkit/potion/PotionEffect getAmplifier ()I
L42:    aload_1
L43:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec amplifier ()I
L46:    if_icmple L57
L49:    aload_2
L50:    invokevirtual Method org/bukkit/potion/PotionEffect isInfinite ()Z
L53:    ifne L57
L56:    return

        .stack same
L57:    aload_0
L58:    aload_1
L59:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec type ()Lorg/bukkit/potion/PotionEffectType;
L62:    invokeinterface InterfaceMethod org/bukkit/entity/Player removePotionEffect (Lorg/bukkit/potion/PotionEffectType;)V 2
L67:    aload_0
L68:    new org/bukkit/potion/PotionEffect
L71:    dup
L72:    aload_1
L73:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec type ()Lorg/bukkit/potion/PotionEffectType;
L76:    iconst_m1
L77:    aload_1
L78:    invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec amplifier ()I
L81:    iconst_0
L82:    iconst_0
L83:    iconst_1
L84:    invokespecial Method org/bukkit/potion/PotionEffect <init> (Lorg/bukkit/potion/PotionEffectType;IIZZZ)V
L87:    invokeinterface InterfaceMethod org/bukkit/entity/Player addPotionEffect (Lorg/bukkit/potion/PotionEffect;)Z 2
L92:    pop
L93:    return
L94:    
        .linenumbertable
            L0 122
            L11 123
            L33 124
            L34 126
            L56 127
            L57 129
            L67 130
            L78 131
            L87 130
            L93 132
        .end linenumbertable
    .end code
.end method

.method public applyLater : (Lorg/bukkit/entity/Player;J)V
    .code stack 5 locals 4
L0:     invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L3:     aload_0
L4:     getfield Field com/season/abilities/ability/ClassEffectService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L7:     aload_0
L8:     aload_1
L9:     invokedynamic [_219]
L14:    lload_2
L15:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L20:    pop
L21:    return
L22:    
        .linenumbertable
            L0 135
            L21 140
        .end linenumbertable
    .end code
.end method

.method public isSuppressing : (Ljava/util/UUID;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L10:    ireturn
L11:    
        .linenumbertable
            L0 143
        .end linenumbertable
    .end code
.end method

.method public isRequiredEffect : (Lorg/bukkit/entity/Player;Lorg/bukkit/potion/PotionEffectType;)Z
    .code stack 2 locals 3
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/ability/ClassEffectService required (Lorg/bukkit/entity/Player;)Ljava/util/List;
L5:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L10:    aload_2
L11:    invokedynamic [_230]
L16:    invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L21:    ireturn
L22:    
        .linenumbertable
            L0 147
        .end linenumbertable
    .end code
.end method

.method public hasAnyRequired : (Lorg/bukkit/entity/Player;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/ability/ClassEffectService required (Lorg/bukkit/entity/Player;)Ljava/util/List;
L5:     invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L10:    ifne L17
L13:    iconst_1
L14:    goto L18

        .stack same
L17:    iconst_0

        .stack stack_1 Integer
L18:    ireturn
L19:    
        .linenumbertable
            L0 151
        .end linenumbertable
    .end code
.end method

.method public clearClassEffects : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 6
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L15:    pop
        .catch [0] from L16 to L77 using L96
L16:    aload_0
L17:    invokevirtual Method com/season/abilities/ability/ClassEffectService allClassEffectTypes ()Ljava/util/Set;
L20:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L25:    astore_2

        .stack append Object java/util/Iterator
L26:    aload_2
L27:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L32:    ifeq L77
L35:    aload_2
L36:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L41:    checkcast org/bukkit/potion/PotionEffectType
L44:    astore_3
L45:    aload_1
L46:    aload_3
L47:    invokeinterface InterfaceMethod org/bukkit/entity/Player getPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Lorg/bukkit/potion/PotionEffect; 2
L52:    astore 4
L54:    aload 4
L56:    ifnull L74
L59:    aload 4
L61:    invokevirtual Method org/bukkit/potion/PotionEffect isInfinite ()Z
L64:    ifeq L74
L67:    aload_1
L68:    aload_3
L69:    invokeinterface InterfaceMethod org/bukkit/entity/Player removePotionEffect (Lorg/bukkit/potion/PotionEffectType;)V 2

        .stack same
L74:    goto L26

        .stack chop 1
L77:    aload_0
L78:    getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L81:    aload_1
L82:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L87:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L92:    pop
L93:    goto L117
        .catch [0] from L96 to L98 using L96

        .stack stack_1 Object java/lang/Throwable
L96:    astore 5
L98:    aload_0
L99:    getfield Field com/season/abilities/ability/ClassEffectService suppressing Ljava/util/Set;
L102:   aload_1
L103:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L108:   invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L113:   pop
L114:   aload 5
L116:   athrow

        .stack same
L117:   return
L118:   
        .linenumbertable
            L0 156
            L16 158
            L45 159
            L54 160
            L67 161
            L74 163
            L77 165
            L93 166
            L96 165
            L114 166
            L117 167
        .end linenumbertable
    .end code
.end method

.method public clearFor : (Ljava/util/UUID;)V
    .code stack 2 locals 3
L0:     aload_1
L1:     invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L4:     astore_2
L5:     aload_2
L6:     ifnull L23
L9:     aload_2
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L15:    ifeq L23
L18:    aload_0
L19:    aload_2
L20:    invokevirtual Method com/season/abilities/ability/ClassEffectService clearClassEffects (Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L23:    return
L24:    
        .linenumbertable
            L0 170
            L5 171
            L18 172
            L23 174
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$isRequiredEffect$4 : (Lorg/bukkit/potion/PotionEffectType;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec type ()Lorg/bukkit/potion/PotionEffectType;
L4:     aload_0
L5:     invokevirtual Method java/lang/Object equals (Ljava/lang/Object;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 147
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$applyLater$3 : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L14
L9:     aload_0
L10:    aload_1
L11:    invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V

        .stack same
L14:    return
L15:    
        .linenumbertable
            L0 136
            L9 137
            L14 139
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$apply$2 : (Ljava/util/Set;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec type ()Lorg/bukkit/potion/PotionEffectType;
L5:     invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L10:    pop
L11:    return
L12:    
        .linenumbertable
            L0 86
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$required$1 : (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Lcom/season/abilities/clazz/PlayerClass$EffectSpec;
    .code stack 2 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec amplifier ()I
L4:     aload_1
L5:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec amplifier ()I
L8:     if_icmplt L15
L11:    aload_0
L12:    goto L16

        .stack same
L15:    aload_1

        .stack stack_1 Object com/season/abilities/clazz/PlayerClass$EffectSpec
L16:    areturn
L17:    
        .linenumbertable
            L0 72
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$startWatchdog$0 : ()V
    .code stack 2 locals 3
L0:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L3:     invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L8:     astore_1

        .stack append Object java/util/Iterator
L9:     aload_1
L10:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L15:    ifeq L36
L18:    aload_1
L19:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L24:    checkcast org/bukkit/entity/Player
L27:    astore_2
L28:    aload_0
L29:    aload_2
L30:    invokevirtual Method com/season/abilities/ability/ClassEffectService ensure (Lorg/bukkit/entity/Player;)V
L33:    goto L9

        .stack chop 1
L36:    return
L37:    
        .linenumbertable
            L0 38
            L28 39
            L33 40
            L36 41
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassEffectService.java"
.bootstrapmethods
.innerclasses
    java/util/concurrent/ConcurrentHashMap$KeySetView java/util/concurrent/ConcurrentHashMap KeySetView public static final
    com/season/abilities/clazz/PlayerClass$EffectSpec com/season/abilities/clazz/PlayerClass EffectSpec public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_33] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_292] MethodType ()V : run (Lcom/season/abilities/ability/ClassEffectService;)Ljava/lang/Runnable;
.const [_133] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; [_297] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Lcom/season/abilities/clazz/PlayerClass$EffectSpec; : apply ()Ljava/util/function/BiFunction;
.const [_161] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_303] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)V : accept (Ljava/util/Set;)Ljava/util/function/Consumer;
.const [_219] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_308] MethodType ()V : run (Lcom/season/abilities/ability/ClassEffectService;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_230] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_312] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z : test (Lorg/bukkit/potion/PotionEffectType;)Ljava/util/function/Predicate;
.const [_292] = MethodHandle invokeVirtual Method com/season/abilities/ability/ClassEffectService lambda$startWatchdog$0 ()V
.const [_297] = MethodHandle invokeStatic Method com/season/abilities/ability/ClassEffectService lambda$required$1 (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Lcom/season/abilities/clazz/PlayerClass$EffectSpec;
.const [_303] = MethodHandle invokeStatic Method com/season/abilities/ability/ClassEffectService lambda$apply$2 (Ljava/util/Set;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)V
.const [_308] = MethodHandle invokeVirtual Method com/season/abilities/ability/ClassEffectService lambda$applyLater$3 (Lorg/bukkit/entity/Player;)V
.const [_312] = MethodHandle invokeStatic Method com/season/abilities/ability/ClassEffectService lambda$isRequiredEffect$4 (Lorg/bukkit/potion/PotionEffectType;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
.end class
