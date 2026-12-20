.version 65 0
.class public final super com/season/abilities/api/SeasonAbilitiesAPI
.super java/lang/Object

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 20
            L4 21
        .end linenumbertable
    .end code
.end method

.method private static manager : ()Lcom/season/abilities/clazz/ClassManager;
    .code stack 1 locals 0
L0:     invokestatic Method com/season/abilities/SeasonAbilitiesPlugin getInstance ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L3:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getClassManager ()Lcom/season/abilities/clazz/ClassManager;
L6:     areturn
L7:     
        .linenumbertable
            L0 24
        .end linenumbertable
    .end code
.end method

.method public static selectClass : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 3 locals 2
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     aload_0
L4:     aload_1
L5:     invokevirtual Method com/season/abilities/clazz/ClassManager selectClass (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 28
        .end linenumbertable
    .end code
.end method

.method public static selectClass : (Lorg/bukkit/entity/Player;Ljava/lang/String;)Z
    .code stack 2 locals 3
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L6:     aload_1
L7:     invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L10:    astore_2
L11:    aload_2
L12:    aload_0
L13:    invokedynamic [_38]
L18:    invokevirtual Method java/util/Optional filter (Ljava/util/function/Predicate;)Ljava/util/Optional;
L21:    invokevirtual Method java/util/Optional isPresent ()Z
L24:    ireturn
L25:    
        .linenumbertable
            L0 32
            L11 33
        .end linenumbertable
    .end code
.end method

.method public static openMenu : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     aload_0
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager openMenu (Lorg/bukkit/entity/Player;)V
L7:     return
L8:     
        .linenumbertable
            L0 37
            L7 38
        .end linenumbertable
    .end code
.end method

.method public static getClass : (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     aload_0
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
L7:     areturn
L8:     
        .linenumbertable
            L0 41
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public static getClass : (Ljava/util/UUID;)Ljava/util/Optional;
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     aload_0
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Ljava/util/UUID;)Ljava/util/Optional;
L7:     areturn
L8:     
        .linenumbertable
            L0 45
        .end linenumbertable
    .end code
    .signature (Ljava/util/UUID;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public static getSpecial : (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     aload_0
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L9:     invokevirtual Method com/season/abilities/clazz/ClassManager getSpecial (Ljava/util/UUID;)Ljava/util/Optional;
L12:    areturn
L13:    
        .linenumbertable
            L0 50
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;)Ljava/util/Optional<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public static getAllClasses : (Lorg/bukkit/entity/Player;)Ljava/util/List;
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     aload_0
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L9:     invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L12:    areturn
L13:    
        .linenumbertable
            L0 55
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;)Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public static hasChosenClass : (Lorg/bukkit/entity/Player;)Z
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     aload_0
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L7:     ireturn
L8:     
        .linenumbertable
            L0 59
        .end linenumbertable
    .end code
.end method

.method public static getClasses : ()Ljava/util/Collection;
    .code stack 1 locals 0
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L6:     invokevirtual Method com/season/abilities/clazz/ClassRegistry all ()Ljava/util/Collection;
L9:     areturn
L10:    
        .linenumbertable
            L0 63
        .end linenumbertable
    .end code
    .signature ()Ljava/util/Collection<Lcom/season/abilities/clazz/PlayerClass;>;
.end method

.method public static createResetToken : (I)Lorg/bukkit/inventory/ItemStack;
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/SeasonAbilitiesPlugin getInstance ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L3:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getResetToken ()Lcom/season/abilities/menu/ResetToken;
L6:     iload_0
L7:     invokevirtual Method com/season/abilities/menu/ResetToken create (I)Lorg/bukkit/inventory/ItemStack;
L10:    areturn
L11:    
        .linenumbertable
            L0 68
        .end linenumbertable
    .end code
.end method

.method public static isResetToken : (Lorg/bukkit/inventory/ItemStack;)Z
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/SeasonAbilitiesPlugin getInstance ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L3:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getResetToken ()Lcom/season/abilities/menu/ResetToken;
L6:     aload_0
L7:     invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L10:    ireturn
L11:    
        .linenumbertable
            L0 72
        .end linenumbertable
    .end code
.end method

.method public static giveWebwalker : (Lorg/bukkit/entity/Player;II)V
    .code stack 4 locals 3
L0:     invokestatic Method com/season/abilities/SeasonAbilitiesPlugin getInstance ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L3:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getWebwalker ()Lcom/season/abilities/effect/WebwalkerService;
L6:     aload_0
L7:     iload_1
L8:     iload_2
L9:     invokevirtual Method com/season/abilities/effect/WebwalkerService giveTimed (Lorg/bukkit/entity/Player;II)V
L12:    return
L13:    
        .linenumbertable
            L0 77
            L12 78
        .end linenumbertable
    .end code
.end method

.method public static getWebwalkerLevel : (Lorg/bukkit/entity/Player;)I
    .code stack 2 locals 1
L0:     invokestatic Method com/season/abilities/SeasonAbilitiesPlugin getInstance ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L3:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getWebwalker ()Lcom/season/abilities/effect/WebwalkerService;
L6:     aload_0
L7:     invokevirtual Method com/season/abilities/effect/WebwalkerService level (Lorg/bukkit/entity/Player;)I
L10:    ireturn
L11:    
        .linenumbertable
            L0 82
        .end linenumbertable
    .end code
.end method

.method public static getSeasonId : ()Ljava/lang/String;
    .code stack 1 locals 0
L0:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI manager ()Lcom/season/abilities/clazz/ClassManager;
L3:     invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L6:     areturn
L7:     
        .linenumbertable
            L0 86
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$selectClass$0 : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokestatic Method com/season/abilities/api/SeasonAbilitiesAPI selectClass (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L5:     ireturn
L6:     
        .linenumbertable
            L0 33
        .end linenumbertable
    .end code
.end method
.sourcefile "SeasonAbilitiesAPI.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_38] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_137] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test (Lorg/bukkit/entity/Player;)Ljava/util/function/Predicate;
.const [_137] = MethodHandle invokeStatic Method com/season/abilities/api/SeasonAbilitiesAPI lambda$selectClass$0 (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
.end class
