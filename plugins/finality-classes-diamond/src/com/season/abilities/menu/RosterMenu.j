.version 65 0
.class public final super com/season/abilities/menu/RosterMenu
.super java/lang/Object
.field private static final PER_PAGE I = 36
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private classMenu Lcom/season/abilities/menu/ClassMenu;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/menu/RosterMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/RosterMenu classManager Lcom/season/abilities/clazz/ClassManager;
L14:    return
L15:    
        .linenumbertable
            L0 40
            L4 41
            L9 42
            L14 43
        .end linenumbertable
    .end code
.end method

.method public setClassMenu : (Lcom/season/abilities/menu/ClassMenu;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/menu/RosterMenu classMenu Lcom/season/abilities/menu/ClassMenu;
L5:     return
L6:     
        .linenumbertable
            L0 46
            L5 47
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/RosterMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "roster"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/menu/RosterMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "roster"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 50
            L13 51
        .end linenumbertable
    .end code
.end method

.method public isEnabled : ()Z
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/RosterMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "enabled"
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ireturn
L13:    
        .linenumbertable
            L0 55
        .end linenumbertable
    .end code
.end method

.method public "open" : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)V
    .code stack 8 locals 20
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/RosterMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore 4
L6:     new java/util/ArrayList
L9:     dup
L10:    aload_0
L11:    getfield Field com/season/abilities/menu/RosterMenu classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_2
L15:    invokevirtual Method com/season/abilities/clazz/ClassManager playersWith (Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/List;
L18:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L21:    astore 5
L23:    aload 5
L25:    invokedynamic [_61]
L30:    invokestatic InterfaceMethod java/util/Comparator comparing (Ljava/util/function/Function;)Ljava/util/Comparator;
L33:    invokedynamic [_71]
L38:    invokeinterface InterfaceMethod java/util/Comparator thenComparing (Ljava/util/function/Function;)Ljava/util/Comparator; 2
L43:    invokeinterface InterfaceMethod java/util/List sort (Ljava/util/Comparator;)V 2
L48:    iconst_1
L49:    aload 5
L51:    invokeinterface InterfaceMethod java/util/List size ()I 1
L56:    bipush 36
L58:    iadd
L59:    iconst_1
L60:    isub
L61:    bipush 36
L63:    idiv
L64:    invokestatic Method java/lang/Math max (II)I
L67:    istore 6
L69:    iconst_0
L70:    iload_3
L71:    iload 6
L73:    iconst_1
L74:    isub
L75:    invokestatic Method java/lang/Math min (II)I
L78:    invokestatic Method java/lang/Math max (II)I
L81:    istore_3
L82:    bipush 36
L84:    aload 5
L86:    invokeinterface InterfaceMethod java/util/List size ()I 1
L91:    iload_3
L92:    bipush 36
L94:    imul
L95:    isub
L96:    invokestatic Method java/lang/Math min (II)I
L99:    istore 7
L101:   iconst_1
L102:   iload 7
L104:   iconst_1
L105:   invokestatic Method java/lang/Math max (II)I
L108:   bipush 8
L110:   iadd
L111:   bipush 9
L113:   idiv
L114:   invokestatic Method java/lang/Math max (II)I
L117:   istore 8
L119:   iconst_1
L120:   iload 8
L122:   iadd
L123:   iload 6
L125:   iconst_1
L126:   if_icmple L133
L129:   iconst_1
L130:   goto L134

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer
            stack Integer
        .end stack
L133:   iconst_0

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer
            stack Integer Integer
        .end stack
L134:   iadd
L135:   istore 9
L137:   iload 6
L139:   iconst_1
L140:   if_icmpgt L151
L143:   iload 9
L145:   iconst_3
L146:   invokestatic Method java/lang/Math max (II)I
L149:   istore 9

        .stack append Integer
L151:   bipush 6
L153:   iload 9
L155:   invokestatic Method java/lang/Math min (II)I
L158:   istore 9
L160:   iload 9
L162:   bipush 9
L164:   imul
L165:   istore 10
L167:   aload_0
L168:   getfield Field com/season/abilities/menu/RosterMenu classManager Lcom/season/abilities/clazz/ClassManager;
L171:   aload_1
L172:   aload_2
L173:   invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L176:   astore 11
L178:   aload 11
L180:   ldc "page"
L182:   iload_3
L183:   iconst_1
L184:   iadd
L185:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L188:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L193:   pop
L194:   aload 11
L196:   ldc "pages"
L198:   iload 6
L200:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L203:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L208:   pop
L209:   new com/season/abilities/menu/RosterMenu$Holder
L212:   dup
L213:   aload_2
L214:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L217:   iload_3
L218:   invokespecial Method com/season/abilities/menu/RosterMenu$Holder <init> (Ljava/lang/String;I)V
L221:   astore 12
L223:   aload 12
L225:   iload 10
L227:   aload 4
L229:   ldc "title"
L231:   ldc "{class}"
L233:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L238:   aload 11
L240:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L243:   invokestatic Method org/bukkit/Bukkit createInventory (Lorg/bukkit/inventory/InventoryHolder;ILnet/kyori/adventure/text/Component;)Lorg/bukkit/inventory/Inventory;
L246:   astore 13
L248:   aload 12
L250:   aload 13
L252:   putfield Field com/season/abilities/menu/RosterMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L255:   aload 4
L257:   ldc "filler"
L259:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L264:   astore 14
L266:   aload 14
L268:   ifnull L284
L271:   aload 14
L273:   ldc "enabled"
L275:   iconst_1
L276:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L281:   ifeq L384

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection
            stack
        .end stack
L284:   aload 14
L286:   ifnonnull L293
L289:   aconst_null
L290:   goto L302

        .stack same
L293:   aload 14
L295:   ldc "material"
L297:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack stack_1 Object java/lang/String
L302:   getstatic Field org/bukkit/Material BLACK_STAINED_GLASS_PANE Lorg/bukkit/Material;
L305:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L308:   invokestatic InterfaceMethod net/kyori/adventure/text/Component empty ()Lnet/kyori/adventure/text/TextComponent;
L311:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L314:   iconst_0
L315:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L318:   astore 15
L320:   iconst_0
L321:   istore 16

        .stack append Object org/bukkit/inventory/ItemStack Integer
L323:   iload 16
L325:   bipush 9
L327:   if_icmpge L347
L330:   aload 13
L332:   iload 16
L334:   aload 15
L336:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L341:   iinc 16 1
L344:   goto L323

        .stack chop 1
L347:   iload 6
L349:   iconst_1
L350:   if_icmple L384
L353:   iload 10
L355:   bipush 9
L357:   isub
L358:   istore 16

        .stack append Integer
L360:   iload 16
L362:   iload 10
L364:   if_icmpge L384
L367:   aload 13
L369:   iload 16
L371:   aload 15
L373:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L378:   iinc 16 1
L381:   goto L360

        .stack chop 2
L384:   aload 4
L386:   ldc "header"
L388:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L393:   astore 15
L395:   aload 15
L397:   ifnull L413
L400:   aload 15
L402:   ldc "enabled"
L404:   iconst_1
L405:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L410:   ifeq L557

        .stack append Object org/bukkit/configuration/ConfigurationSection
L413:   aload 15
L415:   ifnonnull L422
L418:   iconst_4
L419:   goto L432

        .stack same
L422:   aload 15
L424:   ldc "slot"
L426:   iconst_4
L427:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L432:   istore 16
L434:   iload 16
L436:   iflt L557
L439:   iload 16
L441:   bipush 9
L443:   if_icmpge L557
L446:   aload 15
L448:   ifnonnull L457
L451:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L454:   goto L466

        .stack append Integer
L457:   aload 15
L459:   ldc "lore"
L461:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2

        .stack stack_1 Object java/util/List
L466:   astore 17
L468:   aload 13
L470:   iload 16
L472:   aload_2
L473:   invokevirtual Method com/season/abilities/clazz/PlayerClass getIcon ()Lorg/bukkit/Material;
L476:   aload 15
L478:   ifnonnull L486
L481:   ldc "{class}"
L483:   goto L497

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/List
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material
        .end stack
L486:   aload 15
L488:   ldc "name"
L490:   ldc "{class}"
L492:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/List
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object java/lang/String
        .end stack
L497:   aload 11
L499:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L502:   aload 17
L504:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L509:   aload 11
L511:   invokedynamic [_212]
L516:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L521:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L526:   aload 15
L528:   ifnull L548
L531:   aload 15
L533:   ldc "glow"
L535:   iconst_0
L536:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L541:   ifeq L548
L544:   iconst_1
L545:   goto L549

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/List
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component Object java/util/List
        .end stack
L548:   iconst_0

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/List
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component Object java/util/List Integer
        .end stack
L549:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L552:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3

        .stack chop 2
L557:   aload 12
L559:   aload_0
L560:   aload 13
L562:   ldc "back"
L564:   getstatic Field org/bukkit/Material RED_STAINED_GLASS_PANE Lorg/bukkit/Material;
L567:   bipush 8
L569:   aload 11
L571:   invokevirtual Method com/season/abilities/menu/RosterMenu button (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;)I
L574:   putfield Field com/season/abilities/menu/RosterMenu$Holder backSlot I
L577:   bipush 9
L579:   istore 16
L581:   iload 6
L583:   iconst_1
L584:   if_icmple L595
L587:   iload 10
L589:   bipush 9
L591:   isub
L592:   goto L597

        .stack append Integer
L595:   iload 10

        .stack stack_1 Integer
L597:   istore 17
L599:   aload 5
L601:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L606:   ifeq L745
L609:   aload 4
L611:   ldc "empty"
L613:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L618:   astore 18
L620:   iload 16
L622:   iload 17
L624:   iload 16
L626:   isub
L627:   bipush 9
L629:   idiv
L630:   iconst_2
L631:   idiv
L632:   bipush 9
L634:   imul
L635:   iadd
L636:   iconst_4
L637:   iadd
L638:   istore 19
L640:   aload 13
L642:   iload 19
L644:   aload 18
L646:   ifnonnull L653
L649:   aconst_null
L650:   goto L662

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer
        .end stack
L653:   aload 18
L655:   ldc "material"
L657:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object java/lang/String
        .end stack
L662:   getstatic Field org/bukkit/Material PAPER Lorg/bukkit/Material;
L665:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L668:   aload 18
L670:   ifnonnull L678
L673:   ldc "No players yet"
L675:   goto L689

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material
        .end stack
L678:   aload 18
L680:   ldc "name"
L682:   ldc "No players yet"
L684:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object java/lang/String
        .end stack
L689:   aload 11
L691:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L694:   aload 18
L696:   ifnonnull L705
L699:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L702:   goto L736

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component
        .end stack
L705:   aload 18
L707:   ldc "lore"
L709:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L714:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L719:   aload 11
L721:   invokedynamic [_249]
L726:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L731:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/entity/Player Object com/season/abilities/clazz/PlayerClass Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/RosterMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component Object java/util/List
        .end stack
L736:   iconst_0
L737:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L740:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3

        .stack chop 2
L745:   iload 16
L747:   istore 18
L749:   iload_3
L750:   bipush 36
L752:   imul
L753:   istore 19

        .stack append Integer Integer
L755:   iload 19
L757:   aload 5
L759:   invokeinterface InterfaceMethod java/util/List size ()I 1
L764:   if_icmpge L809
L767:   iload 18
L769:   iload 17
L771:   if_icmpge L809
L774:   aload 13
L776:   iload 18
L778:   aload_0
L779:   aload 5
L781:   iload 19
L783:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L788:   checkcast java/util/UUID
L791:   aload_2
L792:   invokevirtual Method com/season/abilities/menu/RosterMenu head (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Lorg/bukkit/inventory/ItemStack;
L795:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L800:   iinc 19 1
L803:   iinc 18 1
L806:   goto L755

        .stack chop 1
L809:   iload 6
L811:   iconst_1
L812:   if_icmple L874
L815:   iload_3
L816:   ifle L843
L819:   aload 12
L821:   aload_0
L822:   aload 13
L824:   ldc_w "previous"
L827:   getstatic Field org/bukkit/Material ARROW Lorg/bukkit/Material;
L830:   iload 10
L832:   bipush 9
L834:   isub
L835:   aload 11
L837:   invokevirtual Method com/season/abilities/menu/RosterMenu button (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;)I
L840:   putfield Field com/season/abilities/menu/RosterMenu$Holder prevSlot I

        .stack same
L843:   iload_3
L844:   iload 6
L846:   iconst_1
L847:   isub
L848:   if_icmpge L874
L851:   aload 12
L853:   aload_0
L854:   aload 13
L856:   ldc_w "next"
L859:   getstatic Field org/bukkit/Material ARROW Lorg/bukkit/Material;
L862:   iload 10
L864:   iconst_1
L865:   isub
L866:   aload 11
L868:   invokevirtual Method com/season/abilities/menu/RosterMenu button (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;)I
L871:   putfield Field com/season/abilities/menu/RosterMenu$Holder nextSlot I

        .stack same
L874:   aload_1
L875:   aload 13
L877:   invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L882:   pop
L883:   return
L884:   
        .linenumbertable
            L0 59
            L6 60
            L23 62
            L38 63
            L43 62
            L48 68
            L69 69
            L82 70
            L101 71
            L119 72
            L137 73
            L143 74
            L151 76
            L160 77
            L167 79
            L178 80
            L194 81
            L209 83
            L223 84
            L248 85
            L255 87
            L266 88
            L284 89
            L308 90
            L315 89
            L320 91
            L330 92
            L341 91
            L347 94
            L353 95
            L367 96
            L378 95
            L384 102
            L395 103
            L413 104
            L434 105
            L446 106
            L468 107
            L476 108
            L504 109
            L536 110
            L549 107
            L557 113
            L577 116
            L581 117
            L599 118
            L609 119
            L620 120
            L640 121
            L668 122
            L694 123
            L737 121
            L745 126
            L749 127
            L774 128
            L800 127
            L809 132
            L815 133
            L819 134
            L843 136
            L851 137
            L874 140
            L883 141
        .end linenumbertable
    .end code
.end method

.method private button : (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;)I
    .code stack 6 locals 8
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/RosterMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_2
L5:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L10:    astore 6
L12:    aload_2
L13:    ldc "back"
L15:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L18:    ifeq L40
L21:    aload 6
L23:    ifnull L40
L26:    aload 6
L28:    ldc "slot"
L30:    iload 4
L32:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L37:    goto L42

        .stack append Object org/bukkit/configuration/ConfigurationSection
L40:    iload 4

        .stack stack_1 Integer
L42:    istore 7
L44:    iload 7
L46:    iflt L60
L49:    iload 7
L51:    aload_1
L52:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getSize ()I 1
L57:    if_icmplt L62

        .stack append Integer
L60:    iconst_m1
L61:    ireturn

        .stack same
L62:    aload_1
L63:    iload 7
L65:    aload 6
L67:    ifnonnull L74
L70:    aconst_null
L71:    goto L83

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer
        .end stack
L74:    aload 6
L76:    ldc "material"
L78:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object java/lang/String
        .end stack
L83:    aload_3
L84:    invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L87:    aload 6
L89:    ifnonnull L96
L92:    aload_2
L93:    goto L106

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material
        .end stack
L96:    aload 6
L98:    ldc "name"
L100:   aload_2
L101:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object java/lang/String
        .end stack
L106:   aload 5
L108:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L111:   aload 6
L113:   ifnonnull L122
L116:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L119:   goto L153

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component
        .end stack
L122:   aload 6
L124:   ldc "lore"
L126:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L131:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L136:   aload 5
L138:   invokedynamic [_286]
L143:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L148:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component Object java/util/List
        .end stack
L153:   iconst_0
L154:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L157:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L162:   iload 7
L164:   ireturn
L165:   
        .linenumbertable
            L0 144
            L12 145
            L44 146
            L60 147
            L62 149
            L87 150
            L111 151
            L154 149
            L162 153
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)I
.end method

.method private head : (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)Lorg/bukkit/inventory/ItemStack;
    .code stack 6 locals 4
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/RosterMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc_w "head"
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L12:    astore_3
L13:    aload_0
L14:    aload_1
L15:    aload_2
L16:    aload_3
L17:    ifnonnull L26
L20:    ldc_w "&f{player}"
L23:    goto L37

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection
            stack Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass
        .end stack
L26:    aload_3
L27:    ldc "name"
L29:    ldc_w "&f{player}"
L32:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection
            stack Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L37:    aload_3
L38:    ifnonnull L47
L41:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L44:    goto L55

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection
            stack Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L47:    aload_3
L48:    ldc "lore"
L50:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object org/bukkit/configuration/ConfigurationSection
            stack Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List
        .end stack
L55:    invokevirtual Method com/season/abilities/menu/RosterMenu buildHead (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;Ljava/lang/String;Ljava/util/List;)Lorg/bukkit/inventory/ItemStack;
L58:    areturn
L59:    
        .linenumbertable
            L0 158
            L13 159
            L16 160
            L37 161
            L55 159
        .end linenumbertable
    .end code
.end method

.method public buildHead : (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;Ljava/lang/String;Ljava/util/List;)Lorg/bukkit/inventory/ItemStack;
    .code stack 5 locals 18
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/RosterMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore 5
L6:     aload_1
L7:     invokestatic Method org/bukkit/Bukkit getOfflinePlayer (Ljava/util/UUID;)Lorg/bukkit/OfflinePlayer;
L10:    astore 6
L12:    aload 6
L14:    invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L19:    ifnull L32
L22:    aload 6
L24:    invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L29:    goto L35

        .stack append Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer
L32:    ldc_w "Unknown"

        .stack stack_1 Object java/lang/String
L35:    astore 7
L37:    aload 6
L39:    invokeinterface InterfaceMethod org/bukkit/OfflinePlayer isOnline ()Z 1
L44:    istore 8
L46:    aload_0
L47:    getfield Field com/season/abilities/menu/RosterMenu classManager Lcom/season/abilities/clazz/ClassManager;
L50:    aconst_null
L51:    aload_2
L52:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L55:    astore 9
L57:    aload 9
L59:    ldc_w "player"
L62:    aload 7
L64:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L69:    pop
L70:    aload 9
L72:    ldc_w "status"
L75:    aload 5
L77:    iload 8
L79:    ifeq L88
L82:    ldc_w "status.online"
L85:    goto L91

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map
            stack Object java/util/Map Object java/lang/String Object org/bukkit/configuration/ConfigurationSection
        .end stack
L88:    ldc_w "status.offline"

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map
            stack Object java/util/Map Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
        .end stack
L91:    iload 8
L93:    ifeq L102
L96:    ldc_w "&aOnline"
L99:    goto L105

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map
            stack Object java/util/Map Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
        .end stack
L102:   ldc_w "&8Offline"

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map
            stack Object java/util/Map Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String
        .end stack
L105:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L110:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L115:   pop
L116:   aload_0
L117:   getfield Field com/season/abilities/menu/RosterMenu classManager Lcom/season/abilities/clazz/ClassManager;
L120:   aload 9
L122:   aload_1
L123:   invokevirtual Method com/season/abilities/clazz/ClassManager putPlayerClasses (Ljava/util/Map;Ljava/util/UUID;)V
L126:   aload 5
L128:   ldc_w "placeholders"
L131:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L136:   astore 10
L138:   aload 10
L140:   ifnull L297
L143:   aload 10
L145:   iconst_0
L146:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L151:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L156:   astore 11

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L158:   aload 11
L160:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L165:   ifeq L297
L168:   aload 11
L170:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L175:   checkcast java/lang/String
L178:   astore 12
L180:   aload 10
L182:   aload 12
L184:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L189:   ifeq L233
L192:   aload 10
L194:   aload 12
L196:   invokedynamic [_347]
L201:   ldc_w ""
L204:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L209:   astore 13
L211:   aload 10
L213:   aload 12
L215:   invokedynamic [_352]
L220:   ldc_w ""
L223:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L228:   astore 14
L230:   goto L252

        .stack append Object java/lang/String
L233:   aload 10
L235:   aload 12
L237:   ldc_w ""
L240:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L245:   astore 13
L247:   ldc_w ""
L250:   astore 14

        .stack append Object java/lang/String Object java/lang/String
L252:   aload 6
L254:   aload 13
L256:   ldc_w "{player}"
L259:   aload 7
L261:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L264:   invokestatic Method com/season/abilities/hook/Papi apply (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
L267:   astore 15
L269:   aload 9
L271:   aload 12
L273:   aload 15
L275:   invokestatic Method com/season/abilities/hook/Papi isBlank (Ljava/lang/String;)Z
L278:   ifeq L286
L281:   aload 14
L283:   goto L288

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
            stack Object java/util/Map Object java/lang/String
        .end stack
L286:   aload 15

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
            stack Object java/util/Map Object java/lang/String Object java/lang/String
        .end stack
L288:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L293:   pop
L294:   goto L158

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection
            stack
        .end stack
L297:   new java/util/ArrayList
L300:   dup
L301:   invokespecial Method java/util/ArrayList <init> ()V
L304:   astore 11
L306:   aload_0
L307:   getfield Field com/season/abilities/menu/RosterMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L310:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L313:   ldc_w "players-menu.class-line.default"
L316:   ldc_w "&8\u2022 &b{name}"
L319:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L322:   astore 12
L324:   aload_0
L325:   getfield Field com/season/abilities/menu/RosterMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L328:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L331:   ldc_w "players-menu.class-line.special"
L334:   ldc_w "&8\u2022 &e{name} &6\u2726"
L337:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString [_132]
L340:   astore 13
L342:   aload_0
L343:   getfield Field com/season/abilities/menu/RosterMenu classManager Lcom/season/abilities/clazz/ClassManager;
L346:   aload_1
L347:   invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L350:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L355:   astore 14

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Object java/util/Iterator
            stack
        .end stack
L357:   aload 14
L359:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L364:   ifeq L416
L367:   aload 14
L369:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L374:   checkcast com/season/abilities/clazz/PlayerClass
L377:   astore 15
L379:   aload 11
L381:   aload 15
L383:   invokevirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
L386:   ifeq L394
L389:   aload 13
L391:   goto L396

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Object java/util/Iterator Object com/season/abilities/clazz/PlayerClass
            stack Object java/util/List
        .end stack
L394:   aload 12

        .stack full
            locals Object com/season/abilities/menu/RosterMenu Object java/util/UUID Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/util/List Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/OfflinePlayer Object java/lang/String Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Object java/util/Iterator Object com/season/abilities/clazz/PlayerClass
            stack Object java/util/List Object java/lang/String
        .end stack
L396:   ldc_w "{name}"
L399:   aload 15
L401:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L404:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L407:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L412:   pop
L413:   goto L357

        .stack chop 2
L416:   aload 11
L418:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L423:   ifeq L450
L426:   aload 11
L428:   aload_0
L429:   getfield Field com/season/abilities/menu/RosterMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L432:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L435:   ldc_w "players-menu.class-line.none"
L438:   ldc_w "&8\u2022 none"
L441:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString [_132]
L444:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L449:   pop

        .stack same
L450:   aload 6
L452:   aload_3
L453:   aload 9
L455:   invokestatic Method com/season/abilities/util/Text apply (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L458:   invokestatic Method com/season/abilities/hook/Papi apply (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
L461:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L464:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L467:   astore 14
L469:   new java/util/ArrayList
L472:   dup
L473:   invokespecial Method java/util/ArrayList <init> ()V
L476:   astore 15
L478:   aload 4
L480:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L485:   astore 16

        .stack append Object net/kyori/adventure/text/Component Object java/util/List Object java/util/Iterator
L487:   aload 16
L489:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L494:   ifeq L571
L497:   aload 16
L499:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L504:   checkcast java/lang/String
L507:   astore 17
L509:   aload 17
L511:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L514:   ldc_w "{classes}"
L517:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L520:   ifeq L542
L523:   aload 11
L525:   aload 15
L527:   aload 9
L529:   invokedynamic [_408]
L534:   invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L539:   goto L487

        .stack append Object java/lang/String
L542:   aload 15
L544:   aload 6
L546:   aload 17
L548:   aload 9
L550:   invokestatic Method com/season/abilities/util/Text apply (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L553:   invokestatic Method com/season/abilities/hook/Papi apply (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
L556:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L559:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L562:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L567:   pop
L568:   goto L487

        .stack chop 2
L571:   getstatic Field org/bukkit/Material PLAYER_HEAD Lorg/bukkit/Material;
L574:   aload 14
L576:   aload 15
L578:   iconst_0
L579:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L582:   astore 16
L584:   aload 16
L586:   invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L589:   checkcast org/bukkit/inventory/meta/SkullMeta
L592:   astore 17
L594:   aload 17
L596:   aload 6
L598:   invokeinterface InterfaceMethod org/bukkit/inventory/meta/SkullMeta setOwningPlayer (Lorg/bukkit/OfflinePlayer;)Z 2
L603:   pop
L604:   aload 16
L606:   aload 17
L608:   invokevirtual Method org/bukkit/inventory/ItemStack setItemMeta (Lorg/bukkit/inventory/meta/ItemMeta;)Z
L611:   pop
L612:   aload 16
L614:   areturn
L615:   
        .linenumbertable
            L0 170
            L6 171
            L12 172
            L37 173
            L46 175
            L57 176
            L70 177
            L116 178
            L126 181
            L138 182
            L143 183
            L180 186
            L192 187
            L211 188
            L233 190
            L247 191
            L252 193
            L269 194
            L294 195
            L297 199
            L306 200
            L324 201
            L342 202
            L379 203
            L413 204
            L416 205
            L426 206
            L450 209
            L469 210
            L478 211
            L509 212
            L523 213
            L539 214
            L542 216
            L568 217
            L571 218
            L584 219
            L594 220
            L604 221
            L612 222
        .end linenumbertable
    .end code
    .signature (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;)Lorg/bukkit/inventory/ItemStack;
.end method

.method public handleClick : (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/RosterMenu$Holder;I)V
    .code stack 5 locals 5
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/RosterMenu classManager Lcom/season/abilities/clazz/ClassManager;
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L7:     aload_2
L8:     getfield Field com/season/abilities/menu/RosterMenu$Holder classId Ljava/lang/String;
L11:    invokevirtual Method com/season/abilities/clazz/ClassRegistry byId (Ljava/lang/String;)Ljava/util/Optional;
L14:    aconst_null
L15:    invokevirtual Method java/util/Optional orElse (Ljava/lang/Object;)Ljava/lang/Object;
L18:    checkcast com/season/abilities/clazz/PlayerClass
L21:    astore 4
L23:    iload_3
L24:    aload_2
L25:    getfield Field com/season/abilities/menu/RosterMenu$Holder backSlot I
L28:    if_icmpeq L36
L31:    aload 4
L33:    ifnonnull L63

        .stack append Object com/season/abilities/clazz/PlayerClass
L36:    aload_0
L37:    getfield Field com/season/abilities/menu/RosterMenu classMenu Lcom/season/abilities/menu/ClassMenu;
L40:    ifnull L54
L43:    aload_0
L44:    getfield Field com/season/abilities/menu/RosterMenu classMenu Lcom/season/abilities/menu/ClassMenu;
L47:    aload_1
L48:    invokevirtual Method com/season/abilities/menu/ClassMenu "open" (Lorg/bukkit/entity/Player;)V
L51:    goto L108

        .stack same
L54:    aload_1
L55:    invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L60:    goto L108

        .stack same
L63:    iload_3
L64:    aload_2
L65:    getfield Field com/season/abilities/menu/RosterMenu$Holder prevSlot I
L68:    if_icmpne L87
L71:    aload_0
L72:    aload_1
L73:    aload 4
L75:    aload_2
L76:    getfield Field com/season/abilities/menu/RosterMenu$Holder page I
L79:    iconst_1
L80:    isub
L81:    invokevirtual Method com/season/abilities/menu/RosterMenu "open" (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)V
L84:    goto L108

        .stack same
L87:    iload_3
L88:    aload_2
L89:    getfield Field com/season/abilities/menu/RosterMenu$Holder nextSlot I
L92:    if_icmpne L108
L95:    aload_0
L96:    aload_1
L97:    aload 4
L99:    aload_2
L100:   getfield Field com/season/abilities/menu/RosterMenu$Holder page I
L103:   iconst_1
L104:   iadd
L105:   invokevirtual Method com/season/abilities/menu/RosterMenu "open" (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;I)V

        .stack same
L108:   return
L109:   
        .linenumbertable
            L0 226
            L23 227
            L36 228
            L43 229
            L54 231
            L63 233
            L71 234
            L87 235
            L95 236
            L108 238
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$buildHead$5 : (Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V
    .code stack 3 locals 3
L0:     aload_0
L1:     aload_2
L2:     aload_1
L3:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L6:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L11:    pop
L12:    return
L13:    
        .linenumbertable
            L0 213
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$button$4 : (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L5:     areturn
L6:     
        .linenumbertable
            L0 151
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$open$3 : (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L5:     areturn
L6:     
        .linenumbertable
            L0 123
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$open$2 : (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L5:     areturn
L6:     
        .linenumbertable
            L0 109
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$open$1 : (Ljava/util/UUID;)Ljava/lang/String;
    .code stack 2 locals 2
L0:     aload_0
L1:     invokestatic Method org/bukkit/Bukkit getOfflinePlayer (Ljava/util/UUID;)Lorg/bukkit/OfflinePlayer;
L4:     invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L9:     astore_1
L10:    aload_1
L11:    ifnonnull L20
L14:    ldc_w "~"
L17:    goto L27

        .stack append Object java/lang/String
L20:    aload_1
L21:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L24:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L27:    areturn
L28:    
        .linenumbertable
            L0 64
            L10 65
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$open$0 : (Ljava/util/UUID;)Ljava/lang/Boolean;
    .code stack 1 locals 1
L0:     aload_0
L1:     invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L4:     ifnonnull L11
L7:     iconst_1
L8:     goto L12

        .stack same
L11:    iconst_0

        .stack stack_1 Integer
L12:    invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L15:    areturn
L16:    
        .linenumbertable
            L0 62
        .end linenumbertable
    .end code
.end method
.sourcefile "RosterMenu.java"
.nestmembers com/season/abilities/menu/RosterMenu$Holder
.bootstrapmethods
.innerclasses
    com/season/abilities/menu/RosterMenu$Holder com/season/abilities/menu/RosterMenu Holder public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_61] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_520] MethodType (Ljava/util/UUID;)Ljava/lang/Boolean; : apply ()Ljava/util/function/Function;
.const [_71] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_524] MethodType (Ljava/util/UUID;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_132] = Utf8 (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_212] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_528] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_249] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_533] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_286] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_536] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_347] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.value" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_352] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.empty" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_408] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_545] MethodType (Ljava/lang/String;)V : accept (Ljava/util/List;Ljava/util/Map;)Ljava/util/function/Consumer;
.const [_520] = MethodHandle invokeStatic Method com/season/abilities/menu/RosterMenu lambda$open$0 (Ljava/util/UUID;)Ljava/lang/Boolean;
.const [_524] = MethodHandle invokeStatic Method com/season/abilities/menu/RosterMenu lambda$open$1 (Ljava/util/UUID;)Ljava/lang/String;
.const [_528] = MethodHandle invokeStatic Method com/season/abilities/menu/RosterMenu lambda$open$2 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.const [_533] = MethodHandle invokeStatic Method com/season/abilities/menu/RosterMenu lambda$open$3 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.const [_536] = MethodHandle invokeStatic Method com/season/abilities/menu/RosterMenu lambda$button$4 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.const [_545] = MethodHandle invokeStatic Method com/season/abilities/menu/RosterMenu lambda$buildHead$5 (Ljava/util/List;Ljava/util/Map;Ljava/lang/String;)V
.end class
