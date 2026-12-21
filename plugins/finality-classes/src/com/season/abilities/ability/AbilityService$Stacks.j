.version 65 0
.class final super com/season/abilities/ability/AbilityService$Stacks
.super java/lang/Record
.field private final count I
.field private final expiresAt J

.method private <init> : (IJ)V
    .code stack 3 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     iload_1
L6:     putfield Field com/season/abilities/ability/AbilityService$Stacks count I
L9:     aload_0
L10:    lload_2
L11:    putfield Field com/season/abilities/ability/AbilityService$Stacks expiresAt J
L14:    return
L15:    
        .linenumbertable
            L0 49
        .end linenumbertable
    .end code
    .methodparameters
        count
        expiresAt
    .end methodparameters
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_17]
L6:     areturn
L7:     
        .linenumbertable
            L0 49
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
            L0 49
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
            L0 49
        .end linenumbertable
    .end code
.end method

.method public count : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService$Stacks count I
L4:     ireturn
L5:     
        .linenumbertable
            L0 49
        .end linenumbertable
    .end code
.end method

.method public expiresAt : ()J
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService$Stacks expiresAt J
L4:     lreturn
L5:     
        .linenumbertable
            L0 49
        .end linenumbertable
    .end code
.end method
.sourcefile "AbilityService.java"
.nesthost com/season/abilities/ability/AbilityService
.record
    count I
    expiresAt J
.end record
.bootstrapmethods
.innerclasses
    com/season/abilities/ability/AbilityService$Stacks com/season/abilities/ability/AbilityService Stacks private static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_17] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Stacks String count;expiresAt [_46] [_47] : toString (Lcom/season/abilities/ability/AbilityService$Stacks;)Ljava/lang/String;
.const [_21] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Stacks String count;expiresAt [_46] [_47] : hashCode (Lcom/season/abilities/ability/AbilityService$Stacks;)I
.const [_25] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Stacks String count;expiresAt [_46] [_47] : equals (Lcom/season/abilities/ability/AbilityService$Stacks;Ljava/lang/Object;)Z
.const [_46] = MethodHandle getField Field com/season/abilities/ability/AbilityService$Stacks count I
.const [_47] = MethodHandle getField Field [_8] expiresAt J
.const [_8] = Class [_10]
.const [_10] = Utf8 com/season/abilities/ability/AbilityService$Stacks
.end class
