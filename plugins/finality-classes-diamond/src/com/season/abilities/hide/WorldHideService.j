.version 65 0
.class public final super com/season/abilities/hide/WorldHideService
.super java/lang/Object
.field public static final SEE_PERMISSION Ljava/lang/String; = "seasonabilities.hide.see"
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private enabled Z
.field private final hiddenWorlds Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Ljava/lang/String;>;
.end fieldattributes

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/HashSet
L8:     dup
L9:     invokespecial Method java/util/HashSet <init> ()V
L12:    putfield Field com/season/abilities/hide/WorldHideService hiddenWorlds Ljava/util/Set;
L15:    aload_0
L16:    aload_1
L17:    putfield Field com/season/abilities/hide/WorldHideService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    aload_0
L21:    invokevirtual Method com/season/abilities/hide/WorldHideService reloadFromConfig ()V
L24:    return
L25:    
        .linenumbertable
            L0 24
            L4 22
            L15 25
            L20 26
            L24 27
        .end linenumbertable
    .end code
.end method

.method public reloadFromConfig : ()V
    .code stack 4 locals 4
L0:     aload_0
L1:     aload_0
L2:     getfield Field com/season/abilities/hide/WorldHideService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L5:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L8:     ldc "world-hide.enabled"
L10:    iconst_1
L11:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getBoolean (Ljava/lang/String;Z)Z
L14:    putfield Field com/season/abilities/hide/WorldHideService enabled Z
L17:    aload_0
L18:    getfield Field com/season/abilities/hide/WorldHideService hiddenWorlds Ljava/util/Set;
L21:    invokeinterface InterfaceMethod java/util/Set clear ()V 1
L26:    aload_0
L27:    getfield Field com/season/abilities/hide/WorldHideService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L30:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L33:    ldc "world-hide.worlds"
L35:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L38:    astore_1
L39:    aload_1
L40:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L45:    astore_2

        .stack append Object java/util/List Object java/util/Iterator
L46:    aload_2
L47:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L52:    ifeq L102
L55:    aload_2
L56:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L61:    checkcast java/lang/String
L64:    astore_3
L65:    aload_3
L66:    ifnull L46
L69:    aload_3
L70:    invokevirtual Method java/lang/String isBlank ()Z
L73:    ifeq L79
L76:    goto L46

        .stack append Object java/lang/String
L79:    aload_0
L80:    getfield Field com/season/abilities/hide/WorldHideService hiddenWorlds Ljava/util/Set;
L83:    aload_3
L84:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L87:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L90:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L93:    invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L98:    pop
L99:    goto L46

        .stack chop 2
L102:   aload_0
L103:   invokevirtual Method com/season/abilities/hide/WorldHideService refreshAll ()V
L106:   return
L107:   
        .linenumbertable
            L0 30
            L17 31
            L26 32
            L39 33
            L65 34
            L76 35
            L79 37
            L99 38
            L102 39
            L106 40
        .end linenumbertable
    .end code
.end method

.method public isEnabled : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hide/WorldHideService enabled Z
L4:     ireturn
L5:     
        .linenumbertable
            L0 43
        .end linenumbertable
    .end code
.end method

.method public isHiddenWorld : (Ljava/lang/String;)Z
    .code stack 3 locals 2
L0:     aload_1
L1:     ifnonnull L6
L4:     iconst_0
L5:     ireturn

        .stack same
L6:     aload_0
L7:     getfield Field com/season/abilities/hide/WorldHideService hiddenWorlds Ljava/util/Set;
L10:    aload_1
L11:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L14:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L17:    invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L22:    ireturn
L23:    
        .linenumbertable
            L0 47
            L4 48
            L6 50
        .end linenumbertable
    .end code
.end method

.method public isPlayerHidden : (Lorg/bukkit/entity/Player;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/hide/WorldHideService enabled Z
L4:     ifeq L29
L7:     aload_0
L8:     aload_1
L9:     invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L14:    invokeinterface InterfaceMethod org/bukkit/World getName ()Ljava/lang/String; 1
L19:    invokevirtual Method com/season/abilities/hide/WorldHideService isHiddenWorld (Ljava/lang/String;)Z
L22:    ifeq L29
L25:    iconst_1
L26:    goto L30

        .stack same
L29:    iconst_0

        .stack stack_1 Integer
L30:    ireturn
L31:    
        .linenumbertable
            L0 54
        .end linenumbertable
    .end code
.end method

.method public canSee : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)Z
    .code stack 2 locals 3
L0:     aload_1
L1:     aload_2
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L7:     ifeq L12
L10:    iconst_1
L11:    ireturn

        .stack same
L12:    aload_0
L13:    aload_2
L14:    invokevirtual Method com/season/abilities/hide/WorldHideService isPlayerHidden (Lorg/bukkit/entity/Player;)Z
L17:    ifne L22
L20:    iconst_1
L21:    ireturn

        .stack same
L22:    aload_1
L23:    ldc "seasonabilities.hide.see"
L25:    invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L30:    ireturn
L31:    
        .linenumbertable
            L0 61
            L10 62
            L12 64
            L20 65
            L22 67
        .end linenumbertable
    .end code
.end method

.method public updatePair : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V
    .code stack 3 locals 3
L0:     aload_1
L1:     aload_2
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L7:     ifne L28
L10:    aload_1
L11:    invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L16:    ifeq L28
L19:    aload_2
L20:    invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L25:    ifne L29

        .stack same
L28:    return

        .stack same
L29:    aload_0
L30:    aload_1
L31:    aload_2
L32:    invokevirtual Method com/season/abilities/hide/WorldHideService canSee (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)Z
L35:    ifeq L52
L38:    aload_1
L39:    aload_0
L40:    getfield Field com/season/abilities/hide/WorldHideService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L43:    aload_2
L44:    invokeinterface InterfaceMethod org/bukkit/entity/Player showEntity (Lorg/bukkit/plugin/Plugin;Lorg/bukkit/entity/Entity;)V 3
L49:    goto L63

        .stack same
L52:    aload_1
L53:    aload_0
L54:    getfield Field com/season/abilities/hide/WorldHideService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L57:    aload_2
L58:    invokeinterface InterfaceMethod org/bukkit/entity/Player hideEntity (Lorg/bukkit/plugin/Plugin;Lorg/bukkit/entity/Entity;)V 3

        .stack same
L63:    return
L64:    
        .linenumbertable
            L0 71
            L28 72
            L29 74
            L38 75
            L52 77
            L63 79
        .end linenumbertable
    .end code
.end method

.method public updatePlayer : (Lorg/bukkit/entity/Player;)V
    .code stack 3 locals 4
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifne L10
L9:     return

        .stack same
L10:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L13:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L18:    astore_2

        .stack append Object java/util/Iterator
L19:    aload_2
L20:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L25:    ifeq L66
L28:    aload_2
L29:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L34:    checkcast org/bukkit/entity/Player
L37:    astore_3
L38:    aload_3
L39:    aload_1
L40:    invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L45:    ifeq L51
L48:    goto L19

        .stack append Object org/bukkit/entity/Player
L51:    aload_0
L52:    aload_3
L53:    aload_1
L54:    invokevirtual Method com/season/abilities/hide/WorldHideService updatePair (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V
L57:    aload_0
L58:    aload_1
L59:    aload_3
L60:    invokevirtual Method com/season/abilities/hide/WorldHideService updatePair (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V
L63:    goto L19

        .stack chop 2
L66:    return
L67:    
        .linenumbertable
            L0 83
            L9 84
            L10 86
            L38 87
            L48 88
            L51 90
            L57 91
            L63 92
            L66 93
        .end linenumbertable
    .end code
.end method

.method public refreshAll : ()V
    .code stack 3 locals 6
L0:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L3:     invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L6:     astore_1
L7:     aload_1
L8:     invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L13:    astore_2

        .stack append Object java/util/List Object java/util/Iterator
L14:    aload_2
L15:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L20:    ifeq L76
L23:    aload_2
L24:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L29:    checkcast org/bukkit/entity/Player
L32:    astore_3
L33:    aload_1
L34:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L39:    astore 4

        .stack append Object org/bukkit/entity/Player Object java/util/Iterator
L41:    aload 4
L43:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L48:    ifeq L73
L51:    aload 4
L53:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L58:    checkcast org/bukkit/entity/Player
L61:    astore 5
L63:    aload_0
L64:    aload_3
L65:    aload 5
L67:    invokevirtual Method com/season/abilities/hide/WorldHideService updatePair (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V
L70:    goto L41

        .stack chop 2
L73:    goto L14

        .stack chop 1
L76:    return
L77:    
        .linenumbertable
            L0 96
            L7 97
            L33 98
            L63 99
            L70 100
            L73 101
            L76 102
        .end linenumbertable
    .end code
.end method

.method public showAll : ()V
    .code stack 3 locals 6
L0:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L3:     invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L6:     astore_1
L7:     aload_1
L8:     invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L13:    astore_2

        .stack append Object java/util/List Object java/util/Iterator
L14:    aload_2
L15:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L20:    ifeq L92
L23:    aload_2
L24:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L29:    checkcast org/bukkit/entity/Player
L32:    astore_3
L33:    aload_1
L34:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L39:    astore 4

        .stack append Object org/bukkit/entity/Player Object java/util/Iterator
L41:    aload 4
L43:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L48:    ifeq L89
L51:    aload 4
L53:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L58:    checkcast org/bukkit/entity/Player
L61:    astore 5
L63:    aload_3
L64:    aload 5
L66:    invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L71:    ifne L86
L74:    aload_3
L75:    aload_0
L76:    getfield Field com/season/abilities/hide/WorldHideService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L79:    aload 5
L81:    invokeinterface InterfaceMethod org/bukkit/entity/Player showEntity (Lorg/bukkit/plugin/Plugin;Lorg/bukkit/entity/Entity;)V 3

        .stack same
L86:    goto L41

        .stack chop 2
L89:    goto L14

        .stack chop 1
L92:    return
L93:    
        .linenumbertable
            L0 106
            L7 107
            L33 108
            L63 109
            L74 110
            L86 112
            L89 113
            L92 114
        .end linenumbertable
    .end code
.end method
.sourcefile "WorldHideService.java"
.end class
