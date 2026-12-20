.version 65 0
.class public final super com/season/abilities/hook/RecipeBook
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/hook/RecipeBook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     return
L10:    
        .linenumbertable
            L0 27
            L4 28
            L9 29
        .end linenumbertable
    .end code
.end method

.method private customKeys : ()Ljava/util/List;
    .code stack 2 locals 5
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_1
L8:     invokestatic Method org/bukkit/Bukkit recipeIterator ()Ljava/util/Iterator;
L11:    astore_2

        .stack append Object java/util/List Object java/util/Iterator
L12:    aload_2
L13:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L18:    ifeq L79
L21:    aload_2
L22:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L27:    checkcast org/bukkit/inventory/Recipe
L30:    astore_3
L31:    aload_3
L32:    instanceof org/bukkit/Keyed
L35:    ifeq L76
L38:    aload_3
L39:    checkcast org/bukkit/Keyed
L42:    astore 4
L44:    ldc "minecraft"
L46:    aload 4
L48:    invokeinterface InterfaceMethod org/bukkit/Keyed getKey ()Lorg/bukkit/NamespacedKey; 1
L53:    invokevirtual Method org/bukkit/NamespacedKey getNamespace ()Ljava/lang/String;
L56:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L59:    ifne L76
L62:    aload_1
L63:    aload 4
L65:    invokeinterface InterfaceMethod org/bukkit/Keyed getKey ()Lorg/bukkit/NamespacedKey; 1
L70:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L75:    pop

        .stack same
L76:    goto L12

        .stack same
L79:    aload_1
L80:    areturn
L81:    
        .linenumbertable
            L0 32
            L8 33
            L12 34
            L21 35
            L31 36
            L62 37
            L76 39
            L79 40
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lorg/bukkit/NamespacedKey;>;
.end method

.method public unlock : (Lorg/bukkit/entity/Player;)V
    .code stack 3 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/RecipeBook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "recipe-book.unlock-custom"
L9:     iconst_1
L10:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getBoolean (Ljava/lang/String;Z)Z
L13:    ifne L17
L16:    return
        .catch java/lang/Exception from L17 to L28 using L31

        .stack same
L17:    aload_1
L18:    aload_0
L19:    invokevirtual Method com/season/abilities/hook/RecipeBook customKeys ()Ljava/util/List;
L22:    invokeinterface InterfaceMethod org/bukkit/entity/Player discoverRecipes (Ljava/util/Collection;)I 2
L27:    pop
L28:    goto L32

        .stack stack_1 Object java/lang/Exception
L31:    astore_2

        .stack same
L32:    return
L33:    
        .linenumbertable
            L0 44
            L16 45
            L17 48
            L28 51
            L31 49
            L32 52
        .end linenumbertable
    .end code
.end method

.method public onJoin : (Lorg/bukkit/event/player/PlayerJoinEvent;)V
    .code stack 5 locals 2
L0:     invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L3:     aload_0
L4:     getfield Field com/season/abilities/hook/RecipeBook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L7:     aload_0
L8:     aload_1
L9:     invokedynamic [_89]
L14:    ldc2_w 40L
L17:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L22:    pop
L23:    return
L24:    
        .linenumbertable
            L0 57
            L23 62
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public unlockAll : ()V
    .code stack 2 locals 1
L0:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L3:     aload_0
L4:     invokedynamic [_105]
L9:     invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L14:    return
L15:    
        .linenumbertable
            L0 66
            L14 67
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$onJoin$0 : (Lorg/bukkit/event/player/PlayerJoinEvent;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerJoinEvent getPlayer ()Lorg/bukkit/entity/Player;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L9:     ifeq L20
L12:    aload_0
L13:    aload_1
L14:    invokevirtual Method org/bukkit/event/player/PlayerJoinEvent getPlayer ()Lorg/bukkit/entity/Player;
L17:    invokevirtual Method com/season/abilities/hook/RecipeBook unlock (Lorg/bukkit/entity/Player;)V

        .stack same
L20:    return
L21:    
        .linenumbertable
            L0 58
            L12 59
            L20 61
        .end linenumbertable
    .end code
.end method
.sourcefile "RecipeBook.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_89] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_149] MethodType ()V : run (Lcom/season/abilities/hook/RecipeBook;Lorg/bukkit/event/player/PlayerJoinEvent;)Ljava/lang/Runnable;
.const [_105] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_154] MethodType (Lorg/bukkit/entity/Player;)V : accept (Lcom/season/abilities/hook/RecipeBook;)Ljava/util/function/Consumer;
.const [_149] = MethodHandle invokeVirtual Method com/season/abilities/hook/RecipeBook lambda$onJoin$0 (Lorg/bukkit/event/player/PlayerJoinEvent;)V
.const [_154] = MethodHandle invokeVirtual Method com/season/abilities/hook/RecipeBook unlock (Lorg/bukkit/entity/Player;)V
.end class
