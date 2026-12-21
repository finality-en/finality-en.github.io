.version 65 0
.class final super com/season/abilities/hook/Papi$Inner
.super java/lang/Object

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 40
        .end linenumbertable
    .end code
.end method

.method static apply : (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokestatic Method me/clip/placeholderapi/PlaceholderAPI setPlaceholders (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
L5:     areturn
L6:     
        .linenumbertable
            L0 42
        .end linenumbertable
    .end code
.end method
.sourcefile "Papi.java"
.nesthost com/season/abilities/hook/Papi
.innerclasses
    com/season/abilities/hook/Papi$Inner com/season/abilities/hook/Papi Inner private static final
.end innerclasses
.end class
