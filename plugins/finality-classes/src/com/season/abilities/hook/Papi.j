.version 65 0
.class public final super com/season/abilities/hook/Papi
.super java/lang/Object
.field private static final UNRESOLVED Ljava/util/regex/Pattern;

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 13
            L4 14
        .end linenumbertable
    .end code
.end method

.method public static enabled : ()Z
    .code stack 2 locals 0
L0:     invokestatic Method org/bukkit/Bukkit getPluginManager ()Lorg/bukkit/plugin/PluginManager;
L3:     ldc "PlaceholderAPI"
L5:     invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager isPluginEnabled (Ljava/lang/String;)Z 2
L10:    ireturn
L11:    
        .linenumbertable
            L0 17
        .end linenumbertable
    .end code
.end method

.method public static apply : (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
    .code stack 2 locals 3
L0:     aload_1
L1:     ifnull L19
L4:     aload_1
L5:     bipush 37
L7:     invokevirtual Method java/lang/String indexOf (I)I
L10:    iflt L19
L13:    invokestatic Method com/season/abilities/hook/Papi enabled ()Z
L16:    ifne L21

        .stack same
L19:    aload_1
L20:    areturn
        .catch java/lang/Throwable from L21 to L26 using L27

        .stack same
L21:    aload_0
L22:    aload_1
L23:    invokestatic Method com/season/abilities/hook/Papi$Inner apply (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
L26:    areturn

        .stack stack_1 Object java/lang/Throwable
L27:    astore_2
L28:    aload_1
L29:    areturn
L30:    
        .linenumbertable
            L0 21
            L19 22
            L21 25
            L27 26
            L28 27
        .end linenumbertable
    .end code
.end method

.method public static isBlank : (Ljava/lang/String;)Z
    .code stack 3 locals 2
L0:     aload_0
L1:     ifnonnull L6
L4:     iconst_1
L5:     ireturn

        .stack same
L6:     aload_0
L7:     ldc "[&\u00A7][0-9a-fk-orA-FK-OR]"
L9:     ldc ""
L11:    invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L14:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L17:    astore_1
L18:    aload_1
L19:    invokevirtual Method java/lang/String isEmpty ()Z
L22:    ifne L38
L25:    getstatic Field com/season/abilities/hook/Papi UNRESOLVED Ljava/util/regex/Pattern;
L28:    aload_0
L29:    invokevirtual Method java/util/regex/Pattern matcher (Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
L32:    invokevirtual Method java/util/regex/Matcher find ()Z
L35:    ifeq L42

        .stack append Object java/lang/String
L38:    iconst_1
L39:    goto L43

        .stack same
L42:    iconst_0

        .stack stack_1 Integer
L43:    ireturn
L44:    
        .linenumbertable
            L0 33
            L4 34
            L6 36
            L18 37
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 1 locals 0
L0:     ldc "%[A-Za-z0-9_]+%"
L2:     invokestatic Method java/util/regex/Pattern compile (Ljava/lang/String;)Ljava/util/regex/Pattern;
L5:     putstatic Field com/season/abilities/hook/Papi UNRESOLVED Ljava/util/regex/Pattern;
L8:     return
L9:     
        .linenumbertable
            L0 11
        .end linenumbertable
    .end code
.end method
.sourcefile "Papi.java"
.nestmembers com/season/abilities/hook/Papi$Inner
.innerclasses
    com/season/abilities/hook/Papi$Inner com/season/abilities/hook/Papi Inner private static final
.end innerclasses
.end class
