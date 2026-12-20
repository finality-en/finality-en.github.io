.version 65 0
.class public final super com/season/abilities/ability/ShieldStunGuard
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final fullyBlocked Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Lorg/bukkit/event/entity/EntityDamageByEntityEvent;>;
.end fieldattributes

.method public <init> : ()V
    .code stack 3 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/WeakHashMap
L8:     dup
L9:     invokespecial Method java/util/WeakHashMap <init> ()V
L12:    invokestatic Method java/util/Collections newSetFromMap (Ljava/util/Map;)Ljava/util/Set;
L15:    putfield Field com/season/abilities/ability/ShieldStunGuard fullyBlocked Ljava/util/Set;
L18:    return
L19:    
        .linenumbertable
            L0 28
            L4 30
        .end linenumbertable
    .end code
.end method

.method public mark : (Lorg/bukkit/event/entity/EntityDamageByEntityEvent;)V
    .code stack 4 locals 2
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getEntity ()Lorg/bukkit/entity/Entity;
L4:     instanceof org/bukkit/entity/Player
L7:     ifeq L20
L10:    aload_1
L11:    getstatic Field org/bukkit/event/entity/EntityDamageEvent$DamageModifier BLOCKING Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;
L14:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent isApplicable (Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;)Z
L17:    ifne L21

        .stack same
L20:    return

        .stack same
L21:    aload_1
L22:    getstatic Field org/bukkit/event/entity/EntityDamageEvent$DamageModifier BLOCKING Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;
L25:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getDamage (Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;)D
L28:    dconst_0
L29:    dcmpg
L30:    ifge L53
L33:    aload_1
L34:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getFinalDamage ()D
L37:    dconst_0
L38:    dcmpg
L39:    ifgt L53
L42:    aload_0
L43:    getfield Field com/season/abilities/ability/ShieldStunGuard fullyBlocked Ljava/util/Set;
L46:    aload_1
L47:    invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L52:    pop

        .stack same
L53:    return
L54:    
        .linenumbertable
            L0 34
            L20 35
            L21 37
            L42 38
            L53 40
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; LOWEST
        .end annotation
    .end runtime
.end method

.method public snap : (Lorg/bukkit/event/entity/EntityDamageByEntityEvent;)V
    .code stack 4 locals 6
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/ShieldStunGuard fullyBlocked Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L10:    ifeq L29
L13:    aload_1
L14:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent isCancelled ()Z
L17:    ifne L29
L20:    aload_1
L21:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getFinalDamage ()D
L24:    dconst_0
L25:    dcmpl
L26:    ifne L30

        .stack same
L29:    return

        .stack same
L30:    invokestatic Method org/bukkit/event/entity/EntityDamageEvent$DamageModifier values ()[Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;
L33:    astore_2
L34:    aload_2
L35:    arraylength
L36:    istore_3
L37:    iconst_0
L38:    istore 4

        .stack append Object [Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier; Integer Integer
L40:    iload 4
L42:    iload_3
L43:    if_icmpge L90
L46:    aload_2
L47:    iload 4
L49:    aaload
L50:    astore 5
L52:    aload 5
L54:    getstatic Field org/bukkit/event/entity/EntityDamageEvent$DamageModifier BASE Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;
L57:    if_acmpeq L84
L60:    aload 5
L62:    getstatic Field org/bukkit/event/entity/EntityDamageEvent$DamageModifier BLOCKING Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;
L65:    if_acmpeq L84
L68:    aload_1
L69:    aload 5
L71:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent isApplicable (Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;)Z
L74:    ifeq L84
L77:    aload_1
L78:    aload 5
L80:    dconst_0
L81:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent setDamage (Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;D)V

        .stack same
L84:    iinc 4 1
L87:    goto L40

        .stack chop 3
L90:    aload_1
L91:    getstatic Field org/bukkit/event/entity/EntityDamageEvent$DamageModifier BLOCKING Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;
L94:    aload_1
L95:    getstatic Field org/bukkit/event/entity/EntityDamageEvent$DamageModifier BASE Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;
L98:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getDamage (Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;)D
L101:   dneg
L102:   invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent setDamage (Lorg/bukkit/event/entity/EntityDamageEvent$DamageModifier;D)V
L105:   return
L106:   
        .linenumbertable
            L0 44
            L29 45
            L30 47
            L52 48
            L77 49
            L84 47
            L90 53
            L105 54
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGHEST
        .end annotation
    .end runtime
.end method
.sourcefile "ShieldStunGuard.java"
.innerclasses
    org/bukkit/event/entity/EntityDamageEvent$DamageModifier org/bukkit/event/entity/EntityDamageEvent DamageModifier public static final enum
.end innerclasses
.end class
