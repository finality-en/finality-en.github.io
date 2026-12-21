.version 65 0
.class public final super com/season/abilities/clazz/ClassManager
.super java/lang/Object
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final dataStore Lcom/season/abilities/storage/PlayerDataStore;
.field private final registry Lcom/season/abilities/clazz/ClassRegistry;
.field private effectService Lcom/season/abilities/ability/ClassEffectService;
.field private menu Lcom/season/abilities/menu/ClassMenu;
.field private bypass Lcom/season/abilities/ability/BypassService;
.field private static final MESSAGE_DEFAULTS Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
.end fieldattributes
.field private final specialChanged Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;
.end fieldattributes

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/storage/PlayerDataStore;Lcom/season/abilities/clazz/ClassRegistry;)V
    .code stack 3 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/HashMap
L8:     dup
L9:     invokespecial Method java/util/HashMap <init> ()V
L12:    putfield Field com/season/abilities/clazz/ClassManager specialChanged Ljava/util/Map;
L15:    aload_0
L16:    aload_1
L17:    putfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    aload_0
L21:    aload_2
L22:    putfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L25:    aload_0
L26:    aload_3
L27:    putfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L30:    return
L31:    
        .linenumbertable
            L0 35
            L4 381
            L15 36
            L20 37
            L25 38
            L30 39
        .end linenumbertable
    .end code
.end method

.method public setEffectService : (Lcom/season/abilities/ability/ClassEffectService;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L5:     return
L6:     
        .linenumbertable
            L0 42
            L5 43
        .end linenumbertable
    .end code
.end method

.method public setMenu : (Lcom/season/abilities/menu/ClassMenu;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L5:     return
L6:     
        .linenumbertable
            L0 46
            L5 47
        .end linenumbertable
    .end code
.end method

.method public getRegistry : ()Lcom/season/abilities/clazz/ClassRegistry;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L4:     areturn
L5:     
        .linenumbertable
            L0 50
        .end linenumbertable
    .end code
.end method

.method public getSeasonId : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "season-id"
L9:     ldc "season-1"
L11:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L14:    areturn
L15:    
        .linenumbertable
            L0 56
        .end linenumbertable
    .end code
.end method

.method public getSeasonName : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "season-name"
L9:     aload_0
L10:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L13:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L16:    areturn
L17:    
        .linenumbertable
            L0 61
        .end linenumbertable
    .end code
.end method

.method public setSeasonName : (Ljava/lang/String;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "season-name"
L9:     aload_1
L10:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L13:    aload_0
L14:    getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L17:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V
L20:    return
L21:    
        .linenumbertable
            L0 65
            L13 66
            L20 67
        .end linenumbertable
    .end code
.end method

.method public setSeasonId : (Ljava/lang/String;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "season-id"
L9:     aload_1
L10:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L13:    aload_0
L14:    getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L17:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V
L20:    return
L21:    
        .linenumbertable
            L0 70
            L13 71
            L20 72
        .end linenumbertable
    .end code
.end method

.method private record : (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L4:     aload_1
L5:     aload_0
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L9:     invokevirtual Method com/season/abilities/storage/PlayerDataStore current (Ljava/util/UUID;Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L12:    areturn
L13:    
        .linenumbertable
            L0 77
        .end linenumbertable
    .end code
.end method

.method public getClass : (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L7:     invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Ljava/util/UUID;)Ljava/util/Optional;
L10:    areturn
L11:    
        .linenumbertable
            L0 82
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public getClass : (Ljava/util/UUID;)Ljava/util/Optional;
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L4:     aload_0
L5:     aload_1
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L9:     invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass classId ()Ljava/lang/String;
L12:    invokevirtual Method com/season/abilities/clazz/ClassRegistry byId (Ljava/lang/String;)Ljava/util/Optional;
L15:    areturn
L16:    
        .linenumbertable
            L0 86
        .end linenumbertable
    .end code
    .signature (Ljava/util/UUID;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public getDefaults : (Ljava/util/UUID;)Ljava/util/List;
    .code stack 3 locals 4
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L5:     astore_2
L6:     new java/util/ArrayList
L9:     dup
L10:    invokespecial Method java/util/ArrayList <init> ()V
L13:    astore_3
L14:    aload_0
L15:    getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L18:    aload_2
L19:    invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass classId ()Ljava/lang/String;
L22:    invokevirtual Method com/season/abilities/clazz/ClassRegistry byId (Ljava/lang/String;)Ljava/util/Optional;
L25:    aload_3
L26:    dup
L27:    invokestatic Method java/util/Objects requireNonNull (Ljava/lang/Object;)Ljava/lang/Object;
L30:    pop
L31:    invokedynamic [_105]
L36:    invokevirtual Method java/util/Optional ifPresent (Ljava/util/function/Consumer;)V
L39:    aload_0
L40:    getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L43:    aload_2
L44:    invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass classId2 ()Ljava/lang/String;
L47:    invokevirtual Method com/season/abilities/clazz/ClassRegistry byId (Ljava/lang/String;)Ljava/util/Optional;
L50:    aload_3
L51:    invokedynamic [_118]
L56:    invokevirtual Method java/util/Optional ifPresent (Ljava/util/function/Consumer;)V
L59:    aload_3
L60:    areturn
L61:    
        .linenumbertable
            L0 91
            L6 92
            L14 93
            L39 94
            L59 99
        .end linenumbertable
    .end code
    .signature (Ljava/util/UUID;)Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public getSpecial : (Ljava/util/UUID;)Ljava/util/Optional;
    .code stack 3 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L4:     aload_0
L5:     aload_1
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L9:     invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass specialId ()Ljava/lang/String;
L12:    invokevirtual Method com/season/abilities/clazz/ClassRegistry byId (Ljava/lang/String;)Ljava/util/Optional;
L15:    areturn
L16:    
        .linenumbertable
            L0 103
        .end linenumbertable
    .end code
    .signature (Ljava/util/UUID;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public getAllClasses : (Ljava/util/UUID;)Ljava/util/List;
    .code stack 4 locals 3
L0:     new java/util/ArrayList
L3:     dup
L4:     aload_0
L5:     aload_1
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager getDefaults (Ljava/util/UUID;)Ljava/util/List;
L9:     invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L12:    astore_2
L13:    aload_0
L14:    aload_1
L15:    invokevirtual Method com/season/abilities/clazz/ClassManager getSpecial (Ljava/util/UUID;)Ljava/util/Optional;
L18:    aload_2
L19:    dup
L20:    invokestatic Method java/util/Objects requireNonNull (Ljava/lang/Object;)Ljava/lang/Object;
L23:    pop
L24:    invokedynamic [_105]
L29:    invokevirtual Method java/util/Optional ifPresent (Ljava/util/function/Consumer;)V
L32:    aload_2
L33:    areturn
L34:    
        .linenumbertable
            L0 108
            L13 109
            L32 110
        .end linenumbertable
    .end code
    .signature (Ljava/util/UUID;)Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public classSet : (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
    .code stack 5 locals 2
L0:     new com/season/abilities/clazz/ClassSet
L3:     dup
L4:     aload_0
L5:     aload_1
L6:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L11:    invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L14:    aload_0
L15:    aload_1
L16:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L21:    invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L24:    invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass levels ()Ljava/util/Map;
L27:    invokespecial Method com/season/abilities/clazz/ClassSet <init> (Ljava/util/List;Ljava/util/Map;)V
L30:    areturn
L31:    
        .linenumbertable
            L0 114
        .end linenumbertable
    .end code
.end method

.method public getLevel : (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)I
    .code stack 3 locals 3
L0:     aload_2
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass maxLevel ()I
L4:     aload_0
L5:     aload_1
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L9:     aload_2
L10:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L13:    invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass level (Ljava/lang/String;)I
L16:    invokestatic Method java/lang/Math min (II)I
L19:    ireturn
L20:    
        .linenumbertable
            L0 119
        .end linenumbertable
    .end code
.end method

.method public setLevel : (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;I)V
    .code stack 7 locals 4
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L4:     aload_1
L5:     aload_0
L6:     aload_1
L7:     invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L10:    aload_2
L11:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L14:    iconst_1
L15:    aload_2
L16:    invokevirtual Method com/season/abilities/clazz/PlayerClass maxLevel ()I
L19:    iload_3
L20:    invokestatic Method java/lang/Math min (II)I
L23:    invokestatic Method java/lang/Math max (II)I
L26:    invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass withLevel (Ljava/lang/String;I)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L29:    invokevirtual Method com/season/abilities/storage/PlayerDataStore put (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
L32:    return
L33:    
        .linenumbertable
            L0 123
            L32 124
        .end linenumbertable
    .end code
.end method

.method public hasClass : (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 2 locals 3
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L5:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L10:    aload_2
L11:    invokedynamic [_180]
L16:    invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L21:    ireturn
L22:    
        .linenumbertable
            L0 127
        .end linenumbertable
    .end code
.end method

.method public hasChosenClass : (Lorg/bukkit/entity/Player;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
L5:     invokevirtual Method java/util/Optional isPresent ()Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 132
        .end linenumbertable
    .end code
.end method

.method public defaultSlots : (Ljava/util/UUID;)I
    .code stack 4 locals 2
L0:     iconst_1
L1:     iconst_2
L2:     aload_0
L3:     aload_1
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L7:     invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass slots ()I
L10:    invokestatic Method java/lang/Math min (II)I
L13:    invokestatic Method java/lang/Math max (II)I
L16:    ireturn
L17:    
        .linenumbertable
            L0 137
        .end linenumbertable
    .end code
.end method

.method public selectedCount : (Ljava/util/UUID;)I
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L5:     invokeinterface InterfaceMethod java/util/List size ()I 1
L10:    ireturn
L11:    
        .linenumbertable
            L0 142
        .end linenumbertable
    .end code
.end method

.method public totalSlots : (Ljava/util/UUID;)I
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager defaultSlots (Ljava/util/UUID;)I
L5:     iconst_1
L6:     iadd
L7:     ireturn
L8:     
        .linenumbertable
            L0 146
        .end linenumbertable
    .end code
.end method

.method public hasFreeDefaultSlot : (Ljava/util/UUID;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Ljava/util/UUID;)Ljava/util/Optional;
L5:     invokevirtual Method java/util/Optional isPresent ()Z
L8:     ifeq L38
L11:    aload_0
L12:    aload_1
L13:    invokevirtual Method com/season/abilities/clazz/ClassManager defaultSlots (Ljava/util/UUID;)I
L16:    iconst_2
L17:    if_icmplt L38
L20:    aload_0
L21:    aload_1
L22:    invokevirtual Method com/season/abilities/clazz/ClassManager getDefaults (Ljava/util/UUID;)Ljava/util/List;
L25:    invokeinterface InterfaceMethod java/util/List size ()I 1
L30:    iconst_2
L31:    if_icmpge L38
L34:    iconst_1
L35:    goto L39

        .stack same
L38:    iconst_0

        .stack stack_1 Integer
L39:    ireturn
L40:    
        .linenumbertable
            L0 151
        .end linenumbertable
    .end code
.end method

.method public counts : ()Ljava/util/Map;
    .code stack 4 locals 6
L0:     new java/util/HashMap
L3:     dup
L4:     invokespecial Method java/util/HashMap <init> ()V
L7:     astore_1
L8:     aload_0
L9:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L12:    invokevirtual Method com/season/abilities/storage/PlayerDataStore all ()Ljava/util/Map;
L15:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L20:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L25:    astore_2

        .stack append Object java/util/Map Object java/util/Iterator
L26:    aload_2
L27:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L32:    ifeq L136
L35:    aload_2
L36:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L41:    checkcast java/util/Map$Entry
L44:    astore_3
L45:    aload_3
L46:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L51:    checkcast com/season/abilities/storage/PlayerDataStore$StoredClass
L54:    invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass seasonId ()Ljava/lang/String;
L57:    aload_0
L58:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L61:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L64:    ifeq L133
L67:    aload_0
L68:    aload_3
L69:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L74:    checkcast java/util/UUID
L77:    invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L80:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L85:    astore 4

        .stack append Object java/util/Map$Entry Object java/util/Iterator
L87:    aload 4
L89:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L94:    ifeq L133
L97:    aload 4
L99:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L104:   checkcast com/season/abilities/clazz/PlayerClass
L107:   astore 5
L109:   aload_1
L110:   aload 5
L112:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L115:   iconst_1
L116:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L119:   invokedynamic [_257]
L124:   invokeinterface InterfaceMethod java/util/Map merge (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object; 4
L129:   pop
L130:   goto L87

        .stack chop 2
L133:   goto L26

        .stack chop 1
L136:   aload_1
L137:   areturn
L138:   
        .linenumbertable
            L0 156
            L8 157
            L45 158
            L67 159
            L109 160
            L130 161
            L133 163
            L136 164
        .end linenumbertable
    .end code
    .signature ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;
.end method

.method public count : (Lcom/season/abilities/clazz/PlayerClass;)I
    .code stack 3 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/ClassManager counts ()Ljava/util/Map;
L4:     aload_1
L5:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L8:     iconst_0
L9:     invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L12:    invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L17:    checkcast java/lang/Integer
L20:    invokevirtual Method java/lang/Integer intValue ()I
L23:    ireturn
L24:    
        .linenumbertable
            L0 168
        .end linenumbertable
    .end code
.end method

.method public playersWith : (Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/List;
    .code stack 3 locals 5
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_2
L8:     aload_0
L9:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L12:    invokevirtual Method com/season/abilities/storage/PlayerDataStore all ()Ljava/util/Map;
L15:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L20:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L25:    astore_3

        .stack append Object java/util/List Object java/util/Iterator
L26:    aload_3
L27:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L32:    ifeq L107
L35:    aload_3
L36:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L41:    checkcast java/util/Map$Entry
L44:    astore 4
L46:    aload 4
L48:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L53:    checkcast [_86]
L56:    invokevirtual Method [_86] seasonId ()Ljava/lang/String;
L59:    aload_0
L60:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L63:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L66:    ifeq L104
L69:    aload_0
L70:    aload 4
L72:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L77:    checkcast java/util/UUID
L80:    aload_1
L81:    invokevirtual Method com/season/abilities/clazz/ClassManager hasClass (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
L84:    ifeq L104
L87:    aload_2
L88:    aload 4
L90:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L95:    checkcast java/util/UUID
L98:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L103:   pop

        .stack same_extended
L104:   goto L26

        .stack chop 1
L107:   aload_2
L108:   areturn
L109:   
        .linenumbertable
            L0 173
            L8 174
            L46 175
            L87 176
            L104 178
            L107 179
        .end linenumbertable
    .end code
    .signature (Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/List<Ljava/util/UUID;>;
.end method

.method public playersWithAnyClass : ()Ljava/util/List;
    .code stack 2 locals 4
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_1
L8:     aload_0
L9:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L12:    invokevirtual Method com/season/abilities/storage/PlayerDataStore all ()Ljava/util/Map;
L15:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L20:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L25:    astore_2

        .stack append Object java/util/List Object java/util/Iterator
L26:    aload_2
L27:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L32:    ifeq L107
L35:    aload_2
L36:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L41:    checkcast java/util/Map$Entry
L44:    astore_3
L45:    aload_3
L46:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L51:    checkcast [_86]
L54:    invokevirtual Method [_86] seasonId ()Ljava/lang/String;
L57:    aload_0
L58:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L61:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L64:    ifeq L104
L67:    aload_0
L68:    aload_3
L69:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L74:    checkcast java/util/UUID
L77:    invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L80:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L85:    ifne L104
L88:    aload_1
L89:    aload_3
L90:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L95:    checkcast java/util/UUID
L98:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L103:   pop

        .stack same_extended
L104:   goto L26

        .stack chop 1
L107:   aload_1
L108:   areturn
L109:   
        .linenumbertable
            L0 184
            L8 185
            L45 186
            L88 187
            L104 189
            L107 190
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/util/UUID;>;
.end method

.method public onlineCount : (Lcom/season/abilities/clazz/PlayerClass;)I
    .code stack 3 locals 5
L0:     iconst_0
L1:     istore_2
L2:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L5:     invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L10:    astore_3

        .stack append Integer Object java/util/Iterator
L11:    aload_3
L12:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L17:    ifeq L52
L20:    aload_3
L21:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L26:    checkcast org/bukkit/entity/Player
L29:    astore 4
L31:    aload_0
L32:    aload 4
L34:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L39:    aload_1
L40:    invokevirtual Method com/season/abilities/clazz/ClassManager hasClass (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
L43:    ifeq L49
L46:    iinc 2 1

        .stack same
L49:    goto L11

        .stack chop 1
L52:    iload_2
L53:    ireturn
L54:    
        .linenumbertable
            L0 195
            L2 196
            L31 197
            L46 198
            L49 200
            L52 201
        .end linenumbertable
    .end code
.end method

.method public putCounts : (Ljava/util/Map;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 4 locals 3
L0:     aload_1
L1:     ldc_w "players"
L4:     aload_0
L5:     aload_2
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager count (Lcom/season/abilities/clazz/PlayerClass;)I
L9:     invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L12:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L17:    pop
L18:    aload_1
L19:    ldc_w "online"
L22:    aload_0
L23:    aload_2
L24:    invokevirtual Method com/season/abilities/clazz/ClassManager onlineCount (Lcom/season/abilities/clazz/PlayerClass;)I
L27:    invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L30:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L35:    pop
L36:    aload_1
L37:    ldc_w "max"
L40:    aload_2
L41:    invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L44:    ifle L57
L47:    aload_2
L48:    invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L51:    invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L54:    goto L60

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/Map Object com/season/abilities/clazz/PlayerClass
            stack Object java/util/Map Object java/lang/String
        .end stack
L57:    ldc_w "\u221E"

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/Map Object com/season/abilities/clazz/PlayerClass
            stack Object java/util/Map Object java/lang/String Object java/lang/String
        .end stack
L60:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L65:    pop
L66:    aload_1
L67:    ldc_w "limit"
L70:    aload_2
L71:    invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L74:    ifle L89
L77:    aload_2
L78:    invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L81:    invokedynamic [_318]
L86:    goto L92

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/Map Object com/season/abilities/clazz/PlayerClass
            stack Object java/util/Map Object java/lang/String
        .end stack
L89:    ldc_w ""

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/Map Object com/season/abilities/clazz/PlayerClass
            stack Object java/util/Map Object java/lang/String Object java/lang/String
        .end stack
L92:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L97:    pop
L98:    return
L99:    
        .linenumbertable
            L0 206
            L18 207
            L36 208
            L66 209
            L98 210
        .end linenumbertable
    .end code
    .signature (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;Lcom/season/abilities/clazz/PlayerClass;)V
.end method

.method public isLockedFor : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager bypass Lcom/season/abilities/ability/BypassService;
L4:     ifnull L20
L7:     aload_0
L8:     getfield Field com/season/abilities/clazz/ClassManager bypass Lcom/season/abilities/ability/BypassService;
L11:    aload_1
L12:    invokevirtual Method com/season/abilities/ability/BypassService isBypassed (Lorg/bukkit/entity/Player;)Z
L15:    ifeq L20
L18:    iconst_0
L19:    ireturn

        .stack same
L20:    aload_2
L21:    invokevirtual Method com/season/abilities/clazz/PlayerClass isLocked ()Z
L24:    ifeq L64
L27:    aload_1
L28:    aload_2
L29:    invokevirtual Method com/season/abilities/clazz/PlayerClass getUnlockPermission ()Ljava/lang/String;
L32:    invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L37:    ifne L64
L40:    aload_0
L41:    aload_1
L42:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L47:    invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L50:    aload_2
L51:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L54:    invokevirtual Method [_86] hasUnlocked (Ljava/lang/String;)Z
L57:    ifne L64
L60:    iconst_1
L61:    goto L65

        .stack same
L64:    iconst_0

        .stack stack_1 Integer
L65:    ireturn
L66:    
        .linenumbertable
            L0 214
            L18 215
            L20 217
            L42 218
            L65 217
        .end linenumbertable
    .end code
.end method

.method public hasSeasonUnlock : (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 2 locals 3
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager record (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L5:     aload_2
L6:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L9:     invokevirtual Method [_86] hasUnlocked (Ljava/lang/String;)Z
L12:    ireturn
L13:    
        .linenumbertable
            L0 223
        .end linenumbertable
    .end code
.end method

.method public setSeasonUnlock : (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;Z)V
    .code stack 3 locals 7
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager record [_84]
L5:     aload_2
L6:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L9:     iload_3
L10:    invokevirtual Method [_86] withUnlocked (Ljava/lang/String;Z)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L13:    astore 4
L15:    iload_3
L16:    ifne L79
L19:    aload_2
L20:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L23:    aload 4
L25:    invokevirtual Method [_86] specialId ()Ljava/lang/String;
L28:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L31:    ifeq L79
L34:    aload_1
L35:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L38:    astore 5
L40:    aload 5
L42:    ifnull L63
L45:    aload 5
L47:    aload_2
L48:    invokevirtual Method com/season/abilities/clazz/PlayerClass getUnlockPermission ()Ljava/lang/String;
L51:    invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L56:    ifeq L63
L59:    iconst_1
L60:    goto L64

        .stack append Object [_86] Object org/bukkit/entity/Player
L63:    iconst_0

        .stack stack_1 Integer
L64:    istore 6
L66:    iload 6
L68:    ifne L79
L71:    aload 4
L73:    aconst_null
L74:    invokevirtual Method [_86] withSpecial (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L77:    astore 4

        .stack chop 1
L79:    aload_0
L80:    getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L83:    aload_1
L84:    aload 4
L86:    invokevirtual Method com/season/abilities/storage/PlayerDataStore put (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
L89:    aload_1
L90:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L93:    astore 5
L95:    aload 5
L97:    ifnull L120
L100:   aload_0
L101:   aload 5
L103:   invokevirtual Method com/season/abilities/clazz/ClassManager afterChange (Lorg/bukkit/entity/Player;)V
L106:   aload_0
L107:   getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L110:   ifnull L120
L113:   aload_0
L114:   getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L117:   invokevirtual Method com/season/abilities/menu/ClassMenu refreshOpen ()V

        .stack append Object org/bukkit/entity/Player
L120:   return
L121:   
        .linenumbertable
            L0 228
            L15 229
            L34 230
            L40 231
            L66 232
            L71 233
            L79 236
            L89 237
            L95 238
            L100 239
            L106 240
            L113 241
            L120 244
        .end linenumbertable
    .end code
.end method

.method public setBypass : (Lcom/season/abilities/ability/BypassService;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/clazz/ClassManager bypass Lcom/season/abilities/ability/BypassService;
L5:     return
L6:     
        .linenumbertable
            L0 249
            L5 250
        .end linenumbertable
    .end code
.end method

.method public availability : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Lcom/season/abilities/clazz/ClassManager$Availability;
    .code stack 3 locals 3
L0:     aload_2
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass isEnabled ()Z
L4:     ifne L11
L7:     getstatic Field com/season/abilities/clazz/ClassManager$Availability DISABLED Lcom/season/abilities/clazz/ClassManager$Availability;
L10:    areturn

        .stack same
L11:    aload_2
L12:    invokevirtual Method com/season/abilities/clazz/PlayerClass getPermission ()Ljava/lang/String;
L15:    invokevirtual Method java/lang/String isEmpty ()Z
L18:    ifne L38
L21:    aload_1
L22:    aload_2
L23:    invokevirtual Method com/season/abilities/clazz/PlayerClass getPermission ()Ljava/lang/String;
L26:    invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L31:    ifne L38
L34:    getstatic Field com/season/abilities/clazz/ClassManager$Availability NO_PERMISSION Lcom/season/abilities/clazz/ClassManager$Availability;
L37:    areturn

        .stack same
L38:    aload_0
L39:    aload_1
L40:    aload_2
L41:    invokevirtual Method com/season/abilities/clazz/ClassManager isLockedFor (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L44:    ifeq L51
L47:    getstatic Field com/season/abilities/clazz/ClassManager$Availability LOCKED Lcom/season/abilities/clazz/ClassManager$Availability;
L50:    areturn

        .stack same
L51:    aload_2
L52:    invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L55:    ifle L74
L58:    aload_0
L59:    aload_2
L60:    invokevirtual Method com/season/abilities/clazz/ClassManager count (Lcom/season/abilities/clazz/PlayerClass;)I
L63:    aload_2
L64:    invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L67:    if_icmplt L74
L70:    getstatic Field com/season/abilities/clazz/ClassManager$Availability FULL Lcom/season/abilities/clazz/ClassManager$Availability;
L73:    areturn

        .stack same
L74:    getstatic Field com/season/abilities/clazz/ClassManager$Availability AVAILABLE Lcom/season/abilities/clazz/ClassManager$Availability;
L77:    areturn
L78:    
        .linenumbertable
            L0 253
            L7 254
            L11 256
            L34 257
            L38 259
            L47 260
            L51 262
            L70 263
            L74 265
        .end linenumbertable
    .end code
.end method

.method public placeholders : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
    .code stack 5 locals 4
L0:     new java/util/LinkedHashMap
L3:     dup
L4:     invokespecial Method java/util/LinkedHashMap <init> ()V
L7:     astore_3
L8:     aload_3
L9:     ldc_w "prefix"
L12:    aload_0
L13:    getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L16:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L19:    ldc_w "messages.prefix"
L22:    ldc_w ""
L25:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L28:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L33:    pop
L34:    aload_3
L35:    ldc_w "season"
L38:    aload_0
L39:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L42:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L47:    pop
L48:    aload_1
L49:    ifnull L79
L52:    aload_3
L53:    ldc_w "player"
L56:    aload_1
L57:    invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L62:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L67:    pop
L68:    aload_0
L69:    aload_3
L70:    aload_1
L71:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L76:    invokevirtual Method com/season/abilities/clazz/ClassManager putPlayerClasses (Ljava/util/Map;Ljava/util/UUID;)V

        .stack append Object java/util/Map
L79:    aload_2
L80:    ifnull L131
L83:    aload_3
L84:    ldc_w "class"
L87:    aload_2
L88:    invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L91:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L96:    pop
L97:    aload_3
L98:    ldc_w "class_plain"
L101:   aload_2
L102:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L105:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L110:   pop
L111:   aload_3
L112:   ldc_w "effects"
L115:   aload_2
L116:   invokevirtual Method com/season/abilities/clazz/PlayerClass getEffectLabel ()Ljava/lang/String;
L119:   invokeinterface InterfaceMethod java/util/Map put [_271] 3
L124:   pop
L125:   aload_0
L126:   aload_3
L127:   aload_2
L128:   invokevirtual Method com/season/abilities/clazz/ClassManager putCounts (Ljava/util/Map;Lcom/season/abilities/clazz/PlayerClass;)V

        .stack same
L131:   aload_3
L132:   ldc_w "classes"
L135:   ldc_w "&7, "
L138:   aload_0
L139:   getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L142:   invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;
L145:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L150:   invokedynamic [_444]
L155:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L160:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L165:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L168:   invokeinterface InterfaceMethod java/util/Map put [_271] 3
L173:   pop
L174:   aload_3
L175:   areturn
L176:   
        .linenumbertable
            L0 271
            L8 272
            L34 273
            L48 274
            L52 275
            L68 276
            L79 278
            L83 279
            L97 280
            L111 281
            L125 282
            L131 284
            L142 285
            L165 284
            L174 286
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
.end method

.method public putPlayerClasses : (Ljava/util/Map;Ljava/util/UUID;)V
    .code stack 4 locals 6
L0:     aload_1
L1:     ldc_w "selected"
L4:     aload_0
L5:     aload_2
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager selectedCount (Ljava/util/UUID;)I
L9:     invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L12:    invokeinterface InterfaceMethod java/util/Map put [_271] 3
L17:    pop
L18:    aload_1
L19:    ldc_w "slots"
L22:    aload_0
L23:    aload_2
L24:    invokevirtual Method com/season/abilities/clazz/ClassManager totalSlots (Ljava/util/UUID;)I
L27:    invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L30:    invokeinterface InterfaceMethod java/util/Map put [_271] 3
L35:    pop
L36:    new java/util/ArrayList
L39:    dup
L40:    invokespecial Method java/util/ArrayList <init> ()V
L43:    astore_3
L44:    aload_0
L45:    aload_2
L46:    invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L49:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L54:    astore 4

        .stack append Object java/util/List Object java/util/Iterator
L56:    aload 4
L58:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L63:    ifeq L93
L66:    aload 4
L68:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L73:    checkcast com/season/abilities/clazz/PlayerClass
L76:    astore 5
L78:    aload_3
L79:    aload 5
L81:    invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L84:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L89:    pop
L90:    goto L56

        .stack chop 1
L93:    aload_1
L94:    ldc_w "my_classes"
L97:    aload_3
L98:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L103:   ifeq L112
L106:   ldc_w "&8none"
L109:   goto L119

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/Map Object java/util/UUID Object java/util/List
            stack Object java/util/Map Object java/lang/String
        .end stack
L112:   ldc_w "&7, "
L115:   aload_3
L116:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/Map Object java/util/UUID Object java/util/List
            stack Object java/util/Map Object java/lang/String Object java/lang/String
        .end stack
L119:   invokeinterface InterfaceMethod java/util/Map put [_271] 3
L124:   pop
L125:   return
L126:   
        .linenumbertable
            L0 291
            L18 292
            L36 293
            L44 294
            L78 295
            L90 296
            L93 297
            L125 298
        .end linenumbertable
    .end code
    .signature (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;Ljava/util/UUID;)V
.end method

.method public message : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 6 locals 5
L0:     aload_0
L1:     aload_1
L2:     aload_2
L3:     aload_3
L4:     aload 4
L6:     invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L9:     invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L12:    return
L13:    
        .linenumbertable
            L0 305
            L12 306
        .end linenumbertable
    .end code
.end method

.method public message : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
    .code stack 5 locals 9
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     aload_2
L8:     invokedynamic [_478]
L13:    getstatic Field com/season/abilities/clazz/ClassManager MESSAGE_DEFAULTS Ljava/util/Map;
L16:    aload_2
L17:    ldc_w ""
L20:    invokeinterface InterfaceMethod java/util/Map getOrDefault [_271] 3
L25:    checkcast java/lang/String
L28:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L31:    astore 6
L33:    aload 6
L35:    ifnull L46
L38:    aload 6
L40:    invokevirtual Method java/lang/String isBlank ()Z
L43:    ifeq L47

        .stack append Object java/lang/String
L46:    return

        .stack same
L47:    aload_3
L48:    ifnull L55
L51:    aload_3
L52:    goto L74

        .stack same
L55:    aload_1
L56:    instanceof org/bukkit/entity/Player
L59:    ifeq L73
L62:    aload_1
L63:    checkcast org/bukkit/entity/Player
L66:    astore 8
L68:    aload 8
L70:    goto L74

        .stack same
L73:    aconst_null

        .stack stack_1 Object org/bukkit/entity/Player
L74:    astore 7
L76:    aload_0
L77:    aload 7
L79:    aload 4
L81:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L84:    astore 8
L86:    aload 8
L88:    aload 5
L90:    invokeinterface InterfaceMethod java/util/Map putAll (Ljava/util/Map;)V 2
L95:    aload_1
L96:    aload 6
L98:    aload 8
L100:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L103:   invokeinterface InterfaceMethod org/bukkit/command/CommandSender sendMessage (Lnet/kyori/adventure/text/Component;)V 2
L108:   return
L109:   
        .linenumbertable
            L0 309
            L33 310
            L46 311
            L47 313
            L76 314
            L86 315
            L95 316
            L108 317
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
.end method

.method private checkAvailable : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 8 locals 3
L0:     aload_0
L1:     aload_1
L2:     aload_2
L3:     invokevirtual Method com/season/abilities/clazz/ClassManager availability (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Lcom/season/abilities/clazz/ClassManager$Availability;
L6:     invokevirtual Method com/season/abilities/clazz/ClassManager$Availability ordinal ()I
L9:     tableswitch 1
            L64
            L52
            L40
            L76
            default : L104

        .stack same
L40:    aload_0
L41:    aload_1
L42:    ldc_w "class-unavailable"
L45:    aload_1
L46:    aload_2
L47:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L50:    iconst_0
L51:    ireturn

        .stack same
L52:    aload_0
L53:    aload_1
L54:    ldc_w "class-no-permission"
L57:    aload_1
L58:    aload_2
L59:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L62:    iconst_0
L63:    ireturn

        .stack same
L64:    aload_0
L65:    aload_1
L66:    ldc_w "class-full"
L69:    aload_1
L70:    aload_2
L71:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L74:    iconst_0
L75:    ireturn

        .stack same
L76:    aload_0
L77:    aload_1
L78:    ldc_w "class-locked"
L81:    aload_1
L82:    aload_2
L83:    ldc_w "task"
L86:    ldc_w " "
L89:    aload_2
L90:    invokevirtual Method com/season/abilities/clazz/PlayerClass getUnlockTask ()Ljava/util/List;
L93:    invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L96:    invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L99:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L102:   iconst_0
L103:   ireturn

        .stack same
L104:   iconst_1
L105:   ireturn
L106:   
        .linenumbertable
            L0 322
            L40 324
            L50 325
            L52 328
            L62 329
            L64 332
            L74 333
            L76 336
            L102 337
            L104 340
        .end linenumbertable
    .end code
.end method

.method public selectClass : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 7 locals 7
L0:     aload_2
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L4:     ifeq L14
L7:     aload_0
L8:     aload_1
L9:     aload_2
L10:    invokevirtual Method com/season/abilities/clazz/ClassManager selectSpecial (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L13:    ireturn

        .stack same
L14:    aload_1
L15:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L20:    astore_3
L21:    aload_0
L22:    aload_3
L23:    invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Ljava/util/UUID;)Ljava/util/Optional;
L26:    astore 4
L28:    aload 4
L30:    invokevirtual Method java/util/Optional isPresent ()Z
L33:    ifeq L57
L36:    aload_0
L37:    aload_3
L38:    aload_2
L39:    invokevirtual Method com/season/abilities/clazz/ClassManager hasClass (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
L42:    ifeq L57
L45:    aload_0
L46:    aload_1
L47:    ldc_w "class-already-yours"
L50:    aload_1
L51:    aload_2
L52:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L55:    iconst_0
L56:    ireturn

        .stack append Object java/util/UUID Object java/util/Optional
L57:    aload 4
L59:    invokevirtual Method java/util/Optional isPresent ()Z
L62:    ifeq L92
L65:    aload_0
L66:    aload_3
L67:    invokevirtual Method com/season/abilities/clazz/ClassManager hasFreeDefaultSlot (Ljava/util/UUID;)Z
L70:    ifne L92
L73:    aload_0
L74:    aload_1
L75:    ldc_w "already-chosen"
L78:    aload_1
L79:    aload 4
L81:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L84:    checkcast com/season/abilities/clazz/PlayerClass
L87:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L90:    iconst_0
L91:    ireturn

        .stack same
L92:    aload_0
L93:    aload_1
L94:    aload_2
L95:    invokevirtual Method com/season/abilities/clazz/ClassManager checkAvailable (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L98:    ifne L103
L101:   iconst_0
L102:   ireturn

        .stack same
L103:   aload_0
L104:   aload_3
L105:   invokevirtual Method com/season/abilities/clazz/ClassManager record [_84]
L108:   astore 5
L110:   aload 4
L112:   invokevirtual Method java/util/Optional isPresent ()Z
L115:   istore 6
L117:   aload_0
L118:   getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L121:   aload_3
L122:   iload 6
L124:   ifeq L139
L127:   aload 5
L129:   aload_2
L130:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L133:   invokevirtual Method [_86] withClass2 (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L136:   goto L148

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object [_86] Integer
            stack Object com/season/abilities/storage/PlayerDataStore Object java/util/UUID
        .end stack
L139:   aload 5
L141:   aload_2
L142:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L145:   invokevirtual Method [_86] withClass (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object [_86] Integer
            stack Object com/season/abilities/storage/PlayerDataStore Object java/util/UUID Object [_86]
        .end stack
L148:   invokevirtual Method com/season/abilities/storage/PlayerDataStore put (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
L151:   aload_0
L152:   aload_1
L153:   invokevirtual Method com/season/abilities/clazz/ClassManager afterChange (Lorg/bukkit/entity/Player;)V
L156:   aload_0
L157:   aload_1
L158:   iload 6
L160:   ifeq L169
L163:   ldc_w "selected-second"
L166:   goto L172

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object [_86] Integer
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player
        .end stack
L169:   ldc_w "selected"

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object [_86] Integer
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object java/lang/String
        .end stack
L172:   aload_1
L173:   aload_2
L174:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L177:   iload 6
L179:   ifeq L222
L182:   ldc_w "second-class"
L185:   ldc_w "player"
L188:   aload_1
L189:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L194:   ldc_w "uuid"
L197:   aload_1
L198:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L203:   invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L206:   ldc_w "class"
L209:   aload_2
L210:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L213:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L216:   ldc_w "unlock"
L219:   invokestatic Method com/season/abilities/hook/DiscordWebhook post (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V

        .stack same
L222:   aload_0
L223:   aload_1
L224:   aload_2
L225:   invokevirtual Method com/season/abilities/clazz/ClassManager broadcastSelection (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L228:   aload_0
L229:   getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L232:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L235:   aload_1
L236:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L241:   aload_2
L242:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L245:   iload 6
L247:   ifeq L256
L250:   ldc_w " (2nd default)"
L253:   goto L259

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object [_86] Integer
            stack Object java/util/logging/Logger Object java/lang/String Object java/lang/String
        .end stack
L256:   ldc_w ""

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object [_86] Integer
            stack Object java/util/logging/Logger Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L259:   aload_0
L260:   invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L263:   invokedynamic [_591]
L268:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L271:   iconst_1
L272:   ireturn
L273:   
        .linenumbertable
            L0 350
            L7 351
            L14 353
            L21 354
            L28 355
            L45 356
            L55 357
            L57 359
            L73 360
            L90 361
            L92 363
            L101 364
            L103 366
            L110 367
            L117 368
            L151 369
            L156 370
            L177 371
            L182 372
            L198 373
            L213 372
            L222 375
            L228 376
            L245 377
            L268 376
            L271 378
        .end linenumbertable
    .end code
.end method

.method public specialCooldownSeconds : ()I
    .code stack 4 locals 1
L0:     iconst_0
L1:     aload_0
L2:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L5:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L8:     ldc_w "special.switch-cooldown-seconds"
L11:    iconst_5
L12:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L15:    invokestatic Method java/lang/Math max (II)I
L18:    ireturn
L19:    
        .linenumbertable
            L0 384
        .end linenumbertable
    .end code
.end method

.method public specialCooldownLeft : (Lorg/bukkit/entity/Player;)I
    .code stack 6 locals 5
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager bypass Lcom/season/abilities/ability/BypassService;
L4:     ifnull L20
L7:     aload_0
L8:     getfield Field com/season/abilities/clazz/ClassManager bypass Lcom/season/abilities/ability/BypassService;
L11:    aload_1
L12:    invokevirtual Method com/season/abilities/ability/BypassService isBypassed (Lorg/bukkit/entity/Player;)Z
L15:    ifeq L20
L18:    iconst_0
L19:    ireturn

        .stack same
L20:    aload_0
L21:    getfield Field com/season/abilities/clazz/ClassManager specialChanged Ljava/util/Map;
L24:    aload_1
L25:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L30:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L35:    checkcast java/lang/Long
L38:    astore_2
L39:    aload_2
L40:    ifnonnull L45
L43:    iconst_0
L44:    ireturn

        .stack append Object java/lang/Long
L45:    aload_2
L46:    invokevirtual Method java/lang/Long longValue ()J
L49:    aload_0
L50:    invokevirtual Method com/season/abilities/clazz/ClassManager specialCooldownSeconds ()I
L53:    i2l
L54:    ldc2_w 1000L
L57:    lmul
L58:    ladd
L59:    invokestatic Method java/lang/System currentTimeMillis ()J
L62:    lsub
L63:    lstore_3
L64:    lload_3
L65:    lconst_0
L66:    lcmp
L67:    ifgt L74
L70:    iconst_0
L71:    goto L84

        .stack append Long
L74:    lload_3
L75:    ldc2_w 999L
L78:    ladd
L79:    ldc2_w 1000L
L82:    ldiv
L83:    l2i

        .stack stack_1 Integer
L84:    ireturn
L85:    
        .linenumbertable
            L0 389
            L18 390
            L20 392
            L39 393
            L43 394
            L45 396
            L64 397
        .end linenumbertable
    .end code
.end method

.method public selectSpecial : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 7 locals 7
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L6:     astore_3
L7:     aload_0
L8:     aload_3
L9:     invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Ljava/util/UUID;)Ljava/util/Optional;
L12:    invokevirtual Method java/util/Optional isEmpty ()Z
L15:    ifeq L30
L18:    aload_0
L19:    aload_1
L20:    ldc_w "special-need-default"
L23:    aload_1
L24:    aload_2
L25:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L28:    iconst_0
L29:    ireturn

        .stack append Object java/util/UUID
L30:    aload_0
L31:    aload_3
L32:    invokevirtual Method com/season/abilities/clazz/ClassManager getSpecial (Ljava/util/UUID;)Ljava/util/Optional;
L35:    astore 4
L37:    aload 4
L39:    invokevirtual Method java/util/Optional isPresent ()Z
L42:    ifeq L70
L45:    aload 4
L47:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L50:    checkcast com/season/abilities/clazz/PlayerClass
L53:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L56:    aload_2
L57:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L60:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L63:    ifeq L70
L66:    iconst_1
L67:    goto L71

        .stack append Object java/util/Optional
L70:    iconst_0

        .stack stack_1 Integer
L71:    istore 5
L73:    iload 5
L75:    ifne L89
L78:    aload_0
L79:    aload_1
L80:    aload_2
L81:    invokevirtual Method com/season/abilities/clazz/ClassManager checkAvailable (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L84:    ifne L89
L87:    iconst_0
L88:    ireturn

        .stack append Integer
L89:    aload_0
L90:    aload_1
L91:    invokevirtual Method com/season/abilities/clazz/ClassManager specialCooldownLeft (Lorg/bukkit/entity/Player;)I
L94:    istore 6
L96:    iload 6
L98:    ifle L124
L101:   aload_0
L102:   aload_1
L103:   ldc_w "special-cooldown"
L106:   aload_1
L107:   aload_2
L108:   ldc_w "time"
L111:   iload 6
L113:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L116:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L119:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L122:   iconst_0
L123:   ireturn

        .stack append Integer
L124:   aload_0
L125:   getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L128:   aload_3
L129:   aload_0
L130:   aload_3
L131:   invokevirtual Method com/season/abilities/clazz/ClassManager record [_84]
L134:   iload 5
L136:   ifeq L143
L139:   aconst_null
L140:   goto L147

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Integer Integer
            stack Object com/season/abilities/storage/PlayerDataStore Object java/util/UUID Object [_86]
        .end stack
L143:   aload_2
L144:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Integer Integer
            stack Object com/season/abilities/storage/PlayerDataStore Object java/util/UUID Object [_86] Object java/lang/String
        .end stack
L147:   invokevirtual Method [_86] withSpecial (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L150:   invokevirtual Method com/season/abilities/storage/PlayerDataStore put (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
L153:   aload_0
L154:   getfield Field com/season/abilities/clazz/ClassManager specialChanged Ljava/util/Map;
L157:   aload_3
L158:   invokestatic Method java/lang/System currentTimeMillis ()J
L161:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L164:   invokeinterface InterfaceMethod java/util/Map put [_271] 3
L169:   pop
L170:   aload_0
L171:   aload_1
L172:   invokevirtual Method com/season/abilities/clazz/ClassManager afterChange (Lorg/bukkit/entity/Player;)V
L175:   iload 5
L177:   ifeq L193
L180:   aload_0
L181:   aload_1
L182:   ldc_w "special-unequipped"
L185:   aload_1
L186:   aload_2
L187:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L190:   goto L217

        .stack same
L193:   aload_0
L194:   aload_1
L195:   aload 4
L197:   invokevirtual Method java/util/Optional isPresent ()Z
L200:   ifeq L209
L203:   ldc_w "special-switched"
L206:   goto L212

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Integer Integer
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player
        .end stack
L209:   ldc_w "special-equipped"

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Integer Integer
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object java/lang/String
        .end stack
L212:   aload_1
L213:   aload_2
L214:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V

        .stack same
L217:   iconst_1
L218:   ireturn
L219:   
        .linenumbertable
            L0 402
            L7 403
            L18 404
            L28 405
            L30 407
            L37 408
            L73 409
            L87 410
            L89 412
            L96 413
            L101 414
            L122 415
            L124 417
            L153 418
            L170 419
            L175 420
            L180 421
            L193 423
            L217 425
        .end linenumbertable
    .end code
.end method

.method public addSecondDefault : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 5 locals 4
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L6:     astore_3
L7:     aload_2
L8:     invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L11:    ifne L25
L14:    aload_0
L15:    aload_3
L16:    invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Ljava/util/UUID;)Ljava/util/Optional;
L19:    invokevirtual Method java/util/Optional isEmpty ()Z
L22:    ifeq L27

        .stack append Object java/util/UUID
L25:    iconst_0
L26:    ireturn

        .stack same
L27:    aload_0
L28:    aload_3
L29:    aload_2
L30:    invokevirtual Method com/season/abilities/clazz/ClassManager hasClass (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
L33:    ifeq L48
L36:    aload_0
L37:    aload_1
L38:    ldc_w "class-already-yours"
L41:    aload_1
L42:    aload_2
L43:    invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]
L46:    iconst_0
L47:    ireturn

        .stack same
L48:    aload_0
L49:    aload_3
L50:    invokevirtual Method com/season/abilities/clazz/ClassManager getDefaults (Ljava/util/UUID;)Ljava/util/List;
L53:    invokeinterface InterfaceMethod java/util/List size ()I 1
L58:    iconst_2
L59:    if_icmplt L74
L62:    aload_0
L63:    aload_1
L64:    ldc_w "extra-max"
L67:    aload_1
L68:    aload_2
L69:    invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]
L72:    iconst_0
L73:    ireturn

        .stack same
L74:    aload_0
L75:    aload_1
L76:    aload_2
L77:    invokevirtual Method com/season/abilities/clazz/ClassManager checkAvailable (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L80:    ifne L85
L83:    iconst_0
L84:    ireturn

        .stack same
L85:    aload_0
L86:    getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L89:    aload_3
L90:    aload_0
L91:    aload_3
L92:    invokevirtual Method com/season/abilities/clazz/ClassManager record [_84]
L95:    iconst_2
L96:    invokevirtual Method [_86] withSlots (I)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L99:    aload_2
L100:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L103:   invokevirtual Method [_86] withClass2 (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L106:   invokevirtual Method com/season/abilities/storage/PlayerDataStore put (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
L109:   aload_0
L110:   aload_1
L111:   invokevirtual Method com/season/abilities/clazz/ClassManager afterChange (Lorg/bukkit/entity/Player;)V
L114:   aload_0
L115:   aload_1
L116:   ldc_w "selected-second"
L119:   aload_1
L120:   aload_2
L121:   invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]
L124:   aload_0
L125:   aload_1
L126:   aload_2
L127:   invokevirtual Method com/season/abilities/clazz/ClassManager broadcastSelection (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L130:   iconst_1
L131:   ireturn
L132:   
        .linenumbertable
            L0 430
            L7 431
            L25 432
            L27 434
            L36 435
            L46 436
            L48 438
            L62 439
            L72 440
            L74 442
            L83 443
            L85 445
            L109 446
            L114 447
            L124 448
            L130 449
        .end linenumbertable
    .end code
.end method

.method private afterChange : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L4:     ifnull L50
L7:     aload_0
L8:     getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L11:    aload_1
L12:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L17:    invokevirtual Method com/season/abilities/menu/ClassMenu isPending (Ljava/util/UUID;)Z
L20:    ifeq L50
L23:    aload_0
L24:    aload_1
L25:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L28:    ifeq L50
L31:    aload_0
L32:    getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L35:    aload_1
L36:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L41:    invokevirtual Method com/season/abilities/menu/ClassMenu forget (Ljava/util/UUID;)V
L44:    aload_1
L45:    invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1

        .stack same
L50:    aload_0
L51:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L54:    ifnull L65
L57:    aload_0
L58:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L61:    aload_1
L62:    invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V

        .stack same
L65:    return
L66:    
        .linenumbertable
            L0 453
            L31 454
            L44 455
            L50 457
            L57 458
            L65 460
        .end linenumbertable
    .end code
.end method

.method public forceClass : (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 5 locals 5
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager record [_84]
L5:     astore_3
L6:     aload_0
L7:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L10:    aload_1
L11:    aload_2
L12:    invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L15:    ifeq L29
L18:    aload_3
L19:    aload_2
L20:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L23:    invokevirtual Method [_86] withSpecial (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L26:    goto L37

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object [_86]
            stack Object com/season/abilities/storage/PlayerDataStore Object java/util/UUID
        .end stack
L29:    aload_3
L30:    aload_2
L31:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L34:    invokevirtual Method [_86] withClass (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object [_86]
            stack Object com/season/abilities/storage/PlayerDataStore Object java/util/UUID Object [_86]
        .end stack
L37:    invokevirtual Method com/season/abilities/storage/PlayerDataStore put (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
L40:    aload_1
L41:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L44:    astore 4
L46:    aload 4
L48:    ifnull L69
L51:    aload_0
L52:    aload 4
L54:    invokevirtual Method com/season/abilities/clazz/ClassManager afterChange (Lorg/bukkit/entity/Player;)V
L57:    aload_0
L58:    aload 4
L60:    ldc_w "forced"
L63:    aload 4
L65:    aload_2
L66:    invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]

        .stack append Object org/bukkit/entity/Player
L69:    return
L70:    
        .linenumbertable
            L0 464
            L6 465
            L40 466
            L46 467
            L51 468
            L57 469
            L69 471
        .end linenumbertable
    .end code
.end method

.method public resetClass : (Ljava/util/UUID;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L4:     aload_1
L5:     invokevirtual Method com/season/abilities/storage/PlayerDataStore remove (Ljava/util/UUID;)V
L8:     aload_0
L9:     getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L12:    ifnull L23
L15:    aload_0
L16:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L19:    aload_1
L20:    invokevirtual Method com/season/abilities/ability/ClassEffectService clearFor (Ljava/util/UUID;)V

        .stack same
L23:    aload_1
L24:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L27:    astore_2
L28:    aload_2
L29:    ifnull L47
L32:    aload_0
L33:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L36:    ifnull L47
L39:    aload_0
L40:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L43:    aload_2
L44:    invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L47:    return
L48:    
        .linenumbertable
            L0 475
            L8 476
            L15 477
            L23 479
            L28 480
            L39 481
            L47 483
        .end linenumbertable
    .end code
.end method

.method public resetDefaults : (Ljava/util/UUID;)V
    .code stack 4 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L4:     aload_1
L5:     aload_0
L6:     aload_1
L7:     invokevirtual Method com/season/abilities/clazz/ClassManager record [_84]
L10:    aconst_null
L11:    invokevirtual Method [_86] withClass (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L14:    aconst_null
L15:    invokevirtual Method [_86] withClass2 (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L18:    invokevirtual Method com/season/abilities/storage/PlayerDataStore put (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
L21:    aload_1
L22:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L25:    astore_2
L26:    aload_2
L27:    ifnull L45
L30:    aload_0
L31:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L34:    ifnull L45
L37:    aload_0
L38:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L41:    aload_2
L42:    invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L45:    return
L46:    
        .linenumbertable
            L0 487
            L21 488
            L26 489
            L37 490
            L45 492
        .end linenumbertable
    .end code
.end method

.method private broadcastSelection : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 4 locals 7
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc_w "messages.broadcast-selected"
L10:    ldc_w ""
L13:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L16:    astore_3
L17:    aload_3
L18:    ifnull L28
L21:    aload_3
L22:    invokevirtual Method java/lang/String isBlank ()Z
L25:    ifeq L29

        .stack append Object java/lang/String
L28:    return

        .stack same
L29:    aload_3
L30:    aload_0
L31:    aload_1
L32:    aload_2
L33:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L36:    invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L39:    astore 4
L41:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L44:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L49:    astore 5

        .stack append Object net/kyori/adventure/text/Component Object java/util/Iterator
L51:    aload 5
L53:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L58:    ifeq L96
L61:    aload 5
L63:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L68:    checkcast org/bukkit/entity/Player
L71:    astore 6
L73:    aload 6
L75:    aload_1
L76:    invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L81:    ifne L93
L84:    aload 6
L86:    aload 4
L88:    invokeinterface InterfaceMethod org/bukkit/entity/Player sendMessage (Lnet/kyori/adventure/text/Component;)V 2

        .stack same
L93:    goto L51

        .stack chop 1
L96:    return
L97:    
        .linenumbertable
            L0 495
            L17 496
            L28 497
            L29 499
            L41 500
            L73 501
            L84 502
            L93 504
            L96 505
        .end linenumbertable
    .end code
.end method

.method public getJoinMode : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc_w "join-mode"
L10:    ldc_w "gui"
L13:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L16:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L19:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L22:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L25:    areturn
L26:    
        .linenumbertable
            L0 509
        .end linenumbertable
    .end code
.end method

.method public openMenu : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L4:     ifnull L18
L7:     aload_0
L8:     getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L11:    aload_1
L12:    invokevirtual Method com/season/abilities/menu/ClassMenu "open" (Lorg/bukkit/entity/Player;)V
L15:    goto L23

        .stack same
L18:    aload_0
L19:    aload_1
L20:    invokevirtual Method com/season/abilities/clazz/ClassManager sendFirstJoinPrompt (Lorg/bukkit/entity/Player;)V

        .stack same
L23:    return
L24:    
        .linenumbertable
            L0 513
            L7 514
            L18 516
            L23 518
        .end linenumbertable
    .end code
.end method

.method public assignRandom : (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
    .code stack 5 locals 5
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L5:     ifeq L14
L8:     aload_0
L9:     aload_1
L10:    invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
L13:    areturn

        .stack same
L14:    new java/util/ArrayList
L17:    dup
L18:    invokespecial Method java/util/ArrayList <init> ()V
L21:    astore_2
L22:    aload_0
L23:    getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L26:    invokevirtual Method com/season/abilities/clazz/ClassRegistry enabledDefaults ()Ljava/util/List;
L29:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L34:    astore_3

        .stack append Object java/util/List Object java/util/Iterator
L35:    aload_3
L36:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L41:    ifeq L80
L44:    aload_3
L45:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L50:    checkcast com/season/abilities/clazz/PlayerClass
L53:    astore 4
L55:    aload_0
L56:    aload_1
L57:    aload 4
L59:    invokevirtual Method com/season/abilities/clazz/ClassManager availability (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Lcom/season/abilities/clazz/ClassManager$Availability;
L62:    getstatic Field com/season/abilities/clazz/ClassManager$Availability AVAILABLE Lcom/season/abilities/clazz/ClassManager$Availability;
L65:    if_acmpne L77
L68:    aload_2
L69:    aload 4
L71:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L76:    pop

        .stack same
L77:    goto L35

        .stack chop 1
L80:    aload_2
L81:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L86:    ifeq L114
L89:    aload_0
L90:    getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L93:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L96:    aload_1
L97:    invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L102:   invokedynamic [_707]
L107:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V
L110:   invokestatic Method java/util/Optional empty ()Ljava/util/Optional;
L113:   areturn

        .stack same
L114:   aload_2
L115:   invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L118:   aload_2
L119:   invokeinterface InterfaceMethod java/util/List size ()I 1
L124:   invokevirtual Method java/util/concurrent/ThreadLocalRandom nextInt (I)I
L127:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L132:   checkcast com/season/abilities/clazz/PlayerClass
L135:   astore_3
L136:   aload_0
L137:   getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L140:   aload_1
L141:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L146:   aload_0
L147:   aload_1
L148:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L153:   invokevirtual Method com/season/abilities/clazz/ClassManager record [_84]
L156:   aload_3
L157:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L160:   invokevirtual Method [_86] withClass (Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
L163:   invokevirtual Method com/season/abilities/storage/PlayerDataStore put (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
L166:   aload_0
L167:   aload_1
L168:   invokevirtual Method com/season/abilities/clazz/ClassManager afterChange (Lorg/bukkit/entity/Player;)V
L171:   aload_0
L172:   aload_1
L173:   ldc_w "random-assigned"
L176:   aload_1
L177:   aload_3
L178:   invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]
L181:   aload_0
L182:   aload_1
L183:   aload_3
L184:   invokevirtual Method com/season/abilities/clazz/ClassManager broadcastSelection (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L187:   aload_0
L188:   getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L191:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L194:   aload_1
L195:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L200:   aload_3
L201:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L204:   aload_0
L205:   invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L208:   invokedynamic [_729]
L213:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L216:   aload_3
L217:   invokestatic Method java/util/Optional of (Ljava/lang/Object;)Ljava/util/Optional;
L220:   areturn
L221:   
        .linenumbertable
            L0 522
            L8 523
            L14 525
            L22 526
            L55 527
            L68 528
            L77 530
            L80 531
            L89 532
            L110 533
            L114 535
            L136 536
            L166 537
            L171 538
            L181 539
            L187 540
            L205 541
            L213 540
            L216 542
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public handleNoClass : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 4
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L5:     ifeq L9
L8:     return

        .stack same
L9:     aload_0
L10:    invokevirtual Method com/season/abilities/clazz/ClassManager getJoinMode ()Ljava/lang/String;
L13:    astore_2
L14:    iconst_m1
L15:    istore_3
L16:    aload_2
L17:    invokevirtual Method java/lang/String hashCode ()I
L20:    lookupswitch
            -938285885 : L48
            954925063 : L63
            default : L75

        .stack append Object java/lang/String Integer
L48:    aload_2
L49:    ldc_w "random"
L52:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L55:    ifeq L75
L58:    iconst_0
L59:    istore_3
L60:    goto L75

        .stack same
L63:    aload_2
L64:    ldc_w "message"
L67:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L70:    ifeq L75
L73:    iconst_1
L74:    istore_3

        .stack same
L75:    iload_3
L76:    lookupswitch
            0 : L104
            1 : L113
            default : L121

        .stack same
L104:   aload_0
L105:   aload_1
L106:   invokevirtual Method com/season/abilities/clazz/ClassManager assignRandom (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
L109:   pop
L110:   goto L126

        .stack same
L113:   aload_0
L114:   aload_1
L115:   invokevirtual Method com/season/abilities/clazz/ClassManager sendFirstJoinPrompt (Lorg/bukkit/entity/Player;)V
L118:   goto L126

        .stack same
L121:   aload_0
L122:   aload_1
L123:   invokevirtual Method com/season/abilities/clazz/ClassManager openMenu (Lorg/bukkit/entity/Player;)V

        .stack chop 2
L126:   return
L127:   
        .linenumbertable
            L0 547
            L8 548
            L9 550
            L104 551
            L113 552
            L121 553
            L126 555
        .end linenumbertable
    .end code
.end method

.method public wipeAll : (Z)I
    .code stack 5 locals 5
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager dataStore Lcom/season/abilities/storage/PlayerDataStore;
L4:     invokevirtual Method com/season/abilities/storage/PlayerDataStore clearAll ()I
L7:     istore_2
L8:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L11:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L16:    astore_3

        .stack append Integer Object java/util/Iterator
L17:    aload_3
L18:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L23:    ifeq L78
L26:    aload_3
L27:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L32:    checkcast org/bukkit/entity/Player
L35:    astore 4
L37:    aload_0
L38:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L41:    ifnull L53
L44:    aload_0
L45:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L48:    aload 4
L50:    invokevirtual Method com/season/abilities/ability/ClassEffectService clearClassEffects (Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L53:    aload_0
L54:    aload 4
L56:    ldc_w "wiped"
L59:    aload 4
L61:    aconst_null
L62:    invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]
L65:    iload_1
L66:    ifeq L75
L69:    aload_0
L70:    aload 4
L72:    invokevirtual Method com/season/abilities/clazz/ClassManager handleNoClass (Lorg/bukkit/entity/Player;)V

        .stack chop 1
L75:    goto L17

        .stack chop 1
L78:    aload_0
L79:    getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L82:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L85:    iload_2
L86:    iload_1
L87:    ifeq L96
L90:    ldc_w ", online players re-assigned"
L93:    goto L99

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Integer Integer
            stack Object java/util/logging/Logger Integer
        .end stack
L96:    ldc_w ", no re-assign"

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Integer Integer
            stack Object java/util/logging/Logger Integer Object java/lang/String
        .end stack
L99:    invokedynamic [_765]
L104:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L107:   iload_2
L108:   ireturn
L109:   
        .linenumbertable
            L0 564
            L8 565
            L37 566
            L44 567
            L53 569
            L65 570
            L69 571
            L75 573
            L78 574
            L86 575
            L104 574
            L107 576
        .end linenumbertable
    .end code
.end method

.method public sendFirstJoinPrompt : (Lorg/bukkit/entity/Player;)V
    .code stack 5 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L5:     ifne L18
L8:     aload_0
L9:     aload_1
L10:    ldc_w "choose-prompt"
L13:    aload_1
L14:    aconst_null
L15:    invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]

        .stack same
L18:    return
L19:    
        .linenumbertable
            L0 580
            L8 581
            L18 583
        .end linenumbertable
    .end code
.end method

.method public sendClassInfo : (Lorg/bukkit/command/CommandSender;Lorg/bukkit/entity/Player;)V
    .code stack 5 locals 4
L0:     aload_0
L1:     aload_2
L2:     invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
L5:     astore_3
L6:     aload_3
L7:     invokevirtual Method java/util/Optional isEmpty ()Z
L10:    ifeq L40
L13:    aload_0
L14:    aload_1
L15:    aload_1
L16:    aload_2
L17:    invokeinterface InterfaceMethod org/bukkit/command/CommandSender equals (Ljava/lang/Object;)Z 2
L22:    ifeq L31
L25:    ldc_w "no-class"
L28:    goto L34

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/command/CommandSender Object org/bukkit/entity/Player Object java/util/Optional
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/command/CommandSender
        .end stack
L31:    ldc_w "no-class-other"

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object org/bukkit/command/CommandSender Object org/bukkit/entity/Player Object java/util/Optional
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L34:    aload_2
L35:    aconst_null
L36:    invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]
L39:    return

        .stack same
L40:    aload_0
L41:    aload_1
L42:    ldc_w "info"
L45:    aload_2
L46:    aload_3
L47:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L50:    checkcast com/season/abilities/clazz/PlayerClass
L53:    invokevirtual Method com/season/abilities/clazz/ClassManager message [_518]
L56:    return
L57:    
        .linenumbertable
            L0 586
            L6 587
            L13 588
            L39 589
            L40 591
            L56 592
        .end linenumbertable
    .end code
.end method

.method public buildOnlineClassList : ()Ljava/util/List;
    .code stack 3 locals 7
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_1
L8:     aload_1
L9:     aload_0
L10:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L13:    invokedynamic [_776]
L18:    getstatic Field net/kyori/adventure/text/format/NamedTextColor GOLD Lnet/kyori/adventure/text/format/NamedTextColor;
L21:    invokestatic InterfaceMethod net/kyori/adventure/text/Component text (Ljava/lang/String;Lnet/kyori/adventure/text/format/TextColor;)Lnet/kyori/adventure/text/TextComponent;
L24:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L29:    pop
L30:    iconst_0
L31:    istore_2
L32:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L35:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L40:    astore_3

        .stack append Object java/util/List Integer Object java/util/Iterator
L41:    aload_3
L42:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L47:    ifeq L153
L50:    aload_3
L51:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L56:    checkcast org/bukkit/entity/Player
L59:    astore 4
L61:    aload_0
L62:    aload 4
L64:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L69:    invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L72:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L77:    invokedynamic [_444]
L82:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L87:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L92:    astore 5
L94:    aload 5
L96:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L101:   ifeq L110
L104:   ldc_w "&8none"
L107:   goto L118

        .stack append Object org/bukkit/entity/Player Object java/util/List
L110:   ldc_w "&7, "
L113:   aload 5
L115:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L118:   astore 6
L120:   aload_1
L121:   aload 4
L123:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L128:   aload 6
L130:   invokedynamic [_789]
L135:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L138:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L141:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L146:   pop
L147:   iinc 2 1
L150:   goto L41

        .stack chop 3
L153:   iload_2
L154:   ifne L173
L157:   aload_1
L158:   ldc_w " No players online."
L161:   getstatic Field net/kyori/adventure/text/format/NamedTextColor DARK_GRAY Lnet/kyori/adventure/text/format/NamedTextColor;
L164:   invokestatic InterfaceMethod net/kyori/adventure/text/Component text (Ljava/lang/String;Lnet/kyori/adventure/text/format/TextColor;)Lnet/kyori/adventure/text/TextComponent;
L167:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L172:   pop

        .stack same
L173:   aload_1
L174:   areturn
L175:   
        .linenumbertable
            L0 595
            L8 596
            L30 597
            L32 598
            L61 599
            L94 600
            L120 601
            L147 602
            L150 603
            L153 604
            L157 605
            L173 607
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lnet/kyori/adventure/text/Component;>;
.end method

.method public buildStats : ()Ljava/util/List;
    .code stack 6 locals 9
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_1
L8:     aload_0
L9:     invokevirtual Method com/season/abilities/clazz/ClassManager counts ()Ljava/util/Map;
L12:    astore_2
L13:    aload_0
L14:    invokevirtual Method com/season/abilities/clazz/ClassManager playersWithAnyClass ()Ljava/util/List;
L17:    invokeinterface InterfaceMethod java/util/List size ()I 1
L22:    istore_3
L23:    aload_1
L24:    aload_0
L25:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L28:    iload_3
L29:    invokedynamic [_799]
L34:    getstatic Field net/kyori/adventure/text/format/NamedTextColor GOLD Lnet/kyori/adventure/text/format/NamedTextColor;
L37:    invokestatic InterfaceMethod net/kyori/adventure/text/Component text (Ljava/lang/String;Lnet/kyori/adventure/text/format/TextColor;)Lnet/kyori/adventure/text/TextComponent;
L40:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L45:    pop
L46:    aload_0
L47:    getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L50:    invokevirtual Method com/season/abilities/clazz/ClassRegistry all ()Ljava/util/Collection;
L53:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L58:    astore 4

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/List Object java/util/Map Integer Object java/util/Iterator
            stack
        .end stack
L60:    aload 4
L62:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L67:    ifeq L234
L70:    aload 4
L72:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L77:    checkcast com/season/abilities/clazz/PlayerClass
L80:    astore 5
L82:    aload_2
L83:    aload 5
L85:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L88:    iconst_0
L89:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L92:    invokeinterface InterfaceMethod java/util/Map getOrDefault [_271] 3
L97:    checkcast java/lang/Integer
L100:   invokevirtual Method java/lang/Integer intValue ()I
L103:   istore 6
L105:   aload 5
L107:   invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L110:   ifle L124
L113:   aload 5
L115:   invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L118:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L121:   goto L127

        .stack append Object com/season/abilities/clazz/PlayerClass Integer
L124:   ldc_w "\u221E"

        .stack stack_1 Object java/lang/String
L127:   astore 7
L129:   aload 5
L131:   invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L134:   ifeq L143
L137:   ldc_w " <yellow>(special)</yellow>"
L140:   goto L146

        .stack append Object java/lang/String
L143:   ldc_w ""

        .stack stack_1 Object java/lang/String
L146:   aload 5
L148:   invokevirtual Method com/season/abilities/clazz/PlayerClass isEnabled ()Z
L151:   ifeq L160
L154:   ldc_w ""
L157:   goto L163

        .stack stack_1 Object java/lang/String
L160:   ldc_w " <red>(disabled)</red>"

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/List Object java/util/Map Integer Object java/util/Iterator Object com/season/abilities/clazz/PlayerClass Integer Object java/lang/String
            stack Object java/lang/String Object java/lang/String
        .end stack
L163:   aload 5
L165:   invokevirtual Method com/season/abilities/clazz/PlayerClass getPermission ()Ljava/lang/String;
L168:   invokevirtual Method java/lang/String isEmpty ()Z
L171:   ifeq L180
L174:   ldc_w ""
L177:   goto L190

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/List Object java/util/Map Integer Object java/util/Iterator Object com/season/abilities/clazz/PlayerClass Integer Object java/lang/String
            stack Object java/lang/String Object java/lang/String
        .end stack
L180:   aload 5
L182:   invokevirtual Method com/season/abilities/clazz/PlayerClass getPermission ()Ljava/lang/String;
L185:   invokedynamic [_808]

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/List Object java/util/Map Integer Object java/util/Iterator Object com/season/abilities/clazz/PlayerClass Integer Object java/lang/String
            stack Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L190:   invokedynamic [_809]
L195:   astore 8
L197:   aload_1
L198:   aload 5
L200:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L203:   iload 6
L205:   aload 7
L207:   aload 5
L209:   invokevirtual Method com/season/abilities/clazz/PlayerClass getEffectLabel ()Ljava/lang/String;
L212:   aload 8
L214:   invokedynamic [_810]
L219:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L222:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L225:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L230:   pop
L231:   goto L60

        .stack full
            locals Object com/season/abilities/clazz/ClassManager Object java/util/List Object java/util/Map Integer
            stack
        .end stack
L234:   aload_1
L235:   areturn
L236:   
        .linenumbertable
            L0 611
            L8 612
            L13 613
            L23 614
            L46 615
            L82 616
            L105 617
            L129 618
            L146 619
            L163 620
            L197 621
            L209 622
            L219 623
            L222 621
            L231 624
            L234 625
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lnet/kyori/adventure/text/Component;>;
.end method

.method public refreshOnlineEffects : ()V
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L4:     ifnonnull L8
L7:     return

        .stack same
L8:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L11:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L16:    astore_1

        .stack append Object java/util/Iterator
L17:    aload_1
L18:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L23:    ifeq L47
L26:    aload_1
L27:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L32:    checkcast org/bukkit/entity/Player
L35:    astore_2
L36:    aload_0
L37:    getfield Field com/season/abilities/clazz/ClassManager effectService Lcom/season/abilities/ability/ClassEffectService;
L40:    aload_2
L41:    invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V
L44:    goto L17

        .stack chop 1
L47:    return
L48:    
        .linenumbertable
            L0 629
            L7 630
            L8 632
            L36 633
            L44 634
            L47 635
        .end linenumbertable
    .end code
.end method

.method public reloadClasses : ()V
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L4:     aload_0
L5:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L8:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L11:    ldc_w "classes"
L14:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L17:    invokevirtual Method com/season/abilities/clazz/ClassRegistry load (Lorg/bukkit/configuration/ConfigurationSection;)V
L20:    aload_0
L21:    invokevirtual Method com/season/abilities/clazz/ClassManager refreshOnlineEffects ()V
L24:    aload_0
L25:    getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L28:    ifnull L38
L31:    aload_0
L32:    getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L35:    invokevirtual Method com/season/abilities/menu/ClassMenu refreshOpen ()V

        .stack same
L38:    return
L39:    
        .linenumbertable
            L0 639
            L20 640
            L24 641
            L31 642
            L38 644
        .end linenumbertable
    .end code
.end method

.method public reloadConfig : ()V
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin reloadConfig ()V
L7:     aload_0
L8:     getfield Field com/season/abilities/clazz/ClassManager bypass Lcom/season/abilities/ability/BypassService;
L11:    ifnull L21
L14:    aload_0
L15:    getfield Field com/season/abilities/clazz/ClassManager bypass Lcom/season/abilities/ability/BypassService;
L18:    invokevirtual Method com/season/abilities/ability/BypassService reload ()V

        .stack same
L21:    aload_0
L22:    getfield Field com/season/abilities/clazz/ClassManager registry Lcom/season/abilities/clazz/ClassRegistry;
L25:    aload_0
L26:    getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L29:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_41]
L32:    ldc_w "classes"
L35:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L38:    invokevirtual Method com/season/abilities/clazz/ClassRegistry load (Lorg/bukkit/configuration/ConfigurationSection;)V
L41:    aload_0
L42:    invokevirtual Method com/season/abilities/clazz/ClassManager refreshOnlineEffects ()V
L45:    aload_0
L46:    getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L49:    ifnull L59
L52:    aload_0
L53:    getfield Field com/season/abilities/clazz/ClassManager menu Lcom/season/abilities/menu/ClassMenu;
L56:    invokevirtual Method com/season/abilities/menu/ClassMenu refreshOpen ()V

        .stack same
L59:    aload_0
L60:    getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L63:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getWorldHideService ()Lcom/season/abilities/hide/WorldHideService;
L66:    ifnull L79
L69:    aload_0
L70:    getfield Field com/season/abilities/clazz/ClassManager plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L73:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getWorldHideService ()Lcom/season/abilities/hide/WorldHideService;
L76:    invokevirtual Method com/season/abilities/hide/WorldHideService reloadFromConfig ()V

        .stack same
L79:    return
L80:    
        .linenumbertable
            L0 647
            L7 648
            L14 649
            L21 651
            L41 652
            L45 653
            L52 654
            L59 656
            L69 657
            L79 659
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$hasClass$2 : (Lcom/season/abilities/clazz/PlayerClass;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L4:     aload_0
L5:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L8:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L11:    ireturn
L12:    
        .linenumbertable
            L0 127
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$getDefaults$1 : (Ljava/util/List;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L6:     aload_1
L7:     invokedynamic [_839]
L12:    invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L17:    ifeq L28
L20:    aload_0
L21:    aload_1
L22:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L27:    pop

        .stack same
L28:    return
L29:    
        .linenumbertable
            L0 95
            L20 96
            L28 98
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$getDefaults$0 : (Lcom/season/abilities/clazz/PlayerClass;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L4:     aload_0
L5:     invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L8:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L11:    ireturn
L12:    
        .linenumbertable
            L0 95
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 2 locals 0
L0:     ldc_w "pick-second-now"
L3:     ldc_w "{prefix}&7Now pick your &fsecond&7 default class."
L6:     invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L9:     putstatic Field com/season/abilities/clazz/ClassManager MESSAGE_DEFAULTS Ljava/util/Map;
L12:    return
L13:    
        .linenumbertable
            L0 301
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassManager.java"
.nestmembers com/season/abilities/clazz/ClassManager$Availability
.bootstrapmethods
.innerclasses
    [_86] com/season/abilities/storage/PlayerDataStore StoredClass public static final
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    com/season/abilities/clazz/ClassManager$Availability com/season/abilities/clazz/ClassManager Availability public static final enum
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_41] = Utf8 ()Lorg/bukkit/configuration/file/FileConfiguration;
.const [_84] = Utf8 (Ljava/util/UUID;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
.const [_86] = Class [_88]
.const [_88] = Utf8 com/season/abilities/storage/PlayerDataStore$StoredClass
.const [_105] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_911] MethodType (Lcom/season/abilities/clazz/PlayerClass;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_118] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_914] MethodType (Lcom/season/abilities/clazz/PlayerClass;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_180] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_918] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test (Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/function/Predicate;
.const [_257] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType [_271] [_924] MethodType (Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer; : apply ()Ljava/util/function/BiFunction;
.const [_271] = Utf8 (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.const [_318] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "/\u0001" : makeConcatWithConstants (I)Ljava/lang/String;
.const [_444] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_933] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_478] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "messages.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_518] = Utf8 (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
.const [_591] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 chose \u0001\u0001 for season \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_707] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "No class available to randomly assign to \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_729] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001 was randomly assigned \u0001 for season \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_765] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "All class data wiped (\u0001 records\u0001)." : makeConcatWithConstants (ILjava/lang/String;)Ljava/lang/String;
.const [_776] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Online players \u2014 \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_789] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<gray> \u0001 <dark_gray>\u00BB</dark_gray> \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_799] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Class stats \u2014 \u0001 (\u0001 players)" : makeConcatWithConstants (Ljava/lang/String;I)Ljava/lang/String;
.const [_808] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String " <dark_gray>[\u0001]</dark_gray>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_809] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_973] String "\u0001\u0001\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_810] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_973] String " \u0001 <dark_gray>\u00BB</dark_gray> <white>\u0001</white><gray>/\u0001</gray> <dark_gray>\u00B7</dark_gray> <gray>\u0001</gray>\u0001" : makeConcatWithConstants (Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_839] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_958] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test (Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/function/Predicate;
.const [_911] = MethodHandle invokeInterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z
.const [_914] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassManager lambda$getDefaults$1 (Ljava/util/List;Lcom/season/abilities/clazz/PlayerClass;)V
.const [_918] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassManager lambda$hasClass$2 (Lcom/season/abilities/clazz/PlayerClass;Lcom/season/abilities/clazz/PlayerClass;)Z
.const [_924] = MethodHandle invokeStatic Method java/lang/Integer sum (II)I
.const [_933] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
.const [_958] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassManager lambda$getDefaults$0 (Lcom/season/abilities/clazz/PlayerClass;Lcom/season/abilities/clazz/PlayerClass;)Z
.const [_973] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;
.end class
