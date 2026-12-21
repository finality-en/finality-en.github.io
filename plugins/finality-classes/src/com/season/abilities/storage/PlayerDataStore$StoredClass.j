.version 65 0
.class public final super com/season/abilities/storage/PlayerDataStore$StoredClass
.super java/lang/Record
.field private final seasonId Ljava/lang/String;
.field private final classId Ljava/lang/String;
.field private final classId2 Ljava/lang/String;
.field private final specialId Ljava/lang/String;
.field private final slots I
.field private final unlocked Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private final levels Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;
.end fieldattributes

.method public <init> : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V
    .code stack 2 locals 8
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/storage/PlayerDataStore$StoredClass seasonId Ljava/lang/String;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/storage/PlayerDataStore$StoredClass classId Ljava/lang/String;
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/storage/PlayerDataStore$StoredClass classId2 Ljava/lang/String;
L19:    aload_0
L20:    aload 4
L22:    putfield Field com/season/abilities/storage/PlayerDataStore$StoredClass specialId Ljava/lang/String;
L25:    aload_0
L26:    iload 5
L28:    putfield Field com/season/abilities/storage/PlayerDataStore$StoredClass slots I
L31:    aload_0
L32:    aload 6
L34:    putfield Field com/season/abilities/storage/PlayerDataStore$StoredClass unlocked Ljava/util/List;
L37:    aload_0
L38:    aload 7
L40:    putfield Field com/season/abilities/storage/PlayerDataStore$StoredClass levels Ljava/util/Map;
L43:    return
L44:    
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
    .methodparameters
        seasonId
        classId
        classId2
        specialId
        slots
        unlocked
        levels
    .end methodparameters
    .signature (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List<Ljava/lang/String;>;Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;)V
.end method

.method public isEmpty : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/storage/PlayerDataStore$StoredClass classId Ljava/lang/String;
L4:     ifnonnull L49
L7:     aload_0
L8:     getfield Field com/season/abilities/storage/PlayerDataStore$StoredClass classId2 Ljava/lang/String;
L11:    ifnonnull L49
L14:    aload_0
L15:    getfield Field [_8] specialId Ljava/lang/String;
L18:    ifnonnull L49
L21:    aload_0
L22:    getfield Field [_8] unlocked Ljava/util/List;
L25:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L30:    ifeq L49
L33:    aload_0
L34:    getfield Field [_8] levels Ljava/util/Map;
L37:    invokeinterface InterfaceMethod java/util/Map isEmpty ()Z 1
L42:    ifeq L49
L45:    iconst_1
L46:    goto L50

        .stack same
L49:    iconst_0

        .stack stack_1 Integer
L50:    ireturn
L51:    
        .linenumbertable
            L0 165
        .end linenumbertable
    .end code
.end method

.method public level : (Ljava/lang/String;)I
    .code stack 4 locals 2
L0:     aload_1
L1:     ifnonnull L8
L4:     iconst_1
L5:     goto L38

        .stack same
L8:     iconst_1
L9:     aload_0
L10:    getfield Field [_8] levels Ljava/util/Map;
L13:    aload_1
L14:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L17:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L20:    iconst_1
L21:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L24:    invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L29:    checkcast java/lang/Integer
L32:    invokevirtual Method java/lang/Integer intValue ()I
L35:    invokestatic Method java/lang/Math max (II)I

        .stack stack_1 Integer
L38:    ireturn
L39:    
        .linenumbertable
            L0 170
        .end linenumbertable
    .end code
.end method

.method public withLevel : (Ljava/lang/String;I)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
    .code stack 9 locals 4
L0:     new java/util/HashMap
L3:     dup
L4:     aload_0
L5:     getfield Field [_8] levels Ljava/util/Map;
L8:     invokespecial Method java/util/HashMap <init> (Ljava/util/Map;)V
L11:    astore_3
L12:    iload_2
L13:    iconst_1
L14:    if_icmpgt L34
L17:    aload_3
L18:    aload_1
L19:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L22:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L25:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L30:    pop
L31:    goto L52

        .stack append Object java/util/Map
L34:    aload_3
L35:    aload_1
L36:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L39:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L42:    iload_2
L43:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L46:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L51:    pop

        .stack same
L52:    new [_8]
L55:    dup
L56:    aload_0
L57:    getfield Field [_8] seasonId Ljava/lang/String;
L60:    aload_0
L61:    getfield Field [_8] classId Ljava/lang/String;
L64:    aload_0
L65:    getfield Field [_8] classId2 Ljava/lang/String;
L68:    aload_0
L69:    getfield Field [_8] specialId Ljava/lang/String;
L72:    aload_0
L73:    getfield Field [_8] slots I
L76:    aload_0
L77:    getfield Field [_8] unlocked Ljava/util/List;
L80:    aload_3
L81:    invokestatic InterfaceMethod java/util/Map copyOf (Ljava/util/Map;)Ljava/util/Map;
L84:    invokespecial Method [_8] <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V
L87:    areturn
L88:    
        .linenumbertable
            L0 174
            L12 175
            L17 176
            L34 178
            L52 180
        .end linenumbertable
    .end code
.end method

.method public withClass : (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
    .code stack 9 locals 2
L0:     new [_8]
L3:     dup
L4:     aload_0
L5:     getfield Field [_8] seasonId Ljava/lang/String;
L8:     aload_1
L9:     invokestatic Method com/season/abilities/storage/PlayerDataStore lower (Ljava/lang/String;)Ljava/lang/String;
L12:    aload_0
L13:    getfield Field [_8] classId2 Ljava/lang/String;
L16:    aload_0
L17:    getfield Field [_8] specialId Ljava/lang/String;
L20:    aload_0
L21:    getfield Field [_8] slots I
L24:    aload_0
L25:    getfield Field [_8] unlocked Ljava/util/List;
L28:    aload_0
L29:    getfield Field [_8] levels Ljava/util/Map;
L32:    invokespecial Method [_8] <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V
L35:    areturn
L36:    
        .linenumbertable
            L0 184
        .end linenumbertable
    .end code
.end method

.method public withClass2 : (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
    .code stack 9 locals 2
L0:     new [_8]
L3:     dup
L4:     aload_0
L5:     getfield Field [_8] seasonId Ljava/lang/String;
L8:     aload_0
L9:     getfield Field [_8] classId Ljava/lang/String;
L12:    aload_1
L13:    invokestatic Method com/season/abilities/storage/PlayerDataStore lower (Ljava/lang/String;)Ljava/lang/String;
L16:    aload_0
L17:    getfield Field [_8] specialId Ljava/lang/String;
L20:    aload_0
L21:    getfield Field [_8] slots I
L24:    aload_0
L25:    getfield Field [_8] unlocked Ljava/util/List;
L28:    aload_0
L29:    getfield Field [_8] levels Ljava/util/Map;
L32:    invokespecial Method [_8] <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V
L35:    areturn
L36:    
        .linenumbertable
            L0 188
        .end linenumbertable
    .end code
.end method

.method public withSpecial : (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
    .code stack 9 locals 2
L0:     new [_8]
L3:     dup
L4:     aload_0
L5:     getfield Field [_8] seasonId Ljava/lang/String;
L8:     aload_0
L9:     getfield Field [_8] classId Ljava/lang/String;
L12:    aload_0
L13:    getfield Field [_8] classId2 Ljava/lang/String;
L16:    aload_1
L17:    invokestatic Method com/season/abilities/storage/PlayerDataStore lower (Ljava/lang/String;)Ljava/lang/String;
L20:    aload_0
L21:    getfield Field [_8] slots I
L24:    aload_0
L25:    getfield Field [_8] unlocked Ljava/util/List;
L28:    aload_0
L29:    getfield Field [_8] levels Ljava/util/Map;
L32:    invokespecial Method [_8] <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V
L35:    areturn
L36:    
        .linenumbertable
            L0 192
        .end linenumbertable
    .end code
.end method

.method public withSlots : (I)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
    .code stack 9 locals 2
L0:     new [_8]
L3:     dup
L4:     aload_0
L5:     getfield Field [_8] seasonId Ljava/lang/String;
L8:     aload_0
L9:     getfield Field [_8] classId Ljava/lang/String;
L12:    aload_0
L13:    getfield Field [_8] classId2 Ljava/lang/String;
L16:    aload_0
L17:    getfield Field [_8] specialId Ljava/lang/String;
L20:    iconst_1
L21:    iload_1
L22:    invokestatic Method java/lang/Math max (II)I
L25:    aload_0
L26:    getfield Field [_8] unlocked Ljava/util/List;
L29:    aload_0
L30:    getfield Field [_8] levels Ljava/util/Map;
L33:    invokespecial Method [_8] <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V
L36:    areturn
L37:    
        .linenumbertable
            L0 196
        .end linenumbertable
    .end code
.end method

.method public hasUnlocked : (Ljava/lang/String;)Z
    .code stack 3 locals 2
L0:     aload_1
L1:     ifnull L27
L4:     aload_0
L5:     getfield Field [_8] unlocked Ljava/util/List;
L8:     aload_1
L9:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L12:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L15:    invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L20:    ifeq L27
L23:    iconst_1
L24:    goto L28

        .stack same
L27:    iconst_0

        .stack stack_1 Integer
L28:    ireturn
L29:    
        .linenumbertable
            L0 200
        .end linenumbertable
    .end code
.end method

.method public withUnlocked : (Ljava/lang/String;Z)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
    .code stack 9 locals 5
L0:     new java/util/ArrayList
L3:     dup
L4:     aload_0
L5:     getfield Field [_8] unlocked Ljava/util/List;
L8:     invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L11:    astore_3
L12:    aload_1
L13:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L16:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L19:    astore 4
L21:    aload_3
L22:    aload 4
L24:    invokeinterface InterfaceMethod java/util/List remove (Ljava/lang/Object;)Z 2
L29:    pop
L30:    iload_2
L31:    ifeq L43
L34:    aload_3
L35:    aload 4
L37:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L42:    pop

        .stack append Object java/util/List Object java/lang/String
L43:    new [_8]
L46:    dup
L47:    aload_0
L48:    getfield Field [_8] seasonId Ljava/lang/String;
L51:    aload_0
L52:    getfield Field [_8] classId Ljava/lang/String;
L55:    aload_0
L56:    getfield Field [_8] classId2 Ljava/lang/String;
L59:    aload_0
L60:    getfield Field [_8] specialId Ljava/lang/String;
L63:    aload_0
L64:    getfield Field [_8] slots I
L67:    aload_3
L68:    invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L71:    aload_0
L72:    getfield Field [_8] levels Ljava/util/Map;
L75:    invokespecial Method [_8] <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V
L78:    areturn
L79:    
        .linenumbertable
            L0 204
            L12 205
            L21 206
            L30 207
            L34 208
            L43 210
        .end linenumbertable
    .end code
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_117]
L6:     areturn
L7:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
.end method

.method public final hashCode : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_121]
L6:     ireturn
L7:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
.end method

.method public final equals : (Ljava/lang/Object;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokedynamic [_125]
L7:     ireturn
L8:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
.end method

.method public seasonId : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field [_8] seasonId Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
.end method

.method public classId : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field [_8] classId Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
.end method

.method public classId2 : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field [_8] classId2 Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
.end method

.method public specialId : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field [_8] specialId Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
.end method

.method public slots : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field [_8] slots I
L4:     ireturn
L5:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
.end method

.method public unlocked : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field [_8] unlocked Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public levels : ()Ljava/util/Map;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field [_8] levels Ljava/util/Map;
L4:     areturn
L5:     
        .linenumbertable
            L0 162
        .end linenumbertable
    .end code
    .signature ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;
.end method
.sourcefile "PlayerDataStore.java"
.nesthost com/season/abilities/storage/PlayerDataStore
.record
    seasonId Ljava/lang/String;
    classId Ljava/lang/String;
    classId2 Ljava/lang/String;
    specialId Ljava/lang/String;
    slots I
    unlocked Ljava/util/List;     .attributes
        .signature Ljava/util/List<Ljava/lang/String;>;
    .end attributes
    levels Ljava/util/Map;     .attributes
        .signature Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;
    .end attributes
.end record
.bootstrapmethods
.innerclasses
    [_8] com/season/abilities/storage/PlayerDataStore StoredClass public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_8] = Class [_10]
.const [_10] = Utf8 com/season/abilities/storage/PlayerDataStore$StoredClass
.const [_117] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class [_10] String seasonId;classId;classId2;specialId;slots;unlocked;levels [_163] [_164] [_165] [_166] [_167] [_168] [_169] : toString (Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)Ljava/lang/String;
.const [_121] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class [_10] String seasonId;classId;classId2;specialId;slots;unlocked;levels [_163] [_164] [_165] [_166] [_167] [_168] [_169] : hashCode (Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)I
.const [_125] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class [_10] String seasonId;classId;classId2;specialId;slots;unlocked;levels [_163] [_164] [_165] [_166] [_167] [_168] [_169] : equals (Lcom/season/abilities/storage/PlayerDataStore$StoredClass;Ljava/lang/Object;)Z
.const [_163] = MethodHandle getField Field [_8] seasonId Ljava/lang/String;
.const [_164] = MethodHandle getField Field [_8] classId Ljava/lang/String;
.const [_165] = MethodHandle getField Field [_8] classId2 Ljava/lang/String;
.const [_166] = MethodHandle getField Field [_8] specialId Ljava/lang/String;
.const [_167] = MethodHandle getField Field [_8] slots I
.const [_168] = MethodHandle getField Field [_8] unlocked Ljava/util/List;
.const [_169] = MethodHandle getField Field [_8] levels Ljava/util/Map;
.end class
