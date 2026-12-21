.version 65 0
.class final super com/season/abilities/ability/BleedService$Bleed
.super java/lang/Record
.field private final source Ljava/util/UUID;
.field private final endsAt J
.field private final nextTick J

.method private <init> : (Ljava/util/UUID;JJ)V
    .code stack 3 locals 6
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/ability/BleedService$Bleed source Ljava/util/UUID;
L9:     aload_0
L10:    lload_2
L11:    putfield Field com/season/abilities/ability/BleedService$Bleed endsAt J
L14:    aload_0
L15:    lload 4
L17:    putfield Field com/season/abilities/ability/BleedService$Bleed nextTick J
L20:    return
L21:    
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
    .methodparameters
        source
        endsAt
        nextTick
    .end methodparameters
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_20]
L6:     areturn
L7:     
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method public final hashCode : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_24]
L6:     ireturn
L7:     
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method public final equals : (Ljava/lang/Object;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokedynamic [_28]
L7:     ireturn
L8:     
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method public source : ()Ljava/util/UUID;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService$Bleed source Ljava/util/UUID;
L4:     areturn
L5:     
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method public endsAt : ()J
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService$Bleed endsAt J
L4:     lreturn
L5:     
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method

.method public nextTick : ()J
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService$Bleed nextTick J
L4:     lreturn
L5:     
        .linenumbertable
            L0 37
        .end linenumbertable
    .end code
.end method
.sourcefile "BleedService.java"
.nesthost com/season/abilities/ability/BleedService
.record
    source Ljava/util/UUID;
    endsAt J
    nextTick J
.end record
.bootstrapmethods
.innerclasses
    com/season/abilities/ability/BleedService$Bleed com/season/abilities/ability/BleedService Bleed private static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_20] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/BleedService$Bleed String source;endsAt;nextTick [_50] [_51] [_52] : toString (Lcom/season/abilities/ability/BleedService$Bleed;)Ljava/lang/String;
.const [_24] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/BleedService$Bleed String source;endsAt;nextTick [_50] [_51] [_52] : hashCode (Lcom/season/abilities/ability/BleedService$Bleed;)I
.const [_28] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/ability/BleedService$Bleed String source;endsAt;nextTick [_50] [_51] [_52] : equals (Lcom/season/abilities/ability/BleedService$Bleed;Ljava/lang/Object;)Z
.const [_50] = MethodHandle getField Field com/season/abilities/ability/BleedService$Bleed source Ljava/util/UUID;
.const [_51] = MethodHandle getField Field com/season/abilities/ability/BleedService$Bleed endsAt J
.const [_52] = MethodHandle getField Field com/season/abilities/ability/BleedService$Bleed nextTick J
.end class
