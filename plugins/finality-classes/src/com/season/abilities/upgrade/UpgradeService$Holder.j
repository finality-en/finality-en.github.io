.version 65 0
.class public final super com/season/abilities/upgrade/UpgradeService$Holder
.super java/lang/Object
.implements org/bukkit/inventory/InventoryHolder
.field private inventory Lorg/bukkit/inventory/Inventory;
.field final classSlots Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/String;>;
.end fieldattributes
.field chance I

.method public <init> : ()V
    .code stack 3 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/HashMap
L8:     dup
L9:     invokespecial Method java/util/HashMap <init> ()V
L12:    putfield Field com/season/abilities/upgrade/UpgradeService$Holder classSlots Ljava/util/Map;
L15:    return
L16:    
        .linenumbertable
            L0 274
            L4 276
        .end linenumbertable
    .end code
.end method

.method public getInventory : ()Lorg/bukkit/inventory/Inventory;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/upgrade/UpgradeService$Holder inventory Lorg/bukkit/inventory/Inventory;
L4:     areturn
L5:     
        .linenumbertable
            L0 281
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end runtime
.end method
.sourcefile "UpgradeService.java"
.nesthost com/season/abilities/upgrade/UpgradeService
.innerclasses
    com/season/abilities/upgrade/UpgradeService$Holder com/season/abilities/upgrade/UpgradeService Holder public static final
.end innerclasses
.end class
