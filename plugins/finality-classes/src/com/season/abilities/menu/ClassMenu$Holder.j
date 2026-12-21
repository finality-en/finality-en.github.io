.version 65 0
.class public final super com/season/abilities/menu/ClassMenu$Holder
.super java/lang/Object
.implements org/bukkit/inventory/InventoryHolder
.field private inventory Lorg/bukkit/inventory/Inventory;
.field private final classSlots Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/String;>;
.end fieldattributes
.field private extra Z
.field private firstPick Z
.field private profileSlot I

.method public <init> : ()V
    .code stack 3 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/HashMap
L8:     dup
L9:     invokespecial Method java/util/HashMap <init> ()V
L12:    putfield Field com/season/abilities/menu/ClassMenu$Holder classSlots Ljava/util/Map;
L15:    aload_0
L16:    iconst_m1
L17:    putfield Field com/season/abilities/menu/ClassMenu$Holder profileSlot I
L20:    return
L21:    
        .linenumbertable
            L0 591
            L4 593
            L15 597
        .end linenumbertable
    .end code
.end method

.method public getInventory : ()Lorg/bukkit/inventory/Inventory;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L4:     areturn
L5:     
        .linenumbertable
            L0 601
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end runtime
.end method
.sourcefile "ClassMenu.java"
.nesthost com/season/abilities/menu/ClassMenu
.innerclasses
    com/season/abilities/menu/ClassMenu$Holder com/season/abilities/menu/ClassMenu Holder public static final
.end innerclasses
.end class
