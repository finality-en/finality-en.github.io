.version 65 0
.class public final super com/season/abilities/menu/AllPlayersMenu
.super java/lang/Object
.field private static final PER_PAGE I = 36
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final roster Lcom/season/abilities/menu/RosterMenu;
.field private classMenu Lcom/season/abilities/menu/ClassMenu;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/RosterMenu;)V
    .code stack 2 locals 4
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/menu/AllPlayersMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/menu/AllPlayersMenu classManager Lcom/season/abilities/clazz/ClassManager;
L14:    aload_0
L15:    aload_3
L16:    putfield Field com/season/abilities/menu/AllPlayersMenu roster Lcom/season/abilities/menu/RosterMenu;
L19:    return
L20:    
        .linenumbertable
            L0 40
            L4 41
            L9 42
            L14 43
            L19 44
        .end linenumbertable
    .end code
.end method

.method public setClassMenu : (Lcom/season/abilities/menu/ClassMenu;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/menu/AllPlayersMenu classMenu Lcom/season/abilities/menu/ClassMenu;
L5:     return
L6:     
        .linenumbertable
            L0 47
            L5 48
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/menu/AllPlayersMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "players-menu"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/menu/AllPlayersMenu plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "players-menu"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 51
            L13 52
        .end linenumbertable
    .end code
.end method

.method private filterName : (Lcom/season/abilities/menu/AllPlayersMenu$Filter;)Ljava/lang/String;
    .code stack 6 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/AllPlayersMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_1
L5:     invokevirtual Method com/season/abilities/menu/AllPlayersMenu$Filter name ()Ljava/lang/String;
L8:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L11:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L14:    invokedynamic [_64]
L19:    aload_1
L20:    invokevirtual Method com/season/abilities/menu/AllPlayersMenu$Filter ordinal ()I
L23:    tableswitch 0
            L58
            L63
            L68
            default : L48

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object com/season/abilities/menu/AllPlayersMenu$Filter
            stack Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
        .end stack
L48:    new java/lang/MatchException
L51:    dup
L52:    aconst_null
L53:    aconst_null
L54:    invokespecial Method java/lang/MatchException <init> (Ljava/lang/String;Ljava/lang/Throwable;)V
L57:    athrow

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object com/season/abilities/menu/AllPlayersMenu$Filter
            stack Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
        .end stack
L58:    ldc "All players"
L60:    goto L70

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object com/season/abilities/menu/AllPlayersMenu$Filter
            stack Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
        .end stack
L63:    ldc "Special classes"
L65:    goto L70

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object com/season/abilities/menu/AllPlayersMenu$Filter
            stack Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
        .end stack
L68:    ldc "Default classes only"

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object com/season/abilities/menu/AllPlayersMenu$Filter
            stack Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String
        .end stack
L70:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L75:    areturn
L76:    
        .linenumbertable
            L0 56
            L58 57
            L63 58
            L68 59
            L70 56
        .end linenumbertable
    .end code
.end method

.method private matches : (Ljava/util/UUID;Lcom/season/abilities/menu/AllPlayersMenu$Filter;)Z
    .code stack 4 locals 3
L0:     aload_2
L1:     invokevirtual Method com/season/abilities/menu/AllPlayersMenu$Filter ordinal ()I
L4:     tableswitch 0
            L42
            L46
            L60
            default : L32

        .stack same
L32:    new java/lang/MatchException
L35:    dup
L36:    aconst_null
L37:    aconst_null
L38:    invokespecial Method java/lang/MatchException <init> (Ljava/lang/String;Ljava/lang/Throwable;)V
L41:    athrow

        .stack same
L42:    iconst_1
L43:    goto L71

        .stack same
L46:    aload_0
L47:    getfield Field com/season/abilities/menu/AllPlayersMenu classManager Lcom/season/abilities/clazz/ClassManager;
L50:    aload_1
L51:    invokevirtual Method com/season/abilities/clazz/ClassManager getSpecial (Ljava/util/UUID;)Ljava/util/Optional;
L54:    invokevirtual Method java/util/Optional isPresent ()Z
L57:    goto L71

        .stack same
L60:    aload_0
L61:    getfield Field com/season/abilities/menu/AllPlayersMenu classManager Lcom/season/abilities/clazz/ClassManager;
L64:    aload_1
L65:    invokevirtual Method com/season/abilities/clazz/ClassManager getSpecial (Ljava/util/UUID;)Ljava/util/Optional;
L68:    invokevirtual Method java/util/Optional isEmpty ()Z

        .stack stack_1 Integer
L71:    ireturn
L72:    
        .linenumbertable
            L0 64
            L42 65
            L46 66
            L60 67
            L71 64
        .end linenumbertable
    .end code
.end method

.method public "open" : (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/AllPlayersMenu$Filter;I)V
    .code stack 7 locals 26
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/AllPlayersMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore 4
L6:     new java/util/ArrayList
L9:     dup
L10:    invokespecial Method java/util/ArrayList <init> ()V
L13:    astore 5
L15:    aload_0
L16:    getfield Field com/season/abilities/menu/AllPlayersMenu classManager Lcom/season/abilities/clazz/ClassManager;
L19:    invokevirtual Method com/season/abilities/clazz/ClassManager playersWithAnyClass ()Ljava/util/List;
L22:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L27:    astore 6

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/Iterator
L29:    aload 6
L31:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L36:    ifeq L74
L39:    aload 6
L41:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L46:    checkcast java/util/UUID
L49:    astore 7
L51:    aload_0
L52:    aload 7
L54:    aload_2
L55:    invokevirtual Method com/season/abilities/menu/AllPlayersMenu matches (Ljava/util/UUID;Lcom/season/abilities/menu/AllPlayersMenu$Filter;)Z
L58:    ifeq L71
L61:    aload 5
L63:    aload 7
L65:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L70:    pop

        .stack same
L71:    goto L29

        .stack chop 1
L74:    aload 5
L76:    invokedynamic [_136]
L81:    invokestatic InterfaceMethod java/util/Comparator comparing (Ljava/util/function/Function;)Ljava/util/Comparator;
L84:    invokeinterface InterfaceMethod java/util/List sort (Ljava/util/Comparator;)V 2
L89:    iconst_1
L90:    aload 5
L92:    invokeinterface InterfaceMethod java/util/List size ()I 1
L97:    bipush 36
L99:    iadd
L100:   iconst_1
L101:   isub
L102:   bipush 36
L104:   idiv
L105:   invokestatic Method java/lang/Math max (II)I
L108:   istore 6
L110:   iconst_0
L111:   iload_3
L112:   iload 6
L114:   iconst_1
L115:   isub
L116:   invokestatic Method java/lang/Math min (II)I
L119:   invokestatic Method java/lang/Math max (II)I
L122:   istore_3
L123:   bipush 36
L125:   aload 5
L127:   invokeinterface InterfaceMethod java/util/List size ()I 1
L132:   iload_3
L133:   bipush 36
L135:   imul
L136:   isub
L137:   invokestatic Method java/lang/Math min (II)I
L140:   istore 7
L142:   iconst_1
L143:   iload 7
L145:   iconst_1
L146:   invokestatic Method java/lang/Math max (II)I
L149:   bipush 8
L151:   iadd
L152:   bipush 9
L154:   idiv
L155:   invokestatic Method java/lang/Math max (II)I
L158:   istore 8
L160:   bipush 6
L162:   iconst_3
L163:   iconst_1
L164:   iload 8
L166:   iadd
L167:   iload 6
L169:   iconst_1
L170:   if_icmple L177
L173:   iconst_1
L174:   goto L178

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer
            stack Integer Integer Integer
        .end stack
L177:   iconst_0

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer
            stack Integer Integer Integer Integer
        .end stack
L178:   iadd
L179:   invokestatic Method java/lang/Math max (II)I
L182:   invokestatic Method java/lang/Math min (II)I
L185:   istore 9
L187:   iload 9
L189:   bipush 9
L191:   imul
L192:   istore 10
L194:   aload_0
L195:   getfield Field com/season/abilities/menu/AllPlayersMenu classManager Lcom/season/abilities/clazz/ClassManager;
L198:   aload_1
L199:   aconst_null
L200:   invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L203:   astore 11
L205:   aload 11
L207:   ldc "filter"
L209:   aload_0
L210:   aload_2
L211:   invokevirtual Method com/season/abilities/menu/AllPlayersMenu filterName (Lcom/season/abilities/menu/AllPlayersMenu$Filter;)Ljava/lang/String;
L214:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L219:   pop
L220:   aload 11
L222:   ldc "count"
L224:   aload 5
L226:   invokeinterface InterfaceMethod java/util/List size ()I 1
L231:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L234:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L239:   pop
L240:   aload 11
L242:   ldc "page"
L244:   iload_3
L245:   iconst_1
L246:   iadd
L247:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L250:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L255:   pop
L256:   aload 11
L258:   ldc "pages"
L260:   iload 6
L262:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L265:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L270:   pop
L271:   new com/season/abilities/menu/AllPlayersMenu$Holder
L274:   dup
L275:   aload_2
L276:   iload_3
L277:   invokespecial Method com/season/abilities/menu/AllPlayersMenu$Holder <init> (Lcom/season/abilities/menu/AllPlayersMenu$Filter;I)V
L280:   astore 12
L282:   aload 12
L284:   iload 10
L286:   aload 4
L288:   ldc "title"
L290:   ldc "All Players"
L292:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L297:   aload 11
L299:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L302:   invokestatic Method org/bukkit/Bukkit createInventory (Lorg/bukkit/inventory/InventoryHolder;ILnet/kyori/adventure/text/Component;)Lorg/bukkit/inventory/Inventory;
L305:   astore 13
L307:   aload 12
L309:   aload 13
L311:   putfield Field com/season/abilities/menu/AllPlayersMenu$Holder inventory Lorg/bukkit/inventory/Inventory;
L314:   aload 4
L316:   ldc "filler.material"
L318:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L323:   getstatic Field org/bukkit/Material BLACK_STAINED_GLASS_PANE Lorg/bukkit/Material;
L326:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L329:   invokestatic InterfaceMethod net/kyori/adventure/text/Component empty ()Lnet/kyori/adventure/text/TextComponent;
L332:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L335:   iconst_0
L336:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L339:   astore 14
L341:   aload 4
L343:   ldc "filler.enabled"
L345:   iconst_1
L346:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L351:   ifeq L418
L354:   iconst_0
L355:   istore 15

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Integer
            stack
        .end stack
L357:   iload 15
L359:   bipush 9
L361:   if_icmpge L381
L364:   aload 13
L366:   iload 15
L368:   aload 14
L370:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L375:   iinc 15 1
L378:   goto L357

        .stack chop 1
L381:   iload 6
L383:   iconst_1
L384:   if_icmple L418
L387:   iload 10
L389:   bipush 9
L391:   isub
L392:   istore 15

        .stack append Integer
L394:   iload 15
L396:   iload 10
L398:   if_icmpge L418
L401:   aload 13
L403:   iload 15
L405:   aload 14
L407:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L412:   iinc 15 1
L415:   goto L394

        .stack chop 1
L418:   aload 4
L420:   ldc "filter-button"
L422:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L427:   astore 15
L429:   new java/util/ArrayList
L432:   dup
L433:   invokespecial Method java/util/ArrayList <init> ()V
L436:   astore 16
L438:   aload 15
L440:   ifnonnull L449
L443:   ldc_w "&a\u25B6 &f{name}"
L446:   goto L462

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/List
L449:   aload 15
L451:   ldc_w "selected-line"
L454:   ldc_w "&a\u25B6 &f{name}"
L457:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack stack_1 Object java/lang/String
L462:   astore 17
L464:   aload 15
L466:   ifnonnull L475
L469:   ldc_w "&8  {name}"
L472:   goto L488

        .stack append Object java/lang/String
L475:   aload 15
L477:   ldc_w "other-line"
L480:   ldc_w "&8  {name}"
L483:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack stack_1 Object java/lang/String
L488:   astore 18
L490:   invokestatic Method com/season/abilities/menu/AllPlayersMenu$Filter values ()[Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L493:   astore 19
L495:   aload 19
L497:   arraylength
L498:   istore 20
L500:   iconst_0
L501:   istore 21

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Object [Lcom/season/abilities/menu/AllPlayersMenu$Filter; Integer Integer
            stack
        .end stack
L503:   iload 21
L505:   iload 20
L507:   if_icmpge L561
L510:   aload 19
L512:   iload 21
L514:   aaload
L515:   astore 22
L517:   aload 16
L519:   aload 22
L521:   aload_2
L522:   if_acmpne L530
L525:   aload 17
L527:   goto L532

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Object [Lcom/season/abilities/menu/AllPlayersMenu$Filter; Integer Integer Object com/season/abilities/menu/AllPlayersMenu$Filter
            stack Object java/util/List
        .end stack
L530:   aload 18

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Object [Lcom/season/abilities/menu/AllPlayersMenu$Filter; Integer Integer Object com/season/abilities/menu/AllPlayersMenu$Filter
            stack Object java/util/List Object java/lang/String
        .end stack
L532:   ldc_w "{name}"
L535:   aload_0
L536:   aload 22
L538:   invokevirtual Method com/season/abilities/menu/AllPlayersMenu filterName (Lcom/season/abilities/menu/AllPlayersMenu$Filter;)Ljava/lang/String;
L541:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L544:   aload 11
L546:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L549:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L554:   pop
L555:   iinc 21 1
L558:   goto L503

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String
            stack
        .end stack
L561:   aload 15
L563:   ifnull L623
L566:   aload 15
L568:   ldc_w "lore"
L571:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L576:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L581:   astore 19

        .stack append Object java/util/Iterator
L583:   aload 19
L585:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L590:   ifeq L623
L593:   aload 19
L595:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L600:   checkcast java/lang/String
L603:   astore 20
L605:   aload 16
L607:   aload 20
L609:   aload 11
L611:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L614:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L619:   pop
L620:   goto L583

        .stack chop 1
L623:   aload 12
L625:   aload 15
L627:   ifnonnull L634
L630:   iconst_4
L631:   goto L645

        .stack stack_1 Object com/season/abilities/menu/AllPlayersMenu$Holder
L634:   aload 15
L636:   ldc_w "slot"
L639:   iconst_4
L640:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String
            stack Object com/season/abilities/menu/AllPlayersMenu$Holder Integer
        .end stack
L645:   putfield Field com/season/abilities/menu/AllPlayersMenu$Holder filterSlot I
L648:   aload 13
L650:   aload 12
L652:   getfield Field com/season/abilities/menu/AllPlayersMenu$Holder filterSlot I
L655:   aload 15
L657:   ifnonnull L664
L660:   aconst_null
L661:   goto L674

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String
            stack Object org/bukkit/inventory/Inventory Integer
        .end stack
L664:   aload 15
L666:   ldc_w "material"
L669:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String
            stack Object org/bukkit/inventory/Inventory Integer Object java/lang/String
        .end stack
L674:   getstatic Field org/bukkit/Material HOPPER Lorg/bukkit/Material;
L677:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L680:   aload 15
L682:   ifnonnull L691
L685:   ldc_w "&eFilter: &f{filter}"
L688:   goto L704

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material
        .end stack
L691:   aload 15
L693:   ldc_w "name"
L696:   ldc_w "&eFilter: &f{filter}"
L699:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object java/lang/String
        .end stack
L704:   aload 11
L706:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L709:   aload 16
L711:   iconst_0
L712:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L715:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L720:   aload 12
L722:   aload_0
L723:   aload 13
L725:   ldc_w "back"
L728:   getstatic Field org/bukkit/Material RED_STAINED_GLASS_PANE Lorg/bukkit/Material;
L731:   bipush 8
L733:   aload 11
L735:   invokevirtual Method com/season/abilities/menu/AllPlayersMenu button (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;)I
L738:   putfield Field com/season/abilities/menu/AllPlayersMenu$Holder backSlot I
L741:   bipush 9
L743:   istore 19
L745:   iload 6
L747:   iconst_1
L748:   if_icmple L759
L751:   iload 10
L753:   bipush 9
L755:   isub
L756:   goto L761

        .stack append Integer
L759:   iload 10

        .stack stack_1 Integer
L761:   istore 20
L763:   aload 5
L765:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L770:   ifeq L911
L773:   aload 4
L775:   ldc_w "empty"
L778:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L783:   astore 21
L785:   aload 13
L787:   iload 19
L789:   iconst_4
L790:   iadd
L791:   iload 20
L793:   iload 19
L795:   isub
L796:   bipush 9
L798:   idiv
L799:   iconst_2
L800:   idiv
L801:   bipush 9
L803:   imul
L804:   iadd
L805:   aload 21
L807:   ifnonnull L814
L810:   aconst_null
L811:   goto L824

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Integer Integer Object org/bukkit/configuration/ConfigurationSection
            stack Object org/bukkit/inventory/Inventory Integer
        .end stack
L814:   aload 21
L816:   ldc_w "material"
L819:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Integer Integer Object org/bukkit/configuration/ConfigurationSection
            stack Object org/bukkit/inventory/Inventory Integer Object java/lang/String
        .end stack
L824:   getstatic Field org/bukkit/Material GRAY_DYE Lorg/bukkit/Material;
L827:   invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L830:   aload 21
L832:   ifnonnull L841
L835:   ldc_w "&7Nobody here yet"
L838:   goto L854

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Integer Integer Object org/bukkit/configuration/ConfigurationSection
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material
        .end stack
L841:   aload 21
L843:   ldc_w "name"
L846:   ldc_w "&7Nobody here yet"
L849:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Integer Integer Object org/bukkit/configuration/ConfigurationSection
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object java/lang/String
        .end stack
L854:   aload 11
L856:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L859:   aload 21
L861:   ifnonnull L870
L864:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L867:   goto L902

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Integer Integer Object org/bukkit/configuration/ConfigurationSection
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component
        .end stack
L870:   aload 21
L872:   ldc_w "lore"
L875:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L880:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L885:   aload 11
L887:   invokedynamic [_321]
L892:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L897:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/entity/Player Object com/season/abilities/menu/AllPlayersMenu$Filter Integer Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer Integer Integer Integer Integer Object java/util/Map Object com/season/abilities/menu/AllPlayersMenu$Holder Object org/bukkit/inventory/Inventory Object org/bukkit/inventory/ItemStack Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/lang/String Object java/lang/String Integer Integer Object org/bukkit/configuration/ConfigurationSection
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component Object java/util/List
        .end stack
L902:   iconst_0
L903:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L906:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3

        .stack chop 1
L911:   aload 4
L913:   ldc_w "head"
L916:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L921:   astore 21
L923:   aload 21
L925:   ifnonnull L934
L928:   ldc_w "&f{player}"
L931:   goto L947

        .stack append Object org/bukkit/configuration/ConfigurationSection
L934:   aload 21
L936:   ldc_w "name"
L939:   ldc_w "&f{player}"
L942:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack stack_1 Object java/lang/String
L947:   astore 22
L949:   aload 21
L951:   ifnonnull L963
L954:   ldc_w "{classes}"
L957:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L960:   goto L973

        .stack append Object java/lang/String
L963:   aload 21
L965:   ldc_w "lore"
L968:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2

        .stack stack_1 Object java/util/List
L973:   astore 23
L975:   iload 19
L977:   istore 24
L979:   iload_3
L980:   bipush 36
L982:   imul
L983:   istore 25

        .stack append Object java/util/List Integer Integer
L985:   iload 25
L987:   aload 5
L989:   invokeinterface InterfaceMethod java/util/List size ()I 1
L994:   if_icmpge L1046
L997:   iload 24
L999:   iload 20
L1001:  if_icmpge L1046
L1004:  aload 13
L1006:  iload 24
L1008:  aload_0
L1009:  getfield Field com/season/abilities/menu/AllPlayersMenu roster Lcom/season/abilities/menu/RosterMenu;
L1012:  aload 5
L1014:  iload 25
L1016:  invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L1021:  checkcast java/util/UUID
L1024:  aconst_null
L1025:  aload 22
L1027:  aload 23
L1029:  invokevirtual Method com/season/abilities/menu/RosterMenu buildHead (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;Ljava/lang/String;Ljava/util/List;)Lorg/bukkit/inventory/ItemStack;
L1032:  invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L1037:  iinc 25 1
L1040:  iinc 24 1
L1043:  goto L985

        .stack chop 1
L1046:  iload 6
L1048:  iconst_1
L1049:  if_icmple L1111
L1052:  iload_3
L1053:  ifle L1080
L1056:  aload 12
L1058:  aload_0
L1059:  aload 13
L1061:  ldc_w "previous"
L1064:  getstatic Field org/bukkit/Material ARROW Lorg/bukkit/Material;
L1067:  iload 10
L1069:  bipush 9
L1071:  isub
L1072:  aload 11
L1074:  invokevirtual Method com/season/abilities/menu/AllPlayersMenu button (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;)I
L1077:  putfield Field com/season/abilities/menu/AllPlayersMenu$Holder prevSlot I

        .stack same
L1080:  iload_3
L1081:  iload 6
L1083:  iconst_1
L1084:  isub
L1085:  if_icmpge L1111
L1088:  aload 12
L1090:  aload_0
L1091:  aload 13
L1093:  ldc_w "next"
L1096:  getstatic Field org/bukkit/Material ARROW Lorg/bukkit/Material;
L1099:  iload 10
L1101:  iconst_1
L1102:  isub
L1103:  aload 11
L1105:  invokevirtual Method com/season/abilities/menu/AllPlayersMenu button (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;)I
L1108:  putfield Field com/season/abilities/menu/AllPlayersMenu$Holder nextSlot I

        .stack same
L1111:  aload_1
L1112:  aload 13
L1114:  invokeinterface InterfaceMethod org/bukkit/entity/Player openInventory (Lorg/bukkit/inventory/Inventory;)Lorg/bukkit/inventory/InventoryView; 2
L1119:  pop
L1120:  return
L1121:  
        .linenumbertable
            L0 72
            L6 73
            L15 74
            L51 75
            L61 76
            L71 78
            L74 79
            L89 84
            L110 85
            L123 86
            L142 87
            L160 88
            L187 89
            L194 91
            L205 92
            L220 93
            L240 94
            L256 95
            L271 97
            L282 98
            L307 99
            L314 101
            L329 102
            L336 101
            L341 103
            L354 104
            L364 105
            L375 104
            L381 107
            L387 108
            L401 109
            L412 108
            L418 115
            L429 116
            L438 117
            L464 118
            L490 119
            L517 120
            L555 119
            L561 122
            L566 123
            L605 124
            L620 125
            L623 127
            L648 128
            L680 129
            L712 128
            L720 132
            L741 134
            L745 135
            L763 136
            L773 137
            L785 138
            L805 139
            L830 140
            L859 141
            L903 138
            L911 143
            L923 144
            L949 145
            L975 146
            L979 147
            L1004 148
            L1037 147
            L1046 151
            L1052 152
            L1056 153
            L1080 155
            L1088 156
            L1111 159
            L1120 160
        .end linenumbertable
    .end code
.end method

.method private button : (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map;)I
    .code stack 6 locals 8
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/menu/AllPlayersMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     aload_2
L5:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L10:    astore 6
L12:    aload_2
L13:    ldc_w "back"
L16:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L19:    ifeq L42
L22:    aload 6
L24:    ifnull L42
L27:    aload 6
L29:    ldc_w "slot"
L32:    iload 4
L34:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L39:    goto L44

        .stack append Object org/bukkit/configuration/ConfigurationSection
L42:    iload 4

        .stack stack_1 Integer
L44:    istore 7
L46:    iload 7
L48:    iflt L62
L51:    iload 7
L53:    aload_1
L54:    invokeinterface InterfaceMethod org/bukkit/inventory/Inventory getSize ()I 1
L59:    if_icmplt L64

        .stack append Integer
L62:    iconst_m1
L63:    ireturn

        .stack same
L64:    aload_1
L65:    iload 7
L67:    aload 6
L69:    ifnonnull L76
L72:    aconst_null
L73:    goto L86

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer
        .end stack
L76:    aload 6
L78:    ldc_w "material"
L81:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object java/lang/String
        .end stack
L86:    aload_3
L87:    invokestatic Method com/season/abilities/util/Items material (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
L90:    aload 6
L92:    ifnonnull L99
L95:    aload_2
L96:    goto L110

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material
        .end stack
L99:    aload 6
L101:   ldc_w "name"
L104:   aload_2
L105:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object java/lang/String
        .end stack
L110:   aload 5
L112:   invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L115:   aload 6
L117:   ifnonnull L126
L120:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L123:   goto L158

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component
        .end stack
L126:   aload 6
L128:   ldc_w "lore"
L131:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L136:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L141:   aload 5
L143:   invokedynamic [_376]
L148:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L153:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1

        .stack full
            locals Object com/season/abilities/menu/AllPlayersMenu Object org/bukkit/inventory/Inventory Object java/lang/String Object org/bukkit/Material Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Integer
            stack Object org/bukkit/inventory/Inventory Integer Object org/bukkit/Material Object net/kyori/adventure/text/Component Object java/util/List
        .end stack
L158:   iconst_0
L159:   invokestatic Method com/season/abilities/util/Items build (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
L162:   invokeinterface InterfaceMethod org/bukkit/inventory/Inventory setItem (ILorg/bukkit/inventory/ItemStack;)V 3
L167:   iload 7
L169:   ireturn
L170:   
        .linenumbertable
            L0 163
            L12 164
            L46 165
            L62 166
            L64 168
            L90 169
            L115 170
            L159 168
            L167 171
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/inventory/Inventory;Ljava/lang/String;Lorg/bukkit/Material;ILjava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)I
.end method

.method public handleClick : (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/AllPlayersMenu$Holder;I)V
    .code stack 5 locals 5
L0:     iload_3
L1:     aload_2
L2:     getfield Field com/season/abilities/menu/AllPlayersMenu$Holder backSlot I
L5:     if_icmpne L35
L8:     aload_0
L9:     getfield Field com/season/abilities/menu/AllPlayersMenu classMenu Lcom/season/abilities/menu/ClassMenu;
L12:    ifnull L26
L15:    aload_0
L16:    getfield Field com/season/abilities/menu/AllPlayersMenu classMenu Lcom/season/abilities/menu/ClassMenu;
L19:    aload_1
L20:    invokevirtual Method com/season/abilities/menu/ClassMenu "open" (Lorg/bukkit/entity/Player;)V
L23:    goto L122

        .stack same
L26:    aload_1
L27:    invokeinterface InterfaceMethod org/bukkit/entity/Player closeInventory ()V 1
L32:    goto L122

        .stack same
L35:    iload_3
L36:    aload_2
L37:    getfield Field com/season/abilities/menu/AllPlayersMenu$Holder filterSlot I
L40:    if_icmpne L73
L43:    invokestatic Method com/season/abilities/menu/AllPlayersMenu$Filter values ()[Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L46:    astore 4
L48:    aload_0
L49:    aload_1
L50:    aload 4
L52:    aload_2
L53:    getfield Field com/season/abilities/menu/AllPlayersMenu$Holder filter Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L56:    invokevirtual Method com/season/abilities/menu/AllPlayersMenu$Filter ordinal ()I
L59:    iconst_1
L60:    iadd
L61:    aload 4
L63:    arraylength
L64:    irem
L65:    aaload
L66:    iconst_0
L67:    invokevirtual Method com/season/abilities/menu/AllPlayersMenu "open" (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/AllPlayersMenu$Filter;I)V
L70:    goto L122

        .stack same
L73:    iload_3
L74:    aload_2
L75:    getfield Field com/season/abilities/menu/AllPlayersMenu$Holder prevSlot I
L78:    if_icmpne L99
L81:    aload_0
L82:    aload_1
L83:    aload_2
L84:    getfield Field com/season/abilities/menu/AllPlayersMenu$Holder filter Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L87:    aload_2
L88:    getfield Field com/season/abilities/menu/AllPlayersMenu$Holder page I
L91:    iconst_1
L92:    isub
L93:    invokevirtual Method com/season/abilities/menu/AllPlayersMenu "open" (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/AllPlayersMenu$Filter;I)V
L96:    goto L122

        .stack same
L99:    iload_3
L100:   aload_2
L101:   getfield Field com/season/abilities/menu/AllPlayersMenu$Holder nextSlot I
L104:   if_icmpne L122
L107:   aload_0
L108:   aload_1
L109:   aload_2
L110:   getfield Field com/season/abilities/menu/AllPlayersMenu$Holder filter Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L113:   aload_2
L114:   getfield Field com/season/abilities/menu/AllPlayersMenu$Holder page I
L117:   iconst_1
L118:   iadd
L119:   invokevirtual Method com/season/abilities/menu/AllPlayersMenu "open" (Lorg/bukkit/entity/Player;Lcom/season/abilities/menu/AllPlayersMenu$Filter;I)V

        .stack same
L122:   return
L123:   
        .linenumbertable
            L0 175
            L8 176
            L15 177
            L26 179
            L35 181
            L43 182
            L48 183
            L70 184
            L81 185
            L99 186
            L107 187
            L122 189
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$button$2 : (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L5:     areturn
L6:     
        .linenumbertable
            L0 170
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$open$1 : (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokestatic Method com/season/abilities/util/Text item (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L5:     areturn
L6:     
        .linenumbertable
            L0 141
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$open$0 : (Ljava/util/UUID;)Ljava/lang/String;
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
            L0 80
            L10 81
        .end linenumbertable
    .end code
.end method
.sourcefile "AllPlayersMenu.java"
.nestmembers com/season/abilities/menu/AllPlayersMenu$Holder com/season/abilities/menu/AllPlayersMenu$Filter
.bootstrapmethods
.innerclasses
    com/season/abilities/menu/AllPlayersMenu$Filter com/season/abilities/menu/AllPlayersMenu Filter public static final enum
    com/season/abilities/menu/AllPlayersMenu$Holder com/season/abilities/menu/AllPlayersMenu Holder public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_64] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "filters.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_136] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_435] MethodType (Ljava/util/UUID;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_321] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_439] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_376] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_444] MethodType (Ljava/lang/String;)Lnet/kyori/adventure/text/Component; : apply (Ljava/util/Map;)Ljava/util/function/Function;
.const [_435] = MethodHandle invokeStatic Method com/season/abilities/menu/AllPlayersMenu lambda$open$0 (Ljava/util/UUID;)Ljava/lang/String;
.const [_439] = MethodHandle invokeStatic Method com/season/abilities/menu/AllPlayersMenu lambda$open$1 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.const [_444] = MethodHandle invokeStatic Method com/season/abilities/menu/AllPlayersMenu lambda$button$2 (Ljava/util/Map;Ljava/lang/String;)Lnet/kyori/adventure/text/Component;
.end class
