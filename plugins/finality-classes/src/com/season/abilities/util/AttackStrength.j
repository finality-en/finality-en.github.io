.version 65 0
.class public final super com/season/abilities/util/AttackStrength
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private static final LAST Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;[J>;
.end fieldattributes

.method public <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 18
        .end linenumbertable
    .end code
.end method

.method public onReset : (Lcom/destroystokyo/paper/event/player/PlayerAttackEntityCooldownResetEvent;)V
    .code stack 7 locals 2
L0:     getstatic Field com/season/abilities/util/AttackStrength LAST Ljava/util/Map;
L3:     aload_1
L4:     invokevirtual Method com/destroystokyo/paper/event/player/PlayerAttackEntityCooldownResetEvent getPlayer ()Lorg/bukkit/entity/Player;
L7:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L12:    iconst_2
L13:    newarray long
L15:    dup
L16:    iconst_0
L17:    invokestatic Method org/bukkit/Bukkit getCurrentTick ()I
L20:    i2l
L21:    lastore
L22:    dup
L23:    iconst_1
L24:    aload_1
L25:    invokevirtual Method com/destroystokyo/paper/event/player/PlayerAttackEntityCooldownResetEvent getCooledAttackStrength ()F
L28:    ldc 1e3f
L30:    fmul
L31:    invokestatic Method java/lang/Math round (F)I
L34:    i2l
L35:    lastore
L36:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L41:    pop
L42:    getstatic Field com/season/abilities/util/AttackStrength LAST Ljava/util/Map;
L45:    invokeinterface InterfaceMethod java/util/Map size ()I 1
L50:    sipush 500
L53:    if_icmple L75
L56:    getstatic Field com/season/abilities/util/AttackStrength LAST Ljava/util/Map;
L59:    invokeinterface InterfaceMethod java/util/Map values ()Ljava/util/Collection; 1
L64:    invokedynamic [_55]
L69:    invokeinterface InterfaceMethod java/util/Collection removeIf (Ljava/util/function/Predicate;)Z 2
L74:    pop

        .stack same_extended
L75:    return
L76:    
        .linenumbertable
            L0 24
            L42 25
            L75 26
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public static of : (Lorg/bukkit/entity/Player;)F
    .code stack 4 locals 2
L0:     getstatic Field com/season/abilities/util/AttackStrength LAST Ljava/util/Map;
L3:     aload_0
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L9:     invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L14:    checkcast [J
L17:    astore_1
L18:    aload_1
L19:    ifnull L41
L22:    invokestatic Method org/bukkit/Bukkit getCurrentTick ()I
L25:    i2l
L26:    aload_1
L27:    iconst_0
L28:    laload
L29:    lcmp
L30:    ifne L41
L33:    aload_1
L34:    iconst_1
L35:    laload
L36:    l2f
L37:    ldc 1e3f
L39:    fdiv
L40:    freturn

        .stack append Object [J
L41:    aload_0
L42:    invokeinterface InterfaceMethod org/bukkit/entity/Player getAttackCooldown ()F 1
L47:    freturn
L48:    
        .linenumbertable
            L0 30
            L18 31
            L41 32
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$onReset$0 : ([J)Z
    .code stack 4 locals 1
L0:     invokestatic Method org/bukkit/Bukkit getCurrentTick ()I
L3:     i2l
L4:     aload_0
L5:     iconst_0
L6:     laload
L7:     lsub
L8:     ldc2_w 20L
L11:    lcmp
L12:    ifle L19
L15:    iconst_1
L16:    goto L20

        .stack same
L19:    iconst_0

        .stack stack_1 Integer
L20:    ireturn
L21:    
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 2 locals 0
L0:     new java/util/HashMap
L3:     dup
L4:     invokespecial Method java/util/HashMap <init> ()V
L7:     putstatic Field com/season/abilities/util/AttackStrength LAST Ljava/util/Map;
L10:    return
L11:    
        .linenumbertable
            L0 20
        .end linenumbertable
    .end code
.end method
.sourcefile "AttackStrength.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_55] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_103] MethodType ([J)Z : test ()Ljava/util/function/Predicate;
.const [_103] = MethodHandle invokeStatic Method com/season/abilities/util/AttackStrength lambda$onReset$0 ([J)Z
.end class
