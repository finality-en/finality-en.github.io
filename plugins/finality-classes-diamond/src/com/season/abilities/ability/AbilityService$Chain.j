.version 65 0
.class final super com/season/abilities/ability/AbilityService$Chain
.super java/lang/Record
.field private final hits I
.field private final lastHit J
.field private final target Ljava/util/UUID;

.method private <init> : (IJLjava/util/UUID;)V
    .code stack 3 locals 5
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     iload_1
L6:     putfield Field com/season/abilities/ability/AbilityService$Chain hits I
L9:     aload_0
L10:    lload_2
L11:    putfield Field com/season/abilities/ability/AbilityService$Chain lastHit J
L14:    aload_0
L15:    aload 4
L17:    putfield Field com/season/abilities/ability/AbilityService$Chain target Ljava/util/UUID;
L20:    return
L21:    
        .linenumbertable
            L0 53
        .end linenumbertable
    .end code
    .methodparameters
        hits
        lastHit
        target
    .end methodparameters
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_21]
L6:     areturn
L7:     
        .linenumbertable
            L0 53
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
            L0 53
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
            L0 53
        .end linenumbertable
    .end code
.end method

.method public hits : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService$Chain hits I
L4:     ireturn
L5:     
        .linenumbertable
            L0 53
        .end linenumbertable
    .end code
.end method

.method public lastHit : ()J
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService$Chain lastHit J
L4:     lreturn
L5:     
        .linenumbertable
            L0 53
        .end linenumbertable
    .end code
.end method

.method public target : ()Ljava/util/UUID;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService$Chain target Ljava/util/UUID;
L4:     areturn
L5:     
        .linenumbertable
            L0 53
        .end linenumbertable
    .end code
.end method
.sourcefile "AbilityService.java"
.nesthost com/season/abilities/ability/AbilityService
.record
    hits I
    lastHit J
    target Ljava/util/UUID;
.end record
.bootstrapmethods
.innerclasses
    com/season/abilities/ability/AbilityService$Chain com/season/abilities/ability/AbilityService Chain private static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_21] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Chain String hits;lastHit;target [_51] [_52] [_53] : toString (Lcom/season/abilities/ability/AbilityService$Chain;)Ljava/lang/String;
.const [_25] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Chain String hits;lastHit;target [_51] [_52] [_53] : hashCode (Lcom/season/abilities/ability/AbilityService$Chain;)I
.const [_29] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/AbilityService$Chain String hits;lastHit;target [_51] [_52] [_53] : equals (Lcom/season/abilities/ability/AbilityService$Chain;Ljava/lang/Object;)Z
.const [_51] = MethodHandle getField Field com/season/abilities/ability/AbilityService$Chain hits I
.const [_52] = MethodHandle getField Field com/season/abilities/ability/AbilityService$Chain lastHit J
.const [_53] = MethodHandle getField Field com/season/abilities/ability/AbilityService$Chain target Ljava/util/UUID;
.end class
