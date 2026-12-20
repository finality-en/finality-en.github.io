.version 65 0
.class final super com/season/abilities/roll/RollMenu$Tile
.super java/lang/Record
.field private final pc Lcom/season/abilities/clazz/PlayerClass;
.field private final trash Lcom/season/abilities/roll/RollMenu$Trash;

.method private <init> : (Lcom/season/abilities/clazz/PlayerClass;Lcom/season/abilities/roll/RollMenu$Trash;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/roll/RollMenu$Tile pc Lcom/season/abilities/clazz/PlayerClass;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/roll/RollMenu$Tile trash Lcom/season/abilities/roll/RollMenu$Trash;
L14:    return
L15:    
        .linenumbertable
            L0 85
        .end linenumbertable
    .end code
    .methodparameters
        pc
        trash
    .end methodparameters
.end method

.method isTrash : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu$Tile trash Lcom/season/abilities/roll/RollMenu$Trash;
L4:     ifnull L11
L7:     iconst_1
L8:     goto L12

        .stack same
L11:    iconst_0

        .stack stack_1 Integer
L12:    ireturn
L13:    
        .linenumbertable
            L0 87
        .end linenumbertable
    .end code
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_17]
L6:     areturn
L7:     
        .linenumbertable
            L0 85
        .end linenumbertable
    .end code
.end method

.method public final hashCode : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_21]
L6:     ireturn
L7:     
        .linenumbertable
            L0 85
        .end linenumbertable
    .end code
.end method

.method public final equals : (Ljava/lang/Object;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokedynamic [_25]
L7:     ireturn
L8:     
        .linenumbertable
            L0 85
        .end linenumbertable
    .end code
.end method

.method public pc : ()Lcom/season/abilities/clazz/PlayerClass;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu$Tile pc Lcom/season/abilities/clazz/PlayerClass;
L4:     areturn
L5:     
        .linenumbertable
            L0 85
        .end linenumbertable
    .end code
.end method

.method public trash : ()Lcom/season/abilities/roll/RollMenu$Trash;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu$Tile trash Lcom/season/abilities/roll/RollMenu$Trash;
L4:     areturn
L5:     
        .linenumbertable
            L0 85
        .end linenumbertable
    .end code
.end method
.sourcefile "RollMenu.java"
.nesthost com/season/abilities/roll/RollMenu
.record
    pc Lcom/season/abilities/clazz/PlayerClass;
    trash Lcom/season/abilities/roll/RollMenu$Trash;
.end record
.bootstrapmethods
.innerclasses
    com/season/abilities/roll/RollMenu$Tile com/season/abilities/roll/RollMenu Tile private static final
    com/season/abilities/roll/RollMenu$Trash com/season/abilities/roll/RollMenu Trash private static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_17] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/roll/RollMenu$Tile String pc;trash [_50] [_51] : toString (Lcom/season/abilities/roll/RollMenu$Tile;)Ljava/lang/String;
.const [_21] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/roll/RollMenu$Tile String pc;trash [_50] [_51] : hashCode (Lcom/season/abilities/roll/RollMenu$Tile;)I
.const [_25] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/roll/RollMenu$Tile String pc;trash [_50] [_51] : equals (Lcom/season/abilities/roll/RollMenu$Tile;Ljava/lang/Object;)Z
.const [_50] = MethodHandle getField Field com/season/abilities/roll/RollMenu$Tile pc Lcom/season/abilities/clazz/PlayerClass;
.const [_51] = MethodHandle getField Field com/season/abilities/roll/RollMenu$Tile trash Lcom/season/abilities/roll/RollMenu$Trash;
.end class
