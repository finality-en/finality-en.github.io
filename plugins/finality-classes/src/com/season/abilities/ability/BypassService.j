.version 65 0
.class public final super com/season/abilities/ability/BypassService
.super java/lang/Object
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final players Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Ljava/util/UUID;>;
.end fieldattributes

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/LinkedHashSet
L8:     dup
L9:     invokespecial Method java/util/LinkedHashSet <init> ()V
L12:    putfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L15:    aload_0
L16:    aload_1
L17:    putfield Field com/season/abilities/ability/BypassService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    aload_0
L21:    invokevirtual Method com/season/abilities/ability/BypassService reload ()V
L24:    return
L25:    
        .linenumbertable
            L0 22
            L4 20
            L15 23
            L20 24
            L24 25
        .end linenumbertable
    .end code
.end method

.method public reload : ()V
    .code stack 2 locals 4
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L4:     invokeinterface InterfaceMethod java/util/Set clear ()V 1
L9:     aload_0
L10:    getfield Field com/season/abilities/ability/BypassService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L13:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L16:    ldc "bypass.players"
L18:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L21:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L26:    astore_1

        .stack append Object java/util/Iterator
L27:    aload_1
L28:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L33:    ifeq L67
L36:    aload_1
L37:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L42:    checkcast java/lang/String
L45:    astore_2
        .catch java/lang/IllegalArgumentException from L46 to L60 using L63
L46:    aload_0
L47:    getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L50:    aload_2
L51:    invokestatic Method java/util/UUID fromString (Ljava/lang/String;)Ljava/util/UUID;
L54:    invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L59:    pop
L60:    goto L64

        .stack full
            locals Object com/season/abilities/ability/BypassService Object java/util/Iterator Object java/lang/String
            stack Object java/lang/IllegalArgumentException
        .end stack
L63:    astore_3

        .stack chop 1
L64:    goto L27

        .stack chop 1
L67:    return
L68:    
        .linenumbertable
            L0 28
            L9 29
            L46 31
            L60 34
            L63 32
            L64 35
            L67 36
        .end linenumbertable
    .end code
.end method

.method private save : ()V
    .code stack 3 locals 2
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_1
L8:     aload_0
L9:     getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L12:    aload_1
L13:    invokedynamic [_75]
L18:    invokeinterface InterfaceMethod java/util/Set forEach (Ljava/util/function/Consumer;)V 2
L23:    aload_0
L24:    getfield Field com/season/abilities/ability/BypassService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L27:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L30:    ldc "bypass.players"
L32:    aload_1
L33:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L36:    aload_0
L37:    getfield Field com/season/abilities/ability/BypassService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L40:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V
L43:    return
L44:    
        .linenumbertable
            L0 39
            L8 40
            L23 41
            L36 42
            L43 43
        .end linenumbertable
    .end code
.end method

.method public isBypassed : (Lorg/bukkit/entity/Player;)Z
    .code stack 3 locals 2
L0:     aload_1
L1:     ifnull L22
L4:     aload_0
L5:     getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L8:     aload_1
L9:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L14:    invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L19:    ifne L24

        .stack same
L22:    iconst_0
L23:    ireturn

        .stack same
L24:    aload_0
L25:    getfield Field com/season/abilities/ability/BypassService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L28:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L31:    ldc "bypass.require-op"
L33:    iconst_1
L34:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getBoolean (Ljava/lang/String;Z)Z
L37:    ifeq L49
L40:    aload_1
L41:    invokeinterface InterfaceMethod org/bukkit/entity/Player isOp ()Z 1
L46:    ifeq L53

        .stack same
L49:    iconst_1
L50:    goto L54

        .stack same
L53:    iconst_0

        .stack stack_1 Integer
L54:    ireturn
L55:    
        .linenumbertable
            L0 47
            L22 48
            L24 50
        .end linenumbertable
    .end code
.end method

.method public isListed : (Ljava/util/UUID;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L10:    ireturn
L11:    
        .linenumbertable
            L0 54
        .end linenumbertable
    .end code
.end method

.method public set : (Ljava/util/UUID;Ljava/lang/Boolean;)Z
    .code stack 2 locals 4
L0:     aload_2
L1:     ifnull L11
L4:     aload_2
L5:     invokevirtual Method java/lang/Boolean booleanValue ()Z
L8:     goto L29

        .stack same
L11:    aload_0
L12:    getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L15:    aload_1
L16:    invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L21:    ifne L28
L24:    iconst_1
L25:    goto L29

        .stack same
L28:    iconst_0

        .stack stack_1 Integer
L29:    istore_3
L30:    iload_3
L31:    ifeq L48
L34:    aload_0
L35:    getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L38:    aload_1
L39:    invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L44:    pop
L45:    goto L59

        .stack append Integer
L48:    aload_0
L49:    getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L52:    aload_1
L53:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L58:    pop

        .stack same
L59:    aload_0
L60:    invokevirtual Method com/season/abilities/ability/BypassService save ()V
L63:    iload_3
L64:    ireturn
L65:    
        .linenumbertable
            L0 59
            L30 60
            L34 61
            L48 63
            L59 65
            L63 66
        .end linenumbertable
    .end code
.end method

.method public listed : ()Ljava/util/Set;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BypassService players Ljava/util/Set;
L4:     invokestatic InterfaceMethod java/util/Set copyOf (Ljava/util/Collection;)Ljava/util/Set;
L7:     areturn
L8:     
        .linenumbertable
            L0 70
        .end linenumbertable
    .end code
    .signature ()Ljava/util/Set<Ljava/util/UUID;>;
.end method

.method private static synthetic lambda$save$0 : (Ljava/util/List;Ljava/util/UUID;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L5:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L10:    pop
L11:    return
L12:    
        .linenumbertable
            L0 40
        .end linenumbertable
    .end code
.end method
.sourcefile "BypassService.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_75] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_149] MethodType (Ljava/util/UUID;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_149] = MethodHandle invokeStatic Method com/season/abilities/ability/BypassService lambda$save$0 (Ljava/util/List;Ljava/util/UUID;)V
.end class
