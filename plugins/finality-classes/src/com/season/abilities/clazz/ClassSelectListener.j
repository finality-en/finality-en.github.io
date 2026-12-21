.version 65 0
.class public final super com/season/abilities/clazz/ClassSelectListener
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final effectService Lcom/season/abilities/ability/ClassEffectService;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/ability/ClassEffectService;)V
    .code stack 2 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/clazz/ClassSelectListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/clazz/ClassSelectListener classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L19:    return
L20:    
        .linenumbertable
            L0 23
            L4 24
            L9 25
            L14 26
            L19 27
        .end linenumbertable
    .end code
.end method

.method public onJoin : (Lorg/bukkit/event/player/PlayerJoinEvent;)V
    .code stack 6 locals 5
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerJoinEvent getPlayer ()Lorg/bukkit/entity/Player;
L4:     astore_2
L5:     lconst_1
L6:     aload_0
L7:     getfield Field com/season/abilities/clazz/ClassSelectListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L10:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L13:    ldc "menu.open-delay-ticks"
L15:    ldc2_w 20L
L18:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getLong (Ljava/lang/String;J)J
L21:    invokestatic Method java/lang/Math max (JJ)J
L24:    lstore_3
L25:    aload_0
L26:    getfield Field com/season/abilities/clazz/ClassSelectListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L29:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L32:    invokeinterface InterfaceMethod org/bukkit/Server getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler; 1
L37:    aload_0
L38:    getfield Field com/season/abilities/clazz/ClassSelectListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L41:    aload_0
L42:    aload_2
L43:    invokedynamic [_59]
L48:    lload_3
L49:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L54:    pop
L55:    aload_0
L56:    getfield Field com/season/abilities/clazz/ClassSelectListener classManager Lcom/season/abilities/clazz/ClassManager;
L59:    aload_2
L60:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L63:    ifne L77
L66:    aload_0
L67:    getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L70:    aload_2
L71:    invokevirtual Method com/season/abilities/ability/ClassEffectService clearClassEffects (Lorg/bukkit/entity/Player;)V
L74:    goto L85

        .stack append Object org/bukkit/entity/Player Long
L77:    aload_0
L78:    getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L81:    aload_2
L82:    invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V

        .stack same
L85:    return
L86:    
        .linenumbertable
            L0 31
            L5 32
            L25 33
            L55 45
            L66 46
            L77 48
            L85 50
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onRespawn : (Lorg/bukkit/event/player/PlayerRespawnEvent;)V
    .code stack 4 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L4:     aload_1
L5:     invokevirtual Method org/bukkit/event/player/PlayerRespawnEvent getPlayer ()Lorg/bukkit/entity/Player;
L8:     lconst_1
L9:     invokevirtual Method com/season/abilities/ability/ClassEffectService applyLater (Lorg/bukkit/entity/Player;J)V
L12:    return
L13:    
        .linenumbertable
            L0 54
            L12 55
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onPotionEffect : (Lorg/bukkit/event/entity/EntityPotionEffectEvent;)V
    .code stack 5 locals 5
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/entity/EntityPotionEffectEvent getEntity ()Lorg/bukkit/entity/Entity;
L4:     astore_3
L5:     aload_3
L6:     instanceof org/bukkit/entity/Player
L9:     ifeq L20
L12:    aload_3
L13:    checkcast org/bukkit/entity/Player
L16:    astore_2
L17:    goto L21

        .stack same
L20:    return

        .stack append Object org/bukkit/entity/Player
L21:    aload_0
L22:    getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L25:    aload_2
L26:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L31:    invokevirtual Method com/season/abilities/ability/ClassEffectService isSuppressing (Ljava/util/UUID;)Z
L34:    ifeq L38
L37:    return

        .stack same
L38:    aload_1
L39:    invokevirtual Method org/bukkit/event/entity/EntityPotionEffectEvent getAction ()Lorg/bukkit/event/entity/EntityPotionEffectEvent$Action;
L42:    astore_3
L43:    aload_3
L44:    getstatic Field org/bukkit/event/entity/EntityPotionEffectEvent$Action REMOVED Lorg/bukkit/event/entity/EntityPotionEffectEvent$Action;
L47:    if_acmpeq L58
L50:    aload_3
L51:    getstatic Field org/bukkit/event/entity/EntityPotionEffectEvent$Action CLEARED Lorg/bukkit/event/entity/EntityPotionEffectEvent$Action;
L54:    if_acmpeq L58
L57:    return

        .stack append Object org/bukkit/event/entity/EntityPotionEffectEvent$Action
L58:    aload_0
L59:    getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L62:    aload_2
L63:    invokevirtual Method com/season/abilities/ability/ClassEffectService hasAnyRequired (Lorg/bukkit/entity/Player;)Z
L66:    ifne L70
L69:    return

        .stack same
L70:    aload_1
L71:    invokevirtual Method org/bukkit/event/entity/EntityPotionEffectEvent getModifiedType ()Lorg/bukkit/potion/PotionEffectType;
L74:    astore 4
L76:    aload 4
L78:    ifnull L95
L81:    aload_0
L82:    getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L85:    aload_2
L86:    aload 4
L88:    invokevirtual Method com/season/abilities/ability/ClassEffectService isRequiredEffect (Lorg/bukkit/entity/Player;Lorg/bukkit/potion/PotionEffectType;)Z
L91:    ifne L95
L94:    return

        .stack append Object org/bukkit/potion/PotionEffectType
L95:    aload_0
L96:    getfield Field com/season/abilities/clazz/ClassSelectListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L99:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L102:   invokeinterface InterfaceMethod org/bukkit/Server getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler; 1
L107:   aload_0
L108:   getfield Field com/season/abilities/clazz/ClassSelectListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L111:   aload_0
L112:   aload_2
L113:   invokedynamic [_131]
L118:   lconst_1
L119:   invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L124:   pop
L125:   return
L126:   
        .linenumbertable
            L0 60
            L20 61
            L21 63
            L37 64
            L38 66
            L43 67
            L57 69
            L58 71
            L69 72
            L70 74
            L76 76
            L94 77
            L95 79
            L125 84
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method public onMilk : (Lorg/bukkit/event/player/PlayerItemConsumeEvent;)V
    .code stack 4 locals 2
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerItemConsumeEvent getItem ()Lorg/bukkit/inventory/ItemStack;
L4:     invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L7:     getstatic Field org/bukkit/Material MILK_BUCKET Lorg/bukkit/Material;
L10:    if_acmpeq L14
L13:    return

        .stack same
L14:    aload_0
L15:    getfield Field com/season/abilities/clazz/ClassSelectListener classManager Lcom/season/abilities/clazz/ClassManager;
L18:    aload_1
L19:    invokevirtual Method org/bukkit/event/player/PlayerItemConsumeEvent getPlayer ()Lorg/bukkit/entity/Player;
L22:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L25:    ifne L29
L28:    return

        .stack same
L29:    aload_0
L30:    getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L33:    aload_1
L34:    invokevirtual Method org/bukkit/event/player/PlayerItemConsumeEvent getPlayer ()Lorg/bukkit/entity/Player;
L37:    lconst_1
L38:    invokevirtual Method com/season/abilities/ability/ClassEffectService applyLater (Lorg/bukkit/entity/Player;J)V
L41:    return
L42:    
        .linenumbertable
            L0 88
            L13 89
            L14 91
            L28 92
            L29 94
            L41 95
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method private synthetic lambda$onPotionEffect$1 : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L17
L9:     aload_0
L10:    getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L13:    aload_1
L14:    invokevirtual Method com/season/abilities/ability/ClassEffectService ensure (Lorg/bukkit/entity/Player;)V

        .stack same
L17:    return
L18:    
        .linenumbertable
            L0 80
            L9 81
            L17 83
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$onJoin$0 : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifne L10
L9:     return

        .stack same
L10:    aload_0
L11:    getfield Field com/season/abilities/clazz/ClassSelectListener classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_1
L15:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L18:    ifeq L32
L21:    aload_0
L22:    getfield Field com/season/abilities/clazz/ClassSelectListener effectService Lcom/season/abilities/ability/ClassEffectService;
L25:    aload_1
L26:    invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V
L29:    goto L40

        .stack same
L32:    aload_0
L33:    getfield Field com/season/abilities/clazz/ClassSelectListener classManager Lcom/season/abilities/clazz/ClassManager;
L36:    aload_1
L37:    invokevirtual Method com/season/abilities/clazz/ClassManager handleNoClass (Lorg/bukkit/entity/Player;)V

        .stack same
L40:    return
L41:    
        .linenumbertable
            L0 34
            L9 35
            L10 37
            L21 38
            L32 40
            L40 42
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassSelectListener.java"
.bootstrapmethods
.innerclasses
    org/bukkit/event/entity/EntityPotionEffectEvent$Action org/bukkit/event/entity/EntityPotionEffectEvent Action public static final enum
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_59] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_190] MethodType ()V : run (Lcom/season/abilities/clazz/ClassSelectListener;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_131] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_193] MethodType ()V : run (Lcom/season/abilities/clazz/ClassSelectListener;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_190] = MethodHandle invokeVirtual Method com/season/abilities/clazz/ClassSelectListener lambda$onJoin$0 (Lorg/bukkit/entity/Player;)V
.const [_193] = MethodHandle invokeVirtual Method com/season/abilities/clazz/ClassSelectListener lambda$onPotionEffect$1 (Lorg/bukkit/entity/Player;)V
.end class
