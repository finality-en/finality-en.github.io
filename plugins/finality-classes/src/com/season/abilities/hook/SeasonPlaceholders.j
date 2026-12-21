.version 65 0
.class public final super com/season/abilities/hook/SeasonPlaceholders
.super me/clip/placeholderapi/expansion/PlaceholderExpansion
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     invokespecial Method me/clip/placeholderapi/expansion/PlaceholderExpansion <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/hook/SeasonPlaceholders plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     return
L10:    
        .linenumbertable
            L0 36
            L4 37
            L9 38
        .end linenumbertable
    .end code
.end method

.method public getIdentifier : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     ldc "seasonabilities"
L2:     areturn
L3:     
        .linenumbertable
            L0 42
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end runtime
.end method

.method public getAuthor : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     ldc "Season"
L2:     areturn
L3:     
        .linenumbertable
            L0 47
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end runtime
.end method

.method public getVersion : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/SeasonPlaceholders plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDescription ()Lorg/bukkit/plugin/PluginDescriptionFile;
L7:     invokevirtual Method org/bukkit/plugin/PluginDescriptionFile getVersion ()Ljava/lang/String;
L10:    areturn
L11:    
        .linenumbertable
            L0 53
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end runtime
.end method

.method public persist : ()Z
    .code stack 1 locals 1
L0:     iconst_1
L1:     ireturn
L2:     
        .linenumbertable
            L0 58
        .end linenumbertable
    .end code
.end method

.method public onRequest : (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
    .code stack 4 locals 12
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/SeasonPlaceholders plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getClassManager ()Lcom/season/abilities/clazz/ClassManager;
L7:     astore_3
L8:     aload_3
L9:     ifnonnull L14
L12:    aconst_null
L13:    areturn

        .stack append Object com/season/abilities/clazz/ClassManager
L14:    aload_2
L15:    invokevirtual Method java/lang/String toLowerCase ()Ljava/lang/String;
L18:    astore 4
L20:    aload 4
L22:    astore 5
L24:    iconst_m1
L25:    istore 6
L27:    aload 5
L29:    invokevirtual Method java/lang/String hashCode ()I
L32:    lookupswitch
            -2008465223 : L212
            -1833928446 : L346
            -1548662269 : L164
            -906335517 : L180
            114586 : L148
            53036923 : L312
            94742904 : L295
            109532725 : L261
            110549828 : L196
            692434242 : L329
            853620523 : L228
            853620774 : L278
            1191572123 : L244
            default : L360

        .stack append Object java/lang/String Object java/lang/String Integer
L148:   aload 5
L150:   ldc "tag"
L152:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L155:   ifeq L360
L158:   iconst_0
L159:   istore 6
L161:   goto L360

        .stack same
L164:   aload 5
L166:   ldc "tag_raw"
L168:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L171:   ifeq L360
L174:   iconst_1
L175:   istore 6
L177:   goto L360

        .stack same
L180:   aload 5
L182:   ldc "season"
L184:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L187:   ifeq L360
L190:   iconst_2
L191:   istore 6
L193:   goto L360

        .stack same
L196:   aload 5
L198:   ldc "total"
L200:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L203:   ifeq L360
L206:   iconst_3
L207:   istore 6
L209:   goto L360

        .stack same
L212:   aload 5
L214:   ldc "special"
L216:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L219:   ifeq L360
L222:   iconst_4
L223:   istore 6
L225:   goto L360

        .stack same
L228:   aload 5
L230:   ldc "class_2"
L232:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L235:   ifeq L360
L238:   iconst_5
L239:   istore 6
L241:   goto L360

        .stack same
L244:   aload 5
L246:   ldc "selected"
L248:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L251:   ifeq L360
L254:   bipush 6
L256:   istore 6
L258:   goto L360

        .stack same
L261:   aload 5
L263:   ldc "slots"
L265:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L268:   ifeq L360
L271:   bipush 7
L273:   istore 6
L275:   goto L360

        .stack same
L278:   aload 5
L280:   ldc "classes"
L282:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L285:   ifeq L360
L288:   bipush 8
L290:   istore 6
L292:   goto L360

        .stack same
L295:   aload 5
L297:   ldc "class"
L299:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L302:   ifeq L360
L305:   bipush 9
L307:   istore 6
L309:   goto L360

        .stack same
L312:   aload 5
L314:   ldc "class_colored"
L316:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L319:   ifeq L360
L322:   bipush 10
L324:   istore 6
L326:   goto L360

        .stack same
L329:   aload 5
L331:   ldc "class_id"
L333:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L336:   ifeq L360
L339:   bipush 11
L341:   istore 6
L343:   goto L360

        .stack same
L346:   aload 5
L348:   ldc "effects"
L350:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L353:   ifeq L360
L356:   bipush 12
L358:   istore 6

        .stack same
L360:   iload 6
L362:   tableswitch 0
            L428
            L464
            L500
            L505
            L518
            L554
            L606
            L629
            L652
            L697
            L697
            L697
            L697
            default : L948

        .stack same_extended
L428:   aload_1
L429:   ifnull L442
L432:   aload_0
L433:   getfield Field com/season/abilities/hook/SeasonPlaceholders plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L436:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L439:   ifnonnull L447

        .stack same
L442:   ldc ""
L444:   goto L463

        .stack same
L447:   aload_0
L448:   getfield Field com/season/abilities/hook/SeasonPlaceholders plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L451:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L454:   aload_1
L455:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L460:   invokevirtual Method com/season/abilities/hook/Nametags legacyTag (Ljava/util/UUID;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L463:   areturn

        .stack same
L464:   aload_1
L465:   ifnull L478
L468:   aload_0
L469:   getfield Field com/season/abilities/hook/SeasonPlaceholders plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L472:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L475:   ifnonnull L483

        .stack same
L478:   ldc ""
L480:   goto L499

        .stack same
L483:   aload_0
L484:   getfield Field com/season/abilities/hook/SeasonPlaceholders plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L487:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getNametags ()Lcom/season/abilities/hook/Nametags;
L490:   aload_1
L491:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L496:   invokevirtual Method com/season/abilities/hook/Nametags tag (Ljava/util/UUID;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L499:   areturn

        .stack same
L500:   aload_3
L501:   invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonName ()Ljava/lang/String;
L504:   areturn

        .stack same
L505:   aload_3
L506:   invokevirtual Method com/season/abilities/clazz/ClassManager playersWithAnyClass ()Ljava/util/List;
L509:   invokeinterface InterfaceMethod java/util/List size ()I 1
L514:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L517:   areturn

        .stack same
L518:   aload_1
L519:   ifnonnull L527
L522:   ldc "None"
L524:   goto L553

        .stack same
L527:   aload_3
L528:   aload_1
L529:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L534:   invokevirtual Method com/season/abilities/clazz/ClassManager getSpecial (Ljava/util/UUID;)Ljava/util/Optional;
L537:   invokedynamic [_116]
L542:   invokevirtual Method java/util/Optional map (Ljava/util/function/Function;)Ljava/util/Optional;
L545:   ldc "None"
L547:   invokevirtual Method java/util/Optional orElse (Ljava/lang/Object;)Ljava/lang/Object;
L550:   checkcast java/lang/String

        .stack stack_1 Object java/lang/String
L553:   areturn

        .stack same
L554:   aload_1
L555:   ifnonnull L563
L558:   ldc "None"
L560:   goto L605

        .stack same
L563:   aload_3
L564:   aload_1
L565:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L570:   invokevirtual Method com/season/abilities/clazz/ClassManager getDefaults (Ljava/util/UUID;)Ljava/util/List;
L573:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L578:   lconst_1
L579:   invokeinterface InterfaceMethod java/util/stream/Stream skip (J)Ljava/util/stream/Stream; 3
L584:   invokeinterface InterfaceMethod java/util/stream/Stream findFirst ()Ljava/util/Optional; 1
L589:   invokedynamic [_116]
L594:   invokevirtual Method java/util/Optional map (Ljava/util/function/Function;)Ljava/util/Optional;
L597:   ldc "None"
L599:   invokevirtual Method java/util/Optional orElse (Ljava/lang/Object;)Ljava/lang/Object;
L602:   checkcast java/lang/String

        .stack stack_1 Object java/lang/String
L605:   areturn

        .stack same
L606:   aload_1
L607:   ifnonnull L615
L610:   ldc "0"
L612:   goto L628

        .stack same
L615:   aload_3
L616:   aload_1
L617:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L622:   invokevirtual Method com/season/abilities/clazz/ClassManager selectedCount (Ljava/util/UUID;)I
L625:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L628:   areturn

        .stack same
L629:   aload_1
L630:   ifnonnull L638
L633:   ldc "0"
L635:   goto L651

        .stack same
L638:   aload_3
L639:   aload_1
L640:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L645:   invokevirtual Method com/season/abilities/clazz/ClassManager totalSlots (Ljava/util/UUID;)I
L648:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L651:   areturn

        .stack same
L652:   aload_1
L653:   ifnonnull L661
L656:   ldc "None"
L658:   goto L696

        .stack same
L661:   ldc ", "
L663:   aload_3
L664:   aload_1
L665:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L670:   invokevirtual Method com/season/abilities/clazz/ClassManager getAllClasses (Ljava/util/UUID;)Ljava/util/List;
L673:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L678:   invokedynamic [_116]
L683:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L688:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L693:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L696:   areturn

        .stack same
L697:   aload_1
L698:   ifnonnull L707
L701:   invokestatic Method java/util/Optional empty ()Ljava/util/Optional;
L704:   goto L717

        .stack same
L707:   aload_3
L708:   aload_1
L709:   invokeinterface InterfaceMethod org/bukkit/OfflinePlayer getUniqueId ()Ljava/util/UUID; 1
L714:   invokevirtual Method com/season/abilities/clazz/ClassManager getClass (Ljava/util/UUID;)Ljava/util/Optional;

        .stack stack_1 Object java/util/Optional
L717:   astore 7
L719:   aload 7
L721:   invokevirtual Method java/util/Optional isEmpty ()Z
L724:   ifeq L760
L727:   aload 4
L729:   ldc "effects"
L731:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L734:   ifeq L742
L737:   ldc "None"
L739:   goto L759

        .stack append Object java/util/Optional
L742:   aload 4
L744:   ldc "class_id"
L746:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L749:   ifeq L757
L752:   ldc ""
L754:   goto L759

        .stack same
L757:   ldc "None"

        .stack stack_1 Object java/lang/String
L759:   areturn

        .stack same
L760:   aload 4
L762:   astore 8
L764:   iconst_m1
L765:   istore 9
L767:   aload 8
L769:   invokevirtual Method java/lang/String hashCode ()I
L772:   lookupswitch
            -1833928446 : L840
            94742904 : L808
            692434242 : L824
            default : L853

        .stack append Object java/lang/String Integer
L808:   aload 8
L810:   ldc "class"
L812:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L815:   ifeq L853
L818:   iconst_0
L819:   istore 9
L821:   goto L853

        .stack same
L824:   aload 8
L826:   ldc "class_id"
L828:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L831:   ifeq L853
L834:   iconst_1
L835:   istore 9
L837:   goto L853

        .stack same
L840:   aload 8
L842:   ldc "effects"
L844:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L847:   ifeq L853
L850:   iconst_2
L851:   istore 9

        .stack same
L853:   iload 9
L855:   tableswitch 0
            L880
            L894
            L908
            default : L922

        .stack same
L880:   aload 7
L882:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L885:   checkcast com/season/abilities/clazz/PlayerClass
L888:   invokevirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
L891:   goto L947

        .stack same
L894:   aload 7
L896:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L899:   checkcast com/season/abilities/clazz/PlayerClass
L902:   invokevirtual Method com/season/abilities/clazz/PlayerClass getId ()Ljava/lang/String;
L905:   goto L947

        .stack same
L908:   aload 7
L910:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L913:   checkcast com/season/abilities/clazz/PlayerClass
L916:   invokevirtual Method com/season/abilities/clazz/PlayerClass getEffectLabel ()Ljava/lang/String;
L919:   goto L947

        .stack same
L922:   invokestatic InterfaceMethod net/kyori/adventure/text/serializer/legacy/LegacyComponentSerializer legacySection ()Lnet/kyori/adventure/text/serializer/legacy/LegacyComponentSerializer;
L925:   aload 7
L927:   invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L930:   checkcast com/season/abilities/clazz/PlayerClass
L933:   invokevirtual Method com/season/abilities/clazz/PlayerClass getColoredName ()Ljava/lang/String;
L936:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L939:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L942:   invokeinterface InterfaceMethod net/kyori/adventure/text/serializer/legacy/LegacyComponentSerializer serialize (Lnet/kyori/adventure/text/Component;)Ljava/lang/String; 2

        .stack full
            locals Object com/season/abilities/hook/SeasonPlaceholders Object org/bukkit/OfflinePlayer Object java/lang/String Object com/season/abilities/clazz/ClassManager Object java/lang/String Object java/lang/String Integer Object java/util/Optional
            stack Object java/lang/String
        .end stack
L947:   areturn

        .stack chop 1
L948:   iconst_3
L949:   anewarray java/lang/String
L952:   dup
L953:   iconst_0
L954:   ldc "players_"
L956:   aastore
L957:   dup
L958:   iconst_1
L959:   ldc "online_"
L961:   aastore
L962:   dup
L963:   iconst_2
L964:   ldc "max_"
L966:   aastore
L967:   astore 5
L969:   aload 5
L971:   arraylength
L972:   istore 6
L974:   iconst_0
L975:   istore 7

        .stack full
            locals Object com/season/abilities/hook/SeasonPlaceholders Object org/bukkit/OfflinePlayer Object java/lang/String Object com/season/abilities/clazz/ClassManager Object java/lang/String Object [Ljava/lang/String; Integer Integer
            stack
        .end stack
L977:   iload 7
L979:   iload 6
L981:   if_icmpge L1201
L984:   aload 5
L986:   iload 7
L988:   aaload
L989:   astore 8
L991:   aload 4
L993:   aload 8
L995:   invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L998:   ifeq L1195
L1001:  aload_3
L1002:  invokevirtual Method com/season/abilities/clazz/ClassManager getRegistry ()Lcom/season/abilities/clazz/ClassRegistry;
L1005:  aload 4
L1007:  aload 8
L1009:  invokevirtual Method java/lang/String length ()I
L1012:  invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L1015:  invokevirtual Method com/season/abilities/clazz/ClassRegistry resolve (Ljava/lang/String;)Ljava/util/Optional;
L1018:  astore 9
L1020:  aload 9
L1022:  invokevirtual Method java/util/Optional isEmpty ()Z
L1025:  ifeq L1031
L1028:  ldc "0"
L1030:  areturn

        .stack append Object java/lang/String Object java/util/Optional
L1031:  aload 8
L1033:  astore 10
L1035:  iconst_m1
L1036:  istore 11
L1038:  aload 10
L1040:  invokevirtual Method java/lang/String hashCode ()I
L1043:  lookupswitch
            -1314122644 : L1084
            1879274733 : L1068
            default : L1097

        .stack append Object java/lang/String Integer
L1068:  aload 10
L1070:  ldc "players_"
L1072:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1075:  ifeq L1097
L1078:  iconst_0
L1079:  istore 11
L1081:  goto L1097

        .stack same
L1084:  aload 10
L1086:  ldc "online_"
L1088:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1091:  ifeq L1097
L1094:  iconst_1
L1095:  istore 11

        .stack same
L1097:  iload 11
L1099:  lookupswitch
            0 : L1124
            1 : L1142
            default : L1160

        .stack same
L1124:  aload_3
L1125:  aload 9
L1127:  invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L1130:  checkcast com/season/abilities/clazz/PlayerClass
L1133:  invokevirtual Method com/season/abilities/clazz/ClassManager count (Lcom/season/abilities/clazz/PlayerClass;)I
L1136:  invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L1139:  goto L1194

        .stack same
L1142:  aload_3
L1143:  aload 9
L1145:  invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L1148:  checkcast com/season/abilities/clazz/PlayerClass
L1151:  invokevirtual Method com/season/abilities/clazz/ClassManager onlineCount (Lcom/season/abilities/clazz/PlayerClass;)I
L1154:  invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L1157:  goto L1194

        .stack same
L1160:  aload 9
L1162:  invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L1165:  checkcast com/season/abilities/clazz/PlayerClass
L1168:  invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L1171:  ifle L1191
L1174:  aload 9
L1176:  invokevirtual Method java/util/Optional get ()Ljava/lang/Object;
L1179:  checkcast com/season/abilities/clazz/PlayerClass
L1182:  invokevirtual Method com/season/abilities/clazz/PlayerClass getMaxPlayers ()I
L1185:  invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L1188:  goto L1194

        .stack same
L1191:  ldc_w "\u221E"

        .stack full
            locals Object com/season/abilities/hook/SeasonPlaceholders Object org/bukkit/OfflinePlayer Object java/lang/String Object com/season/abilities/clazz/ClassManager Object java/lang/String Object [Ljava/lang/String; Integer Integer Object java/lang/String Object java/util/Optional
            stack Object java/lang/String
        .end stack
L1194:  areturn

        .stack chop 2
L1195:  iinc 7 1
L1198:  goto L977

        .stack chop 3
L1201:  aconst_null
L1202:  areturn
L1203:  
        .linenumbertable
            L0 63
            L8 64
            L12 65
            L14 67
            L20 68
            L428 70
            L464 72
            L500 74
            L505 76
            L518 78
            L554 80
            L563 81
            L565 80
            L594 81
            L605 80
            L606 83
            L629 85
            L652 87
            L683 88
            L693 87
            L697 90
            L719 91
            L727 92
            L760 94
            L880 95
            L894 96
            L908 97
            L922 98
            L927 99
            L947 94
            L948 105
            L991 106
            L1001 107
            L1020 108
            L1028 109
            L1031 111
            L1124 112
            L1142 113
            L1160 114
            L1194 111
            L1195 105
            L1201 118
        .end linenumbertable
    .end code
    .runtime invisible annotations
        .annotation Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end runtime
    .runtime invisible paramannotations
        .paramannotation
        .end paramannotation
        .paramannotation
            .annotation Lorg/jetbrains/annotations/NotNull;
            .end annotation
        .end paramannotation
    .end runtime
.end method
.sourcefile "SeasonPlaceholders.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_116] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_279] MethodType (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_279] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass getDisplayName ()Ljava/lang/String;
.end class
