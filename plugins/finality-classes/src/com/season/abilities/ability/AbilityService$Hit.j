.version 65 0
.class final super com/season/abilities/ability/AbilityService$Hit
.super java/lang/Record
.field private final attacker Lorg/bukkit/entity/Player;
.field private final weapon Ljava/lang/String;
.field private final melee Z

.method private <init> : (Lorg/bukkit/entity/Player;Ljava/lang/String;Z)V
    .code stack 2 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/ability/AbilityService$Hit attacker Lorg/bukkit/entity/Player;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/ability/AbilityService$Hit weapon Ljava/lang/String;
L14:    aload_0
L15:    iload_3
L16:    putfield Field com/season/abilities/ability/AbilityService$Hit melee Z
L19:    return
L20:    
        .linenumbertable
            L0 415
        .end linenumbertable
    .end code
    .methodparameters
        attacker
        weapon
        melee
    .end methodparameters
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_21]
L6:     areturn
L7:     
        .linenumbertable
            L0 415
        .end linenumbertable
    .end code
.end method

.method public final hashCode : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_25]
L6:     ireturn
L7:     
        .linenumbertable
            L0 415
        .end linenumbertable
    .end code
.end method

.method public final equals : (Ljava/lang/Object;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokedynamic [_29]
L7:     ireturn
L8:     
        .linenumbertable
            L0 415
        .end linenumbertable
    .end code
.end method

.method public attacker : ()Lorg/bukkit/entity/Player;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService$Hit attacker Lorg/bukkit/entity/Player;
L4:     areturn
L5:     
        .linenumbertable
            L0 415
        .end linenumbertable
    .end code
.end method

.method public weapon : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService$Hit weapon Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 415
        .end linenumbertable
    .end code
.end method

.method public melee : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService$Hit melee Z
L4:     ireturn
L5:     
        .linenumbertable
            L0 415
        .end linenumbertable
    .end code
.end method
.sourcefile "AbilityService.java"
.nesthost com/season/abilities/ability/AbilityService
.record
    attacker Lorg/bukkit/entity/Player;
    weapon Ljava/lang/String;
    melee Z
.end record
.bootstrapmethods
.innerclasses
    com/season/abilities/ability/AbilityService$Hit com/season/abilities/ability/AbilityService Hit private static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_21] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Hit String attacker;weapon;melee [_51] [_52] [_53] : toString (Lcom/season/abilities/ability/AbilityService$Hit;)Ljava/lang/String;
.const [_25] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Hit String attacker;weapon;melee [_51] [_52] [_53] : hashCode (Lcom/season/abilities/ability/AbilityService$Hit;)I
.const [_29] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Hit String attacker;weapon;melee [_51] [_52] [_53] : equals (Lcom/season/abilities/ability/AbilityService$Hit;Ljava/lang/Object;)Z
.const [_51] = MethodHandle getField Field com/season/abilities/ability/AbilityService$Hit attacker Lorg/bukkit/entity/Player;
.const [_52] = MethodHandle getField Field com/season/abilities/ability/AbilityService$Hit weapon Ljava/lang/String;
.const [_53] = MethodHandle getField Field com/season/abilities/ability/AbilityService$Hit melee Z
.end class
