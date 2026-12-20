.version 65 0
.class public final super com/season/abilities/clazz/PlayerClass$EffectSpec
.super java/lang/Record
.field private final type Lorg/bukkit/potion/PotionEffectType;
.field private final amplifier I
.field private final label Ljava/lang/String;
.field private final custom Ljava/lang/String;
.field private final value D

.method public <init> : (Lorg/bukkit/potion/PotionEffectType;ILjava/lang/String;)V
    .code stack 7 locals 4
L0:     aload_0
L1:     aload_1
L2:     iload_2
L3:     aload_3
L4:     aconst_null
L5:     dconst_0
L6:     invokespecial Method com/season/abilities/clazz/PlayerClass$EffectSpec <init> (Lorg/bukkit/potion/PotionEffectType;ILjava/lang/String;Ljava/lang/String;D)V
L9:     return
L10:    
        .linenumbertable
            L0 23
            L9 24
        .end linenumbertable
    .end code
.end method

.method public <init> : (Lorg/bukkit/potion/PotionEffectType;ILjava/lang/String;Ljava/lang/String;)V
    .code stack 7 locals 5
L0:     aload_0
L1:     aload_1
L2:     iload_2
L3:     aload_3
L4:     aload 4
L6:     iload_2
L7:     iconst_1
L8:     iadd
L9:     i2d
L10:    invokespecial Method com/season/abilities/clazz/PlayerClass$EffectSpec <init> (Lorg/bukkit/potion/PotionEffectType;ILjava/lang/String;Ljava/lang/String;D)V
L13:    return
L14:    
        .linenumbertable
            L0 27
            L13 28
        .end linenumbertable
    .end code
.end method

.method public <init> : (Lorg/bukkit/potion/PotionEffectType;ILjava/lang/String;Ljava/lang/String;D)V
    .code stack 3 locals 7
L0:     aload_0
L1:     invokespecial Method java/lang/Record <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/clazz/PlayerClass$EffectSpec type Lorg/bukkit/potion/PotionEffectType;
L9:     aload_0
L10:    iload_2
L11:    putfield Field com/season/abilities/clazz/PlayerClass$EffectSpec amplifier I
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/clazz/PlayerClass$EffectSpec label Ljava/lang/String;
L19:    aload_0
L20:    aload 4
L22:    putfield Field com/season/abilities/clazz/PlayerClass$EffectSpec custom Ljava/lang/String;
L25:    aload_0
L26:    dload 5
L28:    putfield Field com/season/abilities/clazz/PlayerClass$EffectSpec value D
L31:    return
L32:    
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
    .methodparameters
        type
        amplifier
        label
        custom
        value
    .end methodparameters
.end method

.method public isVanilla : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass$EffectSpec type Lorg/bukkit/potion/PotionEffectType;
L4:     ifnull L11
L7:     iconst_1
L8:     goto L12

        .stack same
L11:    iconst_0

        .stack stack_1 Integer
L12:    ireturn
L13:    
        .linenumbertable
            L0 31
        .end linenumbertable
    .end code
.end method

.method public final toString : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_31]
L6:     areturn
L7:     
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method

.method public final hashCode : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     invokedynamic [_35]
L6:     ireturn
L7:     
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method

.method public final equals : (Ljava/lang/Object;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokedynamic [_39]
L7:     ireturn
L8:     
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method

.method public type : ()Lorg/bukkit/potion/PotionEffectType;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass$EffectSpec type Lorg/bukkit/potion/PotionEffectType;
L4:     areturn
L5:     
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method

.method public amplifier : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass$EffectSpec amplifier I
L4:     ireturn
L5:     
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method

.method public label : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass$EffectSpec label Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method

.method public custom : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass$EffectSpec custom Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method

.method public value : ()D
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass$EffectSpec value D
L4:     dreturn
L5:     
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method
.sourcefile "PlayerClass.java"
.nesthost com/season/abilities/clazz/PlayerClass
.record
    type Lorg/bukkit/potion/PotionEffectType;
    amplifier I
    label Ljava/lang/String;
    custom Ljava/lang/String;
    value D
.end record
.bootstrapmethods
.innerclasses
    com/season/abilities/clazz/PlayerClass$EffectSpec com/season/abilities/clazz/PlayerClass EffectSpec public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_31] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/clazz/PlayerClass$EffectSpec String type;amplifier;label;custom;value [_65] [_66] [_67] [_68] [_69] : toString (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Ljava/lang/String;
.const [_35] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/clazz/PlayerClass$EffectSpec String type;amplifier;label;custom;value [_65] [_66] [_67] [_68] [_69] : hashCode (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)I
.const [_39] = InvokeDynamic invokeStatic Method java/lang/runtime/ObjectMethods bootstrap (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object; Class com/season/abilities/clazz/PlayerClass$EffectSpec String type;amplifier;label;custom;value [_65] [_66] [_67] [_68] [_69] : equals (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;Ljava/lang/Object;)Z
.const [_65] = MethodHandle getField Field com/season/abilities/clazz/PlayerClass$EffectSpec type Lorg/bukkit/potion/PotionEffectType;
.const [_66] = MethodHandle getField Field com/season/abilities/clazz/PlayerClass$EffectSpec amplifier I
.const [_67] = MethodHandle getField Field com/season/abilities/clazz/PlayerClass$EffectSpec label Ljava/lang/String;
.const [_68] = MethodHandle getField Field com/season/abilities/clazz/PlayerClass$EffectSpec custom Ljava/lang/String;
.const [_69] = MethodHandle getField Field com/season/abilities/clazz/PlayerClass$EffectSpec value D
.end class
