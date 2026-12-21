.version 65 0
.class public final super com/season/abilities/SeasonAbilitiesPlugin
.super org/bukkit/plugin/java/JavaPlugin
.field private static final CONFIG_VERSION I = 24
.field private static final NEW_CLASSES_V7 Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private static final ROLL_UNLOCK_TASK Ljava/lang/String; = "&7Win &fKOTH&7 for a &6Special Class Roll&7."
.field private static final RIGHT_CLICK_LINE Ljava/lang/String; = "&8Right-click for player info"
.field private static final PLAYERS_LINE Ljava/lang/String; = "&8Players: &f{players}{limit} &8(&7{online} online&8)"
.field private static instance Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private dataStore Lcom/season/abilities/storage/PlayerDataStore;
.field private registry Lcom/season/abilities/clazz/ClassRegistry;
.field private classManager Lcom/season/abilities/clazz/ClassManager;
.field private effectService Lcom/season/abilities/ability/ClassEffectService;
.field private final splitConfig Lcom/season/abilities/SplitConfig;
.field private bleed Lcom/season/abilities/ability/BleedService;
.field private upgrades Lcom/season/abilities/upgrade/UpgradeService;
.field private nametags Lcom/season/abilities/hook/Nametags;
.field private worldHideService Lcom/season/abilities/hide/WorldHideService;
.field private classMenu Lcom/season/abilities/menu/ClassMenu;
.field private resetToken Lcom/season/abilities/menu/ResetToken;
.field private extraToken Lcom/season/abilities/menu/ExtraToken;
.field private classRoll Lcom/season/abilities/roll/ClassRoll;
.field private rollMenu Lcom/season/abilities/roll/RollMenu;
.field private webwalker Lcom/season/abilities/effect/WebwalkerService;
.field private abilities Lcom/season/abilities/ability/AbilityService;
.field private bypass Lcom/season/abilities/ability/BypassService;

.method public <init> : ()V
    .code stack 4 locals 1
L0:     aload_0
L1:     invokespecial Method org/bukkit/plugin/java/JavaPlugin <init> ()V
L4:     aload_0
L5:     new com/season/abilities/SplitConfig
L8:     dup
L9:     aload_0
L10:    invokespecial Method com/season/abilities/SplitConfig <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
L13:    putfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L16:    return
L17:    
        .linenumbertable
            L0 44
            L4 61
        .end linenumbertable
    .end code
.end method

.method public getConfig : ()Lorg/bukkit/configuration/file/FileConfiguration;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L4:     invokevirtual Method com/season/abilities/SplitConfig get ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     areturn
L8:     
        .linenumbertable
            L0 67
        .end linenumbertable
    .end code
.end method

.method public reloadConfig : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L4:     invokevirtual Method com/season/abilities/SplitConfig load ()Lorg/bukkit/configuration/file/YamlConfiguration;
L7:     pop
L8:     return
L9:     
        .linenumbertable
            L0 72
            L8 73
        .end linenumbertable
    .end code
.end method

.method public saveConfig : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L4:     invokevirtual Method com/season/abilities/SplitConfig save ()V
L7:     return
L8:     
        .linenumbertable
            L0 77
            L7 78
        .end linenumbertable
    .end code
.end method

.method public saveDefaultConfig : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L4:     invokevirtual Method com/season/abilities/SplitConfig saveDefaults ()V
L7:     return
L8:     
        .linenumbertable
            L0 82
            L7 83
        .end linenumbertable
    .end code
.end method

.method public getNametags : ()Lcom/season/abilities/hook/Nametags;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin nametags Lcom/season/abilities/hook/Nametags;
L4:     areturn
L5:     
        .linenumbertable
            L0 89
        .end linenumbertable
    .end code
.end method

.method public getUpgrades : ()Lcom/season/abilities/upgrade/UpgradeService;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin upgrades Lcom/season/abilities/upgrade/UpgradeService;
L4:     areturn
L5:     
        .linenumbertable
            L0 93
        .end linenumbertable
    .end code
.end method

.method public onEnable : ()V
    .code stack 10 locals 8
L0:     aload_0
L1:     putstatic Field com/season/abilities/SeasonAbilitiesPlugin instance Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     aload_0
L5:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin migrateDataFolder ()V
L8:     aload_0
L9:     getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L12:    invokevirtual Method com/season/abilities/SplitConfig splitLegacy ()V
L15:    aload_0
L16:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveDefaultConfig ()V
L19:    aload_0
L20:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin migrateConfig ()V
L23:    aload_0
L24:    new com/season/abilities/storage/PlayerDataStore
L27:    dup
L28:    aload_0
L29:    invokespecial Method com/season/abilities/storage/PlayerDataStore <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
L32:    putfield Field com/season/abilities/SeasonAbilitiesPlugin dataStore Lcom/season/abilities/storage/PlayerDataStore;
L35:    aload_0
L36:    getfield Field com/season/abilities/SeasonAbilitiesPlugin dataStore Lcom/season/abilities/storage/PlayerDataStore;
L39:    invokevirtual Method com/season/abilities/storage/PlayerDataStore load ()V
L42:    aload_0
L43:    new com/season/abilities/clazz/ClassRegistry
L46:    dup
L47:    aload_0
L48:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L51:    invokespecial Method com/season/abilities/clazz/ClassRegistry <init> (Ljava/util/logging/Logger;)V
L54:    putfield Field com/season/abilities/SeasonAbilitiesPlugin registry Lcom/season/abilities/clazz/ClassRegistry;
L57:    aload_0
L58:    getfield Field com/season/abilities/SeasonAbilitiesPlugin registry Lcom/season/abilities/clazz/ClassRegistry;
L61:    aload_0
L62:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L65:    ldc "classes"
L67:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L70:    invokevirtual Method com/season/abilities/clazz/ClassRegistry load (Lorg/bukkit/configuration/ConfigurationSection;)V
L73:    aload_0
L74:    new com/season/abilities/clazz/ClassManager
L77:    dup
L78:    aload_0
L79:    aload_0
L80:    getfield Field com/season/abilities/SeasonAbilitiesPlugin dataStore Lcom/season/abilities/storage/PlayerDataStore;
L83:    aload_0
L84:    getfield Field com/season/abilities/SeasonAbilitiesPlugin registry Lcom/season/abilities/clazz/ClassRegistry;
L87:    invokespecial Method com/season/abilities/clazz/ClassManager <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/storage/PlayerDataStore;Lcom/season/abilities/clazz/ClassRegistry;)V
L90:    putfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L93:    aload_0
L94:    new com/season/abilities/ability/ClassEffectService
L97:    dup
L98:    aload_0
L99:    aload_0
L100:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L103:   invokespecial Method com/season/abilities/ability/ClassEffectService <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L106:   putfield Field com/season/abilities/SeasonAbilitiesPlugin effectService Lcom/season/abilities/ability/ClassEffectService;
L109:   aload_0
L110:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L113:   aload_0
L114:   getfield Field com/season/abilities/SeasonAbilitiesPlugin effectService Lcom/season/abilities/ability/ClassEffectService;
L117:   invokevirtual Method com/season/abilities/clazz/ClassManager setEffectService (Lcom/season/abilities/ability/ClassEffectService;)V
L120:   aload_0
L121:   new com/season/abilities/menu/ClassMenu
L124:   dup
L125:   aload_0
L126:   aload_0
L127:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L130:   invokespecial Method com/season/abilities/menu/ClassMenu <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L133:   putfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L136:   aload_0
L137:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L140:   aload_0
L141:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L144:   invokevirtual Method com/season/abilities/clazz/ClassManager setMenu (Lcom/season/abilities/menu/ClassMenu;)V
L147:   aload_0
L148:   new com/season/abilities/menu/ResetToken
L151:   dup
L152:   aload_0
L153:   aload_0
L154:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L157:   invokespecial Method com/season/abilities/menu/ResetToken <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L160:   putfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L163:   new com/season/abilities/menu/ResetMenu
L166:   dup
L167:   aload_0
L168:   aload_0
L169:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L172:   aload_0
L173:   getfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L176:   invokespecial Method com/season/abilities/menu/ResetMenu <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/ResetToken;)V
L179:   astore_1
L180:   new com/season/abilities/menu/RosterMenu
L183:   dup
L184:   aload_0
L185:   aload_0
L186:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L189:   invokespecial Method com/season/abilities/menu/RosterMenu <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L192:   astore_2
L193:   aload_2
L194:   aload_0
L195:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L198:   invokevirtual Method com/season/abilities/menu/RosterMenu setClassMenu (Lcom/season/abilities/menu/ClassMenu;)V
L201:   aload_0
L202:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L205:   aload_2
L206:   invokevirtual Method com/season/abilities/menu/ClassMenu setRoster (Lcom/season/abilities/menu/RosterMenu;)V
L209:   aload_0
L210:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L213:   aload_0
L214:   getfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L217:   invokevirtual Method com/season/abilities/menu/ClassMenu setResetToken (Lcom/season/abilities/menu/ResetToken;)V
L220:   new com/season/abilities/menu/AllPlayersMenu
L223:   dup
L224:   aload_0
L225:   aload_0
L226:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L229:   aload_2
L230:   invokespecial Method com/season/abilities/menu/AllPlayersMenu <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/RosterMenu;)V
L233:   astore_3
L234:   aload_3
L235:   aload_0
L236:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L239:   invokevirtual Method com/season/abilities/menu/AllPlayersMenu setClassMenu (Lcom/season/abilities/menu/ClassMenu;)V
L242:   aload_0
L243:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L246:   aload_3
L247:   invokevirtual Method com/season/abilities/menu/ClassMenu setAllPlayers (Lcom/season/abilities/menu/AllPlayersMenu;)V
L250:   aload_0
L251:   new com/season/abilities/menu/ExtraToken
L254:   dup
L255:   aload_0
L256:   aload_0
L257:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L260:   invokespecial Method com/season/abilities/menu/ExtraToken <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L263:   putfield Field com/season/abilities/SeasonAbilitiesPlugin extraToken Lcom/season/abilities/menu/ExtraToken;
L266:   aload_0
L267:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L270:   aload_0
L271:   getfield Field com/season/abilities/SeasonAbilitiesPlugin extraToken Lcom/season/abilities/menu/ExtraToken;
L274:   invokevirtual Method com/season/abilities/menu/ClassMenu setExtraToken (Lcom/season/abilities/menu/ExtraToken;)V
L277:   aload_0
L278:   new com/season/abilities/hide/WorldHideService
L281:   dup
L282:   aload_0
L283:   invokespecial Method com/season/abilities/hide/WorldHideService <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
L286:   putfield Field com/season/abilities/SeasonAbilitiesPlugin worldHideService Lcom/season/abilities/hide/WorldHideService;
L289:   aload_0
L290:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L293:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L298:   new com/season/abilities/clazz/ClassSelectListener
L301:   dup
L302:   aload_0
L303:   aload_0
L304:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L307:   aload_0
L308:   getfield Field com/season/abilities/SeasonAbilitiesPlugin effectService Lcom/season/abilities/ability/ClassEffectService;
L311:   invokespecial Method com/season/abilities/clazz/ClassSelectListener <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/ability/ClassEffectService;)V
L314:   aload_0
L315:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L320:   aload_0
L321:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L324:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L329:   new com/season/abilities/hide/WorldHideListener
L332:   dup
L333:   aload_0
L334:   aload_0
L335:   getfield Field com/season/abilities/SeasonAbilitiesPlugin worldHideService Lcom/season/abilities/hide/WorldHideService;
L338:   invokespecial Method com/season/abilities/hide/WorldHideListener <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/hide/WorldHideService;)V
L341:   aload_0
L342:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L347:   aload_0
L348:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L351:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L356:   new com/season/abilities/menu/ClassMenuListener
L359:   dup
L360:   aload_0
L361:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L364:   aload_2
L365:   aload_3
L366:   invokespecial Method com/season/abilities/menu/ClassMenuListener <init> (Lcom/season/abilities/menu/ClassMenu;Lcom/season/abilities/menu/RosterMenu;Lcom/season/abilities/menu/AllPlayersMenu;)V
L369:   aload_0
L370:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L375:   aload_0
L376:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L379:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L384:   new com/season/abilities/util/AttackStrength
L387:   dup
L388:   invokespecial Method com/season/abilities/util/AttackStrength <init> ()V
L391:   aload_0
L392:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L397:   aload_0
L398:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L401:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L406:   new com/season/abilities/ability/ShieldStunGuard
L409:   dup
L410:   invokespecial Method com/season/abilities/ability/ShieldStunGuard <init> ()V
L413:   aload_0
L414:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L419:   aload_0
L420:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L423:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L428:   new com/season/abilities/menu/ResetTokenListener
L431:   dup
L432:   aload_0
L433:   getfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L436:   aload_1
L437:   invokespecial Method com/season/abilities/menu/ResetTokenListener <init> (Lcom/season/abilities/menu/ResetToken;Lcom/season/abilities/menu/ResetMenu;)V
L440:   aload_0
L441:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L446:   aload_0
L447:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L450:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L455:   new com/season/abilities/menu/ExtraTokenListener
L458:   dup
L459:   aload_0
L460:   getfield Field com/season/abilities/SeasonAbilitiesPlugin extraToken Lcom/season/abilities/menu/ExtraToken;
L463:   aload_0
L464:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L467:   aload_0
L468:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L471:   invokespecial Method com/season/abilities/menu/ExtraTokenListener <init> (Lcom/season/abilities/menu/ExtraToken;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/ClassMenu;)V
L474:   aload_0
L475:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L480:   aload_0
L481:   new com/season/abilities/roll/ClassRoll
L484:   dup
L485:   aload_0
L486:   aload_0
L487:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L490:   invokespecial Method com/season/abilities/roll/ClassRoll <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L493:   putfield Field com/season/abilities/SeasonAbilitiesPlugin classRoll Lcom/season/abilities/roll/ClassRoll;
L496:   aload_0
L497:   new com/season/abilities/roll/RollMenu
L500:   dup
L501:   aload_0
L502:   aload_0
L503:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L506:   aload_0
L507:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classRoll Lcom/season/abilities/roll/ClassRoll;
L510:   invokespecial Method com/season/abilities/roll/RollMenu <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/roll/ClassRoll;)V
L513:   putfield Field com/season/abilities/SeasonAbilitiesPlugin rollMenu Lcom/season/abilities/roll/RollMenu;
L516:   aload_0
L517:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L520:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L525:   aload_0
L526:   getfield Field com/season/abilities/SeasonAbilitiesPlugin rollMenu Lcom/season/abilities/roll/RollMenu;
L529:   aload_0
L530:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L535:   aload_0
L536:   new com/season/abilities/effect/WebwalkerService
L539:   dup
L540:   aload_0
L541:   aload_0
L542:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L545:   invokespecial Method com/season/abilities/effect/WebwalkerService <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L548:   putfield Field com/season/abilities/SeasonAbilitiesPlugin webwalker Lcom/season/abilities/effect/WebwalkerService;
L551:   aload_0
L552:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L555:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L560:   aload_0
L561:   getfield Field com/season/abilities/SeasonAbilitiesPlugin webwalker Lcom/season/abilities/effect/WebwalkerService;
L564:   aload_0
L565:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L570:   aload_0
L571:   getfield Field com/season/abilities/SeasonAbilitiesPlugin webwalker Lcom/season/abilities/effect/WebwalkerService;
L574:   invokevirtual Method com/season/abilities/effect/WebwalkerService start ()V
L577:   new com/season/abilities/hook/VulcanHook
L580:   dup
L581:   aload_0
L582:   aload_0
L583:   getfield Field com/season/abilities/SeasonAbilitiesPlugin webwalker Lcom/season/abilities/effect/WebwalkerService;
L586:   invokespecial Method com/season/abilities/hook/VulcanHook <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/effect/WebwalkerService;)V
L589:   invokevirtual Method com/season/abilities/hook/VulcanHook hook ()V
L592:   new com/season/abilities/hook/DiscordWebhook
L595:   dup
L596:   aload_0
L597:   invokespecial Method com/season/abilities/hook/DiscordWebhook <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
L600:   pop
L601:   aload_0
L602:   new com/season/abilities/ability/BypassService
L605:   dup
L606:   aload_0
L607:   invokespecial Method com/season/abilities/ability/BypassService <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
L610:   putfield Field com/season/abilities/SeasonAbilitiesPlugin bypass Lcom/season/abilities/ability/BypassService;
L613:   aload_0
L614:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L617:   aload_0
L618:   getfield Field com/season/abilities/SeasonAbilitiesPlugin bypass Lcom/season/abilities/ability/BypassService;
L621:   invokevirtual Method com/season/abilities/clazz/ClassManager setBypass (Lcom/season/abilities/ability/BypassService;)V
L624:   aload_0
L625:   new com/season/abilities/ability/AbilityService
L628:   dup
L629:   aload_0
L630:   aload_0
L631:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L634:   invokespecial Method com/season/abilities/ability/AbilityService <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L637:   putfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L640:   aload_0
L641:   getfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L644:   aload_0
L645:   getfield Field com/season/abilities/SeasonAbilitiesPlugin bypass Lcom/season/abilities/ability/BypassService;
L648:   invokevirtual Method com/season/abilities/ability/AbilityService setBypass (Lcom/season/abilities/ability/BypassService;)V
L651:   aload_0
L652:   new com/season/abilities/ability/BleedService
L655:   dup
L656:   aload_0
L657:   invokespecial Method com/season/abilities/ability/BleedService <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
L660:   putfield Field com/season/abilities/SeasonAbilitiesPlugin bleed Lcom/season/abilities/ability/BleedService;
L663:   aload_0
L664:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L667:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L672:   aload_0
L673:   getfield Field com/season/abilities/SeasonAbilitiesPlugin bleed Lcom/season/abilities/ability/BleedService;
L676:   aload_0
L677:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V 3
L682:   aload_0
L683:   getfield Field com/season/abilities/SeasonAbilitiesPlugin bleed Lcom/season/abilities/ability/BleedService;
L686:   invokevirtual Method com/season/abilities/ability/BleedService start ()V
L689:   aload_0
L690:   getfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L693:   aload_0
L694:   getfield Field com/season/abilities/SeasonAbilitiesPlugin bleed Lcom/season/abilities/ability/BleedService;
L697:   invokevirtual Method com/season/abilities/ability/AbilityService setBleed (Lcom/season/abilities/ability/BleedService;)V
L700:   aload_0
L701:   new com/season/abilities/upgrade/UpgradeService
L704:   dup
L705:   aload_0
L706:   aload_0
L707:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L710:   aload_0
L711:   getfield Field com/season/abilities/SeasonAbilitiesPlugin effectService Lcom/season/abilities/ability/ClassEffectService;
L714:   invokespecial Method com/season/abilities/upgrade/UpgradeService <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/ability/ClassEffectService;)V
L717:   putfield Field com/season/abilities/SeasonAbilitiesPlugin upgrades Lcom/season/abilities/upgrade/UpgradeService;
L720:   aload_0
L721:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L724:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L729:   aload_0
L730:   getfield Field com/season/abilities/SeasonAbilitiesPlugin upgrades Lcom/season/abilities/upgrade/UpgradeService;
L733:   aload_0
L734:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents [_1395] 3
L739:   aload_0
L740:   getfield Field com/season/abilities/SeasonAbilitiesPlugin upgrades Lcom/season/abilities/upgrade/UpgradeService;
L743:   invokevirtual Method com/season/abilities/upgrade/UpgradeService registerRecipe ()V
L746:   aload_0
L747:   getfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L750:   invokevirtual Method com/season/abilities/menu/ResetToken registerRecipe ()V
L753:   aload_0
L754:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L757:   aload_0
L758:   getfield Field com/season/abilities/SeasonAbilitiesPlugin upgrades Lcom/season/abilities/upgrade/UpgradeService;
L761:   invokevirtual Method com/season/abilities/menu/ClassMenu setUpgrades (Lcom/season/abilities/upgrade/UpgradeService;)V
L764:   aload_0
L765:   new com/season/abilities/hook/Nametags
L768:   dup
L769:   aload_0
L770:   aload_0
L771:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L774:   invokespecial Method com/season/abilities/hook/Nametags <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L777:   putfield Field com/season/abilities/SeasonAbilitiesPlugin nametags Lcom/season/abilities/hook/Nametags;
L780:   aload_0
L781:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L784:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L789:   aload_0
L790:   getfield Field com/season/abilities/SeasonAbilitiesPlugin nametags Lcom/season/abilities/hook/Nametags;
L793:   aload_0
L794:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents [_1395] 3
L799:   aload_0
L800:   getfield Field com/season/abilities/SeasonAbilitiesPlugin nametags Lcom/season/abilities/hook/Nametags;
L803:   invokevirtual Method com/season/abilities/hook/Nametags start ()V
L806:   aload_0
L807:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L810:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L815:   aload_0
L816:   getfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L819:   aload_0
L820:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents [_1395] 3
L825:   aload_0
L826:   getfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L829:   invokevirtual Method com/season/abilities/ability/AbilityService start ()V
L832:   new com/season/abilities/clazz/ClassCommand
L835:   dup
L836:   aload_0
L837:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L840:   aload_0
L841:   getfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L844:   new com/season/abilities/clazz/ClassEditor
L847:   dup
L848:   aload_0
L849:   aload_0
L850:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L853:   invokespecial Method com/season/abilities/clazz/ClassEditor <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
L856:   aload_0
L857:   getfield Field com/season/abilities/SeasonAbilitiesPlugin webwalker Lcom/season/abilities/effect/WebwalkerService;
L860:   aload_0
L861:   getfield Field com/season/abilities/SeasonAbilitiesPlugin bypass Lcom/season/abilities/ability/BypassService;
L864:   aload_0
L865:   getfield Field com/season/abilities/SeasonAbilitiesPlugin extraToken Lcom/season/abilities/menu/ExtraToken;
L868:   aload_0
L869:   getfield Field com/season/abilities/SeasonAbilitiesPlugin classRoll Lcom/season/abilities/roll/ClassRoll;
L872:   aload_0
L873:   getfield Field com/season/abilities/SeasonAbilitiesPlugin rollMenu Lcom/season/abilities/roll/RollMenu;
L876:   invokespecial Method com/season/abilities/clazz/ClassCommand <init> [_1340]
L879:   astore 4
L881:   aload 4
L883:   aload_0
L884:   getfield Field com/season/abilities/SeasonAbilitiesPlugin upgrades Lcom/season/abilities/upgrade/UpgradeService;
L887:   invokevirtual Method com/season/abilities/clazz/ClassCommand setUpgrades (Lcom/season/abilities/upgrade/UpgradeService;)V
L890:   aload_0
L891:   ldc_w "guide"
L894:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getCommand (Ljava/lang/String;)Lorg/bukkit/command/PluginCommand;
L897:   astore 5
L899:   aload 5
L901:   ifnull L928
L904:   new com/season/abilities/clazz/GuideCommand
L907:   dup
L908:   aload_0
L909:   invokespecial Method com/season/abilities/clazz/GuideCommand <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
L912:   astore 6
L914:   aload 5
L916:   aload 6
L918:   invokevirtual Method org/bukkit/command/PluginCommand setExecutor (Lorg/bukkit/command/CommandExecutor;)V
L921:   aload 5
L923:   aload 6
L925:   invokevirtual Method org/bukkit/command/PluginCommand setTabCompleter (Lorg/bukkit/command/TabCompleter;)V

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object com/season/abilities/menu/ResetMenu Object com/season/abilities/menu/RosterMenu Object com/season/abilities/menu/AllPlayersMenu Object com/season/abilities/clazz/ClassCommand Object org/bukkit/command/PluginCommand
            stack
        .end stack
L928:   aload_0
L929:   ldc_w "class"
L932:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getCommand (Ljava/lang/String;)Lorg/bukkit/command/PluginCommand;
L935:   astore 6
L937:   aload 6
L939:   ifnull L956
L942:   aload 6
L944:   aload 4
L946:   invokevirtual Method org/bukkit/command/PluginCommand setExecutor (Lorg/bukkit/command/CommandExecutor;)V
L949:   aload 6
L951:   aload 4
L953:   invokevirtual Method org/bukkit/command/PluginCommand setTabCompleter (Lorg/bukkit/command/TabCompleter;)V

        .stack append Object org/bukkit/command/PluginCommand
L956:   aload_0
L957:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L960:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L965:   ldc_w "PlaceholderAPI"
L968:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager isPluginEnabled (Ljava/lang/String;)Z 2
L973:   ifeq L1018
        .catch java/lang/Throwable from L976 to L998 using L1001
L976:   new com/season/abilities/hook/SeasonPlaceholders
L979:   dup
L980:   aload_0
L981:   invokespecial Method com/season/abilities/hook/SeasonPlaceholders <init> (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
L984:   invokevirtual Method com/season/abilities/hook/SeasonPlaceholders register ()Z
L987:   pop
L988:   aload_0
L989:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L992:   ldc_w "Hooked into PlaceholderAPI (%seasonabilities_...%)."
L995:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L998:   goto L1018

        .stack stack_1 Object java/lang/Throwable
L1001:  astore 7
L1003:  aload_0
L1004:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L1007:  getstatic Field java/util/logging/Level WARNING Ljava/util/logging/Level;
L1010:  ldc_w "Could not register PlaceholderAPI placeholders"
L1013:  aload 7
L1015:  invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack same
L1018:  aload_0
L1019:  getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L1022:  invokevirtual Method com/season/abilities/clazz/ClassManager refreshOnlineEffects ()V
L1025:  aload_0
L1026:  getfield Field com/season/abilities/SeasonAbilitiesPlugin effectService Lcom/season/abilities/ability/ClassEffectService;
L1029:  invokevirtual Method com/season/abilities/ability/ClassEffectService startWatchdog ()V
L1032:  aload_0
L1033:  getfield Field com/season/abilities/SeasonAbilitiesPlugin worldHideService Lcom/season/abilities/hide/WorldHideService;
L1036:  invokevirtual Method com/season/abilities/hide/WorldHideService refreshAll ()V
L1039:  aload_0
L1040:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L1043:  aload_0
L1044:  getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L1047:  invokevirtual Method com/season/abilities/clazz/ClassManager getSeasonId ()Ljava/lang/String;
L1050:  aload_0
L1051:  getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L1054:  invokevirtual Method com/season/abilities/clazz/ClassManager getJoinMode ()Ljava/lang/String;
L1057:  aload_0
L1058:  getfield Field com/season/abilities/SeasonAbilitiesPlugin worldHideService Lcom/season/abilities/hide/WorldHideService;
L1061:  invokevirtual Method com/season/abilities/hide/WorldHideService isEnabled ()Z
L1064:  invokedynamic [_209]
L1069:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L1072:  return
L1073:  
        .linenumbertable
            L0 107
            L4 108
            L8 109
            L15 110
            L19 111
            L23 113
            L35 114
            L42 116
            L57 117
            L73 119
            L93 120
            L109 121
            L120 122
            L136 123
            L147 124
            L163 125
            L180 126
            L193 127
            L201 128
            L209 129
            L220 130
            L234 131
            L242 132
            L250 133
            L266 134
            L277 136
            L289 138
            L320 140
            L347 142
            L375 143
            L397 144
            L419 145
            L446 146
            L480 147
            L496 148
            L516 149
            L535 150
            L551 151
            L570 152
            L577 153
            L592 154
            L601 155
            L613 156
            L624 157
            L640 158
            L651 159
            L663 160
            L682 161
            L689 162
            L700 163
            L720 164
            L739 165
            L746 166
            L753 167
            L764 168
            L780 169
            L799 170
            L806 171
            L825 172
            L832 174
            L881 176
            L890 177
            L899 178
            L904 179
            L914 180
            L921 181
            L928 183
            L937 184
            L942 185
            L949 186
            L956 189
            L976 191
            L988 192
            L998 195
            L1001 193
            L1003 194
            L1018 198
            L1025 199
            L1032 200
            L1039 201
            L1054 202
            L1061 203
            L1069 201
            L1072 204
        .end linenumbertable
    .end code
.end method

.method private migrateConfig : ()V
    .code stack 15 locals 15
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L4:     astore_1
L5:     aload_1
L6:     ldc_w "config-version"
L9:     iconst_1
L10:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L13:    istore_2
L14:    iload_2
L15:    iconst_4
L16:    if_icmpne L109
L19:    new java/util/ArrayList
L22:    dup
L23:    aload_1
L24:    ldc_w "menu.class-lore"
L27:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L30:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L33:    astore_3
L34:    aload_3
L35:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L40:    invokedynamic [_221]
L45:    invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L50:    ifeq L107
L53:    aload_3
L54:    ldc_w "{status}"
L57:    invokeinterface InterfaceMethod java/util/List indexOf (Ljava/lang/Object;)I 2
L62:    istore 4
L64:    iload 4
L66:    ifge L77
L69:    aload_3
L70:    invokeinterface InterfaceMethod java/util/List size ()I 1
L75:    istore 4

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack
        .end stack
L77:    aload_3
L78:    iload 4
L80:    ldc_w ""
L83:    invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L88:    aload_3
L89:    iload 4
L91:    ldc_w "&8Players: &f{players}{limit} &8(&7{online} online&8)"
L94:    invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L99:    aload_1
L100:   ldc_w "menu.class-lore"
L103:   aload_3
L104:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 1
L107:   iconst_5
L108:   istore_2

        .stack chop 1
L109:   iload_2
L110:   iconst_5
L111:   if_icmpne L197
L114:   new java/util/ArrayList
L117:   dup
L118:   aload_1
L119:   ldc_w "menu.class-lore"
L122:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L125:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L128:   astore_3
L129:   aload_3
L130:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L135:   invokedynamic [_229]
L140:   invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L145:   ifeq L194
L148:   aload_3
L149:   ldc_w "{status}"
L152:   invokeinterface InterfaceMethod java/util/List indexOf (Ljava/lang/Object;)I 2
L157:   istore 4
L159:   aload_3
L160:   iload 4
L162:   ifge L174
L165:   aload_3
L166:   invokeinterface InterfaceMethod java/util/List size ()I 1
L171:   goto L178

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack Object java/util/List
        .end stack
L174:   iload 4
L176:   iconst_1
L177:   iadd

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack Object java/util/List Integer
        .end stack
L178:   ldc_w "&8Right-click for player info"
L181:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L186:   aload_1
L187:   ldc_w "menu.class-lore"
L190:   aload_3
L191:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 1
L194:   bipush 6
L196:   istore_2

        .stack chop 1
L197:   iload_2
L198:   bipush 6
L200:   if_icmpne L428
L203:   aload_0
L204:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L207:   astore_3
L208:   aload_3
L209:   ifnonnull L216
L212:   aconst_null
L213:   goto L222

        .stack append Object org/bukkit/configuration/file/YamlConfiguration
L216:   aload_3
L217:   ldc "classes"
L219:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L222:   astore 4
L224:   aload 4
L226:   ifnull L376
L229:   getstatic Field com/season/abilities/SeasonAbilitiesPlugin NEW_CLASSES_V7 Ljava/util/List;
L232:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L237:   astore 5

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L239:   aload 5
L241:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L246:   ifeq L376
L249:   aload 5
L251:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L256:   checkcast java/lang/String
L259:   astore 6
L261:   aload_1
L262:   aload 6
L264:   invokedynamic [_237]
L269:   iconst_1
L270:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L273:   ifne L373
L276:   aload 4
L278:   aload 6
L280:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L285:   ifeq L373
L288:   aload 4
L290:   aload 6
L292:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L297:   astore 7
L299:   aload 7
L301:   iconst_1
L302:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L307:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L312:   astore 8

        .stack append Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L314:   aload 8
L316:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L321:   ifeq L373
L324:   aload 8
L326:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L331:   checkcast java/lang/String
L334:   astore 9
L336:   aload 7
L338:   aload 9
L340:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L345:   ifne L370
L348:   aload_1
L349:   aload 6
L351:   aload 9
L353:   invokedynamic [_243]
L358:   aload 7
L360:   aload 9
L362:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection get (Ljava/lang/String;)Ljava/lang/Object; 2
L367:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L370:   goto L314

        .stack chop 3
L373:   goto L239

        .stack chop 1
L376:   new java/util/ArrayList
L379:   dup
L380:   aload_1
L381:   ldc_w "menu.class-lore"
L384:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L387:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L390:   astore 5
L392:   aload 5
L394:   ldc_w "{lock}"
L397:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L402:   ifne L425
L405:   aload 5
L407:   iconst_0
L408:   ldc_w "{lock}"
L411:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L416:   aload_1
L417:   ldc_w "menu.class-lore"
L420:   aload 5
L422:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Object java/util/List
L425:   bipush 7
L427:   istore_2

        .stack chop 3
L428:   iload_2
L429:   bipush 7
L431:   if_icmpne L659
L434:   getstatic Field com/season/abilities/SeasonAbilitiesPlugin NEW_CLASSES_V7 Ljava/util/List;
L437:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L442:   astore_3

        .stack append Object java/util/Iterator
L443:   aload_3
L444:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L449:   ifeq L510
L452:   aload_3
L453:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L458:   checkcast java/lang/String
L461:   astore 4
L463:   aload_1
L464:   aload 4
L466:   invokedynamic [_237]
L471:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L474:   ifeq L507
L477:   aload_1
L478:   aload 4
L480:   invokedynamic [_248]
L485:   iconst_1
L486:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L489:   ifne L507
L492:   aload_1
L493:   aload 4
L495:   invokedynamic [_248]
L500:   iconst_1
L501:   invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L504:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L507:   goto L443

        .stack chop 1
L510:   ldc_w "LIGHTNING_ROD"
L513:   aload_1
L514:   ldc_w "classes.thor.icon"
L517:   ldc_w ""
L520:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L523:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L526:   ifeq L539
L529:   aload_1
L530:   ldc_w "classes.thor.icon"
L533:   ldc_w "GOLDEN_AXE"
L536:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L539:   new java/util/ArrayList
L542:   dup
L543:   aload_1
L544:   ldc_w "menu.class-lore"
L547:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L550:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L553:   astore_3
L554:   aload_3
L555:   ldc_w "{type}"
L558:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L563:   ifne L607
L566:   aload_3
L567:   ldc_w "{lock}"
L570:   invokeinterface InterfaceMethod java/util/List indexOf (Ljava/lang/Object;)I 2
L575:   istore 4
L577:   aload_3
L578:   iload 4
L580:   ifge L587
L583:   iconst_0
L584:   goto L591

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack Object java/util/List
        .end stack
L587:   iload 4
L589:   iconst_1
L590:   iadd

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack Object java/util/List Integer
        .end stack
L591:   ldc_w "{type}"
L594:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L599:   aload_1
L600:   ldc_w "menu.class-lore"
L603:   aload_3
L604:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 1
L607:   ldc_w "&8Select Your Class"
L610:   aload_1
L611:   ldc_w "menu.title"
L614:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L617:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L620:   ifeq L633
L623:   aload_1
L624:   ldc_w "menu.title"
L627:   ldc_w "&8Select Your Class &7({selected}/{slots})"
L630:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L633:   aload_1
L634:   ldc_w "abilities.vanish-on-kill.speed-level"
L637:   iconst_3
L638:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L641:   iconst_1
L642:   if_icmpne L656
L645:   aload_1
L646:   ldc_w "abilities.vanish-on-kill.speed-level"
L649:   iconst_3
L650:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L653:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L656:   bipush 8
L658:   istore_2

        .stack chop 1
L659:   iload_2
L660:   bipush 8
L662:   if_icmpne L866
L665:   ldc_w "healer"
L668:   ldc_w "common"
L671:   ldc_w "knight"
L674:   ldc_w "common"
L677:   ldc_w "assassin"
L680:   ldc_w "rare"
L683:   ldc_w "berserker"
L686:   ldc_w "rare"
L689:   ldc_w "bloodlust"
L692:   ldc_w "epic"
L695:   ldc_w "thor"
L698:   ldc_w "legendary"
L701:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L704:   astore_3
L705:   aload_3
L706:   invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L711:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L716:   astore 4

        .stack append Object java/util/Map Object java/util/Iterator
L718:   aload 4
L720:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L725:   ifeq L863
L728:   aload 4
L730:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L735:   checkcast java/util/Map$Entry
L738:   astore 5
L740:   aload 5
L742:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L747:   checkcast java/lang/String
L750:   invokedynamic [_237]
L755:   astore 6
L757:   aload_1
L758:   aload 6
L760:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L763:   ifeq L799
L766:   aload_1
L767:   aload 6
L769:   invokedynamic [_277]
L774:   iconst_1
L775:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L778:   ifne L799
L781:   aload_1
L782:   aload 6
L784:   invokedynamic [_277]
L789:   aload 5
L791:   invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L796:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Object java/util/Map$Entry Object java/lang/String
L799:   aload_1
L800:   aload 6
L802:   invokedynamic [_279]
L807:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L810:   astore 7
L812:   aload 7
L814:   invokeinterface InterfaceMethod java/util/List size ()I 1
L819:   iconst_1
L820:   if_icmpne L860
L823:   aload 7
L825:   iconst_0
L826:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L831:   checkcast java/lang/String
L834:   ldc_w "[task]"
L837:   invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L840:   ifeq L860
L843:   aload_1
L844:   aload 6
L846:   invokedynamic [_279]
L851:   ldc_w "&7Win &fKOTH&7 for a &6Special Class Roll&7."
L854:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L857:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 2
L860:   goto L718

        .stack chop 1
L863:   bipush 9
L865:   istore_2

        .stack chop 1
L866:   iload_2
L867:   bipush 9
L869:   if_icmpne L978
L872:   ldc_w "&8[&6Seasons&8] "
L875:   aload_1
L876:   ldc_w "messages.prefix"
L879:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L882:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L885:   ifeq L898
L888:   aload_1
L889:   ldc_w "messages.prefix"
L892:   ldc_w "&8[&6Class&8] "
L895:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L898:   ldc_w "common"
L901:   aload_1
L902:   ldc_w "classes.knight.rarity"
L905:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L908:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L911:   ifeq L924
L914:   aload_1
L915:   ldc_w "classes.knight.rarity"
L918:   ldc_w "rare"
L921:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L924:   ldc_w "rare"
L927:   aload_1
L928:   ldc_w "classes.berserker.rarity"
L931:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L934:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L937:   ifeq L950
L940:   aload_1
L941:   ldc_w "classes.berserker.rarity"
L944:   ldc_w "common"
L947:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L950:   aload_1
L951:   ldc_w "abilities.vanish-on-kill.speed-seconds"
L954:   bipush 10
L956:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L959:   iconst_5
L960:   if_icmpne L975
L963:   aload_1
L964:   ldc_w "abilities.vanish-on-kill.speed-seconds"
L967:   bipush 10
L969:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L972:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L975:   bipush 10
L977:   istore_2

        .stack same
L978:   iload_2
L979:   bipush 10
L981:   if_icmpne L992
L984:   aload_0
L985:   aload_1
L986:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin migrateV11 (Lorg/bukkit/configuration/file/FileConfiguration;)V
L989:   bipush 11
L991:   istore_2

        .stack same
L992:   iload_2
L993:   bipush 11
L995:   if_icmpne L1006
L998:   aload_0
L999:   aload_1
L1000:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin addUpgrades (Lorg/bukkit/configuration/file/FileConfiguration;)V
L1003:  bipush 12
L1005:  istore_2

        .stack same
L1006:  iload_2
L1007:  bipush 12
L1009:  if_icmpne L1328
L1012:  ldc_w "assassin"
L1015:  iconst_2
L1016:  anewarray java/lang/String
L1019:  dup
L1020:  iconst_0
L1021:  ldc_w "rare"
L1024:  aastore
L1025:  dup
L1026:  iconst_1
L1027:  ldc_w "legendary"
L1030:  aastore
L1031:  ldc_w "bloodlust"
L1034:  iconst_2
L1035:  anewarray java/lang/String
L1038:  dup
L1039:  iconst_0
L1040:  ldc_w "epic"
L1043:  aastore
L1044:  dup
L1045:  iconst_1
L1046:  ldc_w "legendary"
L1049:  aastore
L1050:  ldc_w "thor"
L1053:  iconst_2
L1054:  anewarray java/lang/String
L1057:  dup
L1058:  iconst_0
L1059:  ldc_w "legendary"
L1062:  aastore
L1063:  dup
L1064:  iconst_1
L1065:  ldc_w "epic"
L1068:  aastore
L1069:  invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L1072:  astore_3
L1073:  aload_3
L1074:  invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L1079:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L1084:  astore 4

        .stack append Object java/util/Map Object java/util/Iterator
L1086:  aload 4
L1088:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L1093:  ifeq L1170
L1096:  aload 4
L1098:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L1103:  checkcast java/util/Map$Entry
L1106:  astore 5
L1108:  aload 5
L1110:  invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L1115:  checkcast java/lang/String
L1118:  invokedynamic [_293]
L1123:  astore 6
L1125:  aload 5
L1127:  invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L1132:  checkcast [Ljava/lang/String;
L1135:  iconst_0
L1136:  aaload
L1137:  aload_1
L1138:  aload 6
L1140:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L1143:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1146:  ifeq L1167
L1149:  aload_1
L1150:  aload 6
L1152:  aload 5
L1154:  invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L1159:  checkcast [Ljava/lang/String;
L1162:  iconst_1
L1163:  aaload
L1164:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same_extended
L1167:  goto L1086

        .stack chop 1
L1170:  aload_1
L1171:  ldc_w "abilities.sanctuary.self-heal-multiplier"
L1174:  ldc2_w 7.5e0
L1177:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1180:  ldc2_w 3e0
L1183:  dcmpl
L1184:  ifne L1200
L1187:  aload_1
L1188:  ldc_w "abilities.sanctuary.self-heal-multiplier"
L1191:  ldc2_w 7.5e0
L1194:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L1197:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1200:  aload_1
L1201:  ldc_w "abilities.sanctuary.team-heal-multiplier"
L1204:  ldc2_w 3.75e0
L1207:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1210:  ldc2_w 1.5e0
L1213:  dcmpl
L1214:  ifne L1230
L1217:  aload_1
L1218:  ldc_w "abilities.sanctuary.team-heal-multiplier"
L1221:  ldc2_w 3.75e0
L1224:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L1227:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1230:  aload_1
L1231:  ldc_w "abilities.bloodlust.damage-per-stack"
L1234:  bipush 30
L1236:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L1239:  bipush 10
L1241:  if_icmpne L1256
L1244:  aload_1
L1245:  ldc_w "abilities.bloodlust.damage-per-stack"
L1248:  bipush 30
L1250:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1253:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1256:  aload_1
L1257:  ldc_w "abilities.bloodlust.chain.damage-per-hit"
L1260:  ldc2_w 9e0
L1263:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1266:  ldc2_w 3e0
L1269:  dcmpl
L1270:  ifne L1285
L1273:  aload_1
L1274:  ldc_w "abilities.bloodlust.chain.damage-per-hit"
L1277:  bipush 9
L1279:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1282:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1285:  aload_1
L1286:  ldc_w "upgrade.class-menu"
L1289:  aconst_null
L1290:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1293:  aload_1
L1294:  ldc_w "upgrade.menu.class-lore"
L1297:  aconst_null
L1298:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1301:  aload_1
L1302:  ldc_w "upgrade.menu.class-name"
L1305:  aconst_null
L1306:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1309:  aload_1
L1310:  ldc_w "upgrade.menu.status"
L1313:  aconst_null
L1314:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1317:  aload_1
L1318:  ldc_w "upgrade.next-line"
L1321:  aconst_null
L1322:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1325:  bipush 13
L1327:  istore_2

        .stack chop 1
L1328:  iload_2
L1329:  bipush 13
L1331:  if_icmpne L1723
L1334:  aload_1
L1335:  ldc_w "abilities.thor.weapons"
L1338:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L1341:  ifeq L1369
L1344:  aload_1
L1345:  ldc_w "abilities.thor.weapons"
L1348:  ldc_w "sword"
L1351:  ldc_w "axe"
L1354:  ldc_w "mace"
L1357:  ldc_w "bow"
L1360:  ldc_w "crossbow"
L1363:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1366:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1369:  aload_1
L1370:  ldc_w "abilities.thor.hit-damage"
L1373:  aconst_null
L1374:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1377:  aload_1
L1378:  ldc_w "abilities.thor.smash-damage"
L1381:  aconst_null
L1382:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1385:  aload_1
L1386:  ldc_w "abilities.bloodlust.chain.max-hits"
L1389:  iconst_0
L1390:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L1393:  iconst_5
L1394:  if_icmpne L1408
L1397:  aload_1
L1398:  ldc_w "abilities.bloodlust.chain.max-hits"
L1401:  iconst_0
L1402:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1405:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1408:  aload_1
L1409:  ldc_w "abilities.bleed.damage"
L1412:  ldc2_w 2e0
L1415:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1418:  dconst_1
L1419:  dcmpl
L1420:  ifne L1436
L1423:  aload_1
L1424:  ldc_w "abilities.bleed.damage"
L1427:  ldc2_w 2e0
L1430:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L1433:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1436:  aload_1
L1437:  ldc_w "abilities.bleed.damage-every-seconds"
L1440:  ldc2_w 5e0
L1443:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1446:  ldc2_w 2.5e0
L1449:  dcmpl
L1450:  ifne L1464
L1453:  aload_1
L1454:  ldc_w "abilities.bleed.damage-every-seconds"
L1457:  iconst_5
L1458:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1461:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1464:  new java/util/ArrayList
L1467:  dup
L1468:  aload_1
L1469:  ldc_w "menu.class-lore"
L1472:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L1475:  invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L1478:  astore_3
L1479:  aload_3
L1480:  ldc_w "&8Ability"
L1483:  invokeinterface InterfaceMethod java/util/List remove (Ljava/lang/Object;)Z 2
L1488:  ifeq L1521
L1491:  aload_3
L1492:  iconst_0
L1493:  aload_3
L1494:  ldc_w "{effects}"
L1497:  invokeinterface InterfaceMethod java/util/List indexOf (Ljava/lang/Object;)I 2
L1502:  invokestatic Method java/lang/Math max (II)I
L1505:  ldc_w "&fAbility"
L1508:  invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L1513:  aload_1
L1514:  ldc_w "menu.class-lore"
L1517:  aload_3
L1518:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Object java/util/List
L1521:  ldc_w "&8\u00B7 &f{effect}"
L1524:  aload_1
L1525:  ldc_w "menu.effect-line"
L1528:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L1531:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1534:  ifeq L1547
L1537:  aload_1
L1538:  ldc_w "menu.effect-line"
L1541:  ldc_w "&8\u00B7 &7{effect}"
L1544:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1547:  ldc_w "&8How to upgrade"
L1550:  aload_1
L1551:  ldc_w "upgrade.lore.upgrade-header"
L1554:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L1557:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1560:  ifeq L1573
L1563:  aload_1
L1564:  ldc_w "upgrade.lore.upgrade-header"
L1567:  ldc_w "&fHow to upgrade"
L1570:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1573:  aload_0
L1574:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L1577:  astore 4
L1579:  aload_1
L1580:  aload 4
L1582:  ldc_w "assassin"
L1585:  ldc_w "&7Strike from the shadows."
L1588:  ldc_w "&7Vanish completely after a kill."
L1591:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1594:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescriptionIf (Lorg/bukkit/configuration/file/FileConfiguration;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L1597:  aload_1
L1598:  aload 4
L1600:  ldc_w "bloodlust"
L1603:  ldc_w "&7Every hit and kill makes you"
L1606:  ldc_w "&7stronger and faster."
L1609:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1612:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescriptionIf (Lorg/bukkit/configuration/file/FileConfiguration;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L1615:  ldc_w "thor-strike"
L1618:  ldc_w "thor-smash"
L1621:  ldc_w "thor-struck"
L1624:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1627:  invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L1632:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator
L1634:  aload 5
L1636:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L1641:  ifeq L1720
L1644:  aload 5
L1646:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L1651:  checkcast java/lang/String
L1654:  astore 6
L1656:  aload_1
L1657:  aload 6
L1659:  invokedynamic [_355]
L1664:  ldc_w ""
L1667:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L1670:  astore 7
L1672:  aload 7
L1674:  ldc_w "damage on {player})"
L1677:  invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L1680:  ifne L1694
L1683:  aload 7
L1685:  ldc_w "{prefix}&3\u26A1 &7You were struck by &f{attacker}&7's lightning."
L1688:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1691:  ifeq L1717

        .stack append Object java/lang/String Object java/lang/String
L1694:  aload_1
L1695:  aload 6
L1697:  invokedynamic [_355]
L1702:  aload 4
L1704:  aload 6
L1706:  invokedynamic [_355]
L1711:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L1714:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 2
L1717:  goto L1634

        .stack chop 1
L1720:  bipush 14
L1722:  istore_2

        .stack chop 2
L1723:  iload_2
L1724:  bipush 14
L1726:  if_icmpne L1740
L1729:  aload_1
L1730:  ldc_w "abilities.bloodlust.chain.weakness"
L1733:  aconst_null
L1734:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1737:  bipush 15
L1739:  istore_2

        .stack same
L1740:  iload_2
L1741:  bipush 15
L1743:  if_icmpne L2022
L1746:  aload_0
L1747:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L1750:  astore_3
L1751:  ldc_w "berserker"
L1754:  ldc_w "&7Fewer hearts, harder hits."
L1757:  ldc_w "&7Every kill earns an extra heart."
L1760:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1763:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L1766:  ldc_w "knight"
L1769:  ldc_w "&7Master of the sword."
L1772:  ldc_w "&7Shrugs off mace smashes."
L1775:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1778:  ldc_w "&7Master of the sword."
L1781:  ldc_w "&7Shrugs off hits and leaves"
L1784:  ldc_w "&7enemies bleeding."
L1787:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1790:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1793:  ldc_w "healer"
L1796:  ldc_w "&7Keeps your team alive."
L1799:  ldc_w "&7Heals teammates near you."
L1802:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1805:  ldc_w "&7Keeps your team alive."
L1808:  ldc_w "&7Sneak to channel Sanctuary."
L1811:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1814:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1817:  ldc_w "assassin"
L1820:  ldc_w "&7Strike, then disappear."
L1823:  ldc_w "&7Vanish and sprint away after a kill."
L1826:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1829:  ldc_w "&7Strike from the shadows."
L1832:  ldc_w "&7Vanish completely after a kill."
L1835:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1838:  ldc_w "&7Strike from the shadows. After a kill"
L1841:  ldc_w "&7you are completely invisible to other"
L1844:  ldc_w "&7players, armour and weapon included."
L1847:  ldc_w "&7Only your running trail shows."
L1850:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1853:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1856:  ldc_w "thor"
L1859:  ldc_w "&7Call down the storm."
L1862:  ldc_w "&7Your hits summon lightning."
L1865:  invokestatic InterfaceMethod java/util/List of [_1125]
L1868:  ldc_w "&7Call down the storm with"
L1871:  ldc_w "&7swords, axes, maces and bows."
L1874:  invokestatic InterfaceMethod java/util/List of [_1125]
L1877:  invokestatic InterfaceMethod java/util/List of [_1125]
L1880:  ldc_w "bloodlust"
L1883:  ldc_w "&7Every kill makes you stronger."
L1886:  ldc_w "&7Keep killing to keep the rage."
L1889:  invokestatic InterfaceMethod java/util/List of [_1125]
L1892:  ldc_w "&7Every hit and kill makes you"
L1895:  ldc_w "&7stronger and faster."
L1898:  invokestatic InterfaceMethod java/util/List of [_1125]
L1901:  ldc_w "&7Chain your hits and kills for huge"
L1904:  ldc_w "&7damage, but every chain hit costs you."
L1907:  invokestatic InterfaceMethod java/util/List of [_1125]
L1910:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1913:  invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L1916:  astore 4
L1918:  aload 4
L1920:  invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L1925:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L1930:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Map Object java/util/Iterator
L1932:  aload 5
L1934:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L1939:  ifeq L2019
L1942:  aload 5
L1944:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L1949:  checkcast java/util/Map$Entry
L1952:  astore 6
L1954:  aload 6
L1956:  invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L1961:  checkcast java/lang/String
L1964:  invokedynamic [_384]
L1969:  astore 7
L1971:  aload 6
L1973:  invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L1978:  checkcast java/util/List
L1981:  aload_1
L1982:  aload 7
L1984:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L1987:  invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L1992:  ifeq L2016
L1995:  aload_3
L1996:  aload 7
L1998:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isList (Ljava/lang/String;)Z
L2001:  ifeq L2016
L2004:  aload_1
L2005:  aload 7
L2007:  aload_3
L2008:  aload 7
L2010:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L2013:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same_extended
L2016:  goto L1932

        .stack chop 1
L2019:  bipush 16
L2021:  istore_2

        .stack chop 2
L2022:  iload_2
L2023:  bipush 17
L2025:  if_icmpge L2129
L2028:  aload_0
L2029:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L2032:  astore_3
L2033:  aload_1
L2034:  ldc "classes"
L2036:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L2039:  astore 4
L2041:  aload 4
L2043:  ifnull L2126
L2046:  aload 4
L2048:  iconst_0
L2049:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L2054:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L2059:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L2061:  aload 5
L2063:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2068:  ifeq L2126
L2071:  aload 5
L2073:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2078:  checkcast java/lang/String
L2081:  astore 6
L2083:  aload 6
L2085:  invokedynamic [_388]
L2090:  astore 7
L2092:  aload_1
L2093:  aload 7
L2095:  iconst_1
L2096:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2099:  ifne L2123
L2102:  aload_3
L2103:  aload 7
L2105:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isString (Ljava/lang/String;)Z
L2108:  ifeq L2123
L2111:  aload_1
L2112:  aload 7
L2114:  aload_3
L2115:  aload 7
L2117:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2120:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2123:  goto L2061

        .stack chop 1
L2126:  bipush 17
L2128:  istore_2

        .stack chop 2
L2129:  iload_2
L2130:  bipush 18
L2132:  if_icmpge L2301
L2135:  ldc_w "&8/"
L2138:  aload_1
L2139:  ldc_w "nametag.separator"
L2142:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2145:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L2148:  ifeq L2161
L2151:  aload_1
L2152:  ldc_w "nametag.separator"
L2155:  ldc_w ""
L2158:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2161:  aload_1
L2162:  ldc_w "nametag.default-color"
L2165:  iconst_1
L2166:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2169:  ifne L2182
L2172:  aload_1
L2173:  ldc_w "nametag.default-color"
L2176:  ldc_w "&f"
L2179:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2182:  aload_1
L2183:  ldc_w "nametag.special-color"
L2186:  iconst_1
L2187:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2190:  ifne L2203
L2193:  aload_1
L2194:  ldc_w "nametag.special-color"
L2197:  ldc_w "&e"
L2200:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2203:  aload_1
L2204:  ldc "classes"
L2206:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L2209:  astore_3
L2210:  aload_3
L2211:  ifnull L2298
L2214:  aload_3
L2215:  iconst_0
L2216:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L2221:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L2226:  astore 4

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L2228:  aload 4
L2230:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2235:  ifeq L2298
L2238:  aload 4
L2240:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2245:  checkcast java/lang/String
L2248:  astore 5
L2250:  aload 5
L2252:  invokedynamic [_388]
L2257:  astore 6
L2259:  aload_1
L2260:  aload 6
L2262:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2265:  astore 7
L2267:  aload 7
L2269:  ifnull L2295
L2272:  aload 7
L2274:  ldc_w "&[0-9a-f][A-Z]+"
L2277:  invokevirtual Method java/lang/String matches (Ljava/lang/String;)Z
L2280:  ifeq L2295
L2283:  aload_1
L2284:  aload 6
L2286:  aload 7
L2288:  iconst_2
L2289:  invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L2292:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same_extended
L2295:  goto L2228

        .stack chop 1
L2298:  bipush 18
L2300:  istore_2

        .stack chop 1
L2301:  iload_2
L2302:  bipush 19
L2304:  if_icmpge L2516
L2307:  aload_0
L2308:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L2311:  astore_3
L2312:  aload_1
L2313:  ldc "classes"
L2315:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L2318:  astore 4
L2320:  aload 4
L2322:  ifnull L2405
L2325:  aload 4
L2327:  iconst_0
L2328:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L2333:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L2338:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L2340:  aload 5
L2342:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2347:  ifeq L2405
L2350:  aload 5
L2352:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2357:  checkcast java/lang/String
L2360:  astore 6
L2362:  aload 6
L2364:  invokedynamic [_399]
L2369:  astore 7
L2371:  aload_1
L2372:  aload 7
L2374:  iconst_1
L2375:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2378:  ifne L2402
L2381:  aload_3
L2382:  aload 7
L2384:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isString (Ljava/lang/String;)Z
L2387:  ifeq L2402
L2390:  aload_1
L2391:  aload 7
L2393:  aload_3
L2394:  aload 7
L2396:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2399:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2402:  goto L2340

        .stack chop 1
L2405:  ldc_w "menu.class-name"
L2408:  ldc_w "upgrade.menu.class-name"
L2411:  invokestatic InterfaceMethod java/util/List of [_1125]
L2414:  invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L2419:  astore 5

        .stack append Object java/util/Iterator
L2421:  aload 5
L2423:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2428:  ifeq L2470
L2431:  aload 5
L2433:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2438:  checkcast java/lang/String
L2441:  astore 6
L2443:  ldc_w "{color}{name}"
L2446:  aload_1
L2447:  aload 6
L2449:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2452:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L2455:  ifeq L2467
L2458:  aload_1
L2459:  aload 6
L2461:  ldc_w "{color}{name}{symbol}"
L2464:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2467:  goto L2421

        .stack chop 1
L2470:  aload_1
L2471:  ldc_w "nametag.style"
L2474:  iconst_1
L2475:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2478:  ifne L2491
L2481:  aload_1
L2482:  ldc_w "nametag.style"
L2485:  ldc_w "letters"
L2488:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2491:  aload_1
L2492:  ldc_w "nametag.menu-symbol"
L2495:  iconst_1
L2496:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2499:  ifne L2513
L2502:  aload_1
L2503:  ldc_w "nametag.menu-symbol"
L2506:  iconst_1
L2507:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L2510:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2513:  bipush 19
L2515:  istore_2

        .stack chop 2
L2516:  iload_2
L2517:  bipush 20
L2519:  if_icmpge L2547
L2522:  aload_1
L2523:  ldc_w "menu.first-pick-defaults-only"
L2526:  iconst_1
L2527:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2530:  ifne L2544
L2533:  aload_1
L2534:  ldc_w "menu.first-pick-defaults-only"
L2537:  iconst_1
L2538:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L2541:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2544:  bipush 20
L2546:  istore_2

        .stack same
L2547:  iload_2
L2548:  bipush 21
L2550:  if_icmpge L2845
L2553:  aload_1
L2554:  ldc_w "classes.assassin.effects"
L2557:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L2560:  astore_3
L2561:  aload_1
L2562:  ldc_w "classes.assassin"
L2565:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L2568:  ifeq L2790
L2571:  new java/util/ArrayList
L2574:  dup
L2575:  invokespecial Method java/util/ArrayList <init> ()V
L2578:  astore 4
L2580:  iconst_0
L2581:  istore 5
L2583:  iconst_0
L2584:  istore 6
L2586:  iconst_0
L2587:  istore 7
L2589:  aload_3
L2590:  invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L2595:  astore 8

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Object java/util/List Integer Integer Integer Object java/util/Iterator
            stack
        .end stack
L2597:  aload 8
L2599:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2604:  ifeq L2717
L2607:  aload 8
L2609:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2614:  checkcast java/lang/String
L2617:  astore 9
L2619:  aload 9
L2621:  getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L2624:  invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L2627:  astore 10
L2629:  aload 10
L2631:  ldc_w "BACKSTAB:20%"
L2634:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L2637:  ifne L2651
L2640:  aload 10
L2642:  ldc_w "BACKSTAB"
L2645:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L2648:  ifeq L2665

        .stack append Object java/lang/String Object java/lang/String
L2651:  aload 4
L2653:  ldc_w "BACKSTAB:30%"
L2656:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L2661:  pop
L2662:  goto L2597

        .stack same
L2665:  iload 5
L2667:  aload 10
L2669:  ldc_w "SPEED"
L2672:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L2675:  ior
L2676:  istore 5
L2678:  iload 6
L2680:  aload 10
L2682:  ldc_w "EXECUTE"
L2685:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L2688:  ior
L2689:  istore 6
L2691:  iload 7
L2693:  aload 10
L2695:  ldc_w "SMOKE_BOMB"
L2698:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L2701:  ior
L2702:  istore 7
L2704:  aload 4
L2706:  aload 9
L2708:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L2713:  pop
L2714:  goto L2597

        .stack chop 3
L2717:  iload 5
L2719:  ifne L2733
L2722:  aload 4
L2724:  iconst_0
L2725:  ldc_w "SPEED"
L2728:  invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3

        .stack same
L2733:  iload 6
L2735:  ifne L2749
L2738:  aload 4
L2740:  ldc_w "EXECUTE:25%"
L2743:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L2748:  pop

        .stack same
L2749:  iload 7
L2751:  ifne L2765
L2754:  aload 4
L2756:  ldc_w "SMOKE_BOMB"
L2759:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L2764:  pop

        .stack same
L2765:  aload_1
L2766:  ldc_w "classes.assassin.effects"
L2769:  aload 4
L2771:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L2774:  aload_1
L2775:  ldc_w "classes.assassin.description"
L2778:  ldc_w "&7Strike from behind, finish the weak,"
L2781:  ldc_w "&7and vanish when the fight turns."
L2784:  invokestatic InterfaceMethod java/util/List of [_1125]
L2787:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List
            stack
        .end stack
L2790:  aload_1
L2791:  ldc_w "abilities.vanish-on-kill.invisibility-seconds"
L2794:  iconst_5
L2795:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L2798:  iconst_3
L2799:  if_icmpne L2813
L2802:  aload_1
L2803:  ldc_w "abilities.vanish-on-kill.invisibility-seconds"
L2806:  iconst_5
L2807:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L2810:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2813:  aload_1
L2814:  ldc_w "abilities.backstab.angle"
L2817:  ldc2_w 9e1
L2820:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L2823:  ldc2_w 1.1e2
L2826:  dcmpl
L2827:  ifne L2842
L2830:  aload_1
L2831:  ldc_w "abilities.backstab.angle"
L2834:  bipush 90
L2836:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L2839:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2842:  bipush 21
L2844:  istore_2

        .stack chop 1
L2845:  iload_2
L2846:  bipush 22
L2848:  if_icmpge L3078
L2851:  aload_1
L2852:  ldc "classes"
L2854:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L2857:  ifeq L2875
L2860:  aload_1
L2861:  ldc "classes"
L2863:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L2866:  iconst_0
L2867:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L2872:  goto L2878

        .stack same
L2875:  invokestatic InterfaceMethod java/util/Set of ()Ljava/util/Set;

        .stack stack_1 Object java/util/Set
L2878:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L2883:  astore_3

        .stack append Object java/util/Iterator
L2884:  aload_3
L2885:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2890:  ifeq L2989
L2893:  aload_3
L2894:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2899:  checkcast java/lang/String
L2902:  astore 4
L2904:  aload 4
L2906:  invokedynamic [_293]
L2911:  astore 5
L2913:  aload 4
L2915:  ldc_w "bloodlust"
L2918:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L2921:  ifne L2935
L2924:  aload 4
L2926:  ldc_w "assassin"
L2929:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L2932:  ifeq L2939

        .stack append Object java/lang/String Object java/lang/String
L2935:  iconst_1
L2936:  goto L2940

        .stack same
L2939:  iconst_0

        .stack stack_1 Integer
L2940:  istore 6
L2942:  iload 6
L2944:  ifeq L2959
L2947:  aload_1
L2948:  aload 5
L2950:  ldc_w "legendary"
L2953:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L2956:  goto L2986

        .stack append Integer
L2959:  ldc_w "legendary"
L2962:  aload_1
L2963:  aload 5
L2965:  ldc_w ""
L2968:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L2971:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L2974:  ifeq L2986
L2977:  aload_1
L2978:  aload 5
L2980:  ldc_w "epic"
L2983:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 3
L2986:  goto L2884

        .stack chop 1
L2989:  aload_1
L2990:  ldc_w "roll.rarities.legendary.weight"
L2993:  ldc2_w 8e0
L2996:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L2999:  dstore_3
L3000:  aload_1
L3001:  ldc_w "roll.rarities.legendary.weight"
L3004:  dconst_1
L3005:  dload_3
L3006:  ldc2_w 2e0
L3009:  ddiv
L3010:  ldc2_w 1e1
L3013:  dmul
L3014:  invokestatic Method java/lang/Math round (D)J
L3017:  l2d
L3018:  ldc2_w 1e1
L3021:  ddiv
L3022:  invokestatic Method java/lang/Math max (DD)D
L3025:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L3028:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3031:  aload_1
L3032:  ldc_w "abilities.bloodlust.chain.min-charge"
L3035:  iconst_1
L3036:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3039:  ifne L3055
L3042:  aload_1
L3043:  ldc_w "abilities.bloodlust.chain.min-charge"
L3046:  ldc2_w 9e-1
L3049:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L3052:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Double
L3055:  aload_0
L3056:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3059:  dload_3
L3060:  aload_1
L3061:  ldc_w "roll.rarities.legendary.weight"
L3064:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;)D
L3067:  invokedynamic [_442]
L3072:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L3075:  bipush 22
L3077:  istore_2

        .stack chop 1
L3078:  iload_2
L3079:  bipush 23
L3081:  if_icmpge L3187
L3084:  aload_1
L3085:  ldc_w "abilities.bloodlust.window-seconds"
L3088:  bipush 15
L3090:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3093:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3096:  aload_1
L3097:  ldc_w "abilities.bloodlust.max-bonus"
L3100:  bipush 100
L3102:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3105:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3108:  aload_1
L3109:  ldc_w "abilities.bloodlust.victim-cooldown-seconds"
L3112:  iconst_1
L3113:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3116:  ifne L3131
L3119:  aload_1
L3120:  ldc_w "abilities.bloodlust.victim-cooldown-seconds"
L3123:  bipush 120
L3125:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3128:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3131:  aload_1
L3132:  ldc_w "abilities.bloodlust.require-full-armor"
L3135:  iconst_1
L3136:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3139:  ifne L3153
L3142:  aload_1
L3143:  ldc_w "abilities.bloodlust.require-full-armor"
L3146:  iconst_1
L3147:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L3150:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3153:  aload_1
L3154:  ldc_w "abilities.bloodlust.no-stack"
L3157:  iconst_1
L3158:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3161:  ifne L3174
L3164:  aload_1
L3165:  ldc_w "abilities.bloodlust.no-stack"
L3168:  ldc_w "&8No Bloodlust stack: &7{reason}"
L3171:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3174:  aload_0
L3175:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3178:  ldc_w "Classes: Bloodlust now 15s, max +100%, 2 min per-victim cooldown, full-armour victims only"
L3181:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L3184:  bipush 23
L3186:  istore_2

        .stack same
L3187:  iload_2
L3188:  bipush 24
L3190:  if_icmpge L3372
L3193:  aload_1
L3194:  ldc_w "abilities.bloodlust.chain.damage-per-hit"
L3197:  bipush 10
L3199:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3202:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3205:  aload_1
L3206:  ldc_w "abilities.bloodlust.chain.max-hits"
L3209:  iconst_0
L3210:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3213:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3216:  aload_1
L3217:  ldc_w "abilities.bloodlust.chain.broken"
L3220:  iconst_1
L3221:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3224:  ifne L3237
L3227:  aload_1
L3228:  ldc_w "abilities.bloodlust.chain.broken"
L3231:  ldc_w "&8Chain broken &7- {player} hit you back"
L3234:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3237:  aload_1
L3238:  ldc_w "abilities.bloodlust.damage-per-stack"
L3241:  bipush 20
L3243:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3246:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3249:  aload_1
L3250:  ldc_w "abilities.bloodlust.max-bonus"
L3253:  bipush 100
L3255:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3258:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3261:  aload_1
L3262:  ldc_w "abilities.bloodlust.max-stacks"
L3265:  iconst_5
L3266:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3269:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3272:  aload_1
L3273:  ldc_w "abilities.bloodlust.window-seconds"
L3276:  bipush 15
L3278:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3281:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3284:  ldc_w "classes.bloodlust.description"
L3287:  astore_3
L3288:  aload_1
L3289:  aload_3
L3290:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L3293:  ldc_w "&7Chain hits for huge damage, but"
L3296:  ldc_w "&7you lose \u00BD heart every chain hit."
L3299:  invokestatic InterfaceMethod java/util/List of [_1125]
L3302:  invokeinterface InterfaceMethod java/util/List equals (Ljava/lang/Object;)Z 2
L3307:  ifne L3345
L3310:  aload_1
L3311:  aload_3
L3312:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L3315:  ldc_w "&7Combo one enemy for up to +60% damage,"
L3318:  ldc_w "&7but every chain hit costs you \u00BD heart."
L3321:  invokestatic InterfaceMethod java/util/List of [_1125]
L3324:  invokeinterface InterfaceMethod java/util/List equals (Ljava/lang/Object;)Z 2
L3329:  ifne L3345
L3332:  aload_1
L3333:  aload_3
L3334:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L3337:  invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L3342:  ifeq L3359

        .stack append Object java/lang/String
L3345:  aload_1
L3346:  aload_3
L3347:  ldc_w "&7Combo one enemy for huge damage,"
L3350:  ldc_w "&7but every chain hit costs you \u00BD heart."
L3353:  invokestatic InterfaceMethod java/util/List of [_1125]
L3356:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3359:  aload_0
L3360:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3363:  ldc_w "Classes: Bloodlust chain +10%/hit (no limit), one target, broken by their hit back; kills +20% (max +100%)"
L3366:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L3369:  bipush 24
L3371:  istore_2

        .stack chop 1
L3372:  iload_2
L3373:  bipush 24
L3375:  if_icmpne L3407
L3378:  aload_1
L3379:  ldc_w "config-version"
L3382:  iconst_1
L3383:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L3386:  bipush 24
L3388:  if_icmpeq L3407
L3391:  aload_1
L3392:  ldc_w "config-version"
L3395:  bipush 24
L3397:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3400:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3403:  aload_0
L3404:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V

        .stack same
L3407:  iload_2
L3408:  iconst_4
L3409:  if_icmpge L3842
L3412:  aload_1
L3413:  ldc_w "season-id"
L3416:  ldc_w "season-1"
L3419:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L3422:  astore_3
L3423:  aload_1
L3424:  ldc_w "season-name"
L3427:  aconst_null
L3428:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L3431:  astore 4
L3433:  aload_1
L3434:  ldc_w "join-mode"
L3437:  ldc_w "gui"
L3440:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L3443:  astore 5
L3445:  aload_1
L3446:  ldc_w "world-hide.enabled"
L3449:  iconst_1
L3450:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getBoolean (Ljava/lang/String;Z)Z
L3453:  istore 6
L3455:  aload_1
L3456:  ldc_w "world-hide.worlds"
L3459:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L3462:  astore 7
L3464:  aload_1
L3465:  ldc_w "world-hide.worlds"
L3468:  iconst_1
L3469:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3472:  istore 8
L3474:  new java/util/LinkedHashMap
L3477:  dup
L3478:  invokespecial Method java/util/LinkedHashMap <init> ()V
L3481:  astore 9
L3483:  iload_2
L3484:  iconst_3
L3485:  if_icmplt L3497
L3488:  aload_1
L3489:  ldc "classes"
L3491:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L3494:  goto L3498

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Integer Object java/util/Map
            stack
        .end stack
L3497:  aconst_null

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L3498:  astore 10
L3500:  aload 10
L3502:  ifnull L3576
L3505:  aload 10
L3507:  iconst_1
L3508:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L3513:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L3518:  astore 11

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L3520:  aload 11
L3522:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L3527:  ifeq L3576
L3530:  aload 11
L3532:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L3537:  checkcast java/lang/String
L3540:  astore 12
L3542:  aload 10
L3544:  aload 12
L3546:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L3551:  ifne L3573
L3554:  aload 9
L3556:  aload 12
L3558:  aload 10
L3560:  aload 12
L3562:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection get (Ljava/lang/String;)Ljava/lang/Object; 2
L3567:  invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L3572:  pop

        .stack same
L3573:  goto L3520

        .stack chop 1
L3576:  new java/io/File
L3579:  dup
L3580:  aload_0
L3581:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L3584:  ldc_w "config.yml"
L3587:  invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L3590:  astore 11
        .catch java/io/IOException from L3592 to L3628 using L3631
L3592:  aload 11
L3594:  invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L3597:  new java/io/File
L3600:  dup
L3601:  aload_0
L3602:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L3605:  ldc_w "config-old.yml"
L3608:  invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L3611:  invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L3614:  iconst_1
L3615:  anewarray java/nio/file/CopyOption
L3618:  dup
L3619:  iconst_0
L3620:  getstatic Field java/nio/file/StandardCopyOption REPLACE_EXISTING Ljava/nio/file/StandardCopyOption;
L3623:  aastore
L3624:  invokestatic Method java/nio/file/Files copy (Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
L3627:  pop
L3628:  goto L3648

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Object java/io/File
            stack Object java/io/IOException
        .end stack
L3631:  astore 12
L3633:  aload_0
L3634:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3637:  getstatic Field java/util/logging/Level WARNING Ljava/util/logging/Level;
L3640:  ldc_w "Could not back up old config.yml"
L3643:  aload 12
L3645:  invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack same
L3648:  aload_0
L3649:  ldc_w "config.yml"
L3652:  iconst_1
L3653:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveResource (Ljava/lang/String;Z)V
L3656:  aload_0
L3657:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin reloadConfig ()V
L3660:  aload_0
L3661:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L3664:  astore_1
L3665:  aload_1
L3666:  ldc_w "season-id"
L3669:  aload_3
L3670:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3673:  aload 4
L3675:  ifnull L3687
L3678:  aload_1
L3679:  ldc_w "season-name"
L3682:  aload 4
L3684:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3687:  aload_1
L3688:  ldc_w "join-mode"
L3691:  aload 5
L3693:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3696:  aload_1
L3697:  ldc_w "world-hide.enabled"
L3700:  iload 6
L3702:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L3705:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3708:  iload 8
L3710:  ifeq L3722
L3713:  aload_1
L3714:  ldc_w "world-hide.worlds"
L3717:  aload 7
L3719:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3722:  aload 9
L3724:  invokeinterface InterfaceMethod java/util/Map isEmpty ()Z 1
L3729:  ifne L3827
L3732:  aload_1
L3733:  ldc "classes"
L3735:  aconst_null
L3736:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3739:  aload 9
L3741:  invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L3746:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L3751:  astore 12

        .stack append Object java/util/Iterator
L3753:  aload 12
L3755:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L3760:  ifeq L3827
L3763:  aload 12
L3765:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L3770:  checkcast java/util/Map$Entry
L3773:  astore 13
L3775:  aload 13
L3777:  invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L3782:  checkcast java/lang/String
L3785:  astore 14
L3787:  aload 14
L3789:  ldc_w ".slot"
L3792:  invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L3795:  ifeq L3801
L3798:  goto L3753

        .stack append Object java/util/Map$Entry Object java/lang/String
L3801:  aload_1
L3802:  aload 14
L3804:  invokedynamic [_237]
L3809:  aload 14
L3811:  aload 13
L3813:  invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L3818:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin convertOldText (Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
L3821:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3824:  goto L3753

        .stack chop 3
L3827:  aload_0
L3828:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V
L3831:  aload_0
L3832:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3835:  ldc_w "config.yml upgraded to the new layout (old file saved as config-old.yml)."
L3838:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L3841:  return

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer
            stack
        .end stack
L3842:  aload_0
L3843:  getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L3846:  invokevirtual Method com/season/abilities/SplitConfig bundledMerged ()Lorg/bukkit/configuration/file/YamlConfiguration;
L3849:  astore_3
L3850:  iconst_0
L3851:  istore 4
L3853:  aload_3
L3854:  iconst_1
L3855:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getKeys (Z)Ljava/util/Set;
L3858:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L3863:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Integer Object java/util/Iterator
L3865:  aload 5
L3867:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L3872:  ifeq L3948
L3875:  aload 5
L3877:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L3882:  checkcast java/lang/String
L3885:  astore 6
L3887:  aload 6
L3889:  ldc "classes"
L3891:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L3894:  ifne L3865
L3897:  aload 6
L3899:  ldc_w "classes."
L3902:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L3905:  ifne L3865
L3908:  aload_3
L3909:  aload 6
L3911:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isConfigurationSection (Ljava/lang/String;)Z
L3914:  ifeq L3920
L3917:  goto L3865

        .stack append Object java/lang/String
L3920:  aload_1
L3921:  aload 6
L3923:  iconst_1
L3924:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3927:  ifne L3945
L3930:  aload_1
L3931:  aload 6
L3933:  aload_3
L3934:  aload 6
L3936:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration get (Ljava/lang/String;)Ljava/lang/Object;
L3939:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3942:  iconst_1
L3943:  istore 4

        .stack chop 1
L3945:  goto L3865

        .stack chop 1
L3948:  iload 4
L3950:  ifeq L3957
L3953:  aload_0
L3954:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V

        .stack same
L3957:  return
L3958:  
        .linenumbertable
            L0 213
            L5 214
            L14 215
            L19 217
            L34 218
            L53 219
            L64 220
            L69 221
            L77 223
            L88 224
            L99 225
            L107 227
            L109 229
            L114 231
            L129 232
            L148 233
            L159 234
            L186 235
            L194 237
            L197 239
            L203 241
            L208 242
            L224 243
            L229 244
            L261 245
            L288 246
            L299 247
            L336 248
            L348 249
            L370 251
            L373 253
            L376 255
            L392 256
            L405 257
            L416 258
            L425 260
            L428 262
            L434 264
            L463 265
            L492 266
            L507 268
            L510 269
            L529 270
            L539 272
            L554 273
            L566 274
            L577 275
            L599 276
            L607 278
            L623 279
            L633 281
            L645 282
            L656 284
            L659 286
            L665 288
            L705 290
            L740 291
            L757 292
            L781 293
            L799 295
            L812 296
            L843 297
            L860 299
            L863 300
            L866 302
            L872 304
            L888 305
            L898 307
            L914 308
            L924 310
            L940 311
            L950 313
            L963 314
            L975 316
            L978 318
            L984 319
            L989 320
            L992 322
            L998 324
            L1003 325
            L1006 327
            L1012 329
            L1073 333
            L1108 334
            L1125 335
            L1149 336
            L1167 338
            L1170 339
            L1187 340
            L1200 342
            L1217 343
            L1230 345
            L1244 346
            L1256 348
            L1273 349
            L1285 352
            L1293 353
            L1301 354
            L1309 355
            L1317 356
            L1325 357
            L1328 359
            L1334 361
            L1344 362
            L1369 364
            L1377 365
            L1385 366
            L1397 367
            L1408 369
            L1423 370
            L1436 372
            L1453 373
            L1464 375
            L1479 376
            L1491 377
            L1513 378
            L1521 380
            L1537 381
            L1547 383
            L1563 384
            L1573 386
            L1579 387
            L1597 388
            L1615 389
            L1656 390
            L1672 391
            L1694 392
            L1717 394
            L1720 395
            L1723 397
            L1729 398
            L1737 399
            L1740 401
            L1746 403
            L1751 404
            L1760 405
            L1775 406
            L1787 407
            L1790 406
            L1802 408
            L1811 409
            L1814 408
            L1826 410
            L1835 411
            L1850 412
            L1853 410
            L1865 414
            L1874 415
            L1877 414
            L1889 416
            L1898 417
            L1907 418
            L1910 416
            L1913 404
            L1918 419
            L1954 420
            L1971 421
            L2004 422
            L2016 424
            L2019 425
            L2022 427
            L2028 429
            L2033 430
            L2041 431
            L2046 432
            L2083 433
            L2092 434
            L2111 435
            L2123 437
            L2126 439
            L2129 441
            L2135 443
            L2151 444
            L2161 446
            L2172 447
            L2182 449
            L2193 450
            L2203 452
            L2210 453
            L2214 454
            L2250 455
            L2259 456
            L2267 457
            L2283 458
            L2295 460
            L2298 462
            L2301 464
            L2307 466
            L2312 467
            L2320 468
            L2325 469
            L2362 470
            L2371 471
            L2390 472
            L2402 474
            L2405 476
            L2443 477
            L2458 478
            L2467 480
            L2470 481
            L2481 482
            L2491 484
            L2502 485
            L2513 487
            L2516 489
            L2522 491
            L2533 492
            L2544 494
            L2547 496
            L2553 498
            L2561 499
            L2571 500
            L2580 501
            L2589 502
            L2619 503
            L2629 504
            L2651 505
            L2662 506
            L2665 508
            L2678 509
            L2691 510
            L2704 511
            L2714 512
            L2717 513
            L2733 514
            L2749 515
            L2765 516
            L2774 517
            L2784 518
            L2787 517
            L2790 520
            L2802 521
            L2813 523
            L2830 524
            L2842 526
            L2845 528
            L2851 530
            L2904 531
            L2913 532
            L2942 533
            L2959 534
            L2986 535
            L2989 536
            L3000 537
            L3031 538
            L3055 539
            L3064 540
            L3072 539
            L3075 541
            L3078 543
            L3084 545
            L3096 546
            L3108 547
            L3131 548
            L3153 549
            L3174 550
            L3184 551
            L3187 553
            L3193 555
            L3205 556
            L3216 557
            L3237 558
            L3249 559
            L3261 560
            L3272 561
            L3284 562
            L3288 563
            L3312 564
            L3334 565
            L3345 566
            L3359 568
            L3369 569
            L3372 571
            L3391 572
            L3403 573
            L3407 575
            L3412 576
            L3423 577
            L3433 578
            L3445 579
            L3455 580
            L3464 581
            L3474 583
            L3483 584
            L3500 585
            L3505 586
            L3542 587
            L3554 588
            L3573 590
            L3576 593
            L3592 595
            L3628 599
            L3631 597
            L3633 598
            L3648 600
            L3656 601
            L3660 602
            L3665 603
            L3673 604
            L3678 605
            L3687 607
            L3696 608
            L3708 609
            L3713 610
            L3722 612
            L3732 613
            L3739 614
            L3775 615
            L3787 616
            L3798 617
            L3801 619
            L3824 620
            L3827 622
            L3831 623
            L3841 624
            L3842 628
            L3850 629
            L3853 630
            L3887 631
            L3917 632
            L3920 634
            L3930 635
            L3942 636
            L3945 638
            L3948 639
            L3953 640
            L3957 642
        .end linenumbertable
    .end code
.end method

.method private migrateV11 : (Lorg/bukkit/configuration/file/FileConfiguration;)V
    .code stack 5 locals 13
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L4:     astore_2
L5:     aload_1
L6:     ldc "classes"
L8:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L11:    astore_3
L12:    aload_3
L13:    ifnull L767
L16:    aload_2
L17:    ifnull L767
L20:    iconst_0
L21:    istore 4
L23:    aload_3
L24:    iconst_0
L25:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L30:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L35:    astore 5

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/Iterator
            stack
        .end stack
L37:    aload 5
L39:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L44:    ifeq L720
L47:    aload 5
L49:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L54:    checkcast java/lang/String
L57:    astore 6
L59:    aload_3
L60:    aload 6
L62:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L67:    astore 7
L69:    aload 7
L71:    ifnonnull L77
L74:    goto L37

        .stack append Object java/lang/String Object org/bukkit/configuration/ConfigurationSection
L77:    new java/util/ArrayList
L80:    dup
L81:    aload 7
L83:    ldc_w "effects"
L86:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L91:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L94:    astore 8
L96:    aload 7
L98:    ldc_w "special"
L101:   iconst_0
L102:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L107:   istore 9
L109:   aload 8
L111:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L116:   invokedynamic [_509]
L121:   invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L126:   istore 10
L128:   iload 9
L130:   ifne L200
L133:   iload 10
L135:   ifeq L200
L138:   iconst_1
L139:   istore 4
L141:   aload 8
L143:   invokedynamic [_511]
L148:   invokeinterface InterfaceMethod java/util/List replaceAll (Ljava/util/function/UnaryOperator;)V 2
L153:   aload 7
L155:   ldc_w "effects"
L158:   aload 8
L160:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L165:   ldc_w "Weaver"
L168:   aload 7
L170:   ldc_w "name"
L173:   ldc_w ""
L176:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L181:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L184:   ifeq L200
L187:   aload 7
L189:   ldc_w "name"
L192:   ldc_w "Webwalker"
L195:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3

        .stack append Object java/util/List Integer Integer
L200:   aload 6
L202:   invokevirtual Method java/lang/String toLowerCase ()Ljava/lang/String;
L205:   astore 11
L207:   iconst_m1
L208:   istore 12
L210:   aload 11
L212:   invokevirtual Method java/lang/String hashCode ()I
L215:   lookupswitch
            -1221263211 : L306
            -1126830451 : L289
            -376907387 : L323
            3559255 : L357
            378641223 : L272
            1210259108 : L340
            default : L371

        .stack append Object java/lang/String Integer
L272:   aload 11
L274:   ldc_w "berserker"
L277:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L280:   ifeq L371
L283:   iconst_0
L284:   istore 12
L286:   goto L371

        .stack same
L289:   aload 11
L291:   ldc_w "knight"
L294:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L297:   ifeq L371
L300:   iconst_1
L301:   istore 12
L303:   goto L371

        .stack same
L306:   aload 11
L308:   ldc_w "healer"
L311:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L314:   ifeq L371
L317:   iconst_2
L318:   istore 12
L320:   goto L371

        .stack same
L323:   aload 11
L325:   ldc_w "assassin"
L328:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L331:   ifeq L371
L334:   iconst_3
L335:   istore 12
L337:   goto L371

        .stack same
L340:   aload 11
L342:   ldc_w "bloodlust"
L345:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L348:   ifeq L371
L351:   iconst_4
L352:   istore 12
L354:   goto L371

        .stack same
L357:   aload 11
L359:   ldc_w "thor"
L362:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L365:   ifeq L371
L368:   iconst_5
L369:   istore 12

        .stack same
L371:   iload 12
L373:   tableswitch 0
            L412
            L439
            L505
            L614
            L677
            L697
            default : L717

        .stack same
L412:   aload 8
L414:   invokedynamic [_520]
L419:   invokeinterface InterfaceMethod java/util/List replaceAll (Ljava/util/function/UnaryOperator;)V 2
L424:   aload 7
L426:   ldc_w "effects"
L429:   aload 8
L431:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L436:   goto L717

        .stack same
L439:   aload 8
L441:   invokedynamic [_521]
L446:   invokeinterface InterfaceMethod java/util/List replaceAll (Ljava/util/function/UnaryOperator;)V 2
L451:   aload 8
L453:   ldc_w "MELEE_PROTECTION"
L456:   ldc_w "MELEE_PROTECTION:10%"
L459:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin addIfMissing (Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
L462:   aload 8
L464:   ldc_w "BLEED"
L467:   ldc_w "BLEED"
L470:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin addIfMissing (Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
L473:   aload 7
L475:   ldc_w "effects"
L478:   aload 8
L480:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L485:   aload 7
L487:   aload_2
L488:   aload 6
L490:   ldc_w "&7Master of the sword."
L493:   ldc_w "&7Shrugs off mace smashes."
L496:   invokestatic InterfaceMethod java/util/List of [_1125]
L499:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L502:   goto L717

        .stack same_extended
L505:   aload 8
L507:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L512:   invokedynamic [_527]
L517:   invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L522:   ifeq L536
L525:   aload 8
L527:   iconst_0
L528:   ldc_w "REGENERATION"
L531:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3

        .stack same
L536:   aload 8
L538:   ldc_w "SANCTUARY"
L541:   ldc_w "SANCTUARY"
L544:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin addIfMissing (Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
L547:   aload 7
L549:   ldc_w "effects"
L552:   aload 8
L554:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L559:   ldc_w "common"
L562:   aload 7
L564:   ldc_w "rarity"
L567:   ldc_w "common"
L570:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L575:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L578:   ifeq L594
L581:   aload 7
L583:   ldc_w "rarity"
L586:   ldc_w "epic"
L589:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3

        .stack same
L594:   aload 7
L596:   aload_2
L597:   aload 6
L599:   ldc_w "&7Keeps your team alive."
L602:   ldc_w "&7Heals teammates near you."
L605:   invokestatic InterfaceMethod java/util/List of [_1125]
L608:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L611:   goto L717

        .stack same
L614:   aload 8
L616:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L621:   invokedynamic [_531]
L626:   invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L631:   ifeq L645
L634:   aload 8
L636:   iconst_0
L637:   ldc_w "BACKSTAB:20%"
L640:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3

        .stack same
L645:   aload 7
L647:   ldc_w "effects"
L650:   aload 8
L652:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L657:   aload 7
L659:   aload_2
L660:   aload 6
L662:   ldc_w "&7Strike, then disappear."
L665:   ldc_w "&7Vanish and sprint away after a kill."
L668:   invokestatic InterfaceMethod java/util/List of [_1125]
L671:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L674:   goto L717

        .stack same
L677:   aload 7
L679:   aload_2
L680:   aload 6
L682:   ldc_w "&7Every kill makes you stronger."
L685:   ldc_w "&7Keep killing to keep the rage."
L688:   invokestatic InterfaceMethod java/util/List of [_1125]
L691:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L694:   goto L717

        .stack same
L697:   aload 7
L699:   aload_2
L700:   aload 6
L702:   ldc_w "&7Call down the storm."
L705:   ldc_w "&7Your hits summon lightning."
L708:   invokestatic InterfaceMethod java/util/List of [_1125]
L711:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L714:   goto L717

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Integer Object java/util/Iterator
            stack
        .end stack
L717:   goto L37

        .stack chop 1
L720:   iload 4
L722:   ifne L767
L725:   aload_3
L726:   ldc_w "webwalker"
L729:   iconst_1
L730:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection contains (Ljava/lang/String;Z)Z 3
L735:   ifne L767
L738:   aload_2
L739:   ldc_w "classes.webwalker"
L742:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isConfigurationSection (Ljava/lang/String;)Z
L745:   ifeq L767
L748:   aload_2
L749:   ldc_w "classes.webwalker"
L752:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getConfigurationSection [_874]
L755:   aload_3
L756:   ldc_w "webwalker"
L759:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection createSection [_874] 2
L764:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin copySection (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/ConfigurationSection;)V

        .stack chop 1
L767:   aload_0
L768:   aload_1
L769:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin addUpgrades (Lorg/bukkit/configuration/file/FileConfiguration;)V
L772:   aload_1
L773:   ldc_w "abilities.berserk.max-hearts"
L776:   bipush 15
L778:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L781:   bipush 12
L783:   if_icmpne L798
L786:   aload_1
L787:   ldc_w "abilities.berserk.max-hearts"
L790:   bipush 15
L792:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L795:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L798:   aload_1
L799:   ldc_w "abilities.vanish-on-kill.invisibility-seconds"
L802:   iconst_3
L803:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L806:   iconst_2
L807:   if_icmpne L821
L810:   aload_1
L811:   ldc_w "abilities.vanish-on-kill.invisibility-seconds"
L814:   iconst_3
L815:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L818:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L821:   ldc_w "&4Bloodlust &c{stacks}x &8\u00B7 &f+{bonus}% damage &8\u00B7 &7{time}s"
L824:   aload_1
L825:   ldc_w "abilities.bloodlust.actionbar"
L828:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L831:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L834:   ifeq L847
L837:   aload_1
L838:   ldc_w "abilities.bloodlust.actionbar"
L841:   ldc_w "&4Bloodlust &c{stacks}x &8\u00B7 &f+{bonus}% dmg &8\u00B7 &f+{speed}% speed &8\u00B7 &7{time}s"
L844:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L847:   aload_1
L848:   ldc_w "webwalker.levels"
L851:   aconst_null
L852:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L855:   aload_1
L856:   ldc_w "webwalker.levels.1.speed"
L859:   ldc2_w 1.32e-1
L862:   invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L865:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L868:   aload_1
L869:   ldc_w "webwalker.levels.1.vertical"
L872:   ldc2_w 6.6e-2
L875:   invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L878:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L881:   aload_1
L882:   ldc_w "webwalker.levels.1.ground-bonus"
L885:   bipush 76
L887:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L890:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L893:   aload_1
L894:   ldc_w "webwalker.levels.2.speed"
L897:   ldc2_w 1.45e-1
L900:   invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L903:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L906:   aload_1
L907:   ldc_w "webwalker.levels.2.vertical"
L910:   ldc2_w 7.3e-2
L913:   invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L916:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L919:   aload_1
L920:   ldc_w "webwalker.levels.2.ground-bonus"
L923:   bipush 93
L925:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L928:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L931:   new java/util/ArrayList
L934:   dup
L935:   aload_1
L936:   ldc_w "menu.class-lore"
L939:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L942:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L945:   astore 4
L947:   aload 4
L949:   ldc_w "{upgrade}"
L952:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L957:   ifne L1010
L960:   aload 4
L962:   ldc_w "{effects}"
L965:   invokeinterface InterfaceMethod java/util/List indexOf (Ljava/lang/Object;)I 2
L970:   istore 5
L972:   aload 4
L974:   iload 5
L976:   ifge L989
L979:   aload 4
L981:   invokeinterface InterfaceMethod java/util/List size ()I 1
L986:   goto L993

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer
            stack Object java/util/List
        .end stack
L989:   iload 5
L991:   iconst_1
L992:   iadd

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Object java/util/List Integer
            stack Object java/util/List Integer
        .end stack
L993:   ldc_w "{upgrade}"
L996:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L1001:  aload_1
L1002:  ldc_w "menu.class-lore"
L1005:  aload 4
L1007:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 1
L1010:  aload_1
L1011:  ldc_w "extra-item.lore"
L1014:  ldc_w "&8Info & how to get: &f/guide classes"
L1017:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin addGuideLine (Lorg/bukkit/configuration/file/FileConfiguration;Ljava/lang/String;Ljava/lang/String;)V
L1020:  aload_1
L1021:  ldc_w "reset-item.lore"
L1024:  ldc_w "&8Info & how to get: &f/guide classes"
L1027:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin addGuideLine (Lorg/bukkit/configuration/file/FileConfiguration;Ljava/lang/String;Ljava/lang/String;)V
L1030:  aload_1
L1031:  ldc_w "roll.item.lore"
L1034:  ldc_w "&8Odds & info: &f/guide koth"
L1037:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin addGuideLine (Lorg/bukkit/configuration/file/FileConfiguration;Ljava/lang/String;Ljava/lang/String;)V
L1040:  return
L1041:  
        .linenumbertable
            L0 646
            L5 647
            L12 648
            L20 649
            L23 650
            L59 651
            L69 652
            L74 653
            L77 655
            L96 656
            L109 657
            L128 658
            L138 659
            L141 660
            L153 661
            L165 662
            L187 663
            L200 666
            L412 668
            L424 669
            L436 670
            L439 672
            L451 673
            L462 674
            L473 675
            L485 676
            L502 677
            L505 679
            L525 680
            L536 682
            L547 683
            L559 684
            L581 685
            L594 687
            L611 688
            L614 690
            L634 691
            L645 693
            L657 694
            L674 695
            L677 696
            L688 697
            L691 696
            L697 698
            L708 699
            L711 698
            L717 703
            L720 704
            L748 705
            L767 708
            L772 709
            L786 710
            L798 712
            L810 713
            L821 715
            L837 716
            L847 718
            L855 720
            L868 721
            L881 722
            L893 723
            L906 724
            L919 725
            L931 726
            L947 727
            L960 728
            L972 729
            L1001 730
            L1010 732
            L1020 733
            L1030 734
            L1040 735
        .end linenumbertable
    .end code
.end method

.method private addUpgrades : (Lorg/bukkit/configuration/file/FileConfiguration;)V
    .code stack 4 locals 9
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L4:     astore_2
L5:     aload_1
L6:     ldc "classes"
L8:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection [_874]
L11:    astore_3
L12:    aload_3
L13:    ifnull L20
L16:    aload_2
L17:    ifnonnull L21

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection
L20:    return

        .stack same
L21:    aload_3
L22:    iconst_0
L23:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L28:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L33:    astore 4

        .stack append Object java/util/Iterator
L35:    aload 4
L37:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L42:    ifeq L233
L45:    aload 4
L47:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L52:    checkcast java/lang/String
L55:    astore 5
L57:    aload_3
L58:    aload 5
L60:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection [_874] 2
L65:    astore 6
L67:    aload 6
L69:    ifnull L35
L72:    aload 6
L74:    ldc_w "special"
L77:    iconst_0
L78:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L83:    ifne L35
L86:    aload 6
L88:    ldc_w "upgrade.effects"
L91:    iconst_1
L92:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection contains (Ljava/lang/String;Z)Z 3
L97:    ifeq L103
L100:   goto L35

        .stack append Object java/lang/String Object org/bukkit/configuration/ConfigurationSection
L103:   aload 6
L105:   ldc_w "effects"
L108:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L113:   astore 7
L115:   aload 7
L117:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L122:   invokedynamic [_565]
L127:   invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L132:   istore 8
L134:   iload 8
L136:   ifeq L174
L139:   aload 6
L141:   ldc_w "upgrade.effects"
L144:   ldc_w "WEBWALKER:2"
L147:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L150:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L155:   aload 6
L157:   ldc_w "upgrade.description"
L160:   ldc_w "Webwalker II (10% faster in cobwebs)"
L163:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L166:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L171:   goto L230

        .stack append Object java/util/List Integer
L174:   aload_2
L175:   aload 5
L177:   invokedynamic [_569]
L182:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isConfigurationSection (Ljava/lang/String;)Z
L185:   ifeq L230
L188:   aload 6
L190:   ldc_w "upgrade.effects"
L193:   aload_2
L194:   aload 5
L196:   invokedynamic [_570]
L201:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getList (Ljava/lang/String;)Ljava/util/List;
L204:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L209:   aload 6
L211:   ldc_w "upgrade.description"
L214:   aload_2
L215:   aload 5
L217:   invokedynamic [_572]
L222:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L225:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
            stack
        .end stack
L230:   goto L35

        .stack chop 1
L233:   return
L234:   
        .linenumbertable
            L0 739
            L5 740
            L12 741
            L20 742
            L21 744
            L57 745
            L67 746
            L100 747
            L103 749
            L115 750
            L134 751
            L139 752
            L155 753
            L174 754
            L188 755
            L209 756
            L230 758
            L233 759
        .end linenumbertable
    .end code
.end method

.method private static replaceDescriptionIf : (Lorg/bukkit/configuration/file/FileConfiguration;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
    .code stack 4 locals 5
L0:     aload_2
L1:     invokedynamic [_384]
L6:     astore 4
L8:     aload_0
L9:     aload 4
L11:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L14:    aload_3
L15:    invokeinterface InterfaceMethod java/util/List equals (Ljava/lang/Object;)Z 2
L20:    ifeq L44
L23:    aload_1
L24:    aload 4
L26:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isList (Ljava/lang/String;)Z
L29:    ifeq L44
L32:    aload_0
L33:    aload 4
L35:    aload_1
L36:    aload 4
L38:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L41:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Object java/lang/String
L44:    return
L45:    
        .linenumbertable
            L0 762
            L8 763
            L32 764
            L44 766
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/configuration/file/FileConfiguration;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;)V
.end method

.method private static addIfMissing : (Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L6:     aload_1
L7:     invokedynamic [_578]
L12:    invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L17:    ifeq L28
L20:    aload_0
L21:    aload_2
L22:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L27:    pop

        .stack same
L28:    return
L29:    
        .linenumbertable
            L0 769
            L20 770
            L28 772
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Ljava/lang/String;>;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method private static replaceDescription : (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
    .code stack 4 locals 4
L0:     aload_0
L1:     ldc_w "description"
L4:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L9:     aload_3
L10:    invokeinterface InterfaceMethod java/util/List equals (Ljava/lang/Object;)Z 2
L15:    ifeq L50
L18:    aload_1
L19:    aload_2
L20:    invokedynamic [_384]
L25:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isList (Ljava/lang/String;)Z
L28:    ifeq L50
L31:    aload_0
L32:    ldc_w "description"
L35:    aload_1
L36:    aload_2
L37:    invokedynamic [_384]
L42:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L45:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3

        .stack same
L50:    return
L51:    
        .linenumbertable
            L0 775
            L31 776
            L50 778
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;)V
.end method

.method private static addGuideLine : (Lorg/bukkit/configuration/file/FileConfiguration;Ljava/lang/String;Ljava/lang/String;)V
    .code stack 4 locals 4
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration isList (Ljava/lang/String;)Z
L5:     ifne L9
L8:     return

        .stack same
L9:     new java/util/ArrayList
L12:    dup
L13:    aload_0
L14:    aload_1
L15:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L18:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L21:    astore_3
L22:    aload_3
L23:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L28:    invokedynamic [_587]
L33:    invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L38:    ifeq L55
L41:    aload_3
L42:    aload_2
L43:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L48:    pop
L49:    aload_0
L50:    aload_1
L51:    aload_3
L52:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Object java/util/List
L55:    return
L56:    
        .linenumbertable
            L0 781
            L8 782
            L9 784
            L22 785
            L41 786
            L49 787
            L55 789
        .end linenumbertable
    .end code
.end method

.method private static copySection : (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/ConfigurationSection;)V
    .code stack 4 locals 4
L0:     aload_0
L1:     ifnonnull L5
L4:     return

        .stack same
L5:     aload_0
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L12:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L17:    astore_2

        .stack append Object java/util/Iterator
L18:    aload_2
L19:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L24:    ifeq L64
L27:    aload_2
L28:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L33:    checkcast java/lang/String
L36:    astore_3
L37:    aload_0
L38:    aload_3
L39:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L44:    ifne L61
L47:    aload_1
L48:    aload_3
L49:    aload_0
L50:    aload_3
L51:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection get (Ljava/lang/String;)Ljava/lang/Object; 2
L56:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3

        .stack same
L61:    goto L18

        .stack chop 1
L64:    return
L65:    
        .linenumbertable
            L0 792
            L4 793
            L5 795
            L37 796
            L47 797
            L61 799
            L64 800
        .end linenumbertable
    .end code
.end method

.method private defaultConfig : ()Lorg/bukkit/configuration/file/YamlConfiguration;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L4:     invokevirtual Method com/season/abilities/SplitConfig bundledMerged [_591]
L7:     areturn
L8:     
        .linenumbertable
            L0 803
        .end linenumbertable
    .end code
.end method

.method private static convertOldText : (Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .code stack 2 locals 5
L0:     aload_1
L1:     instanceof java/lang/String
L4:     ifeq L184
L7:     aload_1
L8:     checkcast java/lang/String
L11:    astore_2
L12:    aload_0
L13:    ldc_w ".color"
L16:    invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L19:    ifeq L179
L22:    aload_2
L23:    invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L26:    astore_3
L27:    iconst_m1
L28:    istore 4
L30:    aload_3
L31:    invokevirtual Method java/lang/String hashCode ()I
L34:    lookupswitch
            -1627238243 : L84
            -1275666423 : L68
            -1267009709 : L100
            default : L113

        .stack append Object java/lang/String Object java/lang/String Integer
L68:    aload_3
L69:    ldc_w "#E07A5F"
L72:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L75:    ifeq L113
L78:    iconst_0
L79:    istore 4
L81:    goto L113

        .stack same
L84:    aload_3
L85:    ldc_w "#8FA8C8"
L88:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L91:    ifeq L113
L94:    iconst_1
L95:    istore 4
L97:    goto L113

        .stack same
L100:   aload_3
L101:   ldc_w "#E9C46A"
L104:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L107:   ifeq L113
L110:   iconst_2
L111:   istore 4

        .stack same
L113:   iload 4
L115:   tableswitch 0
            L140
            L146
            L152
            default : L158

        .stack same
L140:   ldc_w "&6"
L143:   goto L178

        .stack same
L146:   ldc_w "&b"
L149:   goto L178

        .stack same
L152:   ldc_w "&e"
L155:   goto L178

        .stack same
L158:   aload_2
L159:   ldc_w "#"
L162:   invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L165:   ifeq L177
L168:   aload_2
L169:   invokedynamic [_602]
L174:   goto L178

        .stack same
L177:   aload_2

        .stack full
            locals Object java/lang/String Object java/lang/Object Object java/lang/String
            stack Object java/lang/Object
        .end stack
L178:   areturn

        .stack same
L179:   aload_2
L180:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin convertColors (Ljava/lang/String;)Ljava/lang/String;
L183:   areturn

        .stack chop 1
L184:   aload_1
L185:   instanceof java/util/List
L188:   ifeq L218
L191:   aload_1
L192:   checkcast java/util/List
L195:   astore_2
L196:   aload_2
L197:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L202:   invokedynamic [_604]
L207:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L212:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L217:   areturn

        .stack same
L218:   aload_1
L219:   areturn
L220:   
        .linenumbertable
            L0 808
            L12 809
            L22 810
            L140 811
            L146 812
            L152 813
            L158 814
            L178 810
            L179 817
            L184 819
            L196 820
            L218 822
        .end linenumbertable
    .end code
.end method

.method private static convertColors : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     ldc_w "<#9E9E9E>"
L4:     ldc_w "&7"
L7:     invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L10:    ldc_w "<#BDBDBD>"
L13:    ldc_w "&7"
L16:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L19:    ldc_w "<#E0E0E0>"
L22:    ldc_w "&f"
L25:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L28:    ldc_w "<#6E6E6E>"
L31:    ldc_w "&8"
L34:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L37:    ldc_w "<#([0-9A-Fa-f]{6})>"
L40:    ldc_w "&#$1"
L43:    invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L46:    areturn
L47:    
        .linenumbertable
            L0 826
            L34 827
            L46 826
        .end linenumbertable
    .end code
.end method

.method public onDisable : ()V
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin rollMenu Lcom/season/abilities/roll/RollMenu;
L4:     ifnull L14
L7:     aload_0
L8:     getfield Field com/season/abilities/SeasonAbilitiesPlugin rollMenu Lcom/season/abilities/roll/RollMenu;
L11:    invokevirtual Method com/season/abilities/roll/RollMenu finishAll ()V

        .stack same
L14:    aload_0
L15:    getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L18:    ifnull L28
L21:    aload_0
L22:    getfield Field com/season/abilities/SeasonAbilitiesPlugin classMenu Lcom/season/abilities/menu/ClassMenu;
L25:    invokevirtual Method com/season/abilities/menu/ClassMenu releaseAll ()V

        .stack same
L28:    aload_0
L29:    getfield Field com/season/abilities/SeasonAbilitiesPlugin worldHideService Lcom/season/abilities/hide/WorldHideService;
L32:    ifnull L42
L35:    aload_0
L36:    getfield Field com/season/abilities/SeasonAbilitiesPlugin worldHideService Lcom/season/abilities/hide/WorldHideService;
L39:    invokevirtual Method com/season/abilities/hide/WorldHideService showAll ()V

        .stack same
L42:    aload_0
L43:    getfield Field com/season/abilities/SeasonAbilitiesPlugin effectService Lcom/season/abilities/ability/ClassEffectService;
L46:    ifnull L56
L49:    aload_0
L50:    getfield Field com/season/abilities/SeasonAbilitiesPlugin effectService Lcom/season/abilities/ability/ClassEffectService;
L53:    invokevirtual Method com/season/abilities/ability/ClassEffectService stopWatchdog ()V

        .stack same
L56:    aload_0
L57:    getfield Field com/season/abilities/SeasonAbilitiesPlugin webwalker Lcom/season/abilities/effect/WebwalkerService;
L60:    ifnull L70
L63:    aload_0
L64:    getfield Field com/season/abilities/SeasonAbilitiesPlugin webwalker Lcom/season/abilities/effect/WebwalkerService;
L67:    invokevirtual Method com/season/abilities/effect/WebwalkerService stop ()V

        .stack same
L70:    aload_0
L71:    getfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L74:    ifnull L84
L77:    aload_0
L78:    getfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L81:    invokevirtual Method com/season/abilities/ability/AbilityService stop ()V

        .stack same
L84:    aload_0
L85:    getfield Field com/season/abilities/SeasonAbilitiesPlugin bleed Lcom/season/abilities/ability/BleedService;
L88:    ifnull L98
L91:    aload_0
L92:    getfield Field com/season/abilities/SeasonAbilitiesPlugin bleed Lcom/season/abilities/ability/BleedService;
L95:    invokevirtual Method com/season/abilities/ability/BleedService stop ()V

        .stack same
L98:    aload_0
L99:    getfield Field com/season/abilities/SeasonAbilitiesPlugin upgrades Lcom/season/abilities/upgrade/UpgradeService;
L102:   ifnull L112
L105:   aload_0
L106:   getfield Field com/season/abilities/SeasonAbilitiesPlugin upgrades Lcom/season/abilities/upgrade/UpgradeService;
L109:   invokevirtual Method com/season/abilities/upgrade/UpgradeService unregisterRecipe ()V

        .stack same
L112:   aload_0
L113:   getfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L116:   ifnull L126
L119:   aload_0
L120:   getfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L123:   invokevirtual Method com/season/abilities/menu/ResetToken unregisterRecipe ()V

        .stack same
L126:   aload_0
L127:   getfield Field com/season/abilities/SeasonAbilitiesPlugin nametags Lcom/season/abilities/hook/Nametags;
L130:   ifnull L161
L133:   aload_0
L134:   getfield Field com/season/abilities/SeasonAbilitiesPlugin nametags Lcom/season/abilities/hook/Nametags;
L137:   invokevirtual Method com/season/abilities/hook/Nametags stop ()V
L140:   aload_0
L141:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L144:   ldc_w "nametag.above-head"
L147:   iconst_0
L148:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getBoolean (Ljava/lang/String;Z)Z
L151:   ifeq L161
L154:   aload_0
L155:   getfield Field com/season/abilities/SeasonAbilitiesPlugin nametags Lcom/season/abilities/hook/Nametags;
L158:   invokevirtual Method com/season/abilities/hook/Nametags clearAll ()V

        .stack same
L161:   aload_0
L162:   getfield Field com/season/abilities/SeasonAbilitiesPlugin dataStore Lcom/season/abilities/storage/PlayerDataStore;
L165:   ifnull L175
L168:   aload_0
L169:   getfield Field com/season/abilities/SeasonAbilitiesPlugin dataStore Lcom/season/abilities/storage/PlayerDataStore;
L172:   invokevirtual Method com/season/abilities/storage/PlayerDataStore save ()V

        .stack same
L175:   aconst_null
L176:   putstatic Field com/season/abilities/SeasonAbilitiesPlugin instance Lcom/season/abilities/SeasonAbilitiesPlugin;
L179:   return
L180:   
        .linenumbertable
            L0 832
            L7 833
            L14 835
            L21 836
            L28 838
            L35 839
            L42 841
            L49 842
            L56 844
            L63 845
            L70 847
            L77 848
            L84 850
            L91 851
            L98 853
            L105 854
            L112 856
            L119 857
            L126 859
            L133 860
            L140 861
            L154 862
            L161 865
            L168 866
            L175 868
            L179 869
        .end linenumbertable
    .end code
.end method

.method public static getInstance : ()Lcom/season/abilities/SeasonAbilitiesPlugin;
    .code stack 1 locals 0
L0:     getstatic Field com/season/abilities/SeasonAbilitiesPlugin instance Lcom/season/abilities/SeasonAbilitiesPlugin;
L3:     areturn
L4:     
        .linenumbertable
            L0 872
        .end linenumbertable
    .end code
.end method

.method public getDataStore : ()Lcom/season/abilities/storage/PlayerDataStore;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin dataStore Lcom/season/abilities/storage/PlayerDataStore;
L4:     areturn
L5:     
        .linenumbertable
            L0 876
        .end linenumbertable
    .end code
.end method

.method public getClassRegistry : ()Lcom/season/abilities/clazz/ClassRegistry;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin registry Lcom/season/abilities/clazz/ClassRegistry;
L4:     areturn
L5:     
        .linenumbertable
            L0 880
        .end linenumbertable
    .end code
.end method

.method private migrateDataFolder : ()V
    .code stack 6 locals 8
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L4:     astore_1
L5:     new java/io/File
L8:     dup
L9:     aload_1
L10:    invokevirtual Method java/io/File getParentFile ()Ljava/io/File;
L13:    ldc_w "SeasonAbilities"
L16:    invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L19:    astore_2
L20:    aload_1
L21:    invokevirtual Method java/io/File exists ()Z
L24:    ifne L34
L27:    aload_2
L28:    invokevirtual Method java/io/File isDirectory ()Z
L31:    ifne L35

        .stack append Object java/io/File Object java/io/File
L34:    return
        .catch java/io/IOException from L35 to L140 using L143

        .stack same
L35:    aload_1
L36:    invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L39:    iconst_0
L40:    anewarray java/nio/file/attribute/FileAttribute
L43:    invokestatic Method java/nio/file/Files createDirectories (Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
L46:    pop
L47:    aload_2
L48:    invokevirtual Method java/io/File listFiles ()[Ljava/io/File;
L51:    astore_3
L52:    aload_3
L53:    ifnull L130
L56:    aload_3
L57:    astore 4
L59:    aload 4
L61:    arraylength
L62:    istore 5
L64:    iconst_0
L65:    istore 6

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object java/io/File Object java/io/File Object [Ljava/io/File; Object [Ljava/io/File; Integer Integer
            stack
        .end stack
L67:    iload 6
L69:    iload 5
L71:    if_icmpge L130
L74:    aload 4
L76:    iload 6
L78:    aaload
L79:    astore 7
L81:    aload 7
L83:    invokevirtual Method java/io/File isFile ()Z
L86:    ifeq L124
L89:    aload 7
L91:    invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L94:    new java/io/File
L97:    dup
L98:    aload_1
L99:    aload 7
L101:   invokevirtual Method java/io/File getName ()Ljava/lang/String;
L104:   invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L107:   invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L110:   iconst_1
L111:   anewarray java/nio/file/CopyOption
L114:   dup
L115:   iconst_0
L116:   getstatic Field java/nio/file/StandardCopyOption REPLACE_EXISTING Ljava/nio/file/StandardCopyOption;
L119:   aastore
L120:   invokestatic Method java/nio/file/Files copy (Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
L123:   pop

        .stack same
L124:   iinc 6 1
L127:   goto L67

        .stack chop 3
L130:   aload_0
L131:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L134:   ldc_w "Copied config and player data from plugins/SeasonAbilities (you can delete that folder once everything looks right)."
L137:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L140:   goto L158

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object java/io/File Object java/io/File
            stack Object java/io/IOException
        .end stack
L143:   astore_3
L144:   aload_0
L145:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L148:   getstatic Field java/util/logging/Level WARNING Ljava/util/logging/Level;
L151:   ldc_w "Could not copy data from plugins/SeasonAbilities"
L154:   aload_3
L155:   invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack same
L158:   return
L159:   
        .linenumbertable
            L0 888
            L5 889
            L20 890
            L34 891
            L35 894
            L47 895
            L52 896
            L56 897
            L81 898
            L89 899
            L124 897
            L130 904
            L140 908
            L143 906
            L144 907
            L158 909
        .end linenumbertable
    .end code
.end method

.method public getBypass : ()Lcom/season/abilities/ability/BypassService;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin bypass Lcom/season/abilities/ability/BypassService;
L4:     areturn
L5:     
        .linenumbertable
            L0 912
        .end linenumbertable
    .end code
.end method

.method public getAbilities : ()Lcom/season/abilities/ability/AbilityService;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L4:     areturn
L5:     
        .linenumbertable
            L0 916
        .end linenumbertable
    .end code
.end method

.method public getWebwalker : ()Lcom/season/abilities/effect/WebwalkerService;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin webwalker Lcom/season/abilities/effect/WebwalkerService;
L4:     areturn
L5:     
        .linenumbertable
            L0 920
        .end linenumbertable
    .end code
.end method

.method public getClassRoll : ()Lcom/season/abilities/roll/ClassRoll;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin classRoll Lcom/season/abilities/roll/ClassRoll;
L4:     areturn
L5:     
        .linenumbertable
            L0 924
        .end linenumbertable
    .end code
.end method

.method public getExtraToken : ()Lcom/season/abilities/menu/ExtraToken;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin extraToken Lcom/season/abilities/menu/ExtraToken;
L4:     areturn
L5:     
        .linenumbertable
            L0 928
        .end linenumbertable
    .end code
.end method

.method public getResetToken : ()Lcom/season/abilities/menu/ResetToken;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin resetToken Lcom/season/abilities/menu/ResetToken;
L4:     areturn
L5:     
        .linenumbertable
            L0 932
        .end linenumbertable
    .end code
.end method

.method public getClassManager : ()Lcom/season/abilities/clazz/ClassManager;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin classManager Lcom/season/abilities/clazz/ClassManager;
L4:     areturn
L5:     
        .linenumbertable
            L0 936
        .end linenumbertable
    .end code
.end method

.method public getEffectService : ()Lcom/season/abilities/ability/ClassEffectService;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin effectService Lcom/season/abilities/ability/ClassEffectService;
L4:     areturn
L5:     
        .linenumbertable
            L0 940
        .end linenumbertable
    .end code
.end method

.method public getWorldHideService : ()Lcom/season/abilities/hide/WorldHideService;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin worldHideService Lcom/season/abilities/hide/WorldHideService;
L4:     areturn
L5:     
        .linenumbertable
            L0 944
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$convertOldText$11 : (Ljava/lang/Object;)Ljava/lang/Object;
    .code stack 1 locals 2
L0:     aload_0
L1:     instanceof java/lang/String
L4:     ifeq L19
L7:     aload_0
L8:     checkcast java/lang/String
L11:    astore_1
L12:    aload_1
L13:    invokestatic Method com/season/abilities/SeasonAbilitiesPlugin convertColors (Ljava/lang/String;)Ljava/lang/String;
L16:    goto L20

        .stack same
L19:    aload_0

        .stack stack_1 Object java/lang/Object
L20:    areturn
L21:    
        .linenumbertable
            L0 820
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$addGuideLine$10 : (Ljava/lang/String;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     ldc_w "/guide"
L4:     invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L7:     ireturn
L8:     
        .linenumbertable
            L0 785
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$addIfMissing$9 : (Ljava/lang/String;Ljava/lang/String;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L4:     aload_0
L5:     invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 769
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$addUpgrades$8 : (Ljava/lang/String;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L4:     ldc_w "WEBWALKER"
L7:     invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L10:    ireturn
L11:    
        .linenumbertable
            L0 750
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$migrateV11$7 : (Ljava/lang/String;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L4:     ldc_w "BACKSTAB"
L7:     invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L10:    ireturn
L11:    
        .linenumbertable
            L0 690
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$migrateV11$6 : (Ljava/lang/String;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L4:     ldc_w "REGENERATION"
L7:     invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L10:    ireturn
L11:    
        .linenumbertable
            L0 679
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$migrateV11$5 : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     ldc_w "SWORD_DAMAGE:15%"
L4:     invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L7:     ifeq L16
L10:    ldc_w "SWORD_DAMAGE:15%"
L13:    goto L17

        .stack same
L16:    aload_0

        .stack stack_1 Object java/lang/String
L17:    areturn
L18:    
        .linenumbertable
            L0 672
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$migrateV11$4 : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     ldc_w "MAX_HEALTH:-4"
L4:     invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L7:     ifeq L16
L10:    ldc_w "MAX_HEALTH:-6"
L13:    goto L17

        .stack same
L16:    aload_0

        .stack stack_1 Object java/lang/String
L17:    areturn
L18:    
        .linenumbertable
            L0 668
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$migrateV11$3 : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L4:     ldc_w "WEBWALKER"
L7:     invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L10:    ifne L26
L13:    aload_0
L14:    invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L17:    ldc_w "SILKSTRIDE"
L20:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L23:    ifeq L32

        .stack same
L26:    ldc_w "WEBWALKER:1"
L29:    goto L33

        .stack same
L32:    aload_0

        .stack stack_1 Object java/lang/String
L33:    areturn
L34:    
        .linenumbertable
            L0 660
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$migrateV11$2 : (Ljava/lang/String;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L4:     ldc_w "WEBWALKER"
L7:     invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L10:    ifne L26
L13:    aload_0
L14:    invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L17:    ldc_w "SILKSTRIDE"
L20:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L23:    ifeq L30

        .stack same
L26:    iconst_1
L27:    goto L31

        .stack same
L30:    iconst_0

        .stack stack_1 Integer
L31:    ireturn
L32:    
        .linenumbertable
            L0 657
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$migrateConfig$1 : (Ljava/lang/String;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method java/lang/String toLowerCase ()Ljava/lang/String;
L4:     ldc_w "right-click"
L7:     invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L10:    ireturn
L11:    
        .linenumbertable
            L0 232
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$migrateConfig$0 : (Ljava/lang/String;)Z
    .code stack 2 locals 1
L0:     aload_0
L1:     ldc_w "{players}"
L4:     invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L7:     ifne L20
L10:    aload_0
L11:    ldc_w "{online}"
L14:    invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L17:    ifeq L24

        .stack same
L20:    iconst_1
L21:    goto L25

        .stack same
L24:    iconst_0

        .stack stack_1 Integer
L25:    ireturn
L26:    
        .linenumbertable
            L0 218
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 6 locals 0
L0:     ldc_w "berserker"
L3:     ldc_w "knight"
L6:     ldc_w "healer"
L9:     ldc_w "assassin"
L12:    ldc_w "thor"
L15:    ldc_w "bloodlust"
L18:    invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L21:    putstatic Field com/season/abilities/SeasonAbilitiesPlugin NEW_CLASSES_V7 Ljava/util/List;
L24:    return
L25:    
        .linenumbertable
            L0 49
            L18 50
            L24 49
        .end linenumbertable
    .end code
.end method
.sourcefile "SeasonAbilitiesPlugin.java"
.bootstrapmethods
.innerclasses
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_209] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "SeasonAbilities enabled (season: \u0001, join-mode: \u0001, world-hide: \u0001)" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
.const [_221] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1267] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_229] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1253] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_237] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_243] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_248] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.special" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_277] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.rarity" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_279] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.unlock-task" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_293] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.rarity" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_355] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "messages.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_384] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.description" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_388] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.tag" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_399] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_809] String "classes.\u0001.symbol" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_442] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_809] String "Classes: Bloodlust + Assassin are now the only Legendary classes (legendary weight \u0001 -> \u0001)" : makeConcatWithConstants (DD)Ljava/lang/String;
.const [_509] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_923] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_511] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_917] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/UnaryOperator;
.const [_520] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_899] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/UnaryOperator;
.const [_521] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_893] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/UnaryOperator;
.const [_527] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_885] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_531] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_879] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_565] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_849] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_569] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_809] String "classes.\u0001.upgrade" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_570] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_809] String "classes.\u0001.upgrade.effects" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_572] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_809] String "classes.\u0001.upgrade.description" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_578] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_832] MethodType (Ljava/lang/String;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_587] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_798] MethodType (Ljava/lang/Object;)Z [_821] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_591] = Utf8 ()Lorg/bukkit/configuration/file/YamlConfiguration;
.const [_602] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_809] String "&\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_604] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_798] MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_788] MethodType (Ljava/lang/Object;)Ljava/lang/Object; : apply ()Ljava/util/function/Function;
.const [_788] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$convertOldText$11 (Ljava/lang/Object;)Ljava/lang/Object;
.const [_798] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;
.const [_809] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;
.const [_821] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$addGuideLine$10 (Ljava/lang/String;)Z
.const [_832] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$addIfMissing$9 (Ljava/lang/String;Ljava/lang/String;)Z
.const [_849] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$addUpgrades$8 (Ljava/lang/String;)Z
.const [_874] = Utf8 (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
.const [_879] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$7 (Ljava/lang/String;)Z
.const [_885] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$6 (Ljava/lang/String;)Z
.const [_893] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$5 (Ljava/lang/String;)Ljava/lang/String;
.const [_899] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$4 (Ljava/lang/String;)Ljava/lang/String;
.const [_917] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$3 (Ljava/lang/String;)Ljava/lang/String;
.const [_923] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$2 (Ljava/lang/String;)Z
.const [_1125] = Utf8 (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
.const [_1253] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateConfig$1 (Ljava/lang/String;)Z
.const [_1267] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateConfig$0 (Ljava/lang/String;)Z
.const [_1340] = Utf8 (Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/ResetToken;Lcom/season/abilities/clazz/ClassEditor;Lcom/season/abilities/effect/WebwalkerService;Lcom/season/abilities/ability/BypassService;Lcom/season/abilities/menu/ExtraToken;Lcom/season/abilities/roll/ClassRoll;Lcom/season/abilities/roll/RollMenu;)V
.const [_1395] = Utf8 (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V
.end class
