.version 65 0
.class public final super com/season/abilities/menu/ClassMenuListener
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final menu Lcom/season/abilities/menu/ClassMenu;
.field private final roster Lcom/season/abilities/menu/RosterMenu;
.field private final allPlayers Lcom/season/abilities/menu/AllPlayersMenu;

.method public <init> : (Lcom/season/abilities/menu/ClassMenu;Lcom/season/abilities/menu/RosterMenu;Lcom/season/abilities/menu/AllPlayersMenu;)V
    .code stack 2 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/menu/ClassMenuListener menu Lcom/season/abilities/menu/ClassMenu;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/ClassMenuListener roster Lcom/season/abilities/menu/RosterMenu;
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/menu/ClassMenuListener allPlayers Lcom/season/abilities/menu/AllPlayersMenu;
L19:    return
L20:    
        .linenumbertable
            L0 19
            L4 20
            L9 21
            L14 22
            L19 23
        .end linenumbertable
    .end code
.end method

.method private static ours : (Ljava/lang/Object;)Z
    .code stack 1 locals 1
L0:     aload_0
L1:     instanceof com/season/abilities/menu/ClassMenu$Holder
L4:     ifne L21
L7:     aload_0
L8:     instanceof com/season/abilities/menu/RosterMenu$Holder
L11:    ifne L21
L14:    aload_0
L15:    instanceof com/season/abilities/menu/AllPlayersMenu$Holder
L18:    ifeq L25

        .stack same
L21:    iconst_1
L22:    goto L26

        .stack same
L25:    iconst_0

        .stack stack_1 Integer
L26:    ireturn
L27:    
        .linenumbertable
            L0 26
        .end linenumbertable
    .end code
.end method

.method public onClick : (Lorg/bukkit/event/inventory/InventoryClickEvent;)V
    .code stack 5 locals 7
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L9:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L14:    astore_2
L15:    aload_2
L16:    invokestatic Method com/season/abilities/menu/ClassMenuListener ours (Ljava/lang/Object;)Z
L19:    ifne L23
L22:    return

        .stack append Object java/lang/Object
L23:    aload_1
L24:    iconst_1
L25:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent setCancelled (Z)V
L28:    aload_1
L29:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getWhoClicked ()Lorg/bukkit/entity/HumanEntity;
L32:    astore 4
L34:    aload 4
L36:    instanceof org/bukkit/entity/Player
L39:    ifeq L51
L42:    aload 4
L44:    checkcast org/bukkit/entity/Player
L47:    astore_3
L48:    goto L52

        .stack same
L51:    return

        .stack append Object org/bukkit/entity/Player
L52:    aload_1
L53:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getRawSlot ()I
L56:    istore 4
L58:    iload 4
L60:    iflt L82
L63:    iload 4
L65:    aload_1
L66:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L69:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L74:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getSize ()I 1
L79:    if_icmplt L83

        .stack append Integer
L82:    return

        .stack same
L83:    aload_2
L84:    instanceof com/season/abilities/menu/ClassMenu$Holder
L87:    ifeq L118
L90:    aload_2
L91:    checkcast com/season/abilities/menu/ClassMenu$Holder
L94:    astore 5
L96:    aload_0
L97:    getfield Field com/season/abilities/menu/ClassMenuListener menu Lcom/season/abilities/menu/ClassMenu;
L100:   aload_3
L101:   aload 5
L103:   iload 4
L105:   aload_1
L106:   invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getClick ()Lorg/bukkit/event/inventory/ClickType;
L109:   invokevirtual Method org/bukkit/event/inventory/ClickType isRightClick ()Z
L112:   invokevirtual Method com/season/abilities/menu/ClassMenu handleClick (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/ClassMenu$Holder;IZ)V
L115:   goto L160

        .stack same
L118:   aload_2
L119:   instanceof com/season/abilities/menu/AllPlayersMenu$Holder
L122:   ifeq L146
L125:   aload_2
L126:   checkcast com/season/abilities/menu/AllPlayersMenu$Holder
L129:   astore 6
L131:   aload_0
L132:   getfield Field com/season/abilities/menu/ClassMenuListener allPlayers Lcom/season/abilities/menu/AllPlayersMenu;
L135:   aload_3
L136:   aload 6
L138:   iload 4
L140:   invokevirtual Method com/season/abilities/menu/AllPlayersMenu handleClick (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/AllPlayersMenu$Holder;I)V
L143:   goto L160

        .stack same
L146:   aload_0
L147:   getfield Field com/season/abilities/menu/ClassMenuListener roster Lcom/season/abilities/menu/RosterMenu;
L150:   aload_3
L151:   aload_2
L152:   checkcast com/season/abilities/menu/RosterMenu$Holder
L155:   iload 4
L157:   invokevirtual Method com/season/abilities/menu/RosterMenu handleClick (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/RosterMenu$Holder;I)V

        .stack same
L160:   return
L161:   
        .linenumbertable
            L0 32
            L15 33
            L22 34
            L23 36
            L28 37
            L51 38
            L52 40
            L58 41
            L82 42
            L83 44
            L96 45
            L118 46
            L131 47
            L146 49
            L160 51
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGHEST
        .end annotation
    .end runtime
.end method

.method public onDrag : (Lorg/bukkit/event/inventory/InventoryDragEvent;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryDragEvent getView ()Lorg/bukkit/inventory/InventoryView;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L9:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L14:    invokestatic Method com/season/abilities/menu/ClassMenuListener ours (Ljava/lang/Object;)Z
L17:    ifeq L25
L20:    aload_1
L21:    iconst_1
L22:    invokevirtual Method org/bukkit/event/inventory/InventoryDragEvent setCancelled (Z)V

        .stack same
L25:    return
L26:    
        .linenumbertable
            L0 55
            L20 56
            L25 58
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGHEST
        .end annotation
    .end runtime
.end method

.method public onClose : (Lorg/bukkit/event/inventory/InventoryCloseEvent;)V
    .code stack 2 locals 4
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryCloseEvent getInventory ()Lorg/bukkit/inventory/Inventory;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L9:     invokestatic Method com/season/abilities/menu/ClassMenuListener ours (Ljava/lang/Object;)Z
L12:    ifeq L40
L15:    aload_1
L16:    invokevirtual Method org/bukkit/event/inventory/InventoryCloseEvent getPlayer ()Lorg/bukkit/entity/HumanEntity;
L19:    astore_3
L20:    aload_3
L21:    instanceof org/bukkit/entity/Player
L24:    ifeq L40
L27:    aload_3
L28:    checkcast org/bukkit/entity/Player
L31:    astore_2
L32:    aload_0
L33:    getfield Field com/season/abilities/menu/ClassMenuListener menu Lcom/season/abilities/menu/ClassMenu;
L36:    aload_2
L37:    invokevirtual Method com/season/abilities/menu/ClassMenu handleClose (Lorg/bukkit/entity/Player;)V

        .stack same
L40:    return
L41:    
        .linenumbertable
            L0 62
            L32 63
            L40 65
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onDamage : (Lorg/bukkit/event/entity/EntityDamageEvent;)V
    .code stack 2 locals 4
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/entity/EntityDamageEvent getEntity ()Lorg/bukkit/entity/Entity;
L4:     astore_3
L5:     aload_3
L6:     instanceof org/bukkit/entity/Player
L9:     ifeq L48
L12:    aload_3
L13:    checkcast org/bukkit/entity/Player
L16:    astore_2
L17:    aload_0
L18:    getfield Field com/season/abilities/menu/ClassMenuListener menu Lcom/season/abilities/menu/ClassMenu;
L21:    invokevirtual Method com/season/abilities/menu/ClassMenu isProtectWhileChoosing ()Z
L24:    ifeq L48
L27:    aload_0
L28:    getfield Field com/season/abilities/menu/ClassMenuListener menu Lcom/season/abilities/menu/ClassMenu;
L31:    aload_2
L32:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L37:    invokevirtual Method com/season/abilities/menu/ClassMenu isPending (Ljava/util/UUID;)Z
L40:    ifeq L48
L43:    aload_1
L44:    iconst_1
L45:    invokevirtual Method org/bukkit/event/entity/EntityDamageEvent setCancelled (Z)V

        .stack same
L48:    return
L49:    
        .linenumbertable
            L0 70
            L32 71
            L43 72
            L48 74
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method public onQuit : (Lorg/bukkit/event/player/PlayerQuitEvent;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenuListener menu Lcom/season/abilities/menu/ClassMenu;
L4:     aload_1
L5:     invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L8:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L13:    invokevirtual Method com/season/abilities/menu/ClassMenu forget (Ljava/util/UUID;)V
L16:    return
L17:    
        .linenumbertable
            L0 78
            L16 79
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method
.sourcefile "ClassMenuListener.java"
.innerclasses
    com/season/abilities/menu/ClassMenu$Holder com/season/abilities/menu/ClassMenu Holder public static final
    com/season/abilities/menu/RosterMenu$Holder com/season/abilities/menu/RosterMenu Holder public static final
    com/season/abilities/menu/AllPlayersMenu$Holder com/season/abilities/menu/AllPlayersMenu Holder public static final
.end innerclasses
.end class
