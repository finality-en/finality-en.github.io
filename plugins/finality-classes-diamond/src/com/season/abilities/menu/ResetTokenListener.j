.version 65 0
.class public final super com/season/abilities/menu/ResetTokenListener
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final token Lcom/season/abilities/menu/ResetToken;
.field private final menu Lcom/season/abilities/menu/ResetMenu;

.method public <init> : (Lcom/season/abilities/menu/ResetToken;Lcom/season/abilities/menu/ResetMenu;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/ResetTokenListener menu Lcom/season/abilities/menu/ResetMenu;
L14:    return
L15:    
        .linenumbertable
            L0 22
            L4 23
            L9 24
            L14 25
        .end linenumbertable
    .end code
.end method

.method public onPrepareResetRecipe : (Lorg/bukkit/event/inventory/PrepareItemCraftEvent;)V
    .code stack 2 locals 6
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L4:     aload_1
L5:     invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L8:     invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory getResult ()Lorg/bukkit/inventory/ItemStack; 1
L13:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L16:    ifne L20
L19:    return

        .stack same
L20:    aload_1
L21:    invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L24:    invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory getMatrix ()[Lorg/bukkit/inventory/ItemStack; 1
L29:    astore_2
L30:    aload_2
L31:    arraylength
L32:    istore_3
L33:    iconst_0
L34:    istore 4

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
L36:    iload 4
L38:    iload_3
L39:    if_icmpge L96
L42:    aload_2
L43:    iload 4
L45:    aaload
L46:    astore 5
L48:    aload 5
L50:    ifnull L90
L53:    aload 5
L55:    invokevirtual Method org/bukkit/inventory/ItemStack hasItemMeta ()Z
L58:    ifeq L90
L61:    aload 5
L63:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L66:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta getPersistentDataContainer ()Lorg/bukkit/persistence/PersistentDataContainer; 1
L71:    invokeinterface InterfaceMethod org/bukkit/persistence/PersistentDataContainer isEmpty ()Z 1
L76:    ifne L90
L79:    aload_1
L80:    invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L83:    aconst_null
L84:    invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory setResult (Lorg/bukkit/inventory/ItemStack;)V 2
L89:    return

        .stack same
L90:    iinc 4 1
L93:    goto L36

        .stack chop 3
L96:    return
L97:    
        .linenumbertable
            L0 30
            L19 31
            L20 33
            L48 34
            L79 35
            L89 36
            L90 33
            L96 39
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
        .end annotation
    .end runtime
.end method

.method public onUse : (Lorg/bukkit/event/player/PlayerInteractEvent;)V
    .code stack 2 locals 3
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getAction ()Lorg/bukkit/event/block/Action;
L4:     getstatic Field org/bukkit/event/block/Action RIGHT_CLICK_AIR Lorg/bukkit/event/block/Action;
L7:     if_acmpeq L21
L10:    aload_1
L11:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getAction ()Lorg/bukkit/event/block/Action;
L14:    getstatic Field org/bukkit/event/block/Action RIGHT_CLICK_BLOCK Lorg/bukkit/event/block/Action;
L17:    if_acmpeq L21
L20:    return

        .stack same
L21:    aload_0
L22:    getfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L25:    aload_1
L26:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getItem ()Lorg/bukkit/inventory/ItemStack;
L29:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L32:    ifne L36
L35:    return

        .stack same
L36:    aload_1
L37:    getstatic Field org/bukkit/event/Event$Result DENY Lorg/bukkit/event/Event$Result;
L40:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setUseItemInHand (Lorg/bukkit/event/Event$Result;)V
L43:    aload_1
L44:    getstatic Field org/bukkit/event/Event$Result DENY Lorg/bukkit/event/Event$Result;
L47:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setUseInteractedBlock (Lorg/bukkit/event/Event$Result;)V
L50:    aload_1
L51:    iconst_1
L52:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent setCancelled (Z)V
L55:    aload_1
L56:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getPlayer ()Lorg/bukkit/entity/Player;
L59:    astore_2
L60:    aload_0
L61:    getfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L64:    invokevirtual Method com/season/abilities/menu/ResetToken isEnabled ()Z
L67:    ifeq L81
L70:    aload_2
L71:    ldc "seasonabilities.token.use"
L73:    invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L78:    ifne L82

        .stack append Object org/bukkit/entity/Player
L81:    return

        .stack same
L82:    aload_0
L83:    getfield Field com/season/abilities/menu/ResetTokenListener menu Lcom/season/abilities/menu/ResetMenu;
L86:    aload_2
L87:    invokevirtual Method com/season/abilities/menu/ResetMenu "open" (Lorg/bukkit/entity/Player;)V
L90:    return
L91:    
        .linenumbertable
            L0 43
            L20 44
            L21 46
            L35 47
            L36 49
            L43 50
            L50 51
            L55 52
            L60 53
            L81 54
            L82 56
            L90 57
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
        .end annotation
    .end runtime
.end method

.method public onMenuClick : (Lorg/bukkit/event/inventory/InventoryClickEvent;)V
    .code stack 4 locals 5
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L9:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L14:    astore_3
L15:    aload_3
L16:    instanceof com/season/abilities/menu/ResetMenu$Holder
L19:    ifeq L30
L22:    aload_3
L23:    checkcast com/season/abilities/menu/ResetMenu$Holder
L26:    astore_2
L27:    goto L31

        .stack same
L30:    return

        .stack append Object com/season/abilities/menu/ResetMenu$Holder
L31:    aload_1
L32:    iconst_1
L33:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent setCancelled (Z)V
L36:    aload_1
L37:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getWhoClicked ()Lorg/bukkit/entity/HumanEntity;
L40:    astore 4
L42:    aload 4
L44:    instanceof org/bukkit/entity/Player
L47:    ifeq L97
L50:    aload 4
L52:    checkcast org/bukkit/entity/Player
L55:    astore_3
L56:    aload_1
L57:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getRawSlot ()I
L60:    iflt L97
L63:    aload_1
L64:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getRawSlot ()I
L67:    aload_1
L68:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L71:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L76:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getSize ()I 1
L81:    if_icmpge L97
L84:    aload_0
L85:    getfield Field com/season/abilities/menu/ResetTokenListener menu Lcom/season/abilities/menu/ResetMenu;
L88:    aload_3
L89:    aload_2
L90:    aload_1
L91:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getRawSlot ()I
L94:    invokevirtual Method com/season/abilities/menu/ResetMenu handleClick (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/ResetMenu$Holder;I)V

        .stack same_extended
L97:    return
L98:    
        .linenumbertable
            L0 61
            L30 62
            L31 64
            L36 65
            L57 66
            L84 67
            L97 69
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGHEST
        .end annotation
    .end runtime
.end method

.method public onMenuDrag : (Lorg/bukkit/event/inventory/InventoryDragEvent;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryDragEvent getView ()Lorg/bukkit/inventory/InventoryView;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L9:     invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L14:    instanceof com/season/abilities/menu/ResetMenu$Holder
L17:    ifeq L25
L20:    aload_1
L21:    iconst_1
L22:    invokevirtual Method org/bukkit/event/inventory/InventoryDragEvent setCancelled (Z)V

        .stack same
L25:    return
L26:    
        .linenumbertable
            L0 73
            L20 74
            L25 76
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGHEST
        .end annotation
    .end runtime
.end method

.method public onCraft : (Lorg/bukkit/event/inventory/PrepareItemCraftEvent;)V
    .code stack 2 locals 6
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory getMatrix ()[Lorg/bukkit/inventory/ItemStack; 1
L9:     astore_2
L10:    aload_2
L11:    arraylength
L12:    istore_3
L13:    iconst_0
L14:    istore 4

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
L16:    iload 4
L18:    iload_3
L19:    if_icmpge L57
L22:    aload_2
L23:    iload 4
L25:    aaload
L26:    astore 5
L28:    aload_0
L29:    getfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L32:    aload 5
L34:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L37:    ifeq L51
L40:    aload_1
L41:    invokevirtual Method org/bukkit/event/inventory/PrepareItemCraftEvent getInventory ()Lorg/bukkit/inventory/CraftingInventory;
L44:    aconst_null
L45:    invokeinterface InterfaceMethod org/bukkit/inventory/CraftingInventory setResult (Lorg/bukkit/inventory/ItemStack;)V 2
L50:    return

        .stack same
L51:    iinc 4 1
L54:    goto L16

        .stack chop 3
L57:    return
L58:    
        .linenumbertable
            L0 81
            L28 82
            L40 83
            L50 84
            L51 81
            L57 87
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method

.method public onBrewFuel : (Lorg/bukkit/event/inventory/BrewingStandFuelEvent;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L4:     aload_1
L5:     invokevirtual Method org/bukkit/event/inventory/BrewingStandFuelEvent getFuel ()Lorg/bukkit/inventory/ItemStack;
L8:     invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L11:    ifeq L19
L14:    aload_1
L15:    iconst_1
L16:    invokevirtual Method org/bukkit/event/inventory/BrewingStandFuelEvent setCancelled (Z)V

        .stack same
L19:    return
L20:    
        .linenumbertable
            L0 92
            L14 93
            L19 95
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method

.method public onBrewerClick : (Lorg/bukkit/event/inventory/InventoryClickEvent;)V
    .code stack 3 locals 5
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L4:     invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L9:     instanceof org/bukkit/inventory/BrewerInventory
L12:    ifne L16
L15:    return

        .stack same
L16:    aload_1
L17:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getRawSlot ()I
L20:    aload_1
L21:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L24:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L29:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getSize ()I 1
L34:    if_icmpge L55
L37:    aload_0
L38:    getfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L41:    aload_1
L42:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getCursor ()Lorg/bukkit/inventory/ItemStack;
L45:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L48:    ifeq L55
L51:    iconst_1
L52:    goto L56

        .stack same
L55:    iconst_0

        .stack stack_1 Integer
L56:    istore_2
L57:    aload_1
L58:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent isShiftClick ()Z
L61:    ifeq L103
L64:    aload_1
L65:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getRawSlot ()I
L68:    aload_1
L69:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L72:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L77:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getSize ()I 1
L82:    if_icmplt L103
L85:    aload_0
L86:    getfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L89:    aload_1
L90:    invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getCurrentItem ()Lorg/bukkit/inventory/ItemStack;
L93:    invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L96:    ifeq L103
L99:    iconst_1
L100:   goto L104

        .stack append Integer
L103:   iconst_0

        .stack stack_1 Integer
L104:   istore_3
L105:   aload_1
L106:   invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getHotbarButton ()I
L109:   iflt L165
L112:   aload_1
L113:   invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getRawSlot ()I
L116:   aload_1
L117:   invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getView ()Lorg/bukkit/inventory/InventoryView;
L120:   invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L125:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getSize ()I 1
L130:   if_icmpge L165
L133:   aload_0
L134:   getfield Field com/season/abilities/menu/ResetTokenListener token Lcom/season/abilities/menu/ResetToken;
L137:   aload_1
L138:   invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getWhoClicked ()Lorg/bukkit/entity/HumanEntity;
L141:   invokeinterface InterfaceMethod org/bukkit/entity/HumanEntity getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L146:   aload_1
L147:   invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent getHotbarButton ()I
L150:   invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItem (I)Lorg/bukkit/inventory/ItemStack; 2
L155:   invokevirtual Method com/season/abilities/menu/ResetToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
L158:   ifeq L165
L161:   iconst_1
L162:   goto L166

        .stack append Integer
L165:   iconst_0

        .stack stack_1 Integer
L166:   istore 4
L168:   iload_2
L169:   ifne L181
L172:   iload_3
L173:   ifne L181
L176:   iload 4
L178:   ifeq L186

        .stack append Integer
L181:   aload_1
L182:   iconst_1
L183:   invokevirtual Method org/bukkit/event/inventory/InventoryClickEvent setCancelled (Z)V

        .stack same
L186:   return
L187:   
        .linenumbertable
            L0 100
            L15 101
            L16 103
            L42 104
            L57 105
            L90 106
            L105 107
            L138 108
            L168 109
            L181 110
            L186 112
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method
.sourcefile "ResetTokenListener.java"
.innerclasses
    org/bukkit/event/Event$Result org/bukkit/event/Event Result public static final enum
    com/season/abilities/menu/ResetMenu$Holder com/season/abilities/menu/ResetMenu Holder public static final
.end innerclasses
.end class
