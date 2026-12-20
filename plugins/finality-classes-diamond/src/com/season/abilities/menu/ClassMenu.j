.version 65 0
.class public final super com/season/abilities/menu/ClassMenu
.super java/lang/Object
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final pending Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Ljava/util/UUID;>;
.end fieldattributes
.field private roster Lcom/season/abilities/menu/RosterMenu;
.field private resetToken Lcom/season/abilities/menu/ResetToken;
.field private extraToken Lcom/season/abilities/menu/ExtraToken;
.field private allPlayers Lcom/season/abilities/menu/AllPlayersMenu;
.field private upgrades Lcom/season/abilities/upgrade/UpgradeService;

.method public setExtraToken : (Lcom/season/abilities/menu/ExtraToken;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/menu/ClassMenu extraToken Lcom/season/abilities/menu/ExtraToken;
L5:     return
L6:     
        .linenumbertable
            L0 45
            L5 46
        .end linenumbertable
    .end code
.end method

.method public setAllPlayers : (Lcom/season/abilities/menu/AllPlayersMenu;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/menu/ClassMenu allPlayers Lcom/season/abilities/menu/AllPlayersMenu;
L5:     return
L6:     
        .linenumbertable
            L0 49
            L5 50
        .end linenumbertable
    .end code
.end method

.method public setRoster : (Lcom/season/abilities/menu/RosterMenu;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/menu/ClassMenu roster Lcom/season/abilities/menu/RosterMenu;
L5:     return
L6:     
        .linenumbertable
            L0 53
            L5 54
        .end linenumbertable
    .end code
.end method

.method public setResetToken : (Lcom/season/abilities/menu/ResetToken;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/menu/ClassMenu resetToken Lcom/season/abilities/menu/ResetToken;
L5:     return
L6:     
        .linenumbertable
            L0 57
            L5 58
        .end linenumbertable
    .end code
.end method

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     invokestatic Method java/util/concurrent/ConcurrentHashMap newKeySet ()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
L8:     putfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L11:    aload_0
L12:    aload_1
L13:    putfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L16:    aload_0
L17:    aload_2
L18:    putfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L21:    return
L22:    
        .linenumbertable
            L0 60
            L4 38
            L11 61
            L16 62
            L21 63
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "menu"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "menu"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 66
            L13 67
        .end linenumbertable
    .end code
.end method

.method public isLocked : ()Z
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ClassMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "lock-until-chosen"
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ireturn
L13:    
        .linenumbertable
            L0 71
        .end linenumbertable
    .end code
.end method

.method public isProtectWhileChoosing : ()Z
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ClassMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "protect-while-choosing"
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ireturn
L13:    
        .linenumbertable
            L0 75
        .end linenumbertable
    .end code
.end method

.method public "open" : (Lorg/bukkit/entity/Player;)V
    .code stack 4 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifne L10
L9:     return

        .stack same
L10:    aload_0
L11:    getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_1
L15:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L18:    ifeq L40
L21:    aload_0
L22:    getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L25:    aload_1
L26:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L31:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L36:    pop
L37:    goto L56

        .stack same
L40:    aload_0
L41:    getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L44:    aload_1
L45:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L50:    invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L55:    pop

        .stack same
L56:    aload_1
L57:    aload_0
L58:    aload_1
L59:    iconst_0
L60:    invokevirtual Method com/season/abilities/menu/ClassMenu build (Lorg/bukkit/entity/Player;Z)Lorg/bukkit/inventory/Inventory;
L63:    invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L68:    pop
L69:    aload_0
L70:    aload_1
L71:    ldc "open"
L73:    invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L76:    return
L77:    
        .linenumbertable
            L0 82
            L9 83
            L10 85
            L21 86
            L40 88
            L56 90
            L69 91
            L76 92
        .end linenumbertable
    .end code
.end method

.method public openExtra : (Lorg/bukkit/entity/Player;)V
    .code stack 4 locals 2
L0:     aload_1
L1:     aload_0
L2:     aload_1
L3:     iconst_1
L4:     invokevirtual Method com/season/abilities/menu/ClassMenu build (Lorg/bukkit/entity/Player;Z)Lorg/bukkit/inventory/Inventory;
L7:     invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L12:    pop
L13:    aload_0
L14:    aload_1
L15:    ldc "open"
L17:    invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L20:    return
L21:    
        .linenumbertable
            L0 96
            L13 97
            L20 98
        .end linenumbertable
    .end code
.end method

.method public isPending : (Ljava/util/UUID;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L10:    ireturn
L11:    
        .linenumbertable
            L0 101
        .end linenumbertable
    .end code
.end method

.method public forget : (Ljava/util/UUID;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L10:    pop
L11:    return
L12:    
        .linenumbertable
            L0 105
            L11 106
        .end linenumbertable
    .end code
.end method

.method public handleClose : (Lorg/bukkit/entity/Player;)V
    .code stack 4 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L15:    ifne L19
L18:    return

        .stack same
L19:    aload_0
L20:    invokevirtual Method com/season/abilities/menu/ClassMenu isLocked ()Z
L23:    ifne L43
L26:    aload_0
L27:    getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L30:    aload_1
L31:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L36:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L41:    pop
L42:    return

        .stack same
L43:    invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L46:    aload_0
L47:    getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L50:    aload_0
L51:    aload_1
L52:    invokedynamic [_125]
L57:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTask (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;)Lorg/bukkit/scheduler/BukkitTask; 3
L62:    pop
L63:    return
L64:    
        .linenumbertable
            L0 110
            L18 111
            L19 113
            L26 114
            L42 115
            L43 117
            L63 128
        .end linenumbertable
    .end code
.end method

.method public handleClick : (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/ClassMenu$Holder;IZ)V
    .code stack 9 locals 12
L0:     iload_3
L1:     aload_2
L2:     getfield Field com/season/abilities/menu/ClassMenu$Holder profileSlot I
L5:     if_icmpne L35
L8:     aload_0
L9:     getfield Field com/season/abilities/menu/ClassMenu allPlayers Lcom/season/abilities/menu/AllPlayersMenu;
L12:    ifnull L35
L15:    aload_0
L16:    aload_1
L17:    ldc "open"
L19:    invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L22:    aload_0
L23:    getfield Field com/season/abilities/menu/ClassMenu allPlayers Lcom/season/abilities/menu/AllPlayersMenu;
L26:    aload_1
L27:    getstatic Field com/season/abilities/menu/AllPlayersMenu$Filter ALL Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L30:    iconst_0
L31:    invokevirtual Method com/season/abilities/menu/AllPlayersMenu "open" (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/AllPlayersMenu$Filter;I)V
L34:    return

        .stack same
L35:    aload_2
L36:    getfield Field com/season/abilities/menu/ClassMenu$Holder classSlots Ljava/util/Map;
L39:    iload_3
L40:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L43:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L48:    checkcast java/lang/String
L51:    astore 5
L53:    aload 5
L55:    ifnonnull L59
L58:    return

        .stack append Object java/lang/String
L59:    aload_0
L60:    getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L63:    invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L66:    aload 5
L68:    invokevirtual Method com/season/abilities/clazz/ClassRegistry byId (Ljava/lang/String;)Ljava/util/Optional;
L71:    aconst_null
L72:    invokevirtual Method java/util/Optional orElse (Ljava/lang/Object;)Ljava/lang/Object;
L75:    checkcast com/season/abilities/clazz/PlayerClass
L78:    astore 6
L80:    aload 6
L82:    ifnonnull L86
L85:    return

        .stack append Object com/season/abilities/clazz/PlayerClass
L86:    iload 4
L88:    ifeq L127
L91:    aload_0
L92:    getfield Field com/season/abilities/menu/ClassMenu roster Lcom/season/abilities/menu/RosterMenu;
L95:    ifnull L127
L98:    aload_0
L99:    getfield Field com/season/abilities/menu/ClassMenu roster Lcom/season/abilities/menu/RosterMenu;
L102:   invokevirtual Method com/season/abilities/menu/RosterMenu isEnabled ()Z
L105:   ifeq L127
L108:   aload_0
L109:   aload_1
L110:   ldc "open"
L112:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L115:   aload_0
L116:   getfield Field com/season/abilities/menu/ClassMenu roster Lcom/season/abilities/menu/RosterMenu;
L119:   aload_1
L120:   aload 6
L122:   iconst_0
L123:   invokevirtual Method com/season/abilities/menu/RosterMenu "open" (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)V
L126:   return

        .stack same
L127:   aload_1
L128:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L133:   astore 7
L135:   aload_2
L136:   getfield Field com/season/abilities/menu/ClassMenu$Holder extra Z
L139:   ifeq L235
L142:   aload_0
L143:   getfield Field com/season/abilities/menu/ClassMenu extraToken Lcom/season/abilities/menu/ExtraToken;
L146:   ifnull L160
L149:   aload_0
L150:   getfield Field com/season/abilities/menu/ClassMenu extraToken Lcom/season/abilities/menu/ExtraToken;
L153:   aload_1
L154:   invokevirtual Method com/season/abilities/menu/ExtraToken hasToken (Lorg/bukkit/entity/Player;)Z
L157:   ifne L189

        .stack append Object java/util/UUID
L160:   aload_1
L161:   invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L166:   aload_0
L167:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L170:   aload_1
L171:   ldc "extra-no-token"
L173:   aload_1
L174:   aload 6
L176:   ldc "item"
L178:   aload_0
L179:   invokevirtual Method com/season/abilities/menu/ClassMenu extraItemName ()Ljava/lang/String;
L182:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L185:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L188:   return

        .stack same
L189:   aload_0
L190:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L193:   aload_1
L194:   aload 6
L196:   invokevirtual Method com/season/abilities/clazz/ClassManager addSecondDefault (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L199:   ifeq L227
L202:   aload_0
L203:   getfield Field com/season/abilities/menu/ClassMenu extraToken Lcom/season/abilities/menu/ExtraToken;
L206:   aload_1
L207:   invokevirtual Method com/season/abilities/menu/ExtraToken takeOne (Lorg/bukkit/entity/Player;)Z
L210:   pop
L211:   aload_1
L212:   invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L217:   aload_0
L218:   aload_1
L219:   ldc "select"
L221:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L224:   goto L234

        .stack same
L227:   aload_0
L228:   aload_1
L229:   ldc "deny"
L231:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V

        .stack same
L234:   return

        .stack same
L235:   aload 6
L237:   invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L240:   ifeq L286
L243:   aload_2
L244:   getfield Field com/season/abilities/menu/ClassMenu$Holder firstPick Z
L247:   ifne L286
L250:   aload_0
L251:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L254:   aload_1
L255:   aload 6
L257:   invokevirtual Method com/season/abilities/clazz/ClassManager selectSpecial (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L260:   ifeq L278
L263:   aload_0
L264:   aload_1
L265:   ldc "select"
L267:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L270:   aload_0
L271:   aload_1
L272:   invokevirtual Method com/season/abilities/menu/ClassMenu refresh (Lorg/bukkit/entity/Player;)V
L275:   goto L285

        .stack same
L278:   aload_0
L279:   aload_1
L280:   ldc "deny"
L282:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V

        .stack same
L285:   return

        .stack same
L286:   aload_0
L287:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L290:   aload_1
L291:   invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Lorg/bukkit/entity/Player;)Ljava/util/Optional;
L294:   astore 8
L296:   aload 8
L298:   invokevirtual Method java/util/Optional isPresent ()Z
L301:   ifeq L606
L304:   aload_0
L305:   getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L308:   aload 7
L310:   invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L315:   pop
L316:   aload_0
L317:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L320:   aload 7
L322:   aload 6
L324:   invokevirtual Method com/season/abilities/clazz/ClassManager hasClass (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
L327:   ifeq L352
L330:   aload_0
L331:   aload_1
L332:   ldc "deny"
L334:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L337:   aload_0
L338:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L341:   aload_1
L342:   ldc_w "class-already-yours"
L345:   aload_1
L346:   aload 6
L348:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L351:   return

        .stack append Object java/util/Optional
L352:   aload_0
L353:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L356:   aload 7
L358:   invokevirtual Method com/season/abilities/clazz/ClassManager hasFreeDefaultSlot (Ljava/util/UUID;)Z
L361:   ifeq L400
L364:   aload_0
L365:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L368:   aload_1
L369:   aload 6
L371:   invokevirtual Method com/season/abilities/clazz/ClassManager selectClass (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L374:   ifeq L392
L377:   aload_0
L378:   aload_1
L379:   ldc "select"
L381:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L384:   aload_0
L385:   aload_1
L386:   invokevirtual Method com/season/abilities/menu/ClassMenu refresh (Lorg/bukkit/entity/Player;)V
L389:   goto L399

        .stack same
L392:   aload_0
L393:   aload_1
L394:   ldc "deny"
L396:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V

        .stack same
L399:   return

        .stack same
L400:   aload_1
L401:   invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L406:   aload_0
L407:   aload_1
L408:   ldc "deny"
L410:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L413:   ldc "item"
L415:   aload_0
L416:   invokevirtual Method com/season/abilities/menu/ClassMenu resetItemName ()Ljava/lang/String;
L419:   ldc_w "target"
L422:   aload 6
L424:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L427:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L430:   astore 9
L432:   aload_0
L433:   getfield Field com/season/abilities/menu/ClassMenu resetToken Lcom/season/abilities/menu/ResetToken;
L436:   ifnull L464
L439:   aload_0
L440:   getfield Field com/season/abilities/menu/ClassMenu resetToken Lcom/season/abilities/menu/ResetToken;
L443:   invokevirtual Method com/season/abilities/menu/ResetToken isEnabled ()Z
L446:   ifeq L464
L449:   aload_0
L450:   getfield Field com/season/abilities/menu/ClassMenu resetToken Lcom/season/abilities/menu/ResetToken;
L453:   aload_1
L454:   invokevirtual Method com/season/abilities/menu/ResetToken hasToken (Lorg/bukkit/entity/Player;)Z
L457:   ifeq L464
L460:   iconst_1
L461:   goto L465

        .stack append Object java/util/Map
L464:   iconst_0

        .stack stack_1 Integer
L465:   istore 10
L467:   aload_0
L468:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L471:   aload_1
L472:   iload 10
L474:   ifeq L483
L477:   ldc_w "class-change-use-item"
L480:   goto L486

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/ClassMenu$Holder Integer Integer Object java/lang/String Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object java/util/Map Integer
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player
        .end stack
L483:   ldc_w "class-change-needs-item"

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/ClassMenu$Holder Integer Integer Object java/lang/String Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object java/util/Map Integer
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object java/lang/String
        .end stack
L486:   aload_1
L487:   aload 8
L489:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L492:   checkcast com/season/abilities/clazz/PlayerClass
L495:   aload 9
L497:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L500:   aload_0
L501:   getfield Field com/season/abilities/menu/ClassMenu extraToken Lcom/season/abilities/menu/ExtraToken;
L504:   ifnull L605
L507:   aload_0
L508:   getfield Field com/season/abilities/menu/ClassMenu extraToken Lcom/season/abilities/menu/ExtraToken;
L511:   invokevirtual Method com/season/abilities/menu/ExtraToken isEnabled ()Z
L514:   ifeq L605
L517:   aload_0
L518:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L521:   aload 7
L523:   invokevirtual Method com/season/abilities/clazz/ClassManager hasFreeDefaultSlot (Ljava/util/UUID;)Z
L526:   ifne L605
L529:   aload_0
L530:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L533:   aload 7
L535:   invokevirtual Method com/season/abilities/clazz/ClassManager getDefaults (Ljava/util/UUID;)Ljava/util/List;
L538:   invokeinterface InterfaceMethod java/util/List size ()I 1
L543:   iconst_2
L544:   if_icmpge L605
L547:   aload_0
L548:   getfield Field com/season/abilities/menu/ClassMenu extraToken Lcom/season/abilities/menu/ExtraToken;
L551:   aload_1
L552:   invokevirtual Method com/season/abilities/menu/ExtraToken hasToken (Lorg/bukkit/entity/Player;)Z
L555:   istore 11
L557:   aload_0
L558:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L561:   aload_1
L562:   iload 11
L564:   ifeq L573
L567:   ldc_w "class-second-use-extra"
L570:   goto L576

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/ClassMenu$Holder Integer Integer Object java/lang/String Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object java/util/Map Integer Integer
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player
        .end stack
L573:   ldc_w "class-second-needs-extra"

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/ClassMenu$Holder Integer Integer Object java/lang/String Object com/season/abilities/clazz/PlayerClass Object java/util/UUID Object java/util/Optional Object java/util/Map Integer Integer
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object java/lang/String
        .end stack
L576:   aload_1
L577:   aload 8
L579:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L582:   checkcast com/season/abilities/clazz/PlayerClass
L585:   ldc "item"
L587:   aload_0
L588:   invokevirtual Method com/season/abilities/menu/ClassMenu extraItemName ()Ljava/lang/String;
L591:   ldc_w "target"
L594:   aload 6
L596:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L599:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L602:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V

        .stack chop 1
L605:   return

        .stack chop 2
L606:   aload_0
L607:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L610:   aload_1
L611:   aload 6
L613:   invokevirtual Method com/season/abilities/clazz/ClassManager selectClass (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L616:   ifeq L712
L619:   aload_0
L620:   getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L623:   aload 7
L625:   invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L630:   pop
L631:   aload_0
L632:   aload_1
L633:   ldc "select"
L635:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L638:   aload_0
L639:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L642:   aload 7
L644:   invokevirtual Method com/season/abilities/clazz/ClassManager hasFreeDefaultSlot (Ljava/util/UUID;)Z
L647:   ifeq L672
L650:   aload_0
L651:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L654:   aload_1
L655:   ldc_w "pick-second-now"
L658:   aload_1
L659:   aload 6
L661:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L664:   aload_0
L665:   aload_1
L666:   invokevirtual Method com/season/abilities/menu/ClassMenu refresh (Lorg/bukkit/entity/Player;)V
L669:   goto L724

        .stack same_extended
L672:   aload_2
L673:   getfield Field com/season/abilities/menu/ClassMenu$Holder firstPick Z
L676:   ifne L703
L679:   aload_0
L680:   invokevirtual Method com/season/abilities/menu/ClassMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L683:   ldc_w "stay-open-after-first-pick"
L686:   iconst_1
L687:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L692:   ifeq L703
L695:   aload_0
L696:   aload_1
L697:   invokevirtual Method com/season/abilities/menu/ClassMenu refresh (Lorg/bukkit/entity/Player;)V
L700:   goto L724

        .stack same
L703:   aload_1
L704:   invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L709:   goto L724

        .stack same
L712:   aload_0
L713:   aload_1
L714:   ldc "deny"
L716:   invokevirtual Method com/season/abilities/menu/ClassMenu playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L719:   aload_0
L720:   aload_1
L721:   invokevirtual Method com/season/abilities/menu/ClassMenu refresh (Lorg/bukkit/entity/Player;)V

        .stack same
L724:   return
L725:   
        .linenumbertable
            L0 131
            L15 132
            L22 133
            L34 134
            L35 136
            L53 137
            L58 138
            L59 140
            L80 141
            L85 142
            L86 145
            L108 146
            L115 147
            L126 148
            L127 150
            L135 153
            L142 154
            L160 155
            L166 156
            L188 157
            L189 159
            L202 160
            L211 161
            L217 162
            L227 164
            L234 166
            L235 170
            L250 171
            L263 172
            L270 173
            L278 175
            L285 177
            L286 180
            L296 181
            L304 182
            L316 183
            L330 184
            L337 185
            L351 186
            L352 188
            L364 189
            L377 190
            L384 191
            L392 193
            L399 195
            L400 198
            L406 199
            L413 200
            L432 201
            L467 202
            L489 203
            L497 202
            L500 205
            L547 206
            L557 207
            L579 208
            L602 207
            L605 210
            L606 212
            L619 213
            L631 214
            L638 215
            L650 217
            L664 218
            L672 219
            L695 220
            L703 222
            L712 225
            L719 226
            L724 228
        .end linenumbertable
    .end code
.end method

.method private refresh : (Lorg/bukkit/entity/Player;)V
    .code stack 4 locals 2
L0:     invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L3:     aload_0
L4:     getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L7:     aload_0
L8:     aload_1
L9:     invokedynamic [_311]
L14:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTask (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;)Lorg/bukkit/scheduler/BukkitTask; 3
L19:    pop
L20:    return
L21:    
        .linenumbertable
            L0 232
            L20 237
        .end linenumbertable
    .end code
.end method

.method private extraItemName : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc_w "extra-item.name"
L10:    ldc_w "&bExtra Class Token"
L13:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L16:    areturn
L17:    
        .linenumbertable
            L0 240
        .end linenumbertable
    .end code
.end method

.method private resetItemName : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc_w "reset-item.name"
L10:    ldc_w "&6Class Reset Token"
L13:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L16:    areturn
L17:    
        .linenumbertable
            L0 244
        .end linenumbertable
    .end code
.end method

.method public refreshOpen : ()V
    .code stack 4 locals 5
L0:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L3:     invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L8:     astore_1

        .stack append Object java/util/Iterator
L9:     aload_1
L10:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L15:    ifeq L83
L18:    aload_1
L19:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L24:    checkcast org/bukkit/entity/Player
L27:    astore_2
L28:    aload_2
L29:    invokeinterface InterfaceMethod org/bukkit/entity/Player getOpenInventory ()Lorg/bukkit/inventory/InventoryView; 1
L34:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L39:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L44:    astore 4
L46:    aload 4
L48:    instanceof com/season/abilities/menu/ClassMenu$Holder
L51:    ifeq L80
L54:    aload 4
L56:    checkcast com/season/abilities/menu/ClassMenu$Holder
L59:    astore_3
L60:    aload_3
L61:    getfield Field com/season/abilities/menu/ClassMenu$Holder extra Z
L64:    ifne L80
L67:    aload_2
L68:    aload_0
L69:    aload_2
L70:    iconst_0
L71:    invokevirtual Method com/season/abilities/menu/ClassMenu build (Lorg/bukkit/entity/Player;Z)Lorg/bukkit/inventory/Inventory;
L74:    invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L79:    pop

        .stack same_extended
L80:    goto L9

        .stack chop 1
L83:    return
L84:    
        .linenumbertable
            L0 249
            L28 250
            L67 251
            L80 253
            L83 254
        .end linenumbertable
    .end code
.end method

.method public releaseAll : ()V
    .code stack 2 locals 4
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L4:     invokestatic InterfaceMethod java/util/Set copyOf (Ljava/util/Collection;)Ljava/util/Set;
L7:     invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L12:    astore_1

        .stack append Object java/util/Iterator
L13:    aload_1
L14:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L19:    ifeq L83
L22:    aload_1
L23:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L28:    checkcast java/util/UUID
L31:    astore_2
L32:    aload_0
L33:    getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L36:    aload_2
L37:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L42:    pop
L43:    aload_2
L44:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L47:    astore_3
L48:    aload_3
L49:    ifnull L80
L52:    aload_3
L53:    invokeinterface InterfaceMethod org/bukkit/entity/Player getOpenInventory ()Lorg/bukkit/inventory/InventoryView; 1
L58:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L63:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L68:    instanceof com/season/abilities/menu/ClassMenu$Holder
L71:    ifeq L80
L74:    aload_3
L75:    invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1

        .stack same_extended
L80:    goto L13

        .stack chop 1
L83:    return
L84:    
        .linenumbertable
            L0 258
            L32 259
            L43 260
            L48 261
            L74 262
            L80 264
            L83 265
        .end linenumbertable
    .end code
.end method

.method private isFirstPick : (Lorg/bukkit/entity/Player;Z)Z
    .code stack 3 locals 3
L0:     iload_2
L1:     ifne L35
L4:     aload_0
L5:     getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L8:     aload_1
L9:     invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L12:    ifne L35
L15:    aload_0
L16:    invokevirtual Method com/season/abilities/menu/ClassMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L19:    ldc_w "first-pick-defaults-only"
L22:    iconst_1
L23:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L28:    ifeq L35
L31:    iconst_1
L32:    goto L36

        .stack same
L35:    iconst_0

        .stack stack_1 Integer
L36:    ireturn
L37:    
        .linenumbertable
            L0 275
        .end linenumbertable
    .end code
.end method

.method private build : (Lorg/bukkit/entity/Player;Z)Lorg/bukkit/inventory/Inventory;
    .code stack 8 locals 23
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ClassMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore_3
L5:     aload_0
L6:     aload_1
L7:     iload_2
L8:     invokevirtual Method com/season/abilities/menu/ClassMenu isFirstPick (Lorg/bukkit/entity/Player;Z)Z
L11:    istore 4
L13:    aload_0
L14:    getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L17:    aload_1
L18:    aconst_null
L19:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L22:    astore 5
L24:    aload 5
L26:    ldc "item"
L28:    aload_0
L29:    invokevirtual Method com/season/abilities/menu/ClassMenu extraItemName ()Ljava/lang/String;
L32:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L37:    pop
L38:    iload 4
L40:    ifeq L57
L43:    aload 5
L45:    ldc_w "slots"
L48:    ldc_w "1"
L51:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L56:    pop

        .stack append Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/Map
L57:    iload_2
L58:    ifne L66
L61:    iload 4
L63:    ifeq L79

        .stack same
L66:    aload_0
L67:    getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L70:    invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L73:    invokevirtual Method com/season/abilities/clazz/ClassRegistry enabledDefaults ()Ljava/util/List;
L76:    goto L89

        .stack same
L79:    aload_0
L80:    getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L83:    invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L86:    invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;

        .stack stack_1 Object java/util/List
L89:    astore 6
L91:    new java/util/ArrayList
L94:    dup
L95:    invokespecial Method java/util/ArrayList <init> ()V
L98:    astore 7
L100:   new java/util/ArrayList
L103:   dup
L104:   invokespecial Method java/util/ArrayList <init> ()V
L107:   astore 8
L109:   aload 6
L111:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L116:   astore 9

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/entity/Player Integer Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/Map Object java/util/List Object java/util/List Object java/util/List Object java/util/Iterator
            stack
        .end stack
L118:   aload 9
L120:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L125:   ifeq L176
L128:   aload 9
L130:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L135:   checkcast com/season/abilities/clazz/PlayerClass
L138:   astore 10
L140:   aload 10
L142:   invokevirtual Method com/season/abilities/clazz/PlayerClass getSlot ()I
L145:   iflt L163
L148:   aload 10
L150:   invokevirtual Method com/season/abilities/clazz/PlayerClass getSlot ()I
L153:   bipush 54
L155:   if_icmpge L163
L158:   aload 7
L160:   goto L165

        .stack append Object com/season/abilities/clazz/PlayerClass
L163:   aload 8

        .stack stack_1 Object java/util/List
L165:   aload 10
L167:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L172:   pop
L173:   goto L118

        .stack chop 2
L176:   aload 7
L178:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L183:   invokedynamic [_406]
L188:   invokeinterface InterfaceMethod java/util/stream/Stream mapToInt (Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream; 2
L193:   invokeinterface InterfaceMethod java/util/stream/IntStream max ()Ljava/util/OptionalInt; 1
L198:   iconst_m1
L199:   invokevirtual Method java/util/OptionalInt orElse (I)I
L202:   istore 9
L204:   iload 4
L206:   ifeq L229
L209:   aload 8
L211:   aload 7
L213:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L218:   pop
L219:   aload 7
L221:   invokeinterface InterfaceMethod java/util/List clear ()V 1
L226:   iconst_m1
L227:   istore 9

        .stack append Integer
L229:   aload 8
L231:   invokeinterface InterfaceMethod java/util/List size ()I 1
L236:   iload 4
L238:   ifeq L247
L241:   ldc_w "auto"
L244:   goto L259

        .stack stack_1 Integer
L247:   aload_3
L248:   ldc_w "rows"
L251:   ldc_w "auto"
L254:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/entity/Player Integer Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/Map Object java/util/List Object java/util/List Object java/util/List Integer
            stack Integer Object java/lang/String
        .end stack
L259:   iload 9
L261:   invokestatic Method com/season/abilities/menu/ClassMenu$Layout plan (ILjava/lang/String;I)Lcom/season/abilities/menu/ClassMenu$Layout;
L264:   astore 10
L266:   aload 10
L268:   getfield Field com/season/abilities/menu/ClassMenu$Layout rows I
L271:   bipush 9
L273:   imul
L274:   istore 11
L276:   new com/season/abilities/menu/ClassMenu$Holder
L279:   dup
L280:   invokespecial Method com/season/abilities/menu/ClassMenu$Holder <init> ()V
L283:   astore 12
L285:   aload 12
L287:   iload_2
L288:   putfield Field com/season/abilities/menu/ClassMenu$Holder extra Z
L291:   aload 12
L293:   iload 4
L295:   putfield Field com/season/abilities/menu/ClassMenu$Holder firstPick Z
L298:   iload_2
L299:   ifeq L317
L302:   aload_3
L303:   ldc_w "extra-title"
L306:   ldc_w "&8Pick a Second Default Class"
L309:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L314:   goto L329

        .stack append Object com/season/abilities/menu/ClassMenu$Layout Integer Object com/season/abilities/menu/ClassMenu$Holder
L317:   aload_3
L318:   ldc_w "title"
L321:   ldc_w "Select Your Class"
L324:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack stack_1 Object java/lang/String
L329:   astore 13
L331:   aload 12
L333:   iload 11
L335:   aload 13
L337:   aload 5
L339:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L342:   invokestatic Method org/bukkit/Bukkit createInventory (Lorg/bukkit/inventory/InventoryHolder;ILnet/kyori/adventure/text/Component;)Lorg/bukkit/inventory/Inventory;
L345:   astore 14
L347:   aload 12
L349:   aload 14
L351:   putfield Field com/season/abilities/menu/ClassMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L354:   aload_3
L355:   ldc_w "filler"
L358:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L363:   astore 15
L365:   aload 15
L367:   ifnull L384
L370:   aload 15
L372:   ldc_w "enabled"
L375:   iconst_1
L376:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L381:   ifeq L448

        .stack append Object java/lang/String Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection
L384:   aload 15
L386:   ifnonnull L393
L389:   aconst_null
L390:   goto L403

        .stack same
L393:   aload 15
L395:   ldc_w "material"
L398:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack stack_1 Object java/lang/String
L403:   getstatic Field org/bukkit/Material BLACK_STAINED_GLASS_PANE Lorg/bukkit/Material;
L406:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L409:   invokestatic InterfaceMethod net/kyori/adventure/text/Component empty ()Lnet/kyori/adventure/text/TextComponent;
L412:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L415:   iconst_0
L416:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L419:   astore 16
L421:   iconst_0
L422:   istore 17

        .stack append Object org/bukkit/inventory/ItemStack Integer
L424:   iload 17
L426:   iload 11
L428:   if_icmpge L448
L431:   aload 14
L433:   iload 17
L435:   aload 16
L437:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L442:   iinc 17 1
L445:   goto L424

        .stack chop 2
L448:   new java/util/HashSet
L451:   dup
L452:   invokespecial Method java/util/HashSet <init> ()V
L455:   astore 16
L457:   aload_3
L458:   iload_2
L459:   ifeq L468
L462:   ldc_w "extra-info"
L465:   goto L471

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/entity/Player Integer Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/Map Object java/util/List Object java/util/List Object java/util/List Integer Object com/season/abilities/menu/ClassMenu$Layout Integer Object com/season/abilities/menu/ClassMenu$Holder Object java/lang/String Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object java/util/Set
            stack Object org/bukkit/configuration/ConfigurationSection
        .end stack
L468:   ldc_w "info"

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/entity/Player Integer Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/Map Object java/util/List Object java/util/List Object java/util/List Integer Object com/season/abilities/menu/ClassMenu$Layout Integer Object com/season/abilities/menu/ClassMenu$Holder Object java/lang/String Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object java/util/Set
            stack Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
        .end stack
L471:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L476:   astore 17
L478:   aload 17
L480:   ifnull L610
L483:   aload 17
L485:   ldc_w "enabled"
L488:   iconst_1
L489:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L494:   ifeq L610
L497:   aload 17
L499:   ldc_w "slot"
L502:   iconst_4
L503:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L508:   istore 18
L510:   iload 18
L512:   iflt L610
L515:   iload 18
L517:   iload 11
L519:   if_icmpge L610
L522:   aload 14
L524:   iload 18
L526:   aload 17
L528:   ldc_w "material"
L531:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L536:   getstatic Field org/bukkit/Material BOOK Lorg/bukkit/Material;
L539:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L542:   aload 17
L544:   ldc_w "name"
L547:   ldc_w ""
L550:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L555:   aload 5
L557:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L560:   aload 17
L562:   ldc_w "lore"
L565:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L570:   aload 5
L572:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L575:   invokestatic Method com/season/abilities/menu/ClassMenu lines (Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;
L578:   aload 17
L580:   ldc_w "glow"
L583:   iconst_0
L584:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L589:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L592:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L597:   aload 16
L599:   iload 18
L601:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L604:   invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L609:   pop

        .stack append Object org/bukkit/configuration/ConfigurationSection
L610:   aload 7
L612:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L617:   astore 18

        .stack append Object java/util/Iterator
L619:   aload 18
L621:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L626:   ifeq L717
L629:   aload 18
L631:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L636:   checkcast com/season/abilities/clazz/PlayerClass
L639:   astore 19
L641:   aload 19
L643:   invokevirtual Method com/season/abilities/clazz/PlayerClass getSlot ()I
L646:   iload 11
L648:   if_icmpge L704
L651:   aload 16
L653:   aload 19
L655:   invokevirtual Method com/season/abilities/clazz/PlayerClass getSlot ()I
L658:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L661:   invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L666:   ifne L704
L669:   aload_0
L670:   aload 14
L672:   aload 12
L674:   aload_1
L675:   aload 19
L677:   aload 19
L679:   invokevirtual Method com/season/abilities/clazz/PlayerClass getSlot ()I
L682:   invokevirtual Method com/season/abilities/menu/ClassMenu placeClass (Lorg/bukkit/inventory/Inventory;Lcom/season/abilities/menu/ClassMenu$Holder;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)V
L685:   aload 16
L687:   aload 19
L689:   invokevirtual Method com/season/abilities/clazz/PlayerClass getSlot ()I
L692:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L695:   invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L700:   pop
L701:   goto L714

        .stack append Object com/season/abilities/clazz/PlayerClass
L704:   aload 8
L706:   aload 19
L708:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L713:   pop

        .stack chop 1
L714:   goto L619

        .stack chop 1
L717:   new java/util/ArrayList
L720:   dup
L721:   aload 10
L723:   getfield Field com/season/abilities/menu/ClassMenu$Layout slots Ljava/util/List;
L726:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L729:   astore 18
L731:   aload 18
L733:   aload 16
L735:   dup
L736:   invokestatic Method java/util/Objects requireNonNull (Ljava/lang/Object;)Ljava/lang/Object;
L739:   pop
L740:   invokedynamic [_554]
L745:   invokeinterface InterfaceMethod java/util/List removeIf (Ljava/util/function/Predicate;)Z 2
L750:   pop
L751:   iconst_0
L752:   istore 19

        .stack append Object java/util/List Integer
L754:   iload 19
L756:   aload 8
L758:   invokeinterface InterfaceMethod java/util/List size ()I 1
L763:   if_icmpge L820
L766:   iload 19
L768:   aload 18
L770:   invokeinterface InterfaceMethod java/util/List size ()I 1
L775:   if_icmpge L820
L778:   aload_0
L779:   aload 14
L781:   aload 12
L783:   aload_1
L784:   aload 8
L786:   iload 19
L788:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L793:   checkcast com/season/abilities/clazz/PlayerClass
L796:   aload 18
L798:   iload 19
L800:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L805:   checkcast java/lang/Integer
L808:   invokevirtual Method java/lang/Integer intValue ()I
L811:   invokevirtual Method com/season/abilities/menu/ClassMenu placeClass (Lorg/bukkit/inventory/Inventory;Lcom/season/abilities/menu/ClassMenu$Holder;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)V
L814:   iinc 19 1
L817:   goto L754

        .stack chop 1
L820:   aload 8
L822:   invokeinterface InterfaceMethod java/util/List size ()I 1
L827:   aload 18
L829:   invokeinterface InterfaceMethod java/util/List size ()I 1
L834:   if_icmple L867
L837:   aload_0
L838:   getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L841:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L844:   aload 8
L846:   invokeinterface InterfaceMethod java/util/List size ()I 1
L851:   aload 18
L853:   invokeinterface InterfaceMethod java/util/List size ()I 1
L858:   isub
L859:   invokedynamic [_572]
L864:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L867:   aload_3
L868:   ldc_w "profile"
L871:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L876:   astore 19
L878:   iload_2
L879:   ifne L1034
L882:   aload_0
L883:   getfield Field com/season/abilities/menu/ClassMenu roster Lcom/season/abilities/menu/RosterMenu;
L886:   ifnull L1034
L889:   aload 19
L891:   ifnull L908
L894:   aload 19
L896:   ldc_w "enabled"
L899:   iconst_1
L900:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L905:   ifeq L1034

        .stack append Object org/bukkit/configuration/ConfigurationSection
L908:   aload 19
L910:   ifnonnull L917
L913:   iconst_m1
L914:   goto L928

        .stack same
L917:   aload 19
L919:   ldc_w "slot"
L922:   iconst_m1
L923:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L928:   istore 20
L930:   iload 20
L932:   iflt L942
L935:   iload 20
L937:   iload 11
L939:   if_icmplt L948

        .stack append Integer
L942:   iload 11
L944:   iconst_1
L945:   isub
L946:   istore 20

        .stack same
L948:   aload 19
L950:   ifnonnull L959
L953:   ldc_w "&eClick to view all players"
L956:   goto L972

        .stack same
L959:   aload 19
L961:   ldc_w "name"
L964:   ldc_w "&eClick to view all players"
L967:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack stack_1 Object java/lang/String
L972:   astore 21
L974:   aload 19
L976:   ifnonnull L988
L979:   ldc_w "{classes}"
L982:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L985:   goto L998

        .stack append Object java/lang/String
L988:   aload 19
L990:   ldc_w "lore"
L993:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2

        .stack stack_1 Object java/util/List
L998:   astore 22
L1000:  aload 14
L1002:  iload 20
L1004:  aload_0
L1005:  getfield Field com/season/abilities/menu/ClassMenu roster Lcom/season/abilities/menu/RosterMenu;
L1008:  aload_1
L1009:  invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L1014:  aconst_null
L1015:  aload 21
L1017:  aload 22
L1019:  invokevirtual Method com/season/abilities/menu/RosterMenu buildHead (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;Ljava/lang/String;Ljava/util/List;)Lorg/bukkit/inventory/ItemStack;
L1022:  invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L1027:  aload 12
L1029:  iload 20
L1031:  putfield Field com/season/abilities/menu/ClassMenu$Holder profileSlot I

        .stack chop 2
L1034:  aload 14
L1036:  areturn
L1037:  
        .linenumbertable
            L0 279
            L5 280
            L13 281
            L24 282
            L38 283
            L43 284
            L57 287
            L79 288
            L91 289
            L100 290
            L109 291
            L140 292
            L173 293
            L176 294
            L204 297
            L209 298
            L219 299
            L226 300
            L229 302
            L266 303
            L276 305
            L285 306
            L291 307
            L298 308
            L317 309
            L331 310
            L347 311
            L354 314
            L365 315
            L384 316
            L409 317
            L416 316
            L421 318
            L431 319
            L442 318
            L448 324
            L457 325
            L478 326
            L497 327
            L510 328
            L522 329
            L550 330
            L565 331
            L589 329
            L597 332
            L610 336
            L641 337
            L669 338
            L685 339
            L704 341
            L714 343
            L717 344
            L731 345
            L751 346
            L778 347
            L814 346
            L820 349
            L837 350
            L867 355
            L878 356
            L908 357
            L930 358
            L942 359
            L948 361
            L974 362
            L1000 363
            L1027 364
            L1034 366
        .end linenumbertable
    .end code
.end method

.method public setUpgrades : (Lcom/season/abilities/upgrade/UpgradeService;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/menu/ClassMenu upgrades Lcom/season/abilities/upgrade/UpgradeService;
L5:     return
L6:     
        .linenumbertable
            L0 462
            L5 463
        .end linenumbertable
    .end code
.end method

.method private placeClass : (Lorg/bukkit/inventory/Inventory;Lcom/season/abilities/menu/ClassMenu$Holder;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)V
    .code stack 6 locals 19
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ClassMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore 6
L6:     aload_0
L7:     getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L10:    aload_3
L11:    aload 4
L13:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L16:    astore 7
L18:    aload 7
L20:    ldc_w "color"
L23:    aload 4
L25:    invokevirtual Method com/season/abilities/clazz/PlayerClass colorCode ()Ljava/lang/String;
L28:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L33:    pop
L34:    aload 7
L36:    ldc_w "name"
L39:    aload 4
L41:    invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L44:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L49:    pop
L50:    aload_2
L51:    getfield Field com/season/abilities/menu/ClassMenu$Holder firstPick Z
L54:    ifeq L71
L57:    aload 7
L59:    ldc_w "slots"
L62:    ldc_w "1"
L65:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L70:    pop

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Map
L71:    aload 7
L73:    ldc_w "symbol"
L76:    aload_0
L77:    getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L80:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L83:    ifnonnull L92
L86:    ldc_w ""
L89:    goto L104

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map
            stack Object java/util/Map Object java/lang/String
        .end stack
L92:    aload_0
L93:    getfield Field com/season/abilities/menu/ClassMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L96:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L99:    aload 4
L101:   invokevirtual Method com/season/abilities/hook/Nametags menuSymbol (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map
            stack Object java/util/Map Object java/lang/String Object java/lang/String
        .end stack
L104:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L109:   pop
L110:   aload_0
L111:   aload_3
L112:   aload 4
L114:   aload_2
L115:   getfield Field com/season/abilities/menu/ClassMenu$Holder extra Z
L118:   invokevirtual Method com/season/abilities/menu/ClassMenu statusKey (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Z)Ljava/lang/String;
L121:   astore 8
L123:   aload 7
L125:   ldc "item"
L127:   aload_2
L128:   getfield Field com/season/abilities/menu/ClassMenu$Holder extra Z
L131:   ifeq L141
L134:   aload_0
L135:   invokevirtual Method com/season/abilities/menu/ClassMenu extraItemName ()Ljava/lang/String;
L138:   goto L145

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Object java/lang/String
            stack Object java/util/Map Object java/lang/String
        .end stack
L141:   aload_0
L142:   invokevirtual Method com/season/abilities/menu/ClassMenu resetItemName ()Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Object java/lang/String
            stack Object java/util/Map Object java/lang/String Object java/lang/String
        .end stack
L145:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L150:   pop
L151:   aload 7
L153:   ldc_w "cooldown"
L156:   aload_0
L157:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L160:   invokevirtual Method com/season/abilities/clazz/ClassManager specialCooldownSeconds ()I
L163:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L166:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L171:   pop
L172:   aload 6
L174:   aload 8
L176:   invokedynamic [_630]
L181:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L186:   astore 9
L188:   new java/util/ArrayList
L191:   dup
L192:   invokespecial Method java/util/ArrayList <init> ()V
L195:   astore 10
L197:   aload 6
L199:   ldc_w "effect-line"
L202:   ldc_w "{effect}"
L205:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L210:   astore 11
L212:   aload_0
L213:   getfield Field com/season/abilities/menu/ClassMenu upgrades Lcom/season/abilities/upgrade/UpgradeService;
L216:   ifnull L235
L219:   aload_0
L220:   getfield Field com/season/abilities/menu/ClassMenu upgrades Lcom/season/abilities/upgrade/UpgradeService;
L223:   aload 4
L225:   invokevirtual Method com/season/abilities/upgrade/UpgradeService shows (Lcom/season/abilities/clazz/PlayerClass;)Z
L228:   ifeq L235
L231:   iconst_1
L232:   goto L236

        .stack append Object java/util/List Object java/util/List Object java/lang/String
L235:   iconst_0

        .stack stack_1 Integer
L236:   istore 12
L238:   iload 12
L240:   ifeq L264
L243:   aload 10
L245:   aload_0
L246:   getfield Field com/season/abilities/menu/ClassMenu upgrades Lcom/season/abilities/upgrade/UpgradeService;
L249:   aload_3
L250:   aload 4
L252:   invokevirtual Method com/season/abilities/upgrade/UpgradeService levelLines (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/List;
L255:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L260:   pop
L261:   goto L360

        .stack append Integer
L264:   aload 4
L266:   invokevirtual Method com/season/abilities/clazz/PlayerClass getEffects ()Ljava/util/List;
L269:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L274:   astore 13

        .stack append Object java/util/Iterator
L276:   aload 13
L278:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L283:   ifeq L360
L286:   aload 13
L288:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L293:   checkcast com/season/abilities/clazz/PlayerClass$EffectSpec
L296:   astore 14
L298:   aload 14
L300:   invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec label ()Ljava/lang/String;
L303:   ldc_w "\u000A"
L306:   invokevirtual Method java/lang/String split (Ljava/lang/String;)[Ljava/lang/String;
L309:   astore 15
L311:   aload 15
L313:   arraylength
L314:   istore 16
L316:   iconst_0
L317:   istore 17

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Object java/lang/String Object java/util/List Object java/util/List Object java/lang/String Integer Object java/util/Iterator Object com/season/abilities/clazz/PlayerClass$EffectSpec Object [Ljava/lang/String; Integer Integer
            stack
        .end stack
L319:   iload 17
L321:   iload 16
L323:   if_icmpge L357
L326:   aload 15
L328:   iload 17
L330:   aaload
L331:   astore 18
L333:   aload 10
L335:   aload 11
L337:   ldc_w "{effect}"
L340:   aload 18
L342:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L345:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L350:   pop
L351:   iinc 17 1
L354:   goto L319

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Object java/lang/String Object java/util/List Object java/util/List Object java/lang/String Integer Object java/util/Iterator
            stack
        .end stack
L357:   goto L276

        .stack chop 1
L360:   new java/util/HashMap
L363:   dup
L364:   invokespecial Method java/util/HashMap <init> ()V
L367:   astore 13
L369:   aload 13
L371:   ldc_w "{description}"
L374:   aload 4
L376:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDescription ()Ljava/util/List;
L379:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L384:   pop
L385:   aload 13
L387:   ldc_w "{effects}"
L390:   aload 10
L392:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L397:   pop
L398:   aload 13
L400:   ldc_w "{upgrade}"
L403:   iload 12
L405:   ifeq L422
L408:   aload_0
L409:   getfield Field com/season/abilities/menu/ClassMenu upgrades Lcom/season/abilities/upgrade/UpgradeService;
L412:   aload_3
L413:   aload 4
L415:   iconst_m1
L416:   invokevirtual Method com/season/abilities/upgrade/UpgradeService footerLines (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)Ljava/util/List;
L419:   goto L425

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Object java/lang/String Object java/util/List Object java/util/List Object java/lang/String Integer Object java/util/Map
            stack Object java/util/Map Object java/lang/String
        .end stack
L422:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Object java/lang/String Object java/util/List Object java/util/List Object java/lang/String Integer Object java/util/Map
            stack Object java/util/Map Object java/lang/String Object java/util/List
        .end stack
L425:   invokeinterface InterfaceMethod java/util/Map put [_382] 3
L430:   pop
L431:   aload 13
L433:   ldc_w "{status}"
L436:   aload 9
L438:   invokeinterface InterfaceMethod java/util/Map put [_382] 3
L443:   pop
L444:   new java/util/ArrayList
L447:   dup
L448:   invokespecial Method java/util/ArrayList <init> ()V
L451:   astore 14
L453:   aload 4
L455:   invokevirtual Method com/season/abilities/clazz/PlayerClass isLocked ()Z
L458:   ifeq L595
L461:   aload_0
L462:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L465:   aload_3
L466:   aload 4
L468:   invokevirtual Method com/season/abilities/clazz/ClassManager isLockedFor (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L471:   ifeq L542
L474:   aload 14
L476:   aload 6
L478:   ldc_w "lock.locked"
L481:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L486:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L491:   pop
L492:   aload 4
L494:   invokevirtual Method com/season/abilities/clazz/PlayerClass getUnlockTask ()Ljava/util/List;
L497:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L502:   astore 15

        .stack append Object java/util/List Object java/util/Iterator
L504:   aload 15
L506:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L511:   ifeq L539
L514:   aload 15
L516:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L521:   checkcast java/lang/String
L524:   astore 16
L526:   aload 14
L528:   aload 16
L530:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L535:   pop
L536:   goto L504

        .stack chop 1
L539:   goto L560

        .stack same
L542:   aload 14
L544:   aload 6
L546:   ldc_w "lock.unlocked"
L549:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L554:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L559:   pop

        .stack same
L560:   aload 14
L562:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L567:   ifne L595
L570:   aload 6
L572:   ldc_w "lock.blank-line-after"
L575:   iconst_1
L576:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L581:   ifeq L595
L584:   aload 14
L586:   ldc_w ""
L589:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L594:   pop

        .stack same
L595:   aload 13
L597:   ldc_w "{lock}"
L600:   aload 14
L602:   invokeinterface InterfaceMethod java/util/Map put [_382] 3
L607:   pop
L608:   aload 13
L610:   ldc_w "{type}"
L613:   aload 4
L615:   invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L618:   ifeq L634
L621:   aload 6
L623:   ldc_w "special-tag"
L626:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L631:   goto L637

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Object java/lang/String Object java/util/List Object java/util/List Object java/lang/String Integer Object java/util/Map Object java/util/List
            stack Object java/util/Map Object java/lang/String
        .end stack
L634:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;

        .stack full
            locals Object com/season/abilities/menu/ClassMenu Object org/bukkit/inventory/Inventory Object com/season/abilities/menu/ClassMenu$Holder Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/Map Object java/lang/String Object java/util/List Object java/util/List Object java/lang/String Integer Object java/util/Map Object java/util/List
            stack Object java/util/Map Object java/lang/String Object java/util/List
        .end stack
L637:   invokeinterface InterfaceMethod java/util/Map put [_382] 3
L642:   pop
L643:   aload 6
L645:   ldc_w "class-name"
L648:   ldc_w "{color}{name}{symbol}"
L651:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L656:   aload 7
L658:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L661:   astore 15
L663:   aload 6
L665:   ldc_w "class-lore"
L668:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L673:   aload 7
L675:   aload 13
L677:   invokestatic Method com/season/abilities/menu/ClassMenu lines (Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;
L680:   astore 16
L682:   aload 4
L684:   invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L687:   ifeq L704
L690:   aload 6
L692:   ldc_w "glow-special"
L695:   iconst_1
L696:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L701:   ifne L754

        .stack append Object net/kyori/adventure/text/Component Object java/util/List
L704:   aload 8
L706:   ldc_w "selected"
L709:   invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L712:   ifeq L729
L715:   aload 6
L717:   ldc_w "glow-selected"
L720:   iconst_1
L721:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L726:   ifne L754

        .stack same
L729:   ldc_w "available"
L732:   aload 8
L734:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L737:   ifeq L758
L740:   aload 6
L742:   ldc_w "glow-available"
L745:   iconst_0
L746:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L751:   ifeq L758

        .stack same
L754:   iconst_1
L755:   goto L759

        .stack same
L758:   iconst_0

        .stack stack_1 Integer
L759:   istore 17
L761:   aload 4
L763:   invokevirtual Method com/season/abilities/clazz/PlayerClass getIcon ()Lorg/bukkit/Material;
L766:   aload 15
L768:   aload 16
L770:   iload 17
L772:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L775:   astore 18
L777:   aload_1
L778:   iload 5
L780:   aload 18
L782:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L787:   aload_2
L788:   getfield Field com/season/abilities/menu/ClassMenu$Holder classSlots Ljava/util/Map;
L791:   iload 5
L793:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L796:   aload 4
L798:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L801:   invokeinterface InterfaceMethod java/util/Map put [_382] 3
L806:   pop
L807:   return
L808:   
        .linenumbertable
            L0 466
            L6 467
            L18 468
            L34 469
            L50 470
            L57 471
            L71 473
            L110 475
            L123 476
            L151 477
            L172 478
            L188 479
            L197 480
            L212 481
            L238 482
            L243 483
            L264 485
            L298 486
            L333 487
            L351 486
            L357 489
            L360 491
            L369 492
            L385 493
            L398 494
            L431 495
            L444 497
            L453 498
            L461 499
            L474 500
            L492 501
            L526 502
            L536 503
            L542 505
            L560 507
            L584 508
            L595 511
            L608 512
            L643 514
            L663 515
            L682 516
            L709 517
            L734 518
            L761 519
            L777 520
            L787 521
            L807 522
        .end linenumbertable
    .end code
.end method

.method private statusKey : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Z)Ljava/lang/String;
    .code stack 3 locals 9
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L6:     astore 4
L8:     aload_0
L9:     getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L12:    aload 4
L14:    aload_2
L15:    invokevirtual Method com/season/abilities/clazz/ClassManager hasClass (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Z
L18:    istore 5
L20:    aload_0
L21:    getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L24:    aload_1
L25:    aload_2
L26:    invokevirtual Method com/season/abilities/clazz/ClassManager availability (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Lcom/season/abilities/clazz/ClassManager$Availability;
L29:    astore 6
L31:    aload 6
L33:    getstatic Field com/season/abilities/clazz/ClassManager$Availability FULL Lcom/season/abilities/clazz/ClassManager$Availability;
L36:    if_acmpne L45
L39:    ldc_w "full"
L42:    goto L60

        .stack append Object java/util/UUID Integer Object com/season/abilities/clazz/ClassManager$Availability
L45:    aload 6
L47:    getstatic Field com/season/abilities/clazz/ClassManager$Availability AVAILABLE Lcom/season/abilities/clazz/ClassManager$Availability;
L50:    if_acmpne L57
L53:    aconst_null
L54:    goto L60

        .stack same
L57:    ldc_w "locked"

        .stack stack_1 Object java/lang/String
L60:    astore 7
L62:    iload_3
L63:    ifeq L91
L66:    iload 5
L68:    ifeq L77
L71:    ldc_w "extra-owned"
L74:    goto L90

        .stack append Object java/lang/String
L77:    aload 7
L79:    ifnull L87
L82:    aload 7
L84:    goto L90

        .stack same
L87:    ldc_w "extra-available"

        .stack stack_1 Object java/lang/String
L90:    areturn

        .stack same
L91:    aload_0
L92:    getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L95:    aload_1
L96:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L99:    istore 8
L101:   aload_2
L102:   invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L105:   ifeq L159
L108:   iload 8
L110:   ifne L117
L113:   ldc_w "special-need-default"
L116:   areturn

        .stack append Integer
L117:   iload 5
L119:   ifeq L126
L122:   ldc_w "special-selected"
L125:   areturn

        .stack same
L126:   aload 7
L128:   ifnull L134
L131:   aload 7
L133:   areturn

        .stack same
L134:   aload_0
L135:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L138:   aload 4
L140:   invokevirtual Method com/season/abilities/clazz/ClassManager getSpecial (Ljava/util/UUID;)Ljava/util/Optional;
L143:   invokevirtual Method java/util/Optional isPresent ()Z
L146:   ifeq L155
L149:   ldc_w "special-switch"
L152:   goto L158

        .stack same
L155:   ldc_w "special-available"

        .stack stack_1 Object java/lang/String
L158:   areturn

        .stack same
L159:   iload 5
L161:   ifeq L168
L164:   ldc_w "selected"
L167:   areturn

        .stack same
L168:   iload 8
L170:   ifeq L185
L173:   aload_0
L174:   getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L177:   aload 4
L179:   invokevirtual Method com/season/abilities/clazz/ClassManager hasFreeDefaultSlot (Ljava/util/UUID;)Z
L182:   ifeq L210

        .stack same
L185:   aload 7
L187:   ifnull L195
L190:   aload 7
L192:   goto L209

        .stack same
L195:   iload 8
L197:   ifeq L206
L200:   ldc_w "add-second"
L203:   goto L209

        .stack same
L206:   ldc_w "available"

        .stack stack_1 Object java/lang/String
L209:   areturn

        .stack same
L210:   ldc_w "change"
L213:   areturn
L214:   
        .linenumbertable
            L0 526
            L8 527
            L20 528
            L31 529
            L45 530
            L62 531
            L66 532
            L91 534
            L101 535
            L108 536
            L113 537
            L117 539
            L122 540
            L126 542
            L131 543
            L134 545
            L159 547
            L164 548
            L168 550
            L185 551
            L210 553
        .end linenumbertable
    .end code
.end method

.method private static lines : (Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;
    .code stack 3 locals 9
L0:     new java/util/ArrayList
L3:     dup
L4:     invokespecial Method java/util/ArrayList <init> ()V
L7:     astore_3
L8:     aload_0
L9:     invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L14:    astore 4

        .stack append Object java/util/List Object java/util/Iterator
L16:    aload 4
L18:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L23:    ifeq L125
L26:    aload 4
L28:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L33:    checkcast java/lang/String
L36:    astore 5
L38:    aload_2
L39:    aload 5
L41:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L44:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L49:    checkcast java/util/List
L52:    astore 6
L54:    aload 6
L56:    ifnull L109
L59:    aload 6
L61:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L66:    astore 7

        .stack append Object java/lang/String Object java/util/List Object java/util/Iterator
L68:    aload 7
L70:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L75:    ifeq L106
L78:    aload 7
L80:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L85:    checkcast java/lang/String
L88:    astore 8
L90:    aload_3
L91:    aload 8
L93:    aload_1
L94:    invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L97:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L102:   pop
L103:   goto L68

        .stack chop 1
L106:   goto L122

        .stack same
L109:   aload_3
L110:   aload 5
L112:   aload_1
L113:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L116:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L121:   pop

        .stack chop 2
L122:   goto L16

        .stack chop 1
L125:   aload_3
L126:   areturn
L127:   
        .linenumbertable
            L0 559
            L8 560
            L38 561
            L54 562
            L59 563
            L90 564
            L103 565
            L109 567
            L122 569
            L125 570
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Ljava/lang/String;>;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;)Ljava/util/List<Lnet/kyori/adventure/text/Component;>;
.end method

.method private playSound : (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
    .code stack 8 locals 6
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/ClassMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_2
L5:     invokedynamic [_774]
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L15:    astore_3
L16:    aload_3
L17:    ifnonnull L21
L20:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_3
L22:    ldc_w "sound"
L25:    ldc_w ""
L28:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L33:    astore 4
L35:    aload 4
L37:    ifnull L48
L40:    aload 4
L42:    invokevirtual Method java/lang/String isBlank ()Z
L45:    ifeq L49

        .stack append Object java/lang/String
L48:    return
        .catch java/lang/Exception from L49 to L91 using L94

        .stack same
L49:    aload_1
L50:    aload_1
L51:    invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L56:    aload 4
L58:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L61:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L64:    aload_3
L65:    ldc_w "volume"
L68:    dconst_1
L69:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L74:    d2f
L75:    aload_3
L76:    ldc_w "pitch"
L79:    dconst_1
L80:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L85:    d2f
L86:    invokeinterface InterfaceMethod org/bukkit/entity/Player playSound (Lorg/bukkit/Location;Ljava/lang/String;FF)V 5
L91:    goto L96

        .stack stack_1 Object java/lang/Exception
L94:    astore 5

        .stack same
L96:    return
L97:    
        .linenumbertable
            L0 574
            L16 575
            L20 576
            L21 578
            L35 579
            L48 580
            L49 583
            L69 584
            L86 583
            L91 587
            L94 585
            L96 588
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$refresh$1 : (Lorg/bukkit/entity/Player;)V
    .code stack 4 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L22
L9:     aload_1
L10:    aload_0
L11:    aload_1
L12:    iconst_0
L13:    invokevirtual Method com/season/abilities/menu/ClassMenu build (Lorg/bukkit/entity/Player;Z)Lorg/bukkit/inventory/Inventory;
L16:    invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L21:    pop

        .stack same
L22:    return
L23:    
        .linenumbertable
            L0 233
            L9 234
            L22 236
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$handleClose$0 : (Lorg/bukkit/entity/Player;)V
    .code stack 4 locals 3
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L20
L9:     aload_0
L10:    getfield Field com/season/abilities/menu/ClassMenu classManager Lcom/season/abilities/clazz/ClassManager;
L13:    aload_1
L14:    invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L17:    ifeq L37

        .stack same
L20:    aload_0
L21:    getfield Field com/season/abilities/menu/ClassMenu pending Ljava/util/Set;
L24:    aload_1
L25:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L30:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L35:    pop
L36:    return

        .stack same
L37:    aload_1
L38:    invokeinterface InterfaceMethod org/bukkit/entity/Player getOpenInventory ()Lorg/bukkit/inventory/InventoryView; 1
L43:    invokeinterface InterfaceMethod org/bukkit/inventory/InventoryView getTopInventory ()Lorg/bukkit/inventory/Inventory; 1
L48:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getHolder ()Lorg/bukkit/inventory/InventoryHolder; 1
L53:    astore_2
L54:    aload_2
L55:    instanceof com/season/abilities/menu/ClassMenu$Holder
L58:    ifne L75
L61:    aload_2
L62:    instanceof com/season/abilities/menu/RosterMenu$Holder
L65:    ifne L75
L68:    aload_2
L69:    instanceof com/season/abilities/menu/AllPlayersMenu$Holder
L72:    ifeq L76

        .stack append Object java/lang/Object
L75:    return

        .stack same
L76:    aload_1
L77:    aload_0
L78:    aload_1
L79:    iconst_0
L80:    invokevirtual Method com/season/abilities/menu/ClassMenu build (Lorg/bukkit/entity/Player;Z)Lorg/bukkit/inventory/Inventory;
L83:    invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L88:    pop
L89:    return
L90:    
        .linenumbertable
            L0 118
            L20 119
            L36 120
            L37 122
            L54 123
            L75 124
            L76 126
            L89 127
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassMenu.java"
.nestmembers com/season/abilities/menu/ClassMenu$Holder com/season/abilities/menu/ClassMenu$Layout
.bootstrapmethods
.innerclasses
    java/util/concurrent/ConcurrentHashMap$KeySetView java/util/concurrent/ConcurrentHashMap KeySetView public static final
    com/season/abilities/menu/ClassMenu$Holder com/season/abilities/menu/ClassMenu Holder public static final
    com/season/abilities/menu/AllPlayersMenu$Filter com/season/abilities/menu/AllPlayersMenu Filter public static final enum
    com/season/abilities/menu/ClassMenu$Layout com/season/abilities/menu/ClassMenu Layout static final
    com/season/abilities/clazz/PlayerClass$EffectSpec com/season/abilities/clazz/PlayerClass EffectSpec public static final
    com/season/abilities/clazz/ClassManager$Availability com/season/abilities/clazz/ClassManager Availability public static final enum
    com/season/abilities/menu/RosterMenu$Holder com/season/abilities/menu/RosterMenu Holder public static final
    com/season/abilities/menu/AllPlayersMenu$Holder com/season/abilities/menu/AllPlayersMenu Holder public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_125] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_849] MethodType ()V : run (Lcom/season/abilities/menu/ClassMenu;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_311] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_852] MethodType ()V : run (Lcom/season/abilities/menu/ClassMenu;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_382] = Utf8 (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.const [_406] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)I [_857] MethodType (Lcom/season/abilities/clazz/PlayerClass;)I : applyAsInt ()Ljava/util/function/ToIntFunction;
.const [_554] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_861] MethodType (Ljava/lang/Integer;)Z : test (Ljava/util/Set;)Ljava/util/function/Predicate;
.const [_572] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Class menu is full \u2014 \u0001 class(es) not shown. Max is 28 automatic slots." : makeConcatWithConstants (I)Ljava/lang/String;
.const [_630] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "status.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_774] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "sounds.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_849] = MethodHandle invokeVirtual Method com/season/abilities/menu/ClassMenu lambda$handleClose$0 (Lorg/bukkit/entity/Player;)V
.const [_852] = MethodHandle invokeVirtual Method com/season/abilities/menu/ClassMenu lambda$refresh$1 (Lorg/bukkit/entity/Player;)V
.const [_857] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass getSlot ()I
.const [_861] = MethodHandle invokeInterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z
.end class
