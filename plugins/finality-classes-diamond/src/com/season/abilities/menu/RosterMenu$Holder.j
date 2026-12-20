.version 65 0
.class public final super com/season/abilities/menu/RosterMenu$Holder
.super java/lang/Object
.implements org/bukkit/inventory/InventoryHolder
.field private inventory Lorg/bukkit/inventory/Inventory;
.field private final classId Ljava/lang/String;
.field private final page I
.field private backSlot I
.field private prevSlot I
.field private nextSlot I

.method <init> : (Ljava/lang/String;I)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     iconst_m1
L6:     putfield Field com/season/abilities/menu/RosterMenu$Holder backSlot I
L9:     aload_0
L10:    iconst_m1
L11:    putfield Field com/season/abilities/menu/RosterMenu$Holder prevSlot I
L14:    aload_0
L15:    iconst_m1
L16:    putfield Field com/season/abilities/menu/RosterMenu$Holder nextSlot I
L19:    aload_0
L20:    aload_1
L21:    putfield Field com/season/abilities/menu/RosterMenu$Holder classId Ljava/lang/String;
L24:    aload_0
L25:    iload_2
L26:    putfield Field com/season/abilities/menu/RosterMenu$Holder page I
L29:    return
L30:    
        .linenumbertable
            L0 248
            L4 244
            L9 245
            L14 246
            L19 249
            L24 250
            L29 251
        .end linenumbertable
    .end code
.end method

.method public getInventory : ()Lorg/bukkit/inventory/Inventory;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/RosterMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L4:     areturn
L5:     
        .linenumbertable
            L0 255
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end runtime
.end method
.sourcefile "RosterMenu.java"
.nesthost com/season/abilities/menu/RosterMenu
.innerclasses
    com/season/abilities/menu/RosterMenu$Holder com/season/abilities/menu/RosterMenu Holder public static final
.end innerclasses
.end class
