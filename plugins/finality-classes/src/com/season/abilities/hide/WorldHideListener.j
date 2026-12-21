.version 65 0
.class public final super com/season/abilities/hide/WorldHideListener
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final hideService Lcom/season/abilities/hide/WorldHideService;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/hide/WorldHideService;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/hide/WorldHideListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/hide/WorldHideListener hideService Lcom/season/abilities/hide/WorldHideService;
L14:    return
L15:    
        .linenumbertable
            L0 16
            L4 17
            L9 18
            L14 19
        .end linenumbertable
    .end code
.end method

.method public onJoin : (Lorg/bukkit/event/player/PlayerJoinEvent;)V
    .code stack 4 locals 3
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerJoinEvent getPlayer ()Lorg/bukkit/entity/Player;
L4:     astore_2
L5:     aload_0
L6:     getfield Field com/season/abilities/hide/WorldHideListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L12:    invokeinterface InterfaceMethod org/bukkit/Server getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler; 1
L17:    aload_0
L18:    getfield Field com/season/abilities/hide/WorldHideListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L21:    aload_0
L22:    aload_2
L23:    invokedynamic [_35]
L28:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTask (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;)Lorg/bukkit/scheduler/BukkitTask; 3
L33:    pop
L34:    return
L35:    
        .linenumbertable
            L0 23
            L5 25
            L34 30
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onWorldChange : (Lorg/bukkit/event/player/PlayerChangedWorldEvent;)V
    .code stack 4 locals 3
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerChangedWorldEvent getPlayer ()Lorg/bukkit/entity/Player;
L4:     astore_2
L5:     aload_0
L6:     getfield Field com/season/abilities/hide/WorldHideListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L12:    invokeinterface InterfaceMethod org/bukkit/Server getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler; 1
L17:    aload_0
L18:    getfield Field com/season/abilities/hide/WorldHideListener plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L21:    aload_0
L22:    aload_2
L23:    invokedynamic [_48]
L28:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTask (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;)Lorg/bukkit/scheduler/BukkitTask; 3
L33:    pop
L34:    return
L35:    
        .linenumbertable
            L0 34
            L5 35
            L34 40
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method private synthetic lambda$onWorldChange$1 : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L17
L9:     aload_0
L10:    getfield Field com/season/abilities/hide/WorldHideListener hideService Lcom/season/abilities/hide/WorldHideService;
L13:    aload_1
L14:    invokevirtual Method com/season/abilities/hide/WorldHideService updatePlayer (Lorg/bukkit/entity/Player;)V

        .stack same
L17:    return
L18:    
        .linenumbertable
            L0 36
            L9 37
            L17 39
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$onJoin$0 : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L17
L9:     aload_0
L10:    getfield Field com/season/abilities/hide/WorldHideListener hideService Lcom/season/abilities/hide/WorldHideService;
L13:    aload_1
L14:    invokevirtual Method com/season/abilities/hide/WorldHideService updatePlayer (Lorg/bukkit/entity/Player;)V

        .stack same
L17:    return
L18:    
        .linenumbertable
            L0 26
            L9 27
            L17 29
        .end linenumbertable
    .end code
.end method
.sourcefile "WorldHideListener.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_35] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_84] MethodType ()V : run (Lcom/season/abilities/hide/WorldHideListener;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_48] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_87] MethodType ()V : run (Lcom/season/abilities/hide/WorldHideListener;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_84] = MethodHandle invokeVirtual Method com/season/abilities/hide/WorldHideListener lambda$onJoin$0 (Lorg/bukkit/entity/Player;)V
.const [_87] = MethodHandle invokeVirtual Method com/season/abilities/hide/WorldHideListener lambda$onWorldChange$1 (Lorg/bukkit/entity/Player;)V
.end class
