.version 65 0
.class public final super com/season/abilities/clazz/ClassSet
.super java/lang/Object
.field public static final EMPTY Lcom/season/abilities/clazz/ClassSet;
.field private final classes Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end fieldattributes
.field private final levels Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;
.end fieldattributes

.method public <init> : (Ljava/util/List;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L5:     invokespecial Method com/season/abilities/clazz/ClassSet <init> (Ljava/util/List;Ljava/util/Map;)V
L8:     return
L9:     
        .linenumbertable
            L0 16
            L8 17
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;)V
.end method

.method public <init> : (Ljava/util/List;Ljava/util/Map;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L9:     putfield Field com/season/abilities/clazz/ClassSet classes Ljava/util/List;
L12:    aload_0
L13:    aload_2
L14:    ifnonnull L23
L17:    invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L20:    goto L27

        .stack full
            locals Object com/season/abilities/clazz/ClassSet Object java/util/List Object java/util/Map
            stack Object com/season/abilities/clazz/ClassSet
        .end stack
L23:    aload_2
L24:    invokestatic InterfaceMethod java/util/Map copyOf (Ljava/util/Map;)Ljava/util/Map;

        .stack full
            locals Object com/season/abilities/clazz/ClassSet Object java/util/List Object java/util/Map
            stack Object com/season/abilities/clazz/ClassSet Object java/util/Map
        .end stack
L27:    putfield Field com/season/abilities/clazz/ClassSet levels Ljava/util/Map;
L30:    return
L31:    
        .linenumbertable
            L0 19
            L4 20
            L12 21
            L30 22
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;)V
.end method

.method public list : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassSet classes Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public level : (Lcom/season/abilities/clazz/PlayerClass;)I
    .code stack 4 locals 2
L0:     iconst_1
L1:     aload_0
L2:     getfield Field com/season/abilities/clazz/ClassSet levels Ljava/util/Map;
L5:     aload_1
L6:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L9:     iconst_1
L10:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L13:    invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L18:    checkcast java/lang/Integer
L21:    invokevirtual Method java/lang/Integer intValue ()I
L24:    invokestatic Method java/lang/Math max (II)I
L27:    ireturn
L28:    
        .linenumbertable
            L0 29
        .end linenumbertable
    .end code
.end method

.method public isEmpty : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassSet classes Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L9:     ireturn
L10:    
        .linenumbertable
            L0 33
        .end linenumbertable
    .end code
.end method

.method public hasCustom : (Ljava/lang/String;)Z
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassSet classes Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L9:     aload_0
L10:    aload_1
L11:    invokedynamic [_69]
L16:    invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L21:    ireturn
L22:    
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method public customValue : (Ljava/lang/String;)D
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassSet classes Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L9:     aload_0
L10:    aload_1
L11:    invokedynamic [_79]
L16:    invokeinterface InterfaceMethod java/util/stream/Stream mapToDouble (Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream; 2
L21:    invokeinterface InterfaceMethod java/util/stream/DoubleStream sum ()D 1
L26:    dreturn
L27:    
        .linenumbertable
            L0 42
        .end linenumbertable
    .end code
.end method

.method public effects : ()Ljava/util/List;
    .code stack 3 locals 2
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_1
L8:     aload_0
L9:     getfield Field com/season/abilities/clazz/ClassSet classes Ljava/util/List;
L12:    aload_0
L13:    aload_1
L14:    invokedynamic [_96]
L19:    invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L24:    aload_1
L25:    areturn
L26:    
        .linenumbertable
            L0 46
            L8 47
            L24 48
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;
.end method

.method public with : (Ljava/lang/String;)Lcom/season/abilities/clazz/PlayerClass;
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassSet classes Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L9:     aload_0
L10:    aload_1
L11:    invokedynamic [_104]
L16:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L21:    invokeinterface InterfaceMethod java/util/stream/Stream findFirst ()Ljava/util/Optional; 1
L26:    aconst_null
L27:    invokevirtual Method java/util/Optional orElse (Ljava/lang/Object;)Ljava/lang/Object;
L30:    checkcast com/season/abilities/clazz/PlayerClass
L33:    areturn
L34:    
        .linenumbertable
            L0 53
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$with$3 : (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 4 locals 3
L0:     aload_2
L1:     aload_1
L2:     aload_0
L3:     aload_2
L4:     invokevirtual Method com/season/abilities/clazz/ClassSet level (Lcom/season/abilities/clazz/PlayerClass;)I
L7:     invokevirtual Method com/season/abilities/clazz/PlayerClass hasCustom (Ljava/lang/String;I)Z
L10:    ireturn
L11:    
        .linenumbertable
            L0 53
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$effects$2 : (Ljava/util/List;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 4 locals 3
L0:     aload_1
L1:     aload_2
L2:     aload_0
L3:     aload_2
L4:     invokevirtual Method com/season/abilities/clazz/ClassSet level (Lcom/season/abilities/clazz/PlayerClass;)I
L7:     invokevirtual Method com/season/abilities/clazz/PlayerClass effectsAt (I)Ljava/util/List;
L10:    invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L15:    pop
L16:    return
L17:    
        .linenumbertable
            L0 47
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$customValue$1 : (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;)D
    .code stack 4 locals 3
L0:     aload_2
L1:     aload_1
L2:     aload_0
L3:     aload_2
L4:     invokevirtual Method com/season/abilities/clazz/ClassSet level (Lcom/season/abilities/clazz/PlayerClass;)I
L7:     invokevirtual Method com/season/abilities/clazz/PlayerClass customValue (Ljava/lang/String;I)D
L10:    dreturn
L11:    
        .linenumbertable
            L0 42
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$hasCustom$0 : (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 4 locals 3
L0:     aload_2
L1:     aload_1
L2:     aload_0
L3:     aload_2
L4:     invokevirtual Method com/season/abilities/clazz/ClassSet level (Lcom/season/abilities/clazz/PlayerClass;)I
L7:     invokevirtual Method com/season/abilities/clazz/PlayerClass hasCustom (Ljava/lang/String;I)Z
L10:    ireturn
L11:    
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 3 locals 0
L0:     new com/season/abilities/clazz/ClassSet
L3:     dup
L4:     invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L7:     invokespecial Method com/season/abilities/clazz/ClassSet <init> (Ljava/util/List;)V
L10:    putstatic Field com/season/abilities/clazz/ClassSet EMPTY Lcom/season/abilities/clazz/ClassSet;
L13:    return
L14:    
        .linenumbertable
            L0 10
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassSet.java"
.bootstrapmethods
.innerclasses
    com/season/abilities/clazz/PlayerClass$EffectSpec com/season/abilities/clazz/PlayerClass EffectSpec public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_69] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_178] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test (Lcom/season/abilities/clazz/ClassSet;Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_79] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)D [_185] MethodType (Lcom/season/abilities/clazz/PlayerClass;)D : applyAsDouble (Lcom/season/abilities/clazz/ClassSet;Ljava/lang/String;)Ljava/util/function/ToDoubleFunction;
.const [_96] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_192] MethodType (Lcom/season/abilities/clazz/PlayerClass;)V : accept (Lcom/season/abilities/clazz/ClassSet;Ljava/util/List;)Ljava/util/function/Consumer;
.const [_104] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_197] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test (Lcom/season/abilities/clazz/ClassSet;Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_178] = MethodHandle invokeVirtual Method com/season/abilities/clazz/ClassSet lambda$hasCustom$0 (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;)Z
.const [_185] = MethodHandle invokeVirtual Method com/season/abilities/clazz/ClassSet lambda$customValue$1 (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;)D
.const [_192] = MethodHandle invokeVirtual Method com/season/abilities/clazz/ClassSet lambda$effects$2 (Ljava/util/List;Lcom/season/abilities/clazz/PlayerClass;)V
.const [_197] = MethodHandle invokeVirtual Method com/season/abilities/clazz/ClassSet lambda$with$3 (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;)Z
.end class
