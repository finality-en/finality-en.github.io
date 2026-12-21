.version 65 0
.class public final super com/season/abilities/menu/ExtraTokenListener
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final token Lcom/season/abilities/menu/ExtraToken;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final menu Lcom/season/abilities/menu/ClassMenu;

.method public <init> : (Lcom/season/abilities/menu/ExtraToken;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/ClassMenu;)V
    .code stack 2 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/menu/ExtraTokenListener token Lcom/season/abilities/menu/ExtraToken;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/ExtraTokenListener classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/menu/ExtraTokenListener menu Lcom/season/abilities/menu/ClassMenu;
L19:    return
L20:    
        .linenumbertable
            L0 20
            L4 21
            L9 22
            L14 23
            L19 24
        .end linenumbertable
    .end code
.end method

.method public onUse : (Lorg/bukkit/event/player/PlayerInteractEvent;)V
    .code stack 5 locals 3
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
L22:    getfield Field com/season/abilities/menu/ExtraTokenListener token Lcom/season/abilities/menu/ExtraToken;
L25:    aload_1
L26:    invokevirtual Method org/bukkit/event/player/PlayerInteractEvent getItem ()Lorg/bukkit/inventory/ItemStack;
L29:    invokevirtual Method com/season/abilities/menu/ExtraToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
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
L61:    getfield Field com/season/abilities/menu/ExtraTokenListener token Lcom/season/abilities/menu/ExtraToken;
L64:    invokevirtual Method com/season/abilities/menu/ExtraToken isEnabled ()Z
L67:    ifeq L81
L70:    aload_2
L71:    ldc "seasonabilities.token.use"
L73:    invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L78:    ifne L82

        .stack append Object org/bukkit/entity/Player
L81:    return

        .stack same
L82:    aload_0
L83:    getfield Field com/season/abilities/menu/ExtraTokenListener classManager Lcom/season/abilities/clazz/ClassManager;
L86:    aload_2
L87:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L90:    ifne L106
L93:    aload_0
L94:    getfield Field com/season/abilities/menu/ExtraTokenListener classManager Lcom/season/abilities/clazz/ClassManager;
L97:    aload_2
L98:    ldc "extra-need-default"
L100:   aload_2
L101:   aconst_null
L102:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L105:   return

        .stack same
L106:   aload_0
L107:   getfield Field com/season/abilities/menu/ExtraTokenListener classManager Lcom/season/abilities/clazz/ClassManager;
L110:   aload_2
L111:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L116:   invokevirtual Method com/season/abilities/clazz/ClassManager getDefaults (Ljava/util/UUID;)Ljava/util/List;
L119:   invokeinterface InterfaceMethod java/util/List size ()I 1
L124:   iconst_2
L125:   if_icmplt L141
L128:   aload_0
L129:   getfield Field com/season/abilities/menu/ExtraTokenListener classManager Lcom/season/abilities/clazz/ClassManager;
L132:   aload_2
L133:   ldc "extra-max"
L135:   aload_2
L136:   aconst_null
L137:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L140:   return

        .stack same
L141:   aload_0
L142:   getfield Field com/season/abilities/menu/ExtraTokenListener menu Lcom/season/abilities/menu/ClassMenu;
L145:   aload_2
L146:   invokevirtual Method com/season/abilities/menu/ClassMenu openExtra (Lorg/bukkit/entity/Player;)V
L149:   return
L150:   
        .linenumbertable
            L0 28
            L20 29
            L21 31
            L35 32
            L36 34
            L43 35
            L50 36
            L55 37
            L60 38
            L81 39
            L82 41
            L93 42
            L105 43
            L106 45
            L128 46
            L140 47
            L141 49
            L149 50
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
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
L29:    getfield Field com/season/abilities/menu/ExtraTokenListener token Lcom/season/abilities/menu/ExtraToken;
L32:    aload 5
L34:    invokevirtual Method com/season/abilities/menu/ExtraToken isToken (Lorg/bukkit/inventory/ItemStack;)Z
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
            L0 55
            L28 56
            L40 57
            L50 58
            L51 55
            L57 61
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method
.sourcefile "ExtraTokenListener.java"
.innerclasses
    org/bukkit/event/Event$Result org/bukkit/event/Event Result public static final enum
.end innerclasses
.end class
