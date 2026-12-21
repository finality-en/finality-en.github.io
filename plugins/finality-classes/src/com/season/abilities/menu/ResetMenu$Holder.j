.version 65 0
.class public final super com/season/abilities/menu/ResetMenu$Holder
.super java/lang/Object
.implements org/bukkit/inventory/InventoryHolder
.field private inventory Lorg/bukkit/inventory/Inventory;
.field private confirmSlot I
.field private backSlot I

.method public <init> : ()V
    .code stack 2 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     iconst_m1
L6:     putfield Field com/season/abilities/menu/ResetMenu$Holder confirmSlot I
L9:     aload_0
L10:    iconst_m1
L11:    putfield Field com/season/abilities/menu/ResetMenu$Holder backSlot I
L14:    return
L15:    
        .linenumbertable
            L0 142
            L4 144
            L9 145
        .end linenumbertable
    .end code
.end method

.method public getInventory : ()Lorg/bukkit/inventory/Inventory;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ResetMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L4:     areturn
L5:     
        .linenumbertable
            L0 149
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end runtime
.end method
.sourcefile "ResetMenu.java"
.nesthost com/season/abilities/menu/ResetMenu
.innerclasses
    com/season/abilities/menu/ResetMenu$Holder com/season/abilities/menu/ResetMenu Holder public static final
.end innerclasses
.end class
