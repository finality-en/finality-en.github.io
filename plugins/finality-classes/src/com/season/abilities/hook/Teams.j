.version 65 0
.class public final super com/season/abilities/hook/Teams
.super java/lang/Object

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 12
            L4 13
        .end linenumbertable
    .end code
.end method

.method public static sameTeam : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;Ljava/lang/String;)Z
    .code stack 2 locals 5
L0:     aload_0
L1:     aload_1
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L7:     ifeq L12
L10:    iconst_1
L11:    ireturn

        .stack same
L12:    aload_2
L13:    ifnull L66
L16:    aload_2
L17:    invokevirtual Method java/lang/String isBlank ()Z
L20:    ifne L66
L23:    invokestatic Method com/season/abilities/hook/Papi enabled ()Z
L26:    ifeq L66
L29:    aload_0
L30:    aload_2
L31:    invokestatic Method com/season/abilities/hook/Papi apply (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
L34:    astore_3
L35:    aload_1
L36:    aload_2
L37:    invokestatic Method com/season/abilities/hook/Papi apply (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
L40:    astore 4
L42:    aload_3
L43:    invokestatic Method com/season/abilities/hook/Papi isBlank (Ljava/lang/String;)Z
L46:    ifne L64
L49:    aload 4
L51:    invokestatic Method com/season/abilities/hook/Papi isBlank (Ljava/lang/String;)Z
L54:    ifne L64
L57:    aload_3
L58:    aload 4
L60:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L63:    ireturn

        .stack append Object java/lang/String Object java/lang/String
L64:    iconst_0
L65:    ireturn

        .stack chop 2
L66:    aload_0
L67:    invokeinterface InterfaceMethod org/bukkit/entity/Player getScoreboard ()Lorg/bukkit/scoreboard/Scoreboard; 1
L72:    aload_0
L73:    invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L78:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Scoreboard getEntryTeam (Ljava/lang/String;)Lorg/bukkit/scoreboard/Team; 2
L83:    astore_3
L84:    aload_3
L85:    ifnull L107
L88:    aload_3
L89:    aload_1
L90:    invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L95:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Team hasEntry (Ljava/lang/String;)Z 2
L100:   ifeq L107
L103:   iconst_1
L104:   goto L108

        .stack append Object org/bukkit/scoreboard/Team
L107:   iconst_0

        .stack stack_1 Integer
L108:   ireturn
L109:   
        .linenumbertable
            L0 16
            L10 17
            L12 19
            L29 20
            L35 21
            L42 22
            L57 23
            L64 25
            L66 27
            L84 28
        .end linenumbertable
    .end code
.end method
.sourcefile "Teams.java"
.end class
