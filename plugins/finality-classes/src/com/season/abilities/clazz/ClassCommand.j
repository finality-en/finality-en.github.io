.version 65 0
.class public final super com/season/abilities/clazz/ClassCommand
.super java/lang/Object
.implements org/bukkit/command/CommandExecutor
.implements org/bukkit/command/TabCompleter
.field private static final SUBCOMMANDS Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final resetToken Lcom/season/abilities/menu/ResetToken;
.field private final editor Lcom/season/abilities/clazz/ClassEditor;
.field private final webwalker Lcom/season/abilities/effect/WebwalkerService;
.field private final bypass Lcom/season/abilities/ability/BypassService;
.field private final extraToken Lcom/season/abilities/menu/ExtraToken;
.field private final classRoll Lcom/season/abilities/roll/ClassRoll;
.field private final rollMenu Lcom/season/abilities/roll/RollMenu;
.field private upgrades Lcom/season/abilities/upgrade/UpgradeService;

.method public <init> : [_1107]
    .code stack 2 locals 9
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload 6
L7:     putfield Field com/season/abilities/clazz/ClassCommand extraToken Lcom/season/abilities/menu/ExtraToken;
L10:    aload_0
L11:    aload 7
L13:    putfield Field com/season/abilities/clazz/ClassCommand classRoll Lcom/season/abilities/roll/ClassRoll;
L16:    aload_0
L17:    aload 8
L19:    putfield Field com/season/abilities/clazz/ClassCommand rollMenu Lcom/season/abilities/roll/RollMenu;
L22:    aload_0
L23:    aload_1
L24:    putfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L27:    aload_0
L28:    aload_2
L29:    putfield Field com/season/abilities/clazz/ClassCommand resetToken Lcom/season/abilities/menu/ResetToken;
L32:    aload_0
L33:    aload_3
L34:    putfield Field com/season/abilities/clazz/ClassCommand editor Lcom/season/abilities/clazz/ClassEditor;
L37:    aload_0
L38:    aload 4
L40:    putfield Field com/season/abilities/clazz/ClassCommand webwalker Lcom/season/abilities/effect/WebwalkerService;
L43:    aload_0
L44:    aload 5
L46:    putfield Field com/season/abilities/clazz/ClassCommand bypass Lcom/season/abilities/ability/BypassService;
L49:    return
L50:    
        .linenumbertable
            L0 57
            L4 58
            L10 59
            L16 60
            L22 61
            L27 62
            L32 63
            L37 64
            L43 65
            L49 66
        .end linenumbertable
    .end code
.end method

.method private registry : ()Lcom/season/abilities/clazz/ClassRegistry;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L4:     invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L7:     areturn
L8:     
        .linenumbertable
            L0 69
        .end linenumbertable
    .end code
.end method

.method public onCommand : (Lorg/bukkit/command/CommandSender;Lorg/bukkit/command/Command;Ljava/lang/String;[Ljava/lang/String;)Z
    .code stack 6 locals 8
L0:     aload 4
L2:     arraylength
L3:     ifne L38
L6:     aload_1
L7:     instanceof org/bukkit/entity/Player
L10:    ifeq L30
L13:    aload_1
L14:    checkcast org/bukkit/entity/Player
L17:    astore 5
L19:    aload_0
L20:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L23:    aload 5
L25:    invokevirtual Method com/season/abilities/clazz/ClassManager openMenu (Lorg/bukkit/entity/Player;)V
L28:    iconst_1
L29:    ireturn

        .stack same
L30:    aload_0
L31:    aload_1
L32:    aload_3
L33:    invokevirtual Method com/season/abilities/clazz/ClassCommand sendHelp (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L36:    iconst_1
L37:    ireturn

        .stack same
L38:    aload 4
L40:    iconst_0
L41:    aaload
L42:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L45:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L48:    astore 5
L50:    getstatic Field com/season/abilities/clazz/ClassCommand SUBCOMMANDS Ljava/util/List;
L53:    aload 5
L55:    invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L60:    ifne L96
L63:    aload_0
L64:    invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L67:    aload 5
L69:    invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L72:    astore 6
L74:    aload 6
L76:    invokevirtual Method java/util/Optional isPresent ()Z
L79:    ifeq L96
L82:    aload_0
L83:    aload_1
L84:    aload 6
L86:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L89:    checkcast com/season/abilities/clazz/PlayerClass
L92:    invokevirtual Method com/season/abilities/clazz/ClassCommand handleSelect (Lorg/bukkit/command/CommandSender;Lcom/season/abilities/clazz/PlayerClass;)Z
L95:    ireturn

        .stack append Object java/lang/String
L96:    aload 5
L98:    astore 6
L100:   iconst_m1
L101:   istore 7
L103:   aload 6
L105:   invokevirtual Method java/lang/String hashCode ()I
L108:   lookupswitch
            -1374130968 : L704
            -1352294148 : L721
            -1335458389 : L755
            -1317662371 : L602
            -934641255 : L449
            -906021636 : L352
            -840442044 : L653
            -127710070 : L687
            102715 : L551
            3108362 : L738
            3198785 : L772
            3237038 : L336
            3322014 : L400
            3327275 : L670
            3347807 : L534
            3506301 : L636
            3649607 : L483
            97618667 : L384
            102865796 : L619
            108404047 : L368
            109757599 : L416
            110541305 : L568
            767111145 : L585
            790299700 : L517
            1085444827 : L432
            1351356410 : L500
            1491195333 : L466
            default : L786

        .stack append Object java/lang/String Integer
L336:   aload 6
L338:   ldc "info"
L340:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L343:   ifeq L786
L346:   iconst_0
L347:   istore 7
L349:   goto L786

        .stack same
L352:   aload 6
L354:   ldc "select"
L356:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L359:   ifeq L786
L362:   iconst_1
L363:   istore 7
L365:   goto L786

        .stack same
L368:   aload 6
L370:   ldc "reset"
L372:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L375:   ifeq L786
L378:   iconst_2
L379:   istore 7
L381:   goto L786

        .stack same
L384:   aload 6
L386:   ldc "force"
L388:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L391:   ifeq L786
L394:   iconst_3
L395:   istore 7
L397:   goto L786

        .stack same
L400:   aload 6
L402:   ldc "list"
L404:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L407:   ifeq L786
L410:   iconst_4
L411:   istore 7
L413:   goto L786

        .stack same
L416:   aload 6
L418:   ldc "stats"
L420:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L423:   ifeq L786
L426:   iconst_5
L427:   istore 7
L429:   goto L786

        .stack same
L432:   aload 6
L434:   ldc "refresh"
L436:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L439:   ifeq L786
L442:   bipush 6
L444:   istore 7
L446:   goto L786

        .stack same
L449:   aload 6
L451:   ldc "reload"
L453:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L456:   ifeq L786
L459:   bipush 7
L461:   istore 7
L463:   goto L786

        .stack same
L466:   aload 6
L468:   ldc "setseason"
L470:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L473:   ifeq L786
L476:   bipush 8
L478:   istore 7
L480:   goto L786

        .stack same
L483:   aload 6
L485:   ldc "wipe"
L487:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L490:   ifeq L786
L493:   bipush 9
L495:   istore 7
L497:   goto L786

        .stack same
L500:   aload 6
L502:   ldc "wipeall"
L504:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L507:   ifeq L786
L510:   bipush 10
L512:   istore 7
L514:   goto L786

        .stack same
L517:   aload 6
L519:   ldc "clearall"
L521:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L524:   ifeq L786
L527:   bipush 11
L529:   istore 7
L531:   goto L786

        .stack same
L534:   aload 6
L536:   ldc "menu"
L538:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L541:   ifeq L786
L544:   bipush 12
L546:   istore 7
L548:   goto L786

        .stack same
L551:   aload 6
L553:   ldc "gui"
L555:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L558:   ifeq L786
L561:   bipush 13
L563:   istore 7
L565:   goto L786

        .stack same
L568:   aload 6
L570:   ldc "token"
L572:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L575:   ifeq L786
L578:   bipush 14
L580:   istore 7
L582:   goto L786

        .stack same
L585:   aload 6
L587:   ldc "extratoken"
L589:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L592:   ifeq L786
L595:   bipush 15
L597:   istore 7
L599:   goto L786

        .stack same
L602:   aload 6
L604:   ldc "upgradetoken"
L606:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L609:   ifeq L786
L612:   bipush 16
L614:   istore 7
L616:   goto L786

        .stack same
L619:   aload 6
L621:   ldc "level"
L623:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L626:   ifeq L786
L629:   bipush 17
L631:   istore 7
L633:   goto L786

        .stack same
L636:   aload 6
L638:   ldc "roll"
L640:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L643:   ifeq L786
L646:   bipush 18
L648:   istore 7
L650:   goto L786

        .stack same
L653:   aload 6
L655:   ldc "unlock"
L657:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L660:   ifeq L786
L663:   bipush 19
L665:   istore 7
L667:   goto L786

        .stack same
L670:   aload 6
L672:   ldc "lock"
L674:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L677:   ifeq L786
L680:   bipush 20
L682:   istore 7
L684:   goto L786

        .stack same
L687:   aload 6
L689:   ldc "webwalker"
L691:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L694:   ifeq L786
L697:   bipush 21
L699:   istore 7
L701:   goto L786

        .stack same
L704:   aload 6
L706:   ldc "bypass"
L708:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L711:   ifeq L786
L714:   bipush 22
L716:   istore 7
L718:   goto L786

        .stack same
L721:   aload 6
L723:   ldc "create"
L725:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L728:   ifeq L786
L731:   bipush 23
L733:   istore 7
L735:   goto L786

        .stack same
L738:   aload 6
L740:   ldc "edit"
L742:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L745:   ifeq L786
L748:   bipush 24
L750:   istore 7
L752:   goto L786

        .stack same
L755:   aload 6
L757:   ldc "delete"
L759:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L762:   ifeq L786
L765:   bipush 25
L767:   istore 7
L769:   goto L786

        .stack same
L772:   aload 6
L774:   ldc "help"
L776:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L779:   ifeq L786
L782:   bipush 26
L784:   istore 7

        .stack same
L786:   iload 7
L788:   tableswitch 0
            L912
            L922
            L933
            L944
            L955
            L963
            L971
            L979
            L987
            L998
            L998
            L998
            L1009
            L1009
            L1020
            L1031
            L1042
            L1053
            L1064
            L1075
            L1075
            L1093
            L1104
            L1115
            L1115
            L1115
            L1194
            default : L1204

        .stack same_extended
L912:   aload_0
L913:   aload_1
L914:   aload 4
L916:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleInfo (Lorg/bukkit/command/CommandSender;[Ljava/lang/String;)Z
L919:   goto L1215

        .stack same
L922:   aload_0
L923:   aload_1
L924:   aload_3
L925:   aload 4
L927:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleSelectLegacy (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L930:   goto L1215

        .stack same
L933:   aload_0
L934:   aload_1
L935:   aload_3
L936:   aload 4
L938:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleReset (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L941:   goto L1215

        .stack same
L944:   aload_0
L945:   aload_1
L946:   aload_3
L947:   aload 4
L949:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleForce (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L952:   goto L1215

        .stack same
L955:   aload_0
L956:   aload_1
L957:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleList (Lorg/bukkit/command/CommandSender;)Z
L960:   goto L1215

        .stack same
L963:   aload_0
L964:   aload_1
L965:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleStats (Lorg/bukkit/command/CommandSender;)Z
L968:   goto L1215

        .stack same
L971:   aload_0
L972:   aload_1
L973:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleRefresh (Lorg/bukkit/command/CommandSender;)Z
L976:   goto L1215

        .stack same
L979:   aload_0
L980:   aload_1
L981:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleReload (Lorg/bukkit/command/CommandSender;)Z
L984:   goto L1215

        .stack same
L987:   aload_0
L988:   aload_1
L989:   aload_3
L990:   aload 4
L992:   invokevirtual Method com/season/abilities/clazz/ClassCommand handleSetSeason (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L995:   goto L1215

        .stack same
L998:   aload_0
L999:   aload_1
L1000:  aload_3
L1001:  aload 4
L1003:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleWipe (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L1006:  goto L1215

        .stack same
L1009:  aload_0
L1010:  aload_1
L1011:  aload_3
L1012:  aload 4
L1014:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleMenu (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L1017:  goto L1215

        .stack same
L1020:  aload_0
L1021:  aload_1
L1022:  aload_3
L1023:  aload 4
L1025:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleToken (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L1028:  goto L1215

        .stack same
L1031:  aload_0
L1032:  aload_1
L1033:  aload_3
L1034:  aload 4
L1036:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleExtraToken (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L1039:  goto L1215

        .stack same
L1042:  aload_0
L1043:  aload_1
L1044:  aload_3
L1045:  aload 4
L1047:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleUpgradeToken (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L1050:  goto L1215

        .stack same
L1053:  aload_0
L1054:  aload_1
L1055:  aload_3
L1056:  aload 4
L1058:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleLevel (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
L1061:  goto L1215

        .stack same
L1064:  aload_0
L1065:  aload_1
L1066:  aload_3
L1067:  aload 4
L1069:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleRoll [_170]
L1072:  goto L1215

        .stack same
L1075:  aload_0
L1076:  aload_1
L1077:  aload_3
L1078:  aload 4
L1080:  aload 5
L1082:  ldc "unlock"
L1084:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1087:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleUnlock (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;Z)Z
L1090:  goto L1215

        .stack same
L1093:  aload_0
L1094:  aload_1
L1095:  aload_3
L1096:  aload 4
L1098:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleWebwalker [_170]
L1101:  goto L1215

        .stack same
L1104:  aload_0
L1105:  aload_1
L1106:  aload_3
L1107:  aload 4
L1109:  invokevirtual Method com/season/abilities/clazz/ClassCommand handleBypass [_170]
L1112:  goto L1215

        .stack same
L1115:  aload_1
L1116:  ldc "seasonabilities.admin.edit"
L1118:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L1121:  ifne L1131
L1124:  aload_1
L1125:  invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L1128:  goto L1190

        .stack same
L1131:  aload 5
L1133:  ldc "create"
L1135:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1138:  ifeq L1155
L1141:  aload_0
L1142:  getfield Field com/season/abilities/clazz/ClassCommand editor Lcom/season/abilities/clazz/ClassEditor;
L1145:  aload_1
L1146:  aload_3
L1147:  aload 4
L1149:  invokevirtual Method com/season/abilities/clazz/ClassEditor create (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)V
L1152:  goto L1190

        .stack same
L1155:  aload 5
L1157:  ldc "edit"
L1159:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1162:  ifeq L1179
L1165:  aload_0
L1166:  getfield Field com/season/abilities/clazz/ClassCommand editor Lcom/season/abilities/clazz/ClassEditor;
L1169:  aload_1
L1170:  aload_3
L1171:  aload 4
L1173:  invokevirtual Method com/season/abilities/clazz/ClassEditor edit (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)V
L1176:  goto L1190

        .stack same
L1179:  aload_0
L1180:  getfield Field com/season/abilities/clazz/ClassCommand editor Lcom/season/abilities/clazz/ClassEditor;
L1183:  aload_1
L1184:  aload_3
L1185:  aload 4
L1187:  invokevirtual Method com/season/abilities/clazz/ClassEditor delete (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)V

        .stack same
L1190:  iconst_1
L1191:  goto L1215

        .stack same
L1194:  aload_0
L1195:  aload_1
L1196:  aload_3
L1197:  invokevirtual Method com/season/abilities/clazz/ClassCommand sendHelp (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L1200:  iconst_1
L1201:  goto L1215

        .stack same
L1204:  aload_1
L1205:  aload_3
L1206:  invokedynamic [_243]
L1211:  invokestatic Method com/season/abilities/clazz/ClassCommand send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L1214:  iconst_1

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object org/bukkit/command/Command Object java/lang/String Object [Ljava/lang/String; Object java/lang/String
            stack Integer
        .end stack
L1215:  ireturn
L1216:  
        .linenumbertable
            L0 75
            L6 76
            L19 77
            L28 78
            L30 80
            L36 81
            L38 84
            L50 85
            L63 86
            L74 87
            L82 88
            L96 92
            L912 93
            L922 94
            L933 95
            L944 96
            L955 97
            L963 98
            L971 99
            L979 100
            L987 101
            L998 102
            L1009 103
            L1020 104
            L1031 105
            L1042 106
            L1053 107
            L1064 108
            L1075 109
            L1093 110
            L1104 111
            L1115 113
            L1124 114
            L1131 115
            L1141 116
            L1155 117
            L1165 118
            L1179 120
            L1190 122
            L1194 125
            L1200 126
            L1204 129
            L1214 130
            L1215 92
        .end linenumbertable
    .end code
    .runtime invisible paramannotations
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
    .end runtime
.end method

.method private static hasSelect : (Lorg/bukkit/command/CommandSender;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     ldc "seasonabilities.select"
L3:     invokeinterface InterfaceMethod org/bukkit/command/CommandSender hasPermission (Ljava/lang/String;)Z 2
L8:     ifne L23
L11:    aload_0
L12:    ldc_w "seasonabilities.class.select"
L15:    invokeinterface InterfaceMethod org/bukkit/command/CommandSender hasPermission (Ljava/lang/String;)Z 2
L20:    ifeq L27

        .stack same
L23:    iconst_1
L24:    goto L28

        .stack same
L27:    iconst_0

        .stack stack_1 Integer
L28:    ireturn
L29:    
        .linenumbertable
            L0 138
        .end linenumbertable
    .end code
.end method

.method private handleSelect : (Lorg/bukkit/command/CommandSender;Lcom/season/abilities/clazz/PlayerClass;)Z
    .code stack 5 locals 4
L0:     aload_1
L1:     instanceof org/bukkit/entity/Player
L4:     ifeq L15
L7:     aload_1
L8:     checkcast org/bukkit/entity/Player
L11:    astore_3
L12:    goto L24

        .stack same
L15:    aload_1
L16:    ldc_w "<red>Players only."
L19:    invokestatic Method com/season/abilities/clazz/ClassCommand send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L22:    iconst_1
L23:    ireturn

        .stack append Object org/bukkit/entity/Player
L24:    aload_3
L25:    invokestatic Method com/season/abilities/clazz/ClassCommand hasSelect (Lorg/bukkit/command/CommandSender;)Z
L28:    ifne L37
L31:    aload_3
L32:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L35:    iconst_1
L36:    ireturn

        .stack same
L37:    aload_2
L38:    invokevirtual Method com/season/abilities/clazz/PlayerClass isEnabled ()Z
L41:    ifne L59
L44:    aload_0
L45:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L48:    aload_3
L49:    ldc_w "class-unavailable"
L52:    aload_3
L53:    aload_2
L54:    invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L57:    iconst_1
L58:    ireturn

        .stack same
L59:    aload_0
L60:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L63:    aload_3
L64:    aload_2
L65:    invokevirtual Method com/season/abilities/clazz/ClassManager selectClass (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Z
L68:    pop
L69:    iconst_1
L70:    ireturn
L71:    
        .linenumbertable
            L0 142
            L15 143
            L22 144
            L24 146
            L31 147
            L35 148
            L37 150
            L44 151
            L57 152
            L59 154
            L69 155
        .end linenumbertable
    .end code
.end method

.method private handleSelectLegacy : [_170]
    .code stack 3 locals 5
L0:     aload_3
L1:     arraylength
L2:     iconst_2
L3:     if_icmpge L25
L6:     aload_1
L7:     aload_2
L8:     aload_0
L9:     invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L12:    invokevirtual Method com/season/abilities/clazz/ClassRegistry idList ()Ljava/lang/String;
L15:    invokedynamic [_282]
L20:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L23:    iconst_1
L24:    ireturn

        .stack same
L25:    aload_0
L26:    invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L29:    aload_3
L30:    iconst_1
L31:    aaload
L32:    invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L35:    astore 4
L37:    aload 4
L39:    invokevirtual Method java/util/Optional isEmpty ()Z
L42:    ifeq L52
L45:    aload_0
L46:    aload_1
L47:    invokevirtual Method com/season/abilities/clazz/ClassCommand unknownClass (Lorg/bukkit/command/CommandSender;)V
L50:    iconst_1
L51:    ireturn

        .stack append Object java/util/Optional
L52:    aload_0
L53:    aload_1
L54:    aload 4
L56:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L59:    checkcast com/season/abilities/clazz/PlayerClass
L62:    invokevirtual Method com/season/abilities/clazz/ClassCommand handleSelect (Lorg/bukkit/command/CommandSender;Lcom/season/abilities/clazz/PlayerClass;)Z
L65:    ireturn
L66:    
        .linenumbertable
            L0 159
            L6 160
            L23 161
            L25 163
            L37 164
            L45 165
            L50 166
            L52 168
        .end linenumbertable
    .end code
.end method

.method private handleInfo : (Lorg/bukkit/command/CommandSender;[Ljava/lang/String;)Z
    .code stack 3 locals 4
L0:     aload_2
L1:     arraylength
L2:     iconst_2
L3:     if_icmplt L65
L6:     aload_1
L7:     ldc_w "seasonabilities.admin.info"
L10:    invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L13:    ifne L34
L16:    aload_1
L17:    ldc_w "seasonabilities.info.others"
L20:    invokeinterface InterfaceMethod org/bukkit/command/CommandSender hasPermission (Ljava/lang/String;)Z 2
L25:    ifne L34
L28:    aload_1
L29:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L32:    iconst_1
L33:    ireturn

        .stack same
L34:    aload_2
L35:    iconst_1
L36:    aaload
L37:    invokestatic Method org/bukkit/Bukkit getPlayerExact (Ljava/lang/String;)Lorg/bukkit/entity/Player;
L40:    astore_3
L41:    aload_3
L42:    ifnonnull L54
L45:    aload_1
L46:    ldc_w "<red>Player not found (must be online)."
L49:    invokestatic Method com/season/abilities/clazz/ClassCommand send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L52:    iconst_1
L53:    ireturn

        .stack append Object org/bukkit/entity/Player
L54:    aload_0
L55:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L58:    aload_1
L59:    aload_3
L60:    invokevirtual Method com/season/abilities/clazz/ClassManager sendClassInfo (Lorg/bukkit/command/CommandSender;Lorg/bukkit/entity/Player;)V
L63:    iconst_1
L64:    ireturn

        .stack chop 1
L65:    aload_1
L66:    instanceof org/bukkit/entity/Player
L69:    ifeq L80
L72:    aload_1
L73:    checkcast org/bukkit/entity/Player
L76:    astore_3
L77:    goto L89

        .stack same
L80:    aload_1
L81:    ldc_w "<red>From console use: /class info \\<player>"
L84:    invokestatic Method com/season/abilities/clazz/ClassCommand send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L87:    iconst_1
L88:    ireturn

        .stack append Object org/bukkit/entity/Player
L89:    aload_3
L90:    ldc_w "seasonabilities.info"
L93:    invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L98:    ifne L119
L101:   aload_3
L102:   ldc_w "seasonabilities.use"
L105:   invokeinterface InterfaceMethod org/bukkit/entity/Player hasPermission (Ljava/lang/String;)Z 2
L110:   ifne L119
L113:   aload_3
L114:   invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L117:   iconst_1
L118:   ireturn

        .stack same
L119:   aload_0
L120:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L123:   aload_3
L124:   aload_3
L125:   invokevirtual Method com/season/abilities/clazz/ClassManager sendClassInfo (Lorg/bukkit/command/CommandSender;Lorg/bukkit/entity/Player;)V
L128:   iconst_1
L129:   ireturn
L130:   
        .linenumbertable
            L0 172
            L6 173
            L28 174
            L32 175
            L34 177
            L41 178
            L45 179
            L52 180
            L54 182
            L63 183
            L65 185
            L80 186
            L87 187
            L89 189
            L113 190
            L117 191
            L119 193
            L128 194
        .end linenumbertable
    .end code
.end method

.method private handleReset : [_170]
    .code stack 5 locals 6
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.reset"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_3
L17:    arraylength
L18:    iconst_2
L19:    if_icmpge L32
L22:    aload_1
L23:    aload_2
L24:    ldc_w "reset <player>"
L27:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L30:    iconst_1
L31:    ireturn

        .stack same
L32:    aload_3
L33:    iconst_1
L34:    aaload
L35:    invokestatic Method com/season/abilities/clazz/ClassCommand findPlayer (Ljava/lang/String;)Lorg/bukkit/OfflinePlayer;
L38:    astore 4
L40:    aload 4
L42:    ifnonnull L54
L45:    aload_1
L46:    ldc_w "<red>That player has never joined this server."
L49:    invokestatic Method com/season/abilities/clazz/ClassCommand send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L52:    iconst_1
L53:    ireturn

        .stack append Object org/bukkit/OfflinePlayer
L54:    aload_0
L55:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L58:    aload 4
L60:    invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L65:    invokevirtual Method com/season/abilities/clazz/ClassManager resetClass (Ljava/util/UUID;)V
L68:    aload_1
L69:    aload 4
L71:    invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L76:    invokedynamic [_339]
L81:    invokestatic Method com/season/abilities/clazz/ClassCommand send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L84:    aload 4
L86:    invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getPlayer ()Lorg/bukkit/entity/Player; 1
L91:    astore 5
L93:    aload 5
L95:    ifnull L121
L98:    aload_0
L99:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L102:   aload 5
L104:   ldc "reset"
L106:   aload 5
L108:   aconst_null
L109:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V
L112:   aload_0
L113:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L116:   aload 5
L118:   invokevirtual Method com/season/abilities/clazz/ClassManager handleNoClass (Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L121:   iconst_1
L122:   ireturn
L123:   
        .linenumbertable
            L0 200
            L10 201
            L14 202
            L16 204
            L22 205
            L30 206
            L32 208
            L40 209
            L45 210
            L52 211
            L54 213
            L68 214
            L84 215
            L93 216
            L98 217
            L112 218
            L121 220
        .end linenumbertable
    .end code
.end method

.method private handleForce : [_170]
    .code stack 4 locals 6
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.force"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_3
L17:    arraylength
L18:    iconst_3
L19:    if_icmpge L32
L22:    aload_1
L23:    aload_2
L24:    ldc_w "force <player> <class>"
L27:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L30:    iconst_1
L31:    ireturn

        .stack same
L32:    aload_3
L33:    iconst_1
L34:    aaload
L35:    invokestatic Method com/season/abilities/clazz/ClassCommand findPlayer (Ljava/lang/String;)Lorg/bukkit/OfflinePlayer;
L38:    astore 4
L40:    aload 4
L42:    ifnonnull L54
L45:    aload_1
L46:    ldc_w "<red>That player has never joined this server."
L49:    invokestatic Method com/season/abilities/clazz/ClassCommand send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L52:    iconst_1
L53:    ireturn

        .stack append Object org/bukkit/OfflinePlayer
L54:    aload_0
L55:    invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L58:    aload_3
L59:    iconst_2
L60:    aaload
L61:    invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L64:    astore 5
L66:    aload 5
L68:    invokevirtual Method java/util/Optional isEmpty ()Z
L71:    ifeq L81
L74:    aload_0
L75:    aload_1
L76:    invokevirtual Method com/season/abilities/clazz/ClassCommand unknownClass (Lorg/bukkit/command/CommandSender;)V
L79:    iconst_1
L80:    ireturn

        .stack append Object java/util/Optional
L81:    aload_0
L82:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L85:    aload 4
L87:    invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L92:    aload 5
L94:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L97:    checkcast com/season/abilities/clazz/PlayerClass
L100:   invokevirtual Method com/season/abilities/clazz/ClassManager forceClass (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;)V
L103:   aload_1
L104:   aload 4
L106:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L111:   aload 5
L113:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L116:   checkcast com/season/abilities/clazz/PlayerClass
L119:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L122:   aload 4
L124:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer isOnline ()Z 1
L129:   ifeq L138
L132:   ldc_w "."
L135:   goto L141

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object org/bukkit/OfflinePlayer Object java/util/Optional
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String
        .end stack
L138:   ldc_w " (applies when they next join)."

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object org/bukkit/OfflinePlayer Object java/util/Optional
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L141:   invokedynamic [_365]
L146:   invokestatic Method com/season/abilities/clazz/ClassCommand send (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
L149:   iconst_1
L150:   ireturn
L151:   
        .linenumbertable
            L0 224
            L10 225
            L14 226
            L16 228
            L22 229
            L30 230
            L32 232
            L40 233
            L45 234
            L52 235
            L54 237
            L66 238
            L74 239
            L79 240
            L81 242
            L103 243
            L122 244
            L146 243
            L149 245
        .end linenumbertable
    .end code
.end method

.method private handleList : (Lorg/bukkit/command/CommandSender;)Z
    .code stack 3 locals 2
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.list"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_0
L17:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L20:    invokevirtual Method com/season/abilities/clazz/ClassManager buildOnlineClassList ()Ljava/util/List;
L23:    aload_1
L24:    dup
L25:    invokestatic Method java/util/Objects requireNonNull (Ljava/lang/Object;)Ljava/lang/Object;
L28:    pop
L29:    invokedynamic [_380]
L34:    invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L39:    iconst_1
L40:    ireturn
L41:    
        .linenumbertable
            L0 249
            L10 250
            L14 251
            L16 253
            L39 254
        .end linenumbertable
    .end code
.end method

.method private handleStats : (Lorg/bukkit/command/CommandSender;)Z
    .code stack 3 locals 2
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.list"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_0
L17:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L20:    invokevirtual Method com/season/abilities/clazz/ClassManager buildStats ()Ljava/util/List;
L23:    aload_1
L24:    dup
L25:    invokestatic Method java/util/Objects requireNonNull (Ljava/lang/Object;)Ljava/lang/Object;
L28:    pop
L29:    invokedynamic [_380]
L34:    invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L39:    iconst_1
L40:    ireturn
L41:    
        .linenumbertable
            L0 258
            L10 259
            L14 260
            L16 262
            L39 263
        .end linenumbertable
    .end code
.end method

.method private handleRefresh : (Lorg/bukkit/command/CommandSender;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.refresh"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_0
L17:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L20:    invokevirtual Method com/season/abilities/clazz/ClassManager refreshOnlineEffects ()V
L23:    aload_1
L24:    ldc_w "<green>Re-applied class effects to all online players."
L27:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L30:    iconst_1
L31:    ireturn
L32:    
        .linenumbertable
            L0 267
            L10 268
            L14 269
            L16 271
            L23 272
            L30 273
        .end linenumbertable
    .end code
.end method

.method private handleReload : (Lorg/bukkit/command/CommandSender;)Z
    .code stack 3 locals 2
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.reload"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_0
L17:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L20:    invokevirtual Method com/season/abilities/clazz/ClassManager reloadConfig ()V
L23:    aload_0
L24:    getfield Field com/season/abilities/clazz/ClassCommand upgrades Lcom/season/abilities/upgrade/UpgradeService;
L27:    ifnull L37
L30:    aload_0
L31:    getfield Field com/season/abilities/clazz/ClassCommand upgrades Lcom/season/abilities/upgrade/UpgradeService;
L34:    invokevirtual Method com/season/abilities/upgrade/UpgradeService registerRecipe ()V

        .stack same
L37:    aload_0
L38:    getfield Field com/season/abilities/clazz/ClassCommand resetToken Lcom/season/abilities/menu/ResetToken;
L41:    ifnull L51
L44:    aload_0
L45:    getfield Field com/season/abilities/clazz/ClassCommand resetToken Lcom/season/abilities/menu/ResetToken;
L48:    invokevirtual Method com/season/abilities/menu/ResetToken registerRecipe ()V

        .stack same
L51:    aload_0
L52:    invokevirtual Method com/season/abilities/clazz/ClassCommand plugin ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L55:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L58:    ifnull L71
L61:    aload_0
L62:    invokevirtual Method com/season/abilities/clazz/ClassCommand plugin ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L65:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L68:    invokevirtual Method com/season/abilities/hook/Nametags reload ()V

        .stack same
L71:    aload_1
L72:    aload_0
L73:    invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L76:    invokevirtual Method com/season/abilities/clazz/ClassRegistry all ()Ljava/util/Collection;
L79:    invokeinterface InterfaceMethod java/util/Collection size ()I 1
L84:    aload_0
L85:    invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L88:    invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;
L91:    invokeinterface InterfaceMethod java/util/List size ()I 1
L96:    invokedynamic [_442]
L101:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L104:   iconst_1
L105:   ireturn
L106:   
        .linenumbertable
            L0 277
            L10 278
            L14 279
            L16 281
            L23 282
            L30 283
            L37 285
            L44 286
            L51 288
            L61 289
            L71 291
            L85 292
            L101 291
            L104 293
        .end linenumbertable
    .end code
.end method

.method private handleSetSeason : [_170]
    .code stack 4 locals 7
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.setseason"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_3
L17:    arraylength
L18:    iconst_2
L19:    if_icmpge L55
L22:    aload_1
L23:    aload_0
L24:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L27:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L30:    aload_0
L31:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L34:    invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L37:    invokedynamic [_453]
L42:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L45:    aload_1
L46:    aload_2
L47:    ldc_w "setseason <id> [display name]"
L50:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L53:    iconst_1
L54:    ireturn

        .stack same
L55:    aload_3
L56:    iconst_1
L57:    aaload
L58:    astore 4
L60:    aload_0
L61:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L64:    aload 4
L66:    invokevirtual Method com/season/abilities/clazz/ClassManager setSeasonId (Ljava/lang/String;)V
L69:    aload_3
L70:    arraylength
L71:    iconst_3
L72:    if_icmplt L102
L75:    ldc_w " "
L78:    aload_3
L79:    iconst_2
L80:    aload_3
L81:    arraylength
L82:    invokestatic Method java/util/Arrays copyOfRange ([Ljava/lang/Object;II)[Ljava/lang/Object;
L85:    checkcast [Ljava/lang/CharSequence;
L88:    invokestatic Method java/lang/String join (Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;
L91:    astore 5
L93:    aload_0
L94:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L97:    aload 5
L99:    invokevirtual Method com/season/abilities/clazz/ClassManager setSeasonName (Ljava/lang/String;)V

        .stack append Object java/lang/String
L102:   aload_0
L103:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L106:   invokevirtual Method com/season/abilities/clazz/ClassManager refreshOnlineEffects ()V
L109:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L112:   invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L117:   astore 5

        .stack append Object java/util/Iterator
L119:   aload 5
L121:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L126:   ifeq L153
L129:   aload 5
L131:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L136:   checkcast org/bukkit/entity/Player
L139:   astore 6
L141:   aload_0
L142:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L145:   aload 6
L147:   invokevirtual Method com/season/abilities/clazz/ClassManager handleNoClass (Lorg/bukkit/entity/Player;)V
L150:   goto L119

        .stack chop 1
L153:   aload_1
L154:   aload 4
L156:   aload_0
L157:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L160:   invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L163:   invokedynamic [_494]
L168:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L171:   iconst_1
L172:   ireturn
L173:   
        .linenumbertable
            L0 297
            L10 298
            L14 299
            L16 301
            L22 302
            L34 303
            L42 302
            L45 304
            L53 305
            L55 307
            L60 308
            L69 309
            L75 310
            L93 311
            L102 313
            L109 314
            L141 315
            L150 316
            L153 317
            L171 319
        .end linenumbertable
    .end code
.end method

.method private handleWipe : [_170]
    .code stack 3 locals 8
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.wipe"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    iconst_0
L17:    istore 4
L19:    iconst_0
L20:    istore 5
L22:    iconst_1
L23:    istore 6

        .stack append Integer Integer Integer
L25:    iload 6
L27:    aload_3
L28:    arraylength
L29:    if_icmpge L114
L32:    aload_3
L33:    iload 6
L35:    aaload
L36:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L39:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L42:    astore 7
L44:    aload 7
L46:    ldc_w "confirm"
L49:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L52:    ifne L66
L55:    aload 7
L57:    ldc_w "all"
L60:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L63:    ifeq L72

        .stack append Object java/lang/String
L66:    iconst_1
L67:    istore 4
L69:    goto L108

        .stack same
L72:    aload 7
L74:    ldc_w "noroll"
L77:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L80:    ifne L105
L83:    aload 7
L85:    ldc_w "silent"
L88:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L91:    ifne L105
L94:    aload 7
L96:    ldc_w "-n"
L99:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L102:   ifeq L108

        .stack same
L105:   iconst_1
L106:   istore 5

        .stack chop 1
L108:   iinc 6 1
L111:   goto L25

        .stack chop 1
L114:   iload 4
L116:   ifne L148
L119:   aload_1
L120:   ldc_w "<red>This deletes every player's class (all seasons) and removes their effects."
L123:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L126:   aload_1
L127:   aload_2
L128:   invokedynamic [_508]
L133:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L136:   aload_1
L137:   aload_2
L138:   invokedynamic [_509]
L143:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L146:   iconst_1
L147:   ireturn

        .stack same
L148:   aload_0
L149:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L152:   iload 5
L154:   ifne L161
L157:   iconst_1
L158:   goto L162

        .stack stack_1 Object com/season/abilities/clazz/ClassManager
L161:   iconst_0

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Integer
            stack Object com/season/abilities/clazz/ClassManager Integer
        .end stack
L162:   invokevirtual Method com/season/abilities/clazz/ClassManager wipeAll (Z)I
L165:   istore 6
L167:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L170:   invokeinterface InterfaceMethod java/util/Collection size ()I 1
L175:   istore 7
L177:   aload_1
L178:   iload 6
L180:   iload 7
L182:   invokedynamic [_514]
L187:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L190:   aload_1
L191:   iload 5
L193:   ifeq L202
L196:   ldc_w "<gray>Nobody was re-assigned. Offline players lose their effect and pick again when they join."
L199:   goto L205

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Integer Integer Integer
            stack Object org/bukkit/command/CommandSender
        .end stack
L202:   ldc_w "<gray>Online players are choosing now. Offline players lose their effect and pick when they join."

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Integer Integer Integer
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L205:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L208:   iconst_1
L209:   ireturn
L210:   
        .linenumbertable
            L0 328
            L10 329
            L14 330
            L16 332
            L19 333
            L22 334
            L32 335
            L44 336
            L66 337
            L72 338
            L105 339
            L108 334
            L114 342
            L119 343
            L126 344
            L136 345
            L146 346
            L148 348
            L167 349
            L177 350
            L190 351
            L196 352
            L202 353
            L205 351
            L208 354
        .end linenumbertable
    .end code
.end method

.method private handleMenu : [_170]
    .code stack 3 locals 8
L0:     aload_3
L1:     arraylength
L2:     iconst_2
L3:     if_icmpge L30
L6:     aload_1
L7:     instanceof org/bukkit/entity/Player
L10:    ifeq L30
L13:    aload_1
L14:    checkcast org/bukkit/entity/Player
L17:    astore 4
L19:    aload_0
L20:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L23:    aload 4
L25:    invokevirtual Method com/season/abilities/clazz/ClassManager openMenu (Lorg/bukkit/entity/Player;)V
L28:    iconst_1
L29:    ireturn

        .stack same
L30:    aload_1
L31:    ldc_w "seasonabilities.admin.menu"
L34:    invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L37:    ifne L46
L40:    aload_1
L41:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L44:    iconst_1
L45:    ireturn

        .stack same
L46:    aload_3
L47:    arraylength
L48:    iconst_2
L49:    if_icmpge L62
L52:    aload_1
L53:    aload_2
L54:    ldc_w "menu <player|all>"
L57:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L60:    iconst_1
L61:    ireturn

        .stack same
L62:    new java/util/ArrayList
L65:    dup
L66:    invokespecial Method java/util/ArrayList <init> ()V
L69:    astore 4
L71:    aload_3
L72:    iconst_1
L73:    aaload
L74:    ldc_w "all"
L77:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L80:    ifne L95
L83:    aload_3
L84:    iconst_1
L85:    aaload
L86:    ldc_w "*"
L89:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L92:    ifeq L109

        .stack append Object java/util/List
L95:    aload 4
L97:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L100:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L105:   pop
L106:   goto L141

        .stack same
L109:   aload_3
L110:   iconst_1
L111:   aaload
L112:   invokestatic Method org/bukkit/Bukkit getPlayerExact (Ljava/lang/String;)Lorg/bukkit/entity/Player;
L115:   astore 5
L117:   aload 5
L119:   ifnonnull L131
L122:   aload_1
L123:   ldc_w "<red>Player not found (must be online)."
L126:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L129:   iconst_1
L130:   ireturn

        .stack append Object org/bukkit/entity/Player
L131:   aload 4
L133:   aload 5
L135:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L140:   pop

        .stack chop 1
L141:   iconst_0
L142:   istore 5
L144:   aload 4
L146:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L151:   astore 6

        .stack append Integer Object java/util/Iterator
L153:   aload 6
L155:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L160:   ifeq L202
L163:   aload 6
L165:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L170:   checkcast org/bukkit/entity/Player
L173:   astore 7
L175:   aload_0
L176:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L179:   aload 7
L181:   invokevirtual Method com/season/abilities/clazz/ClassManager hasChosenClass (Lorg/bukkit/entity/Player;)Z
L184:   ifne L199
L187:   aload_0
L188:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L191:   aload 7
L193:   invokevirtual Method com/season/abilities/clazz/ClassManager openMenu (Lorg/bukkit/entity/Player;)V
L196:   iinc 5 1

        .stack same
L199:   goto L153

        .stack chop 1
L202:   aload_1
L203:   iload 5
L205:   invokedynamic [_543]
L210:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L213:   iconst_1
L214:   ireturn
L215:   
        .linenumbertable
            L0 359
            L19 360
            L28 361
            L30 363
            L40 364
            L44 365
            L46 367
            L52 368
            L60 369
            L62 371
            L71 372
            L95 373
            L109 375
            L117 376
            L122 377
            L129 378
            L131 380
            L141 382
            L144 383
            L175 384
            L187 385
            L196 386
            L199 388
            L202 389
            L213 390
        .end linenumbertable
    .end code
.end method

.method private handleRoll : [_170]
    .code stack 7 locals 8
L0:     aload_3
L1:     arraylength
L2:     iconst_2
L3:     if_icmplt L45
L6:     aload_3
L7:     iconst_1
L8:     aaload
L9:     ldc_w "odds"
L12:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L15:    ifeq L45
L18:    aload_1
L19:    ldc_w "&6Special Class Roll odds"
L22:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L25:    aload_0
L26:    getfield Field com/season/abilities/clazz/ClassCommand rollMenu Lcom/season/abilities/roll/RollMenu;
L29:    invokevirtual Method com/season/abilities/roll/RollMenu odds ()Ljava/util/List;
L32:    aload_1
L33:    invokedynamic [_554]
L38:    invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L43:    iconst_1
L44:    ireturn

        .stack same
L45:    aload_1
L46:    ldc_w "seasonabilities.admin.roll"
L49:    invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L52:    ifne L61
L55:    aload_1
L56:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L59:    iconst_1
L60:    ireturn

        .stack same
L61:    aload_3
L62:    arraylength
L63:    iconst_3
L64:    if_icmplt L79
L67:    aload_3
L68:    iconst_1
L69:    aaload
L70:    ldc_w "give"
L73:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L76:    ifne L97

        .stack same
L79:    aload_1
L80:    aload_2
L81:    ldc_w "roll give <player|all> [amount]"
L84:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L87:    aload_1
L88:    aload_2
L89:    ldc_w "roll odds"
L92:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L95:    iconst_1
L96:    ireturn

        .stack same
L97:    iconst_1
L98:    istore 4
L100:   aload_3
L101:   arraylength
L102:   iconst_4
L103:   if_icmplt L138
        .catch java/lang/NumberFormatException from L106 to L124 using L127
L106:   iconst_1
L107:   sipush 2304
L110:   aload_3
L111:   iconst_3
L112:   aaload
L113:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L116:   invokestatic Method java/lang/Math min (II)I
L119:   invokestatic Method java/lang/Math max (II)I
L122:   istore 4
L124:   goto L138

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer
            stack Object java/lang/NumberFormatException
        .end stack
L127:   astore 5
L129:   aload_1
L130:   ldc_w "<red>Amount must be a number."
L133:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L136:   iconst_1
L137:   ireturn

        .stack same
L138:   new java/util/ArrayList
L141:   dup
L142:   invokespecial Method java/util/ArrayList <init> ()V
L145:   astore 5
L147:   aload_3
L148:   iconst_2
L149:   aaload
L150:   ldc_w "all"
L153:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L156:   ifne L171
L159:   aload_3
L160:   iconst_2
L161:   aaload
L162:   ldc_w "*"
L165:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L168:   ifeq L185

        .stack append Object java/util/List
L171:   aload 5
L173:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L176:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L181:   pop
L182:   goto L217

        .stack same
L185:   aload_3
L186:   iconst_2
L187:   aaload
L188:   invokestatic Method org/bukkit/Bukkit getPlayerExact (Ljava/lang/String;)Lorg/bukkit/entity/Player;
L191:   astore 6
L193:   aload 6
L195:   ifnonnull L207
L198:   aload_1
L199:   ldc_w "<red>Player not found (must be online)."
L202:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L205:   iconst_1
L206:   ireturn

        .stack append Object org/bukkit/entity/Player
L207:   aload 5
L209:   aload 6
L211:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L216:   pop

        .stack chop 1
L217:   aload 5
L219:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L224:   astore 6

        .stack append Object java/util/Iterator
L226:   aload 6
L228:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L233:   ifeq L288
L236:   aload 6
L238:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L243:   checkcast org/bukkit/entity/Player
L246:   astore 7
L248:   aload_0
L249:   getfield Field com/season/abilities/clazz/ClassCommand classRoll Lcom/season/abilities/roll/ClassRoll;
L252:   aload 7
L254:   iload 4
L256:   invokevirtual Method com/season/abilities/roll/ClassRoll give (Lorg/bukkit/entity/Player;I)V
L259:   aload_0
L260:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L263:   aload 7
L265:   ldc_w "roll-received"
L268:   aload 7
L270:   aconst_null
L271:   ldc_w "amount"
L274:   iload 4
L276:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L279:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L282:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L285:   goto L226

        .stack chop 1
L288:   aload_1
L289:   iload 4
L291:   aload 5
L293:   invokestatic Method com/season/abilities/clazz/ClassCommand describe (Ljava/util/List;)Ljava/lang/String;
L296:   invokedynamic [_607]
L301:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L304:   iconst_1
L305:   ireturn
L306:   
        .linenumbertable
            L0 398
            L18 399
            L25 400
            L43 401
            L45 403
            L55 404
            L59 405
            L61 407
            L79 408
            L87 409
            L95 410
            L97 412
            L100 413
            L106 415
            L124 419
            L127 416
            L129 417
            L136 418
            L138 421
            L147 422
            L171 423
            L185 425
            L193 426
            L198 427
            L205 428
            L207 430
            L217 432
            L248 433
            L259 434
            L285 435
            L288 436
            L304 437
        .end linenumbertable
    .end code
.end method

.method private handleUnlock : (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;Z)Z
    .code stack 11 locals 8
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.unlock"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_3
L17:    arraylength
L18:    iconst_3
L19:    if_icmpge L46
L22:    aload_1
L23:    aload_2
L24:    iload 4
L26:    ifeq L34
L29:    ldc "unlock"
L31:    goto L36

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L34:    ldc "lock"

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String
        .end stack
L36:    invokedynamic [_612]
L41:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L44:    iconst_1
L45:    ireturn

        .stack same
L46:    aload_3
L47:    iconst_1
L48:    aaload
L49:    invokestatic Method com/season/abilities/clazz/ClassCommand findPlayer (Ljava/lang/String;)Lorg/bukkit/OfflinePlayer;
L52:    astore 5
L54:    aload 5
L56:    ifnonnull L68
L59:    aload_1
L60:    ldc_w "<red>That player has never joined this server."
L63:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L66:    iconst_1
L67:    ireturn

        .stack append Object org/bukkit/OfflinePlayer
L68:    aload_0
L69:    invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L72:    aload_3
L73:    iconst_2
L74:    aaload
L75:    invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L78:    astore 6
L80:    aload 6
L82:    invokevirtual Method java/util/Optional isEmpty ()Z
L85:    ifeq L95
L88:    aload_0
L89:    aload_1
L90:    invokevirtual Method com/season/abilities/clazz/ClassCommand unknownClass (Lorg/bukkit/command/CommandSender;)V
L93:    iconst_1
L94:    ireturn

        .stack append Object java/util/Optional
L95:    aload_0
L96:    getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L99:    aload 5
L101:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L106:   aload 6
L108:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L111:   checkcast com/season/abilities/clazz/PlayerClass
L114:   iload 4
L116:   invokevirtual Method com/season/abilities/clazz/ClassManager setSeasonUnlock (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;Z)V
L119:   aload_1
L120:   iload 4
L122:   ifeq L131
L125:   ldc_w "&aUnlocked "
L128:   goto L134

        .stack stack_1 Object org/bukkit/command/CommandSender
L131:   ldc_w "&eLocked "

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Object org/bukkit/OfflinePlayer Object java/util/Optional
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L134:   aload 6
L136:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L139:   checkcast com/season/abilities/clazz/PlayerClass
L142:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L145:   iload 4
L147:   ifeq L156
L150:   ldc_w "&a"
L153:   goto L159

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Object org/bukkit/OfflinePlayer Object java/util/Optional
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String
        .end stack
L156:   ldc_w "&e"

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Object org/bukkit/OfflinePlayer Object java/util/Optional
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L159:   aload 5
L161:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L166:   iload 4
L168:   ifeq L177
L171:   ldc_w "&a"
L174:   goto L180

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Object org/bukkit/OfflinePlayer Object java/util/Optional
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L177:   ldc_w "&e"

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Object org/bukkit/OfflinePlayer Object java/util/Optional
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L180:   invokedynamic [_625]
L185:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L188:   aload 5
L190:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getPlayer ()Lorg/bukkit/entity/Player; 1
L195:   astore 7
L197:   aload 7
L199:   ifnull L238
L202:   iload 4
L204:   ifeq L238
L207:   aload_0
L208:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L211:   aload 7
L213:   ldc_w "roll-unlocked"
L216:   aload 7
L218:   aload 6
L220:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L223:   checkcast com/season/abilities/clazz/PlayerClass
L226:   ldc_w "rarity"
L229:   ldc_w ""
L232:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L235:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V

        .stack append Object org/bukkit/entity/Player
L238:   iload 4
L240:   ifeq L313
L243:   ldc_w "admin-unlock"
L246:   ldc_w "player"
L249:   aload 5
L251:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L256:   invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L259:   ldc_w "uuid"
L262:   aload 5
L264:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L269:   invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L272:   ldc_w "class"
L275:   aload 6
L277:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L280:   checkcast com/season/abilities/clazz/PlayerClass
L283:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L286:   ldc_w "admin"
L289:   aload_1
L290:   invokeinterface InterfaceMethod org/bukkit/command/CommandSender getName ()Ljava/lang/String; 1
L295:   ldc_w "season"
L298:   aload_0
L299:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L302:   invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L305:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L308:   ldc "unlock"
L310:   invokestatic Method com/season/abilities/hook/DiscordWebhook post (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V

        .stack same_extended
L313:   iconst_1
L314:   ireturn
L315:   
        .linenumbertable
            L0 442
            L10 443
            L14 444
            L16 446
            L22 447
            L44 448
            L46 450
            L54 451
            L59 452
            L66 453
            L68 455
            L80 456
            L88 457
            L93 458
            L95 460
            L119 461
            L145 462
            L185 461
            L188 463
            L197 464
            L207 465
            L238 467
            L243 468
            L251 469
            L290 470
            L305 468
            L313 472
        .end linenumbertable
    .end code
.end method

.method private handleExtraToken : [_170]
    .code stack 7 locals 8
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.token"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_3
L17:    arraylength
L18:    iconst_2
L19:    if_icmpge L32
L22:    aload_1
L23:    aload_2
L24:    ldc_w "extratoken <player|all> [amount]"
L27:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L30:    iconst_1
L31:    ireturn

        .stack same
L32:    iconst_1
L33:    istore 4
L35:    aload_3
L36:    arraylength
L37:    iconst_3
L38:    if_icmplt L73
        .catch java/lang/NumberFormatException from L41 to L59 using L62
L41:    iconst_1
L42:    sipush 2304
L45:    aload_3
L46:    iconst_2
L47:    aaload
L48:    invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L51:    invokestatic Method java/lang/Math min (II)I
L54:    invokestatic Method java/lang/Math max (II)I
L57:    istore 4
L59:    goto L73

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer
            stack Object java/lang/NumberFormatException
        .end stack
L62:    astore 5
L64:    aload_1
L65:    ldc_w "<red>Amount must be a number."
L68:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L71:    iconst_1
L72:    ireturn

        .stack same
L73:    new java/util/ArrayList
L76:    dup
L77:    invokespecial Method java/util/ArrayList <init> ()V
L80:    astore 5
L82:    aload_3
L83:    iconst_1
L84:    aaload
L85:    ldc_w "all"
L88:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L91:    ifne L106
L94:    aload_3
L95:    iconst_1
L96:    aaload
L97:    ldc_w "*"
L100:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L103:   ifeq L120

        .stack append Object java/util/List
L106:   aload 5
L108:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L111:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L116:   pop
L117:   goto L152

        .stack same
L120:   aload_3
L121:   iconst_1
L122:   aaload
L123:   invokestatic Method org/bukkit/Bukkit getPlayerExact (Ljava/lang/String;)Lorg/bukkit/entity/Player;
L126:   astore 6
L128:   aload 6
L130:   ifnonnull L142
L133:   aload_1
L134:   ldc_w "<red>Player not found (must be online)."
L137:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L140:   iconst_1
L141:   ireturn

        .stack append Object org/bukkit/entity/Player
L142:   aload 5
L144:   aload 6
L146:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L151:   pop

        .stack chop 1
L152:   aload 5
L154:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L159:   astore 6

        .stack append Object java/util/Iterator
L161:   aload 6
L163:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L168:   ifeq L223
L171:   aload 6
L173:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L178:   checkcast org/bukkit/entity/Player
L181:   astore 7
L183:   aload_0
L184:   getfield Field com/season/abilities/clazz/ClassCommand extraToken Lcom/season/abilities/menu/ExtraToken;
L187:   aload 7
L189:   iload 4
L191:   invokevirtual Method com/season/abilities/menu/ExtraToken give (Lorg/bukkit/entity/Player;I)V
L194:   aload_0
L195:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L198:   aload 7
L200:   ldc_w "extra-received"
L203:   aload 7
L205:   aconst_null
L206:   ldc_w "amount"
L209:   iload 4
L211:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L214:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L217:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L220:   goto L161

        .stack chop 1
L223:   aload_1
L224:   iload 4
L226:   aload 5
L228:   invokestatic Method com/season/abilities/clazz/ClassCommand describe (Ljava/util/List;)Ljava/lang/String;
L231:   invokedynamic [_676]
L236:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L239:   iconst_1
L240:   ireturn
L241:   
        .linenumbertable
            L0 477
            L10 478
            L14 479
            L16 481
            L22 482
            L30 483
            L32 485
            L35 486
            L41 488
            L59 492
            L62 489
            L64 490
            L71 491
            L73 494
            L82 495
            L106 496
            L120 498
            L128 499
            L133 500
            L140 501
            L142 503
            L152 505
            L183 506
            L194 507
            L220 508
            L223 509
            L239 510
        .end linenumbertable
    .end code
.end method

.method public setUpgrades : (Lcom/season/abilities/upgrade/UpgradeService;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/clazz/ClassCommand upgrades Lcom/season/abilities/upgrade/UpgradeService;
L5:     return
L6:     
        .linenumbertable
            L0 516
            L5 517
        .end linenumbertable
    .end code
.end method

.method private handleUpgradeToken : [_170]
    .code stack 7 locals 10
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.token"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L7:     ifeq L17
L10:    aload_0
L11:    getfield Field com/season/abilities/clazz/ClassCommand upgrades Lcom/season/abilities/upgrade/UpgradeService;
L14:    ifnonnull L23

        .stack same
L17:    aload_1
L18:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L21:    iconst_1
L22:    ireturn

        .stack same
L23:    aload_3
L24:    arraylength
L25:    iconst_2
L26:    if_icmpge L39
L29:    aload_1
L30:    aload_2
L31:    ldc_w "upgradetoken <player|all> [amount] [chance|min-max]"
L34:    invokestatic Method com/season/abilities/clazz/ClassCommand usage (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
L37:    iconst_1
L38:    ireturn

        .stack same
L39:    iconst_1
L40:    istore 4
L42:    aload_3
L43:    arraylength
L44:    iconst_3
L45:    if_icmplt L79
        .catch java/lang/NumberFormatException from L48 to L65 using L68
L48:    iconst_1
L49:    bipush 64
L51:    aload_3
L52:    iconst_2
L53:    aaload
L54:    invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L57:    invokestatic Method java/lang/Math min (II)I
L60:    invokestatic Method java/lang/Math max (II)I
L63:    istore 4
L65:    goto L79

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer
            stack Object java/lang/NumberFormatException
        .end stack
L68:    astore 5
L70:    aload_1
L71:    ldc_w "<red>Amount must be a number."
L74:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L77:    iconst_1
L78:    ireturn

        .stack same
L79:    aload_0
L80:    invokevirtual Method com/season/abilities/clazz/ClassCommand plugin ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L83:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L86:    ldc_w "upgrade.chance.min"
L89:    bipush 50
L91:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L94:    istore 5
L96:    aload_0
L97:    invokevirtual Method com/season/abilities/clazz/ClassCommand plugin ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L100:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L103:   ldc_w "upgrade.chance.max"
L106:   bipush 100
L108:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L111:   istore 6
L113:   aload_3
L114:   arraylength
L115:   iconst_4
L116:   if_icmplt L209
        .catch java/lang/NumberFormatException from L119 to L195 using L198
L119:   aload_3
L120:   iconst_3
L121:   aaload
L122:   ldc_w "%"
L125:   ldc_w ""
L128:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L131:   astore 7
L133:   aload 7
L135:   ldc_w "-"
L138:   invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L141:   ifeq L182
L144:   aload 7
L146:   ldc_w "-"
L149:   iconst_2
L150:   invokevirtual Method java/lang/String split (Ljava/lang/String;I)[Ljava/lang/String;
L153:   astore 8
L155:   aload 8
L157:   iconst_0
L158:   aaload
L159:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L162:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L165:   istore 5
L167:   aload 8
L169:   iconst_1
L170:   aaload
L171:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L174:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L177:   istore 6
L179:   goto L195

        .stack append Integer Integer Object java/lang/String
L182:   aload 7
L184:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L187:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L190:   dup
L191:   istore 6
L193:   istore 5

        .stack chop 1
L195:   goto L209

        .stack stack_1 Object java/lang/NumberFormatException
L198:   astore 7
L200:   aload_1
L201:   ldc_w "<red>Chance must be a number (e.g. 75) or a range (e.g. 60-90)."
L204:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L207:   iconst_1
L208:   ireturn

        .stack same
L209:   iconst_0
L210:   bipush 100
L212:   iload 5
L214:   invokestatic Method java/lang/Math min (II)I
L217:   invokestatic Method java/lang/Math max (II)I
L220:   istore 5
L222:   iload 5
L224:   bipush 100
L226:   iload 6
L228:   invokestatic Method java/lang/Math min (II)I
L231:   invokestatic Method java/lang/Math max (II)I
L234:   istore 6
L236:   new java/util/ArrayList
L239:   dup
L240:   invokespecial Method java/util/ArrayList <init> ()V
L243:   astore 7
L245:   aload_3
L246:   iconst_1
L247:   aaload
L248:   ldc_w "all"
L251:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L254:   ifne L269
L257:   aload_3
L258:   iconst_1
L259:   aaload
L260:   ldc_w "*"
L263:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L266:   ifeq L283

        .stack append Object java/util/List
L269:   aload 7
L271:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L274:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L279:   pop
L280:   goto L315

        .stack same
L283:   aload_3
L284:   iconst_1
L285:   aaload
L286:   invokestatic Method org/bukkit/Bukkit getPlayerExact (Ljava/lang/String;)Lorg/bukkit/entity/Player;
L289:   astore 8
L291:   aload 8
L293:   ifnonnull L305
L296:   aload_1
L297:   ldc_w "<red>Player not found (must be online)."
L300:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L303:   iconst_1
L304:   ireturn

        .stack append Object org/bukkit/entity/Player
L305:   aload 7
L307:   aload 8
L309:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L314:   pop

        .stack chop 1
L315:   aload 7
L317:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L322:   astore 8

        .stack append Object java/util/Iterator
L324:   aload 8
L326:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L331:   ifeq L390
L334:   aload 8
L336:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L341:   checkcast org/bukkit/entity/Player
L344:   astore 9
L346:   aload_0
L347:   getfield Field com/season/abilities/clazz/ClassCommand upgrades Lcom/season/abilities/upgrade/UpgradeService;
L350:   aload 9
L352:   iload 4
L354:   iload 5
L356:   iload 6
L358:   invokevirtual Method com/season/abilities/upgrade/UpgradeService give (Lorg/bukkit/entity/Player;III)V
L361:   aload_0
L362:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L365:   aload 9
L367:   ldc_w "upgrade-received"
L370:   aload 9
L372:   aconst_null
L373:   ldc_w "amount"
L376:   iload 4
L378:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L381:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L384:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L387:   goto L324

        .stack chop 1
L390:   aload_1
L391:   iload 4
L393:   iload 5
L395:   iload 6
L397:   if_icmpne L410
L400:   iload 5
L402:   invokedynamic [_718]
L407:   goto L419

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Integer Integer Object java/util/List
            stack Object org/bukkit/command/CommandSender Integer
        .end stack
L410:   iload 5
L412:   iload 6
L414:   invokedynamic [_719]

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Integer Integer Object java/util/List
            stack Object org/bukkit/command/CommandSender Integer Object java/lang/String
        .end stack
L419:   aload 7
L421:   invokestatic Method com/season/abilities/clazz/ClassCommand describe (Ljava/util/List;)Ljava/lang/String;
L424:   invokedynamic [_720]
L429:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L432:   iconst_1
L433:   ireturn
L434:   
        .linenumbertable
            L0 524
            L17 525
            L21 526
            L23 528
            L29 529
            L37 530
            L39 532
            L42 533
            L48 535
            L65 539
            L68 536
            L70 537
            L77 538
            L79 541
            L96 542
            L113 543
            L119 545
            L133 546
            L144 547
            L155 548
            L167 549
            L179 550
            L182 551
            L195 556
            L198 553
            L200 554
            L207 555
            L209 558
            L222 559
            L236 560
            L245 561
            L269 562
            L283 564
            L291 565
            L296 566
            L303 567
            L305 569
            L315 571
            L346 572
            L361 573
            L387 574
            L390 575
            L421 576
            L429 575
            L432 577
        .end linenumbertable
    .end code
.end method

.method private handleLevel : [_170]
    .code stack 5 locals 8
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.token"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_3
L17:    arraylength
L18:    iconst_4
L19:    if_icmpge L32
L22:    aload_1
L23:    aload_2
L24:    ldc_w "level <player> <class> <1|2>"
L27:    invokestatic Method com/season/abilities/clazz/ClassCommand usage [_286]
L30:    iconst_1
L31:    ireturn

        .stack same
L32:    aload_3
L33:    iconst_1
L34:    aaload
L35:    invokestatic Method com/season/abilities/clazz/ClassCommand findPlayer (Ljava/lang/String;)Lorg/bukkit/OfflinePlayer;
L38:    astore 4
L40:    aload 4
L42:    ifnonnull L54
L45:    aload_1
L46:    ldc_w "<red>That player has never joined this server."
L49:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L52:    iconst_1
L53:    ireturn

        .stack append Object org/bukkit/OfflinePlayer
L54:    aload_0
L55:    invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L58:    aload_3
L59:    iconst_2
L60:    aaload
L61:    invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L64:    astore 5
L66:    aload 5
L68:    invokevirtual Method java/util/Optional isEmpty ()Z
L71:    ifeq L81
L74:    aload_0
L75:    aload_1
L76:    invokevirtual Method com/season/abilities/clazz/ClassCommand unknownClass (Lorg/bukkit/command/CommandSender;)V
L79:    iconst_1
L80:    ireturn

        .stack append Object java/util/Optional
L81:    aload 5
L83:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L86:    checkcast com/season/abilities/clazz/PlayerClass
L89:    invokevirtual Method com/season/abilities/clazz/PlayerClass isUpgradable ()Z
L92:    ifne L117
L95:    aload_1
L96:    aload 5
L98:    invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L101:   checkcast com/season/abilities/clazz/PlayerClass
L104:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L107:   invokedynamic [_728]
L112:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L115:   iconst_1
L116:   ireturn
        .catch java/lang/NumberFormatException from L117 to L125 using L128

        .stack same
L117:   aload_3
L118:   iconst_3
L119:   aaload
L120:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L123:   istore 6
L125:   goto L139

        .stack stack_1 Object java/lang/NumberFormatException
L128:   astore 7
L130:   aload_1
L131:   ldc_w "<red>Level must be 1 or 2."
L134:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L137:   iconst_1
L138:   ireturn

        .stack append Integer
L139:   aload_0
L140:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L143:   aload 4
L145:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L150:   aload 5
L152:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L155:   checkcast com/season/abilities/clazz/PlayerClass
L158:   iload 6
L160:   invokevirtual Method com/season/abilities/clazz/ClassManager setLevel (Ljava/util/UUID;Lcom/season/abilities/clazz/PlayerClass;I)V
L163:   aload 4
L165:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getPlayer ()Lorg/bukkit/entity/Player; 1
L170:   astore 7
L172:   aload 7
L174:   ifnull L189
L177:   aload_0
L178:   invokevirtual Method com/season/abilities/clazz/ClassCommand plugin ()Lcom/season/abilities/SeasonAbilitiesPlugin;
L181:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getEffectService ()Lcom/season/abilities/ability/ClassEffectService;
L184:   aload 7
L186:   invokevirtual Method com/season/abilities/ability/ClassEffectService apply (Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L189:   aload_1
L190:   aload 5
L192:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L195:   checkcast com/season/abilities/clazz/PlayerClass
L198:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L201:   iconst_1
L202:   iconst_2
L203:   iload 6
L205:   invokestatic Method java/lang/Math min (II)I
L208:   invokestatic Method java/lang/Math max (II)I
L211:   aload 4
L213:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L218:   invokedynamic [_744]
L223:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L226:   iconst_1
L227:   ireturn
L228:   
        .linenumbertable
            L0 582
            L10 583
            L14 584
            L16 586
            L22 587
            L30 588
            L32 590
            L40 591
            L45 592
            L52 593
            L54 595
            L66 596
            L74 597
            L79 598
            L81 600
            L95 601
            L115 602
            L117 606
            L125 610
            L128 607
            L130 608
            L137 609
            L139 611
            L163 612
            L172 613
            L177 614
            L189 616
            L213 617
            L223 616
            L226 618
        .end linenumbertable
    .end code
.end method

.method private plugin : ()Lcom/season/abilities/SeasonAbilitiesPlugin;
    .code stack 2 locals 1
L0:     invokestatic Method org/bukkit/Bukkit getPluginManager ()Lorg/bukkit/plugin/PluginManager;
L3:     ldc_w "finality-classes"
L6:     invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager getPlugin (Ljava/lang/String;)Lorg/bukkit/plugin/Plugin; 2
L11:    checkcast com/season/abilities/SeasonAbilitiesPlugin
L14:    areturn
L15:    
        .linenumbertable
            L0 622
        .end linenumbertable
    .end code
.end method

.method private handleToken : [_170]
    .code stack 7 locals 8
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.token"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_3
L17:    arraylength
L18:    iconst_2
L19:    if_icmpge L32
L22:    aload_1
L23:    aload_2
L24:    ldc_w "token <player|all> [amount]"
L27:    invokestatic Method com/season/abilities/clazz/ClassCommand usage [_286]
L30:    iconst_1
L31:    ireturn

        .stack same
L32:    iconst_1
L33:    istore 4
L35:    aload_3
L36:    arraylength
L37:    iconst_3
L38:    if_icmplt L73
        .catch java/lang/NumberFormatException from L41 to L59 using L62
L41:    iconst_1
L42:    sipush 2304
L45:    aload_3
L46:    iconst_2
L47:    aaload
L48:    invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L51:    invokestatic Method java/lang/Math min (II)I
L54:    invokestatic Method java/lang/Math max (II)I
L57:    istore 4
L59:    goto L73

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer
            stack Object java/lang/NumberFormatException
        .end stack
L62:    astore 5
L64:    aload_1
L65:    ldc_w "<red>Amount must be a number."
L68:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L71:    iconst_1
L72:    ireturn

        .stack same
L73:    new java/util/ArrayList
L76:    dup
L77:    invokespecial Method java/util/ArrayList <init> ()V
L80:    astore 5
L82:    aload_3
L83:    iconst_1
L84:    aaload
L85:    ldc_w "all"
L88:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L91:    ifne L106
L94:    aload_3
L95:    iconst_1
L96:    aaload
L97:    ldc_w "*"
L100:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L103:   ifeq L120

        .stack append Object java/util/List
L106:   aload 5
L108:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L111:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L116:   pop
L117:   goto L152

        .stack same
L120:   aload_3
L121:   iconst_1
L122:   aaload
L123:   invokestatic Method org/bukkit/Bukkit getPlayerExact (Ljava/lang/String;)Lorg/bukkit/entity/Player;
L126:   astore 6
L128:   aload 6
L130:   ifnonnull L142
L133:   aload_1
L134:   ldc_w "<red>Player not found (must be online)."
L137:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L140:   iconst_1
L141:   ireturn

        .stack append Object org/bukkit/entity/Player
L142:   aload 5
L144:   aload 6
L146:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L151:   pop

        .stack chop 1
L152:   aload 5
L154:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L159:   astore 6

        .stack append Object java/util/Iterator
L161:   aload 6
L163:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L168:   ifeq L223
L171:   aload 6
L173:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L178:   checkcast org/bukkit/entity/Player
L181:   astore 7
L183:   aload_0
L184:   getfield Field com/season/abilities/clazz/ClassCommand resetToken Lcom/season/abilities/menu/ResetToken;
L187:   aload 7
L189:   iload 4
L191:   invokevirtual Method com/season/abilities/menu/ResetToken give (Lorg/bukkit/entity/Player;I)V
L194:   aload_0
L195:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L198:   aload 7
L200:   ldc_w "token-received"
L203:   aload 7
L205:   aconst_null
L206:   ldc_w "amount"
L209:   iload 4
L211:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L214:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L217:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L220:   goto L161

        .stack chop 1
L223:   aload_1
L224:   iload 4
L226:   aload 5
L228:   invokeinterface InterfaceMethod java/util/List size ()I 1
L233:   iconst_1
L234:   if_icmpne L256
L237:   aload 5
L239:   iconst_0
L240:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L245:   checkcast org/bukkit/entity/Player
L248:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L253:   goto L268

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Object java/util/List
            stack Object org/bukkit/command/CommandSender Integer
        .end stack
L256:   aload 5
L258:   invokeinterface InterfaceMethod java/util/List size ()I 1
L263:   invokedynamic [_768]

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Integer Object java/util/List
            stack Object org/bukkit/command/CommandSender Integer Object java/lang/String
        .end stack
L268:   invokedynamic [_769]
L273:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L276:   iconst_1
L277:   ireturn
L278:   
        .linenumbertable
            L0 627
            L10 628
            L14 629
            L16 631
            L22 632
            L30 633
            L32 635
            L35 636
            L41 638
            L59 642
            L62 639
            L64 640
            L71 641
            L73 644
            L82 645
            L106 646
            L120 648
            L128 649
            L133 650
            L140 651
            L142 653
            L152 655
            L183 656
            L194 657
            L220 658
            L223 659
            L226 660
            L273 659
            L276 661
        .end linenumbertable
    .end code
.end method

.method private handleWebwalker : [_170]
    .code stack 9 locals 10
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.effect"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_0
L17:    getfield Field com/season/abilities/clazz/ClassCommand webwalker Lcom/season/abilities/effect/WebwalkerService;
L20:    invokevirtual Method com/season/abilities/effect/WebwalkerService displayName ()Ljava/lang/String;
L23:    astore 4
L25:    aload_3
L26:    arraylength
L27:    iconst_3
L28:    if_icmpge L49
L31:    aload_1
L32:    aload_2
L33:    ldc_w "webwalker <player|all> <1-2> [seconds]"
L36:    invokestatic Method com/season/abilities/clazz/ClassCommand usage [_286]
L39:    aload_1
L40:    aload_2
L41:    ldc_w "webwalker <player|all> clear"
L44:    invokestatic Method com/season/abilities/clazz/ClassCommand usage [_286]
L47:    iconst_1
L48:    ireturn

        .stack append Object java/lang/String
L49:    new java/util/ArrayList
L52:    dup
L53:    invokespecial Method java/util/ArrayList <init> ()V
L56:    astore 5
L58:    aload_3
L59:    iconst_1
L60:    aaload
L61:    ldc_w "all"
L64:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L67:    ifne L82
L70:    aload_3
L71:    iconst_1
L72:    aaload
L73:    ldc_w "*"
L76:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L79:    ifeq L96

        .stack append Object java/util/List
L82:    aload 5
L84:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L87:    invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L92:    pop
L93:    goto L128

        .stack same
L96:    aload_3
L97:    iconst_1
L98:    aaload
L99:    invokestatic Method org/bukkit/Bukkit getPlayerExact (Ljava/lang/String;)Lorg/bukkit/entity/Player;
L102:   astore 6
L104:   aload 6
L106:   ifnonnull L118
L109:   aload_1
L110:   ldc_w "<red>Player not found (must be online)."
L113:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L116:   iconst_1
L117:   ireturn

        .stack append Object org/bukkit/entity/Player
L118:   aload 5
L120:   aload 6
L122:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L127:   pop

        .stack chop 1
L128:   aload_3
L129:   iconst_2
L130:   aaload
L131:   ldc_w "clear"
L134:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L137:   ifeq L171
L140:   aload 5
L142:   aload_0
L143:   invokedynamic [_783]
L148:   invokeinterface InterfaceMethod java/util/List forEach (Ljava/util/function/Consumer;)V 2
L153:   aload_1
L154:   aload 4
L156:   aload 5
L158:   invokestatic Method com/season/abilities/clazz/ClassCommand describe (Ljava/util/List;)Ljava/lang/String;
L161:   invokedynamic [_786]
L166:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L169:   iconst_1
L170:   ireturn

        .stack same
L171:   iconst_m1
L172:   istore 7
        .catch java/lang/NumberFormatException from L174 to L220 using L223
L174:   aload_3
L175:   iconst_2
L176:   aaload
L177:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L180:   istore 6
L182:   iload 6
L184:   iconst_1
L185:   if_icmplt L194
L188:   iload 6
L190:   iconst_2
L191:   if_icmple L202

        .stack append Integer Integer
L194:   new java/lang/NumberFormatException
L197:   dup
L198:   invokespecial Method java/lang/NumberFormatException <init> ()V
L201:   athrow

        .stack same
L202:   aload_3
L203:   arraylength
L204:   iconst_4
L205:   if_icmplt L220
L208:   iconst_1
L209:   aload_3
L210:   iconst_3
L211:   aaload
L212:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L215:   invokestatic Method java/lang/Math max (II)I
L218:   istore 7

        .stack same
L220:   goto L235

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/util/List Top Integer
            stack Object java/lang/NumberFormatException
        .end stack
L223:   astore 8
L225:   aload_1
L226:   aload_2
L227:   ldc_w "webwalker <player|all> <1-2> [seconds]"
L230:   invokestatic Method com/season/abilities/clazz/ClassCommand usage [_286]
L233:   iconst_1
L234:   ireturn

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/util/List Integer Integer
            stack
        .end stack
L235:   aload 5
L237:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L242:   astore 8

        .stack append Object java/util/Iterator
L244:   aload 8
L246:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L251:   ifeq L336
L254:   aload 8
L256:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L261:   checkcast org/bukkit/entity/Player
L264:   astore 9
L266:   aload_0
L267:   getfield Field com/season/abilities/clazz/ClassCommand webwalker Lcom/season/abilities/effect/WebwalkerService;
L270:   aload 9
L272:   iload 6
L274:   iload 7
L276:   invokevirtual Method com/season/abilities/effect/WebwalkerService giveTimed (Lorg/bukkit/entity/Player;II)V
L279:   aload_0
L280:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L283:   aload 9
L285:   ldc_w "webwalker-received"
L288:   aload 9
L290:   aconst_null
L291:   ldc_w "effect"
L294:   aload 4
L296:   iload 6
L298:   invokestatic Method com/season/abilities/util/Text roman (I)Ljava/lang/String;
L301:   invokedynamic [_801]
L306:   ldc_w "time"
L309:   iload 7
L311:   ifge L320
L314:   ldc_w "until you log out"
L317:   goto L327

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/util/List Integer Integer Object java/util/Iterator Object org/bukkit/entity/Player
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object java/lang/String Object org/bukkit/entity/Player Null Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L320:   iload 7
L322:   invokedynamic [_806]

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/util/List Integer Integer Object java/util/Iterator Object org/bukkit/entity/Player
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object java/lang/String Object org/bukkit/entity/Player Null Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L327:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L330:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;Ljava/util/Map;)V
L333:   goto L244

        .stack chop 2
L336:   aload_1
L337:   aload 4
L339:   iload 6
L341:   invokestatic Method com/season/abilities/util/Text roman (I)Ljava/lang/String;
L344:   iload 7
L346:   ifge L355
L349:   ldc_w ""
L352:   goto L362

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/util/List Integer Integer
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String
        .end stack
L355:   iload 7
L357:   invokedynamic [_810]

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/lang/String Object java/util/List Integer Integer
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String Object java/lang/String
        .end stack
L362:   aload 5
L364:   invokestatic Method com/season/abilities/clazz/ClassCommand describe (Ljava/util/List;)Ljava/lang/String;
L367:   invokedynamic [_811]
L372:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L375:   iconst_1
L376:   ireturn
L377:   
        .linenumbertable
            L0 669
            L10 670
            L14 671
            L16 673
            L25 674
            L31 675
            L39 676
            L47 677
            L49 679
            L58 680
            L82 681
            L96 683
            L104 684
            L109 685
            L116 686
            L118 688
            L128 690
            L140 691
            L153 692
            L169 693
            L171 696
            L174 698
            L182 699
            L194 700
            L202 702
            L208 703
            L220 708
            L223 705
            L225 706
            L233 707
            L235 709
            L266 710
            L279 711
            L298 712
            L309 713
            L327 711
            L333 714
            L336 715
            L344 716
            L372 715
            L375 717
        .end linenumbertable
    .end code
.end method

.method private handleBypass : [_170]
    .code stack 5 locals 9
L0:     aload_1
L1:     ldc_w "seasonabilities.admin.bypass"
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L7:     ifne L16
L10:    aload_1
L11:    invokestatic Method com/season/abilities/clazz/ClassCommand deny (Lorg/bukkit/command/CommandSender;)V
L14:    iconst_1
L15:    ireturn

        .stack same
L16:    aload_3
L17:    arraylength
L18:    iconst_2
L19:    if_icmpge L168
L22:    aload_0
L23:    getfield Field com/season/abilities/clazz/ClassCommand bypass Lcom/season/abilities/ability/BypassService;
L26:    invokevirtual Method com/season/abilities/ability/BypassService listed ()Ljava/util/Set;
L29:    astore 4
L31:    aload_1
L32:    ldc_w "&6Testing bypass &8\u2014 &7every kill counts (mobs too, no PVPStats check), locked classes are open."
L35:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L38:    aload_1
L39:    ldc_w "&7Only works while the player is opped."
L42:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L45:    aload 4
L47:    invokeinterface InterfaceMethod java/util/Set isEmpty ()Z 1
L52:    ifeq L68
L55:    aload_1
L56:    aload_2
L57:    invokedynamic [_829]
L62:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L65:    goto L166

        .stack append Object java/util/Set
L68:    aload 4
L70:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L75:    astore 5

        .stack append Object java/util/Iterator
L77:    aload 5
L79:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L84:    ifeq L166
L87:    aload 5
L89:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L94:    checkcast java/util/UUID
L97:    astore 6
L99:    aload 6
L101:   invokestatic Method org/bukkit/Bukkit getOfflinePlayer (Ljava/util/UUID;)Lorg/bukkit/OfflinePlayer;
L104:   astore 7
L106:   aload 7
L108:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L113:   ifnonnull L124
L116:   aload 6
L118:   invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L121:   goto L131

        .stack append Object java/util/UUID Object org/bukkit/OfflinePlayer
L124:   aload 7
L126:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1

        .stack stack_1 Object java/lang/String
L131:   astore 8
L133:   aload_1
L134:   aload 8
L136:   aload 7
L138:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer isOp ()Z 1
L143:   ifeq L152
L146:   ldc_w " &a(active)"
L149:   goto L155

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/util/Set Object java/util/Iterator Object java/util/UUID Object org/bukkit/OfflinePlayer Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L152:   ldc_w " &c(not opped \u2014 inactive)"

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/util/Set Object java/util/Iterator Object java/util/UUID Object org/bukkit/OfflinePlayer Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String
        .end stack
L155:   invokedynamic [_842]
L160:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L163:   goto L77

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object java/util/Set
            stack
        .end stack
L166:   iconst_1
L167:   ireturn

        .stack chop 1
L168:   aload_3
L169:   iconst_1
L170:   aaload
L171:   invokestatic Method com/season/abilities/clazz/ClassCommand findPlayer (Ljava/lang/String;)Lorg/bukkit/OfflinePlayer;
L174:   astore 4
L176:   aload 4
L178:   ifnonnull L190
L181:   aload_1
L182:   ldc_w "<red>That player has never joined this server."
L185:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L188:   iconst_1
L189:   ireturn

        .stack append Object org/bukkit/OfflinePlayer
L190:   aconst_null
L191:   astore 5
L193:   aload_3
L194:   arraylength
L195:   iconst_3
L196:   if_icmplt L233
L199:   aload_3
L200:   iconst_2
L201:   aaload
L202:   ldc_w "on"
L205:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L208:   ifne L223
L211:   aload_3
L212:   iconst_2
L213:   aaload
L214:   ldc_w "true"
L217:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L220:   ifeq L227

        .stack append Object java/lang/Boolean
L223:   iconst_1
L224:   goto L228

        .stack same
L227:   iconst_0

        .stack stack_1 Integer
L228:   invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L231:   astore 5

        .stack same
L233:   aload_0
L234:   getfield Field com/season/abilities/clazz/ClassCommand bypass Lcom/season/abilities/ability/BypassService;
L237:   aload 4
L239:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L244:   aload 5
L246:   invokevirtual Method com/season/abilities/ability/BypassService set (Ljava/util/UUID;Ljava/lang/Boolean;)Z
L249:   istore 6
L251:   aload 4
L253:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1
L258:   ifnonnull L267
L261:   aload_3
L262:   iconst_1
L263:   aaload
L264:   goto L274

        .stack append Integer
L267:   aload 4
L269:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getName ()Ljava/lang/String; 1

        .stack stack_1 Object java/lang/String
L274:   astore 7
L276:   iload 6
L278:   ifeq L314
L281:   aload_1
L282:   aload 7
L284:   aload 4
L286:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer isOp ()Z 1
L291:   ifeq L300
L294:   ldc_w "&a."
L297:   goto L303

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object org/bukkit/OfflinePlayer Object java/lang/Boolean Integer Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L300:   ldc_w " &c(they must be opped for it to work)&a."

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object org/bukkit/OfflinePlayer Object java/lang/Boolean Integer Object java/lang/String
            stack Object org/bukkit/command/CommandSender Object java/lang/String Object java/lang/String
        .end stack
L303:   invokedynamic [_860]
L308:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L311:   goto L325

        .stack same
L314:   aload_1
L315:   aload 7
L317:   invokedynamic [_861]
L322:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]

        .stack same
L325:   aload 4
L327:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getPlayer ()Lorg/bukkit/entity/Player; 1
L332:   astore 8
L334:   aload 8
L336:   ifnull L376
L339:   aload 8
L341:   aload_1
L342:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L347:   ifne L376
L350:   aload_0
L351:   getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L354:   aload 8
L356:   iload 6
L358:   ifeq L367
L361:   ldc_w "bypass-on"
L364:   goto L370

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object org/bukkit/OfflinePlayer Object java/lang/Boolean Integer Object java/lang/String Object org/bukkit/entity/Player
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player
        .end stack
L367:   ldc_w "bypass-off"

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object java/lang/String Object [Ljava/lang/String; Object org/bukkit/OfflinePlayer Object java/lang/Boolean Integer Object java/lang/String Object org/bukkit/entity/Player
            stack Object com/season/abilities/clazz/ClassManager Object org/bukkit/entity/Player Object java/lang/String
        .end stack
L370:   aload 8
L372:   aconst_null
L373:   invokevirtual Method com/season/abilities/clazz/ClassManager message (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)V

        .stack same
L376:   iconst_1
L377:   ireturn
L378:   
        .linenumbertable
            L0 725
            L10 726
            L14 727
            L16 729
            L22 730
            L31 731
            L38 732
            L45 733
            L55 734
            L68 736
            L99 737
            L106 738
            L133 739
            L163 740
            L166 742
            L168 744
            L176 745
            L181 746
            L188 747
            L190 749
            L193 750
            L199 751
            L233 753
            L251 754
            L276 755
            L281 756
            L284 757
            L308 756
            L314 759
            L325 761
            L334 762
            L350 763
            L376 765
        .end linenumbertable
    .end code
.end method

.method private static describe : (Ljava/util/List;)Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     invokeinterface InterfaceMethod java/util/List size ()I 1
L6:     iconst_1
L7:     if_icmpne L28
L10:    aload_0
L11:    iconst_0
L12:    invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L17:    checkcast org/bukkit/entity/Player
L20:    invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L25:    goto L39

        .stack same
L28:    aload_0
L29:    invokeinterface InterfaceMethod java/util/List size ()I 1
L34:    invokedynamic [_768]

        .stack stack_1 Object java/lang/String
L39:    areturn
L40:    
        .linenumbertable
            L0 769
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Lorg/bukkit/entity/Player;>;)Ljava/lang/String;
.end method

.method private sendHelp : [_56]
    .code stack 4 locals 5
L0:     aload_1
L1:     aload_0
L2:     getfield Field com/season/abilities/clazz/ClassCommand classManager Lcom/season/abilities/clazz/ClassManager;
L5:     invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L8:     invokedynamic [_867]
L13:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L16:    aload_0
L17:    invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L20:    invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;
L23:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L28:    astore_3

        .stack append Object java/util/Iterator
L29:    aload_3
L30:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L35:    ifeq L82
L38:    aload_3
L39:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L44:    checkcast com/season/abilities/clazz/PlayerClass
L47:    astore 4
L49:    aload_1
L50:    aload_2
L51:    aload 4
L53:    invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L56:    invokedynamic [_871]
L61:    aload 4
L63:    invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L66:    aload 4
L68:    invokevirtual Method com/season/abilities/clazz/PlayerClass getEffectLabel ()Ljava/lang/String;
L71:    invokedynamic [_875]
L76:    invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L79:    goto L29

        .stack chop 1
L82:    aload_1
L83:    aload_2
L84:    invokedynamic [_879]
L89:    ldc_w "open the class menu (right-click a class to see its players)"
L92:    invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L95:    aload_1
L96:    aload_2
L97:    invokedynamic [_882]
L102:   ldc_w "view your class"
L105:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L108:   aload_1
L109:   aload_2
L110:   invokedynamic [_885]
L115:   ldc_w "chances for the Special Class Roll"
L118:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L121:   aload_1
L122:   ldc_w "seasonabilities.admin"
L125:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L128:   ifeq L427
L131:   aload_1
L132:   ldc_w "<gold>Class creator"
L135:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L138:   aload_1
L139:   aload_2
L140:   invokedynamic [_892]
L145:   ldc_w "make a new class (hold the icon item)"
L148:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L151:   aload_1
L152:   aload_2
L153:   invokedynamic [_895]
L158:   ldc_w "view / change a class"
L161:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L164:   aload_1
L165:   aload_2
L166:   invokedynamic [_898]
L171:   ldc_w "remove a class"
L174:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L177:   aload_1
L178:   ldc_w "<gold>Admin"
L181:   invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L184:   aload_1
L185:   aload_2
L186:   invokedynamic [_903]
L191:   ldc_w "players per class"
L194:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L197:   aload_1
L198:   aload_2
L199:   invokedynamic [_906]
L204:   ldc_w "online players and their class"
L207:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L210:   aload_1
L211:   aload_2
L212:   invokedynamic [_909]
L217:   ldc_w "view a player's class"
L220:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L223:   aload_1
L224:   aload_2
L225:   invokedynamic [_912]
L230:   ldc_w "clear a player's class (works offline)"
L233:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L236:   aload_1
L237:   aload_2
L238:   invokedynamic [_915]
L243:   ldc_w "set a player's class (works offline)"
L246:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L249:   aload_1
L250:   aload_2
L251:   invokedynamic [_918]
L256:   ldc_w "open the picker for classless players"
L259:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L262:   aload_1
L263:   aload_2
L264:   invokedynamic [_921]
L269:   ldc_w "give Class Reset Tokens"
L272:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L275:   aload_1
L276:   aload_2
L277:   invokedynamic [_924]
L282:   ldc_w "give Extra Class Tokens (2nd default class)"
L285:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L288:   aload_1
L289:   aload_2
L290:   invokedynamic [_927]
L295:   ldc_w "give Class Upgrade Tokens"
L298:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L301:   aload_1
L302:   aload_2
L303:   invokedynamic [_930]
L308:   ldc_w "set a default class's level"
L311:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L314:   aload_1
L315:   aload_2
L316:   invokedynamic [_933]
L321:   ldc_w "give Special Class Rolls (KOTH reward)"
L324:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L327:   aload_1
L328:   aload_2
L329:   invokedynamic [_936]
L334:   ldc_w "give / take a special class this season"
L337:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L340:   aload_1
L341:   aload_2
L342:   invokedynamic [_939]
L347:   aload_0
L348:   getfield Field com/season/abilities/clazz/ClassCommand webwalker Lcom/season/abilities/effect/WebwalkerService;
L351:   invokevirtual Method com/season/abilities/effect/WebwalkerService displayName ()Ljava/lang/String;
L354:   invokedynamic [_940]
L359:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L362:   aload_1
L363:   aload_2
L364:   invokedynamic [_941]
L369:   ldc_w "testing: skip kill rules + locks (opped players)"
L372:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L375:   aload_1
L376:   aload_2
L377:   invokedynamic [_944]
L382:   ldc_w "re-apply effects to everyone"
L385:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L388:   aload_1
L389:   aload_2
L390:   invokedynamic [_947]
L395:   ldc_w "reload config.yml (classes, menu, messages)"
L398:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L401:   aload_1
L402:   aload_2
L403:   invokedynamic [_950]
L408:   ldc_w "start a new season"
L411:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]
L414:   aload_1
L415:   aload_2
L416:   invokedynamic [_953]
L421:   ldc_w "reset every player's class"
L424:   invokestatic Method com/season/abilities/clazz/ClassCommand line [_286]

        .stack same_extended
L427:   return
L428:   
        .linenumbertable
            L0 775
            L16 776
            L49 777
            L68 778
            L76 777
            L79 779
            L82 780
            L95 781
            L108 782
            L121 783
            L131 784
            L138 785
            L151 786
            L164 787
            L177 788
            L184 789
            L197 790
            L210 791
            L223 792
            L236 793
            L249 794
            L262 795
            L275 796
            L288 797
            L301 798
            L314 799
            L327 800
            L340 801
            L362 802
            L375 803
            L388 804
            L401 805
            L414 806
            L427 808
        .end linenumbertable
    .end code
.end method

.method private static line : [_286]
    .code stack 4 locals 3
L0:     aload_0
L1:     aload_1
L2:     ldc_w "<"
L5:     ldc_w "\\<"
L8:     invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L11:    aload_2
L12:    invokedynamic [_960]
L17:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L20:    return
L21:    
        .linenumbertable
            L0 811
            L20 812
        .end linenumbertable
    .end code
.end method

.method private static usage : [_286]
    .code stack 5 locals 3
L0:     aload_0
L1:     aload_1
L2:     aload_2
L3:     ldc_w "<"
L6:     ldc_w "\\<"
L9:     invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L12:    invokedynamic [_961]
L17:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L20:    return
L21:    
        .linenumbertable
            L0 815
            L20 816
        .end linenumbertable
    .end code
.end method

.method private unknownClass : (Lorg/bukkit/command/CommandSender;)V
    .code stack 4 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L5:     invokevirtual Method com/season/abilities/clazz/ClassRegistry idList ()Ljava/lang/String;
L8:     ldc_w "|"
L11:    ldc_w ", "
L14:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L17:    invokedynamic [_966]
L22:    invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L25:    return
L26:    
        .linenumbertable
            L0 819
            L25 820
        .end linenumbertable
    .end code
.end method

.method private static send : [_56]
    .code stack 3 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L5:     invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L8:     invokeinterface InterfaceMethod org/bukkit/command/CommandSender sendMessage (Lnet/kyori/adventure/text/Component;)V 2
L13:    return
L14:    
        .linenumbertable
            L0 823
            L13 824
        .end linenumbertable
    .end code
.end method

.method private static findPlayer : (Ljava/lang/String;)Lorg/bukkit/OfflinePlayer;
    .code stack 1 locals 2
L0:     aload_0
L1:     invokestatic Method org/bukkit/Bukkit getPlayerExact (Ljava/lang/String;)Lorg/bukkit/entity/Player;
L4:     astore_1
L5:     aload_1
L6:     ifnull L11
L9:     aload_1
L10:    areturn

        .stack append Object org/bukkit/entity/Player
L11:    aload_0
L12:    invokestatic Method org/bukkit/Bukkit getOfflinePlayerIfCached (Ljava/lang/String;)Lorg/bukkit/OfflinePlayer;
L15:    areturn
L16:    
        .linenumbertable
            L0 827
            L5 828
            L9 829
            L11 831
        .end linenumbertable
    .end code
.end method

.method private static hasAdmin : [_229]
    .code stack 2 locals 2
L0:     aload_0
L1:     ldc_w "seasonabilities.admin"
L4:     invokeinterface InterfaceMethod org/bukkit/command/CommandSender hasPermission (Ljava/lang/String;)Z 2
L9:     ifne L22
L12:    aload_0
L13:    aload_1
L14:    invokeinterface InterfaceMethod org/bukkit/command/CommandSender hasPermission (Ljava/lang/String;)Z 2
L19:    ifeq L26

        .stack same
L22:    iconst_1
L23:    goto L27

        .stack same
L26:    iconst_0

        .stack stack_1 Integer
L27:    ireturn
L28:    
        .linenumbertable
            L0 835
        .end linenumbertable
    .end code
.end method

.method private static deny : (Lorg/bukkit/command/CommandSender;)V
    .code stack 2 locals 1
L0:     aload_0
L1:     ldc_w "<red>You don't have permission to do that."
L4:     invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L7:     return
L8:     
        .linenumbertable
            L0 839
            L7 840
        .end linenumbertable
    .end code
.end method

.method public onTabComplete : (Lorg/bukkit/command/CommandSender;Lorg/bukkit/command/Command;Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .code stack 5 locals 10
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L4:     invokevirtual Method com/season/abilities/clazz/ClassRegistry enabled ()Ljava/util/List;
L7:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L12:    invokedynamic [_987]
L17:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L22:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L27:    astore 5
L29:    aload 4
L31:    arraylength
L32:    iconst_1
L33:    if_icmpne L223
L36:    new java/util/ArrayList
L39:    dup
L40:    aload 5
L42:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L45:    astore 6
L47:    aload 6
L49:    ldc "info"
L51:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L56:    pop
L57:    aload 6
L59:    ldc "help"
L61:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L66:    pop
L67:    aload_1
L68:    ldc_w "seasonabilities.admin"
L71:    invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L74:    ifeq L213
L77:    aload 6
L79:    bipush 21
L81:    anewarray java/lang/String
L84:    dup
L85:    iconst_0
L86:    ldc "reset"
L88:    aastore
L89:    dup
L90:    iconst_1
L91:    ldc "force"
L93:    aastore
L94:    dup
L95:    iconst_2
L96:    ldc "list"
L98:    aastore
L99:    dup
L100:   iconst_3
L101:   ldc "stats"
L103:   aastore
L104:   dup
L105:   iconst_4
L106:   ldc "menu"
L108:   aastore
L109:   dup
L110:   iconst_5
L111:   ldc "token"
L113:   aastore
L114:   dup
L115:   bipush 6
L117:   ldc "refresh"
L119:   aastore
L120:   dup
L121:   bipush 7
L123:   ldc "reload"
L125:   aastore
L126:   dup
L127:   bipush 8
L129:   ldc "setseason"
L131:   aastore
L132:   dup
L133:   bipush 9
L135:   ldc "wipe"
L137:   aastore
L138:   dup
L139:   bipush 10
L141:   ldc "create"
L143:   aastore
L144:   dup
L145:   bipush 11
L147:   ldc "edit"
L149:   aastore
L150:   dup
L151:   bipush 12
L153:   ldc "delete"
L155:   aastore
L156:   dup
L157:   bipush 13
L159:   ldc "webwalker"
L161:   aastore
L162:   dup
L163:   bipush 14
L165:   ldc "bypass"
L167:   aastore
L168:   dup
L169:   bipush 15
L171:   ldc "extratoken"
L173:   aastore
L174:   dup
L175:   bipush 16
L177:   ldc "roll"
L179:   aastore
L180:   dup
L181:   bipush 17
L183:   ldc "unlock"
L185:   aastore
L186:   dup
L187:   bipush 18
L189:   ldc "lock"
L191:   aastore
L192:   dup
L193:   bipush 19
L195:   ldc "upgradetoken"
L197:   aastore
L198:   dup
L199:   bipush 20
L201:   ldc "level"
L203:   aastore
L204:   invokestatic InterfaceMethod java/util/List of ([Ljava/lang/Object;)Ljava/util/List;
L207:   invokeinterface InterfaceMethod java/util/List addAll (Ljava/util/Collection;)Z 2
L212:   pop

        .stack append Object java/util/List Object java/util/List
L213:   aload 6
L215:   aload 4
L217:   iconst_0
L218:   aaload
L219:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L222:   areturn

        .stack chop 1
L223:   aload 4
L225:   iconst_0
L226:   aaload
L227:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L230:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L233:   astore 6
L235:   aload 6
L237:   ldc "create"
L239:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L242:   ifne L265
L245:   aload 6
L247:   ldc "edit"
L249:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L252:   ifne L265
L255:   aload 6
L257:   ldc "delete"
L259:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L262:   ifeq L359

        .stack append Object java/lang/String
L265:   aload_1
L266:   ldc "seasonabilities.admin.edit"
L268:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L271:   ifeq L359
L274:   aload_0
L275:   getfield Field com/season/abilities/clazz/ClassCommand editor Lcom/season/abilities/clazz/ClassEditor;
L278:   aload 4
L280:   invokevirtual Method com/season/abilities/clazz/ClassEditor complete ([Ljava/lang/String;)Ljava/util/List;
L283:   astore 7
L285:   aload 6
L287:   ldc "edit"
L289:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L292:   ifeq L345
L295:   aload 4
L297:   arraylength
L298:   iconst_4
L299:   if_icmpne L345
L302:   aload 4
L304:   iconst_2
L305:   aaload
L306:   ldc_w "icon"
L309:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L312:   ifeq L345
L315:   aload 7
L317:   aload 4
L319:   iconst_3
L320:   aaload
L321:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L324:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L329:   ldc2_w 60L
L332:   invokeinterface InterfaceMethod java/util/stream/Stream limit (J)Ljava/util/stream/Stream; 3
L337:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L342:   goto L358

        .stack append Object java/util/List
L345:   aload 7
L347:   aload 4
L349:   aload 4
L351:   arraylength
L352:   iconst_1
L353:   isub
L354:   aaload
L355:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

        .stack stack_1 Object java/util/List
L358:   areturn

        .stack chop 1
L359:   aload 6
L361:   ldc "upgradetoken"
L363:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L366:   ifeq L489
L369:   aload_1
L370:   ldc_w "seasonabilities.admin.token"
L373:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L376:   ifeq L489
L379:   aload 4
L381:   arraylength
L382:   iconst_2
L383:   if_icmpne L431
L386:   new java/util/ArrayList
L389:   dup
L390:   invokespecial Method java/util/ArrayList <init> ()V
L393:   astore 7
L395:   aload 7
L397:   ldc_w "all"
L400:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L405:   pop
L406:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L409:   aload 7
L411:   invokedynamic [_1021]
L416:   invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L421:   aload 7
L423:   aload 4
L425:   iconst_1
L426:   aaload
L427:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L430:   areturn

        .stack same_extended
L431:   aload 4
L433:   arraylength
L434:   iconst_3
L435:   if_icmpne L458
L438:   ldc_w "1"
L441:   ldc_w "2"
L444:   ldc_w "5"
L447:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L450:   aload 4
L452:   iconst_2
L453:   aaload
L454:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L457:   areturn

        .stack same
L458:   aload 4
L460:   arraylength
L461:   iconst_4
L462:   if_icmpne L485
L465:   ldc_w "50-100"
L468:   ldc_w "75"
L471:   ldc_w "100"
L474:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L477:   aload 4
L479:   iconst_3
L480:   aaload
L481:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L484:   areturn

        .stack same
L485:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L488:   areturn

        .stack same
L489:   aload 6
L491:   ldc "level"
L493:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L496:   ifeq L598
L499:   aload_1
L500:   ldc_w "seasonabilities.admin.token"
L503:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L506:   ifeq L598
L509:   aload 4
L511:   arraylength
L512:   iconst_2
L513:   if_icmpne L518
L516:   aconst_null
L517:   areturn

        .stack same
L518:   aload 4
L520:   arraylength
L521:   iconst_3
L522:   if_icmpne L570
L525:   aload_0
L526:   invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L529:   invokevirtual Method com/season/abilities/clazz/ClassRegistry all ()Ljava/util/Collection;
L532:   invokeinterface InterfaceMethod java/util/Collection stream ()Ljava/util/stream/Stream; 1
L537:   invokedynamic [_1043]
L542:   invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L547:   invokedynamic [_987]
L552:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L557:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L562:   aload 4
L564:   iconst_2
L565:   aaload
L566:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L569:   areturn

        .stack same
L570:   aload 4
L572:   arraylength
L573:   iconst_4
L574:   if_icmpne L594
L577:   ldc_w "1"
L580:   ldc_w "2"
L583:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L586:   aload 4
L588:   iconst_3
L589:   aaload
L590:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L593:   areturn

        .stack same
L594:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L597:   areturn

        .stack same
L598:   aload 6
L600:   ldc "roll"
L602:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L605:   ifeq L770
L608:   aload 4
L610:   arraylength
L611:   iconst_2
L612:   if_icmpne L651
L615:   aload_1
L616:   ldc_w "seasonabilities.admin.roll"
L619:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L622:   ifeq L637
L625:   ldc_w "give"
L628:   ldc_w "odds"
L631:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L634:   goto L643

        .stack same
L637:   ldc_w "odds"
L640:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;

        .stack stack_1 Object java/util/List
L643:   aload 4
L645:   iconst_1
L646:   aaload
L647:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L650:   areturn

        .stack same
L651:   aload 4
L653:   arraylength
L654:   iconst_3
L655:   if_icmpne L726
L658:   aload 4
L660:   iconst_1
L661:   aaload
L662:   ldc_w "give"
L665:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L668:   ifeq L726
L671:   aload_1
L672:   ldc_w "seasonabilities.admin.roll"
L675:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L678:   ifeq L726
L681:   new java/util/ArrayList
L684:   dup
L685:   invokespecial Method java/util/ArrayList <init> ()V
L688:   astore 7
L690:   aload 7
L692:   ldc_w "all"
L695:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L700:   pop
L701:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L704:   aload 7
L706:   invokedynamic [_1056]
L711:   invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L716:   aload 7
L718:   aload 4
L720:   iconst_2
L721:   aaload
L722:   invokestatic Method com/season/abilities/clazz/ClassCommand filter (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
L725:   areturn

        .stack same_extended
L726:   aload 4
L728:   arraylength
L729:   iconst_4
L730:   if_icmpne L766
L733:   aload 4
L735:   iconst_1
L736:   aaload
L737:   ldc_w "give"
L740:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L743:   ifeq L766
L746:   ldc_w "1"
L749:   ldc_w "2"
L752:   ldc_w "5"
L755:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L758:   aload 4
L760:   iconst_3
L761:   aaload
L762:   invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L765:   areturn

        .stack same
L766:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L769:   areturn

        .stack same
L770:   aload 6
L772:   ldc "unlock"
L774:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L777:   ifne L790
L780:   aload 6
L782:   ldc "lock"
L784:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L787:   ifeq L865

        .stack same
L790:   aload_1
L791:   ldc_w "seasonabilities.admin.unlock"
L794:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L797:   ifeq L865
L800:   aload 4
L802:   arraylength
L803:   iconst_2
L804:   if_icmpne L809
L807:   aconst_null
L808:   areturn

        .stack same
L809:   aload 4
L811:   arraylength
L812:   iconst_3
L813:   if_icmpne L861
L816:   aload_0
L817:   invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L820:   invokevirtual Method com/season/abilities/clazz/ClassRegistry all ()Ljava/util/Collection;
L823:   invokeinterface InterfaceMethod java/util/Collection stream ()Ljava/util/stream/Stream; 1
L828:   invokedynamic [_1057]
L833:   invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L838:   invokedynamic [_987]
L843:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L848:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L853:   aload 4
L855:   iconst_2
L856:   aaload
L857:   invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L860:   areturn

        .stack same
L861:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L864:   areturn

        .stack same
L865:   aload 6
L867:   ldc "bypass"
L869:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L872:   ifeq L954
L875:   aload_1
L876:   ldc_w "seasonabilities.admin.bypass"
L879:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L882:   ifeq L954
L885:   aload 4
L887:   arraylength
L888:   iconst_2
L889:   if_icmpne L926
L892:   new java/util/ArrayList
L895:   dup
L896:   invokespecial Method java/util/ArrayList <init> ()V
L899:   astore 7
L901:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L904:   aload 7
L906:   invokedynamic [_1058]
L911:   invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L916:   aload 7
L918:   aload 4
L920:   iconst_1
L921:   aaload
L922:   invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L925:   areturn

        .stack same
L926:   aload 4
L928:   arraylength
L929:   iconst_3
L930:   if_icmpne L950
L933:   ldc_w "on"
L936:   ldc_w "off"
L939:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L942:   aload 4
L944:   iconst_2
L945:   aaload
L946:   invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L949:   areturn

        .stack same
L950:   invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L953:   areturn

        .stack same
L954:   aload 6
L956:   ldc "webwalker"
L958:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L961:   ifeq L1100
L964:   aload_1
L965:   ldc_w "seasonabilities.admin.effect"
L968:   invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L971:   ifeq L1100
L974:   aload 4
L976:   arraylength
L977:   iconst_2
L978:   if_icmpne L1026
L981:   new java/util/ArrayList
L984:   dup
L985:   invokespecial Method java/util/ArrayList <init> ()V
L988:   astore 7
L990:   aload 7
L992:   ldc_w "all"
L995:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L1000:  pop
L1001:  invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L1004:  aload 7
L1006:  invokedynamic [_1061]
L1011:  invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L1016:  aload 7
L1018:  aload 4
L1020:  iconst_1
L1021:  aaload
L1022:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1025:  areturn

        .stack same_extended
L1026:  aload 4
L1028:  arraylength
L1029:  iconst_3
L1030:  if_icmpne L1056
L1033:  ldc_w "1"
L1036:  ldc_w "2"
L1039:  ldc_w "3"
L1042:  ldc_w "clear"
L1045:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1048:  aload 4
L1050:  iconst_2
L1051:  aaload
L1052:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1055:  areturn

        .stack same
L1056:  aload 4
L1058:  arraylength
L1059:  iconst_4
L1060:  if_icmpne L1096
L1063:  aload 4
L1065:  iconst_2
L1066:  aaload
L1067:  ldc_w "clear"
L1070:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L1073:  ifne L1096
L1076:  ldc_w "30"
L1079:  ldc_w "60"
L1082:  ldc_w "300"
L1085:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1088:  aload 4
L1090:  iconst_3
L1091:  aaload
L1092:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1095:  areturn

        .stack same
L1096:  invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L1099:  areturn

        .stack same
L1100:  aload 4
L1102:  arraylength
L1103:  iconst_2
L1104:  if_icmpne L1591
L1107:  aload 6
L1109:  astore 7
L1111:  iconst_m1
L1112:  istore 8
L1114:  aload 7
L1116:  invokevirtual Method java/lang/String hashCode ()I
L1119:  lookupswitch
            -906021636 : L1200
            3237038 : L1216
            3347807 : L1264
            3649607 : L1313
            97618667 : L1248
            108404047 : L1232
            110541305 : L1280
            767111145 : L1296
            1491195333 : L1330
            default : L1344

        .stack append Object java/lang/String Integer
L1200:  aload 7
L1202:  ldc "select"
L1204:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1207:  ifeq L1344
L1210:  iconst_0
L1211:  istore 8
L1213:  goto L1344

        .stack same
L1216:  aload 7
L1218:  ldc "info"
L1220:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1223:  ifeq L1344
L1226:  iconst_1
L1227:  istore 8
L1229:  goto L1344

        .stack same
L1232:  aload 7
L1234:  ldc "reset"
L1236:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1239:  ifeq L1344
L1242:  iconst_2
L1243:  istore 8
L1245:  goto L1344

        .stack same
L1248:  aload 7
L1250:  ldc "force"
L1252:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1255:  ifeq L1344
L1258:  iconst_3
L1259:  istore 8
L1261:  goto L1344

        .stack same
L1264:  aload 7
L1266:  ldc "menu"
L1268:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1271:  ifeq L1344
L1274:  iconst_4
L1275:  istore 8
L1277:  goto L1344

        .stack same
L1280:  aload 7
L1282:  ldc "token"
L1284:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1287:  ifeq L1344
L1290:  iconst_5
L1291:  istore 8
L1293:  goto L1344

        .stack same
L1296:  aload 7
L1298:  ldc "extratoken"
L1300:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1303:  ifeq L1344
L1306:  bipush 6
L1308:  istore 8
L1310:  goto L1344

        .stack same
L1313:  aload 7
L1315:  ldc "wipe"
L1317:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1320:  ifeq L1344
L1323:  bipush 7
L1325:  istore 8
L1327:  goto L1344

        .stack same
L1330:  aload 7
L1332:  ldc "setseason"
L1334:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1337:  ifeq L1344
L1340:  bipush 8
L1342:  istore 8

        .stack same
L1344:  iload 8
L1346:  tableswitch 0
            L1396
            L1406
            L1424
            L1424
            L1446
            L1446
            L1446
            L1524
            L1554
            default : L1587

        .stack same
L1396:  aload 5
L1398:  aload 4
L1400:  iconst_1
L1401:  aaload
L1402:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1405:  areturn

        .stack same
L1406:  aload_1
L1407:  ldc_w "seasonabilities.admin.info"
L1410:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L1413:  ifeq L1420
L1416:  aconst_null
L1417:  goto L1423

        .stack same
L1420:  invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;

        .stack stack_1 Object java/util/List
L1423:  areturn

        .stack same
L1424:  aload_1
L1425:  aload 6
L1427:  invokedynamic [_1073]
L1432:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L1435:  ifeq L1442
L1438:  aconst_null
L1439:  goto L1445

        .stack same
L1442:  invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;

        .stack stack_1 Object java/util/List
L1445:  areturn

        .stack same
L1446:  aload_1
L1447:  aload 6
L1449:  ldc "extratoken"
L1451:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1454:  ifeq L1462
L1457:  ldc "token"
L1459:  goto L1464

        .stack stack_1 Object org/bukkit/command/CommandSender
L1462:  aload 6

        .stack full
            locals Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/CommandSender Object org/bukkit/command/Command Object java/lang/String Object [Ljava/lang/String; Object java/util/List Object java/lang/String Object java/lang/String Integer
            stack Object org/bukkit/command/CommandSender Object java/lang/String
        .end stack
L1464:  invokedynamic [_1073]
L1469:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L1472:  ifne L1479
L1475:  invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L1478:  areturn

        .stack same
L1479:  new java/util/ArrayList
L1482:  dup
L1483:  invokespecial Method java/util/ArrayList <init> ()V
L1486:  astore 9
L1488:  aload 9
L1490:  ldc_w "all"
L1493:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L1498:  pop
L1499:  invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L1502:  aload 9
L1504:  invokedynamic [_1074]
L1509:  invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L1514:  aload 9
L1516:  aload 4
L1518:  iconst_1
L1519:  aaload
L1520:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1523:  areturn

        .stack same
L1524:  aload_1
L1525:  ldc_w "seasonabilities.admin.wipe"
L1528:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L1531:  ifeq L1550
L1534:  ldc_w "all"
L1537:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L1540:  aload 4
L1542:  iconst_1
L1543:  aaload
L1544:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1547:  goto L1553

        .stack same
L1550:  invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;

        .stack stack_1 Object java/util/List
L1553:  areturn

        .stack same
L1554:  aload_1
L1555:  ldc_w "seasonabilities.admin.setseason"
L1558:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L1561:  ifeq L1583
L1564:  ldc_w "season-2"
L1567:  ldc_w "season-3"
L1570:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1573:  aload 4
L1575:  iconst_1
L1576:  aaload
L1577:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1580:  goto L1586

        .stack same
L1583:  invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;

        .stack stack_1 Object java/util/List
L1586:  areturn

        .stack same
L1587:  invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L1590:  areturn

        .stack chop 2
L1591:  aload 4
L1593:  arraylength
L1594:  iconst_3
L1595:  if_icmpne L1737
L1598:  aload 6
L1600:  ldc "token"
L1602:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1605:  ifne L1618
L1608:  aload 6
L1610:  ldc "extratoken"
L1612:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1615:  ifeq L1648

        .stack same
L1618:  aload_1
L1619:  ldc_w "seasonabilities.admin.token"
L1622:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L1625:  ifeq L1648
L1628:  ldc_w "1"
L1631:  ldc_w "5"
L1634:  ldc_w "10"
L1637:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1640:  aload 4
L1642:  iconst_2
L1643:  aaload
L1644:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1647:  areturn

        .stack same
L1648:  aload 6
L1650:  ldc "force"
L1652:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1655:  ifeq L1703
L1658:  aload_1
L1659:  ldc_w "seasonabilities.admin.force"
L1662:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L1665:  ifeq L1703
L1668:  aload_0
L1669:  invokevirtual Method com/season/abilities/clazz/ClassCommand registry ()Lcom/season/abilities/clazz/ClassRegistry;
L1672:  invokevirtual Method com/season/abilities/clazz/ClassRegistry all ()Ljava/util/Collection;
L1675:  invokeinterface InterfaceMethod java/util/Collection stream ()Ljava/util/stream/Stream; 1
L1680:  invokedynamic [_987]
L1685:  invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L1690:  invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L1695:  aload 4
L1697:  iconst_2
L1698:  aaload
L1699:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1702:  areturn

        .stack same
L1703:  aload 6
L1705:  ldc "wipe"
L1707:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1710:  ifeq L1737
L1713:  aload_1
L1714:  ldc_w "seasonabilities.admin.wipe"
L1717:  invokestatic Method com/season/abilities/clazz/ClassCommand hasAdmin [_229]
L1720:  ifeq L1737
L1723:  ldc_w "noroll"
L1726:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L1729:  aload 4
L1731:  iconst_2
L1732:  aaload
L1733:  invokestatic Method com/season/abilities/clazz/ClassCommand filter [_1008]
L1736:  areturn

        .stack same
L1737:  invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L1740:  areturn
L1741:  
        .linenumbertable
            L0 845
            L29 846
            L36 847
            L47 848
            L57 849
            L67 850
            L77 851
            L213 855
            L223 857
            L235 858
            L268 859
            L274 860
            L285 861
            L315 862
            L345 863
            L358 861
            L359 865
            L379 866
            L386 867
            L395 868
            L406 869
            L421 870
            L431 872
            L438 873
            L458 875
            L465 876
            L485 878
            L489 880
            L509 881
            L516 882
            L518 884
            L525 885
            L570 887
            L577 888
            L594 890
            L598 892
            L608 893
            L615 894
            L651 896
            L681 897
            L690 898
            L701 899
            L716 900
            L726 902
            L746 903
            L766 905
            L770 907
            L800 908
            L807 909
            L809 911
            L816 912
            L861 914
            L865 916
            L885 917
            L892 918
            L901 919
            L916 920
            L926 922
            L933 923
            L950 925
            L954 927
            L974 928
            L981 929
            L990 930
            L1001 931
            L1016 932
            L1026 934
            L1033 935
            L1056 937
            L1076 938
            L1096 940
            L1100 942
            L1107 943
            L1396 945
            L1406 948
            L1424 951
            L1446 954
            L1475 955
            L1479 957
            L1488 958
            L1499 959
            L1514 960
            L1524 963
            L1534 964
            L1553 963
            L1554 967
            L1564 968
            L1586 967
            L1587 971
            L1591 975
            L1598 976
            L1628 977
            L1648 979
            L1668 980
            L1703 982
            L1723 983
            L1737 986
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/command/CommandSender;Lorg/bukkit/command/Command;Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List<Ljava/lang/String;>;
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end runtime
    .runtime invisible paramannotations
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
    .end runtime
.end method

.method private static filter : [_1008]
    .code stack 2 locals 3
L0:     aload_1
L1:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L4:     invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L7:     astore_2
L8:     aload_0
L9:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L14:    aload_2
L15:    invokedynamic [_1081]
L20:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L25:    invokestatic Method java/util/stream/Collectors toList ()Ljava/util/stream/Collector;
L28:    invokeinterface InterfaceMethod java/util/stream/Stream collect (Ljava/util/stream/Collector;)Ljava/lang/Object; 2
L33:    checkcast java/util/List
L36:    areturn
L37:    
        .linenumbertable
            L0 990
            L8 991
            L20 992
            L25 993
            L36 991
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Ljava/lang/String;>;Ljava/lang/String;)Ljava/util/List<Ljava/lang/String;>;
.end method

.method private static synthetic lambda$filter$7 : (Ljava/lang/String;Ljava/lang/String;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L4:     invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L7:     aload_0
L8:     invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L11:    ireturn
L12:    
        .linenumbertable
            L0 992
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$onTabComplete$6 : (Ljava/util/List;Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L7:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L12:    pop
L13:    return
L14:    
        .linenumbertable
            L0 959
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$onTabComplete$5 : (Ljava/util/List;Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L7:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L12:    pop
L13:    return
L14:    
        .linenumbertable
            L0 931
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$onTabComplete$4 : (Ljava/util/List;Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L7:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L12:    pop
L13:    return
L14:    
        .linenumbertable
            L0 919
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$onTabComplete$3 : (Ljava/util/List;Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L7:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L12:    pop
L13:    return
L14:    
        .linenumbertable
            L0 899
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$onTabComplete$2 : (Ljava/util/List;Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L7:     invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L12:    pop
L13:    return
L14:    
        .linenumbertable
            L0 869
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$handleWebwalker$1 : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/ClassCommand webwalker Lcom/season/abilities/effect/WebwalkerService;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    invokevirtual Method com/season/abilities/effect/WebwalkerService clearTimed (Ljava/util/UUID;)V
L13:    return
L14:    
        .linenumbertable
            L0 691
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$handleRoll$0 : [_56]
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokedynamic [_1100]
L7:     invokestatic Method com/season/abilities/clazz/ClassCommand send [_56]
L10:    return
L11:    
        .linenumbertable
            L0 400
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 4 locals 0
L0:     bipush 27
L2:     anewarray java/lang/String
L5:     dup
L6:     iconst_0
L7:     ldc "info"
L9:     aastore
L10:    dup
L11:    iconst_1
L12:    ldc "select"
L14:    aastore
L15:    dup
L16:    iconst_2
L17:    ldc "reset"
L19:    aastore
L20:    dup
L21:    iconst_3
L22:    ldc "force"
L24:    aastore
L25:    dup
L26:    iconst_4
L27:    ldc "list"
L29:    aastore
L30:    dup
L31:    iconst_5
L32:    ldc "stats"
L34:    aastore
L35:    dup
L36:    bipush 6
L38:    ldc "refresh"
L40:    aastore
L41:    dup
L42:    bipush 7
L44:    ldc "reload"
L46:    aastore
L47:    dup
L48:    bipush 8
L50:    ldc "setseason"
L52:    aastore
L53:    dup
L54:    bipush 9
L56:    ldc "wipe"
L58:    aastore
L59:    dup
L60:    bipush 10
L62:    ldc "wipeall"
L64:    aastore
L65:    dup
L66:    bipush 11
L68:    ldc "clearall"
L70:    aastore
L71:    dup
L72:    bipush 12
L74:    ldc "menu"
L76:    aastore
L77:    dup
L78:    bipush 13
L80:    ldc "gui"
L82:    aastore
L83:    dup
L84:    bipush 14
L86:    ldc "token"
L88:    aastore
L89:    dup
L90:    bipush 15
L92:    ldc "create"
L94:    aastore
L95:    dup
L96:    bipush 16
L98:    ldc "edit"
L100:   aastore
L101:   dup
L102:   bipush 17
L104:   ldc "delete"
L106:   aastore
L107:   dup
L108:   bipush 18
L110:   ldc "webwalker"
L112:   aastore
L113:   dup
L114:   bipush 19
L116:   ldc "bypass"
L118:   aastore
L119:   dup
L120:   bipush 20
L122:   ldc "extratoken"
L124:   aastore
L125:   dup
L126:   bipush 21
L128:   ldc "roll"
L130:   aastore
L131:   dup
L132:   bipush 22
L134:   ldc "unlock"
L136:   aastore
L137:   dup
L138:   bipush 23
L140:   ldc "lock"
L142:   aastore
L143:   dup
L144:   bipush 24
L146:   ldc "upgradetoken"
L148:   aastore
L149:   dup
L150:   bipush 25
L152:   ldc "level"
L154:   aastore
L155:   dup
L156:   bipush 26
L158:   ldc "help"
L160:   aastore
L161:   invokestatic InterfaceMethod java/util/List of ([Ljava/lang/Object;)Ljava/util/List;
L164:   putstatic Field com/season/abilities/clazz/ClassCommand SUBCOMMANDS Ljava/util/List;
L167:   return
L168:   
        .linenumbertable
            L0 43
        .end linenumbertable
    .end code
.end method
.sourcefile "ClassCommand.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_56] = Utf8 (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)V
.const [_170] = Utf8 (Lorg/bukkit/command/CommandSender;Ljava/lang/String;[Ljava/lang/String;)Z
.const [_229] = Utf8 (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
.const [_243] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<red>Unknown class or subcommand. Try <white>/\u0001 help</white>." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_282] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<\u0001>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_286] = Utf8 (Lorg/bukkit/command/CommandSender;Ljava/lang/String;Ljava/lang/String;)V
.const [_339] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<green>Reset the class of <white>\u0001</white>." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_365] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<green>Set <white>\u0001</white> to \u0001<green>\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_380] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1152] MethodType (Lnet/kyori/adventure/text/Component;)V : accept (Lorg/bukkit/command/CommandSender;)Ljava/util/function/Consumer;
.const [_442] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<green>Config reloaded <gray>(\u0001 classes, \u0001 enabled)." : makeConcatWithConstants (II)Ljava/lang/String;
.const [_453] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<gray>Current season: <white>\u0001</white> <dark_gray>(\u0001)" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_494] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<green>Season set to <white>\u0001</white> <gray>(\u0001)<green>. Everyone picks again." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_508] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<white>/\u0001 wipe all <dark_gray>\u2014</dark_gray> <gray>reset everyone; online players pick again now" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_509] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<white>/\u0001 wipe all noroll <dark_gray>\u2014</dark_gray> <gray>reset everyone; nobody picks until they rejoin" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_514] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<green>Reset the class of every player <gray>(\u0001 saved, \u0001 online)<green>." : makeConcatWithConstants (II)Ljava/lang/String;
.const [_543] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "<green>Opened the class menu for <white>\u0001</white> player(s) without a class." : makeConcatWithConstants (I)Ljava/lang/String;
.const [_554] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1171] MethodType (Ljava/lang/String;)V : accept (Lorg/bukkit/command/CommandSender;)Ljava/util/function/Consumer;
.const [_607] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&aGave &f\u0001&a Special Class Roll(s) to &f\u0001&a." : makeConcatWithConstants (ILjava/lang/String;)Ljava/lang/String;
.const [_612] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "\u0001 <player> <class>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_625] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "\u0001\u0001\u0001 for &f\u0001\u0001 this season." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_676] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&aGave &f\u0001&a Extra Class Token(s) to &f\u0001&a." : makeConcatWithConstants (ILjava/lang/String;)Ljava/lang/String;
.const [_718] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "\u0001%" : makeConcatWithConstants (I)Ljava/lang/String;
.const [_719] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "\u0001\u2013\u0001%" : makeConcatWithConstants (II)Ljava/lang/String;
.const [_720] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&aGave &f\u0001&a Class Upgrade Token(s) &8(\u0001)&a to &f\u0001&a." : makeConcatWithConstants (ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_728] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&c\u0001 has no Level II (add an 'upgrade' section in config)." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_744] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&aSet \u0001&a to &fLevel \u0001&a for &f\u0001&a." : makeConcatWithConstants (Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
.const [_768] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "\u0001 players" : makeConcatWithConstants (I)Ljava/lang/String;
.const [_769] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "<green>Gave <white>\u0001</white> reset token(s) to <white>\u0001</white>." : makeConcatWithConstants (ILjava/lang/String;)Ljava/lang/String;
.const [_783] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1197] MethodType (Lorg/bukkit/entity/Player;)V : accept (Lcom/season/abilities/clazz/ClassCommand;)Ljava/util/function/Consumer;
.const [_786] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&aRemoved timed \u0001 from &f\u0001&a." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_801] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "\u0001 \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_806] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "\u0001s" : makeConcatWithConstants (I)Ljava/lang/String;
.const [_810] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String " for \u0001s" : makeConcatWithConstants (I)Ljava/lang/String;
.const [_811] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&aGave &f\u0001 \u0001&a\u0001 to &f\u0001&a." : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_829] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&8Nobody has bypass. &7Use &f/\u0001 bypass \\<player>&7." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_842] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String " &8- &f\u0001\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_860] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&aBypass ON for &f\u0001&a \u2014 every kill counts and locked classes are open\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_861] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "&eBypass OFF for &f\u0001&e." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_867] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "<gold>Season Classes <dark_gray>\u2014 \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_871] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_875] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "choose \u0001 <dark_gray>(\u0001)" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_879] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_882] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 info" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_885] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 roll odds" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_892] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 create <id> [name]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_895] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 edit <id>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_898] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 delete <id>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_903] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 stats" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_906] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 list" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_909] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 info <player>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_912] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 reset <player>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_915] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 force <player> <class>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_918] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 menu <player|all>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_921] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 token <player|all> [amount]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_924] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 extratoken <player|all> [amount]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_927] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 upgradetoken <player|all> [amount] [chance|min-max]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_930] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 level <player> <class> <1|2>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_933] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 roll give <player|all> [amount]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_936] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 unlock|lock <player> <class>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_939] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 webwalker <player|all> <1-2> [seconds]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_940] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "give the \u0001 effect" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_941] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 bypass [player] [on|off]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_944] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 refresh" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_947] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 reload" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_950] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 setseason <id> [name]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_953] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "/\u0001 wipe all [noroll]" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_960] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "<white>\u0001 <dark_gray>\u2014</dark_gray> <gray>\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_961] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "<gray>Usage: <white>/\u0001 \u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_966] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "<red>Unknown class. Available: <white>\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_987] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_1282] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_1008] = Utf8 (Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
.const [_1021] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1285] MethodType (Lorg/bukkit/entity/Player;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_1043] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1289] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test ()Ljava/util/function/Predicate;
.const [_1056] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1292] MethodType (Lorg/bukkit/entity/Player;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_1057] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1295] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Z : test ()Ljava/util/function/Predicate;
.const [_1058] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1299] MethodType (Lorg/bukkit/entity/Player;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_1061] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_1302] MethodType (Lorg/bukkit/entity/Player;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_1073] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String "seasonabilities.admin.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_1074] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1328] MethodType (Ljava/lang/Object;)V [_1307] MethodType (Lorg/bukkit/entity/Player;)V : accept (Ljava/util/List;)Ljava/util/function/Consumer;
.const [_1081] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1328] MethodType (Ljava/lang/Object;)Z [_1310] MethodType (Ljava/lang/String;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_1100] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1321] String " \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_1107] = Utf8 (Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/ResetToken;Lcom/season/abilities/clazz/ClassEditor;Lcom/season/abilities/effect/WebwalkerService;Lcom/season/abilities/ability/BypassService;Lcom/season/abilities/menu/ExtraToken;Lcom/season/abilities/roll/ClassRoll;Lcom/season/abilities/roll/RollMenu;)V
.const [_1152] = MethodHandle invokeInterface InterfaceMethod net/kyori/adventure/audience/Audience sendMessage (Lnet/kyori/adventure/text/Component;)V
.const [_1171] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassCommand lambda$handleRoll$0 [_56]
.const [_1197] = MethodHandle invokeVirtual Method com/season/abilities/clazz/ClassCommand lambda$handleWebwalker$1 (Lorg/bukkit/entity/Player;)V
.const [_1282] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
.const [_1285] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassCommand lambda$onTabComplete$2 (Ljava/util/List;Lorg/bukkit/entity/Player;)V
.const [_1289] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass isUpgradable ()Z
.const [_1292] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassCommand lambda$onTabComplete$3 (Ljava/util/List;Lorg/bukkit/entity/Player;)V
.const [_1295] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass isSpecial ()Z
.const [_1299] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassCommand lambda$onTabComplete$4 (Ljava/util/List;Lorg/bukkit/entity/Player;)V
.const [_1302] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassCommand lambda$onTabComplete$5 (Ljava/util/List;Lorg/bukkit/entity/Player;)V
.const [_1307] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassCommand lambda$onTabComplete$6 (Ljava/util/List;Lorg/bukkit/entity/Player;)V
.const [_1310] = MethodHandle invokeStatic Method com/season/abilities/clazz/ClassCommand lambda$filter$7 (Ljava/lang/String;Ljava/lang/String;)Z
.const [_1321] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;
.const [_1328] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;
.end class
