.version 65 0
.class public final super com/season/abilities/menu/AllPlayersMenu$Holder
.super java/lang/Object
.implements org/bukkit/inventory/InventoryHolder
.field private inventory Lorg/bukkit/inventory/Inventory;
.field private final filter Lcom/season/abilities/menu/AllPlayersMenu$Filter;
.field private final page I
.field private filterSlot I
.field private backSlot I
.field private prevSlot I
.field private nextSlot I

.method <init> : (Lcom/season/abilities/menu/AllPlayersMenu$Filter;I)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     iconst_m1
L6:     putfield Field com/season/abilities/menu/AllPlayersMenu$Holder filterSlot I
L9:     aload_0
L10:    iconst_m1
L11:    putfield Field com/season/abilities/menu/AllPlayersMenu$Holder backSlot I
L14:    aload_0
L15:    iconst_m1
L16:    putfield Field com/season/abilities/menu/AllPlayersMenu$Holder prevSlot I
L19:    aload_0
L20:    iconst_m1
L21:    putfield Field com/season/abilities/menu/AllPlayersMenu$Holder nextSlot I
L24:    aload_0
L25:    aload_1
L26:    putfield Field com/season/abilities/menu/AllPlayersMenu$Holder filter Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L29:    aload_0
L30:    iload_2
L31:    putfield Field com/season/abilities/menu/AllPlayersMenu$Holder page I
L34:    return
L35:    
        .linenumbertable
            L0 200
            L4 195
            L9 196
            L14 197
            L19 198
            L24 201
            L29 202
            L34 203
        .end linenumbertable
    .end code
.end method

.method public getInventory : ()Lorg/bukkit/inventory/Inventory;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/AllPlayersMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L4:     areturn
L5:     
        .linenumbertable
            L0 207
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end runtime
.end method
.sourcefile "AllPlayersMenu.java"
.nesthost com/season/abilities/menu/AllPlayersMenu
.innerclasses
    com/season/abilities/menu/AllPlayersMenu$Holder com/season/abilities/menu/AllPlayersMenu Holder public static final
    com/season/abilities/menu/AllPlayersMenu$Filter com/season/abilities/menu/AllPlayersMenu Filter public static final enum
.end innerclasses
.end class
