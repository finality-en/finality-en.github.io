.version 65 0
.class final super com/season/abilities/roll/RollMenu$Trash
.super java/lang/Record
.field private final material Lorg/bukkit/Material;
.field private final name Ljava/lang/String;
.field private final lore Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private final weight D

.method private <init> : (Lorg/bukkit/Material;Ljava/lang/String;Ljava/util/List;D)V
    .code stack 3 locals 6
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/roll/RollMenu$Trash material Lorg/bukkit/Material;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/roll/RollMenu$Trash name Ljava/lang/String;
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/roll/RollMenu$Trash lore Ljava/util/List;
L19:    aload_0
L20:    dload 4
L22:    putfield Field com/season/abilities/roll/RollMenu$Trash weight D
L25:    return
L26:    
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
    .methodparameters
        material
        name
        lore
        weight
    .end methodparameters
    .signature (Lorg/bukkit/Material;Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;D)V
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_25]
L6:     areturn
L7:     
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
.end method

.method public final hashCode : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_29]
L6:     ireturn
L7:     
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
.end method

.method public final equals : (Ljava/lang/Object;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokedynamic [_33]
L7:     ireturn
L8:     
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
.end method

.method public material : ()Lorg/bukkit/Material;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu$Trash material Lorg/bukkit/Material;
L4:     areturn
L5:     
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
.end method

.method public name : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu$Trash name Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
.end method

.method public lore : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu$Trash lore Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public weight : ()D
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/roll/RollMenu$Trash weight D
L4:     dreturn
L5:     
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
.end method
.sourcefile "RollMenu.java"
.nesthost com/season/abilities/roll/RollMenu
.record
    material Lorg/bukkit/Material;
    name Ljava/lang/String;
    lore Ljava/util/List;     .attributes
        .signature Ljava/util/List<Ljava/lang/String;>;
    .end attributes
    weight D
.end record
.bootstrapmethods
.innerclasses
    com/season/abilities/roll/RollMenu$Trash com/season/abilities/roll/RollMenu Trash private static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_25] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/roll/RollMenu$Trash String material;name;lore;weight [_60] [_61] [_62] [_63] : toString (Lcom/season/abilities/roll/RollMenu$Trash;)Ljava/lang/String;
.const [_29] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/roll/RollMenu$Trash String material;name;lore;weight [_60] [_61] [_62] [_63] : hashCode (Lcom/season/abilities/roll/RollMenu$Trash;)I
.const [_33] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/roll/RollMenu$Trash String material;name;lore;weight [_60] [_61] [_62] [_63] : equals (Lcom/season/abilities/roll/RollMenu$Trash;Ljava/lang/Object;)Z
.const [_60] = MethodHandle getField Field com/season/abilities/roll/RollMenu$Trash material Lorg/bukkit/Material;
.const [_61] = MethodHandle getField Field com/season/abilities/roll/RollMenu$Trash name Ljava/lang/String;
.const [_62] = MethodHandle getField Field com/season/abilities/roll/RollMenu$Trash lore Ljava/util/List;
.const [_63] = MethodHandle getField Field com/season/abilities/roll/RollMenu$Trash weight D
.end class
