.version 65 0
.class public final super com/season/abilities/hook/DiscordBot$Embed
.super java/lang/Record
.field private final description Ljava/lang/String;
.field private final color I
.field private final author Ljava/lang/String;
.field private final authorIcon Ljava/lang/String;
.field private final thumbnail Ljava/lang/String;
.field private final footer Ljava/lang/String;

.method public <init> : (Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .code stack 2 locals 7
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/hook/DiscordBot$Embed description Ljava/lang/String;
L9:     aload_0
L10:    iload_2
L11:    putfield Field com/season/abilities/hook/DiscordBot$Embed color I
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/hook/DiscordBot$Embed author Ljava/lang/String;
L19:    aload_0
L20:    aload 4
L22:    putfield Field com/season/abilities/hook/DiscordBot$Embed authorIcon Ljava/lang/String;
L25:    aload_0
L26:    aload 5
L28:    putfield Field com/season/abilities/hook/DiscordBot$Embed thumbnail Ljava/lang/String;
L31:    aload_0
L32:    aload 6
L34:    putfield Field com/season/abilities/hook/DiscordBot$Embed footer Ljava/lang/String;
L37:    return
L38:    
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
    .methodparameters
        description
        color
        author
        authorIcon
        thumbnail
        footer
    .end methodparameters
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_29]
L6:     areturn
L7:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method public final hashCode : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_33]
L6:     ireturn
L7:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method public final equals : (Ljava/lang/Object;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokedynamic [_37]
L7:     ireturn
L8:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method public description : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/DiscordBot$Embed description Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method public color : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/DiscordBot$Embed color I
L4:     ireturn
L5:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method public author : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/DiscordBot$Embed author Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method public authorIcon : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/DiscordBot$Embed authorIcon Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method public thumbnail : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/DiscordBot$Embed thumbnail Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method

.method public footer : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/DiscordBot$Embed footer Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 25
        .end linenumbertable
    .end code
.end method
.sourcefile "DiscordBot.java"
.nesthost com/season/abilities/hook/DiscordBot
.record
    description Ljava/lang/String;
    color I
    author Ljava/lang/String;
    authorIcon Ljava/lang/String;
    thumbnail Ljava/lang/String;
    footer Ljava/lang/String;
.end record
.bootstrapmethods
.innerclasses
    com/season/abilities/hook/DiscordBot$Embed com/season/abilities/hook/DiscordBot Embed public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_29] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/hook/DiscordBot$Embed String description;color;author;authorIcon;thumbnail;footer [_57] [_58] [_59] [_60] [_61] [_62] : toString (Lcom/season/abilities/hook/DiscordBot$Embed;)Ljava/lang/String;
.const [_33] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/hook/DiscordBot$Embed String description;color;author;authorIcon;thumbnail;footer [_57] [_58] [_59] [_60] [_61] [_62] : hashCode (Lcom/season/abilities/hook/DiscordBot$Embed;)I
.const [_37] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/hook/DiscordBot$Embed String description;color;author;authorIcon;thumbnail;footer [_57] [_58] [_59] [_60] [_61] [_62] : equals (Lcom/season/abilities/hook/DiscordBot$Embed;Ljava/lang/Object;)Z
.const [_57] = MethodHandle getField Field com/season/abilities/hook/DiscordBot$Embed description Ljava/lang/String;
.const [_58] = MethodHandle getField Field com/season/abilities/hook/DiscordBot$Embed color I
.const [_59] = MethodHandle getField Field com/season/abilities/hook/DiscordBot$Embed author Ljava/lang/String;
.const [_60] = MethodHandle getField Field com/season/abilities/hook/DiscordBot$Embed authorIcon Ljava/lang/String;
.const [_61] = MethodHandle getField Field com/season/abilities/hook/DiscordBot$Embed thumbnail Ljava/lang/String;
.const [_62] = MethodHandle getField Field com/season/abilities/hook/DiscordBot$Embed footer Ljava/lang/String;
.end class
