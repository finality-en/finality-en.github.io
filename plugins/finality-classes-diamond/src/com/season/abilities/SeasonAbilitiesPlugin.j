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
            L4 83
        .end linenumbertable
    .end code
.end method

.method private stripMaces : ()Z
    .code stack 4 locals 13
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L4:     astore_1
L5:     iconst_0
L6:     istore_2
L7:     aload_1
L8:     ldc "classes"
L10:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L13:    ifeq L297
L16:    aload_1
L17:    ldc "classes"
L19:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L22:    iconst_0
L23:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L28:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L33:    astore_3

        .stack append Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/Iterator
L34:    aload_3
L35:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L40:    ifeq L297
L43:    aload_3
L44:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L49:    checkcast java/lang/String
L52:    astore 4
L54:    aload 4
L56:    invokedynamic [_58]
L61:    astore 5
L63:    aload 4
L65:    invokedynamic [_62]
L70:    astore 6
L72:    aload_1
L73:    aload 5
L75:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L78:    astore 7
L80:    new java/util/ArrayList
L83:    dup
L84:    invokespecial Method java/util/ArrayList <init> ()V
L87:    astore 8
L89:    aload 7
L91:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L96:    astore 9

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/Iterator Object java/lang/String Object java/lang/String Object java/lang/String Object java/util/List Object java/util/List Object java/util/Iterator
            stack
        .end stack
L98:    aload 9
L100:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L105:   ifeq L149
L108:   aload 9
L110:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L115:   checkcast java/lang/String
L118:   astore 10
L120:   aload 10
L122:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L125:   invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L128:   ldc "MACE_"
L130:   invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L133:   ifne L146
L136:   aload 8
L138:   aload 10
L140:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L145:   pop

        .stack same
L146:   goto L98

        .stack chop 1
L149:   aload 8
L151:   invokeinterface InterfaceMethod java/util/List size ()I 1
L156:   aload 7
L158:   invokeinterface InterfaceMethod java/util/List size ()I 1
L163:   if_icmpeq L176
L166:   aload_1
L167:   aload 5
L169:   aload 8
L171:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L174:   iconst_1
L175:   istore_2

        .stack same
L176:   aload_1
L177:   aload 6
L179:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L182:   astore 9
L184:   new java/util/ArrayList
L187:   dup
L188:   invokespecial Method java/util/ArrayList <init> ()V
L191:   astore 10
L193:   aload 9
L195:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L200:   astore 11

        .stack append Object java/util/List Object java/util/List Object java/util/Iterator
L202:   aload 11
L204:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L209:   ifeq L272
L212:   aload 11
L214:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L219:   checkcast java/lang/String
L222:   astore 12
L224:   aload 10
L226:   aload 12
L228:   ldc "Shrugs off mace smashes."
L230:   ldc "Shrugs off hits."
L232:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L235:   ldc "swords, axes, maces and bows."
L237:   ldc "swords, axes and bows."
L239:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L242:   ldc " mace smashes"
L244:   ldc " hits"
L246:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L249:   ldc ", maces"
L251:   ldc ""
L253:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L256:   ldc " maces"
L258:   ldc ""
L260:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L263:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L268:   pop
L269:   goto L202

        .stack chop 1
L272:   aload 10
L274:   aload 9
L276:   invokeinterface InterfaceMethod java/util/List equals (Ljava/lang/Object;)Z 2
L281:   ifne L294
L284:   aload_1
L285:   aload 6
L287:   aload 10
L289:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L292:   iconst_1
L293:   istore_2

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/Iterator
            stack
        .end stack
L294:   goto L34

        .stack chop 1
L297:   aload_1
L298:   ldc "abilities.thor.weapons"
L300:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L303:   astore_3
L304:   aload_3
L305:   ldc "mace"
L307:   invokeinterface InterfaceMethod java/util/List remove (Ljava/lang/Object;)Z 2
L312:   ifeq L324
L315:   aload_1
L316:   ldc "abilities.thor.weapons"
L318:   aload_3
L319:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L322:   iconst_1
L323:   istore_2

        .stack append Object java/util/List
L324:   iload_2
L325:   ifeq L337
L328:   aload_0
L329:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L332:   ldc "Diamond SMP build: removed mace effects / lore from the config"
L334:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V

        .stack same
L337:   iload_2
L338:   ireturn
L339:   
        .linenumbertable
            L0 51
            L5 52
            L7 53
            L16 54
            L54 55
            L72 56
            L89 57
            L149 58
            L176 59
            L193 60
            L246 61
            L263 60
            L272 62
            L294 63
            L297 65
            L304 66
            L324 67
            L337 68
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
            L0 89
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
            L0 94
            L8 95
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
            L0 99
            L7 100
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
            L0 104
            L7 105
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
            L0 111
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
            L0 115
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
L734:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents [_309] 3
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
L794:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents [_309] 3
L799:   aload_0
L800:   getfield Field com/season/abilities/SeasonAbilitiesPlugin nametags Lcom/season/abilities/hook/Nametags;
L803:   invokevirtual Method com/season/abilities/hook/Nametags start ()V
L806:   aload_0
L807:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getServer ()Lorg/bukkit/Server;
L810:   invokeinterface InterfaceMethod org/bukkit/Server getPluginManager ()Lorg/bukkit/plugin/PluginManager; 1
L815:   aload_0
L816:   getfield Field com/season/abilities/SeasonAbilitiesPlugin abilities Lcom/season/abilities/ability/AbilityService;
L819:   aload_0
L820:   invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvents [_309] 3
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
L876:   invokespecial Method com/season/abilities/clazz/ClassCommand <init> [_427]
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
L1064:  invokedynamic [_496]
L1069:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L1072:  return
L1073:  
        .linenumbertable
            L0 129
            L4 130
            L8 131
            L15 132
            L19 133
            L23 135
            L35 136
            L42 138
            L57 139
            L73 141
            L93 142
            L109 143
            L120 144
            L136 145
            L147 146
            L163 147
            L180 148
            L193 149
            L201 150
            L209 151
            L220 152
            L234 153
            L242 154
            L250 155
            L266 156
            L277 158
            L289 160
            L320 162
            L347 164
            L375 165
            L397 166
            L419 167
            L446 168
            L480 169
            L496 170
            L516 171
            L535 172
            L551 173
            L570 174
            L577 175
            L592 176
            L601 177
            L613 178
            L624 179
            L640 180
            L651 181
            L663 182
            L682 183
            L689 184
            L700 185
            L720 186
            L739 187
            L746 188
            L753 189
            L764 190
            L780 191
            L799 192
            L806 193
            L825 194
            L832 196
            L881 198
            L890 199
            L899 200
            L904 201
            L914 202
            L921 203
            L928 205
            L937 206
            L942 207
            L949 208
            L956 211
            L976 213
            L988 214
            L998 217
            L1001 215
            L1003 216
            L1018 220
            L1025 221
            L1032 222
            L1039 223
            L1054 224
            L1061 225
            L1069 223
            L1072 226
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
L16:    if_icmpne L108
L19:    new java/util/ArrayList
L22:    dup
L23:    aload_1
L24:    ldc_w "menu.class-lore"
L27:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L30:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L33:    astore_3
L34:    aload_3
L35:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L40:    invokedynamic [_514]
L45:    invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L50:    ifeq L106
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
L80:    ldc ""
L82:    invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L87:    aload_3
L88:    iload 4
L90:    ldc_w "&8Players: &f{players}{limit} &8(&7{online} online&8)"
L93:    invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L98:    aload_1
L99:    ldc_w "menu.class-lore"
L102:   aload_3
L103:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 1
L106:   iconst_5
L107:   istore_2

        .stack chop 1
L108:   iload_2
L109:   iconst_5
L110:   if_icmpne L196
L113:   new java/util/ArrayList
L116:   dup
L117:   aload_1
L118:   ldc_w "menu.class-lore"
L121:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L124:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L127:   astore_3
L128:   aload_3
L129:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L134:   invokedynamic [_535]
L139:   invokeinterface InterfaceMethod java/util/stream/Stream noneMatch (Ljava/util/function/Predicate;)Z 2
L144:   ifeq L193
L147:   aload_3
L148:   ldc_w "{status}"
L151:   invokeinterface InterfaceMethod java/util/List indexOf (Ljava/lang/Object;)I 2
L156:   istore 4
L158:   aload_3
L159:   iload 4
L161:   ifge L173
L164:   aload_3
L165:   invokeinterface InterfaceMethod java/util/List size ()I 1
L170:   goto L177

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack Object java/util/List
        .end stack
L173:   iload 4
L175:   iconst_1
L176:   iadd

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack Object java/util/List Integer
        .end stack
L177:   ldc_w "&8Right-click for player info"
L180:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L185:   aload_1
L186:   ldc_w "menu.class-lore"
L189:   aload_3
L190:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 1
L193:   bipush 6
L195:   istore_2

        .stack chop 1
L196:   iload_2
L197:   bipush 6
L199:   if_icmpne L427
L202:   aload_0
L203:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L206:   astore_3
L207:   aload_3
L208:   ifnonnull L215
L211:   aconst_null
L212:   goto L221

        .stack append Object org/bukkit/configuration/file/YamlConfiguration
L215:   aload_3
L216:   ldc "classes"
L218:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L221:   astore 4
L223:   aload 4
L225:   ifnull L375
L228:   getstatic Field com/season/abilities/SeasonAbilitiesPlugin NEW_CLASSES_V7 Ljava/util/List;
L231:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L236:   astore 5

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L238:   aload 5
L240:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L245:   ifeq L375
L248:   aload 5
L250:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L255:   checkcast java/lang/String
L258:   astore 6
L260:   aload_1
L261:   aload 6
L263:   invokedynamic [_548]
L268:   iconst_1
L269:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L272:   ifne L372
L275:   aload 4
L277:   aload 6
L279:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L284:   ifeq L372
L287:   aload 4
L289:   aload 6
L291:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L296:   astore 7
L298:   aload 7
L300:   iconst_1
L301:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L306:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L311:   astore 8

        .stack append Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L313:   aload 8
L315:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L320:   ifeq L372
L323:   aload 8
L325:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L330:   checkcast java/lang/String
L333:   astore 9
L335:   aload 7
L337:   aload 9
L339:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L344:   ifne L369
L347:   aload_1
L348:   aload 6
L350:   aload 9
L352:   invokedynamic [_555]
L357:   aload 7
L359:   aload 9
L361:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection get (Ljava/lang/String;)Ljava/lang/Object; 2
L366:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L369:   goto L313

        .stack chop 3
L372:   goto L238

        .stack chop 1
L375:   new java/util/ArrayList
L378:   dup
L379:   aload_1
L380:   ldc_w "menu.class-lore"
L383:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L386:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L389:   astore 5
L391:   aload 5
L393:   ldc_w "{lock}"
L396:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L401:   ifne L424
L404:   aload 5
L406:   iconst_0
L407:   ldc_w "{lock}"
L410:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L415:   aload_1
L416:   ldc_w "menu.class-lore"
L419:   aload 5
L421:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Object java/util/List
L424:   bipush 7
L426:   istore_2

        .stack chop 3
L427:   iload_2
L428:   bipush 7
L430:   if_icmpne L657
L433:   getstatic Field com/season/abilities/SeasonAbilitiesPlugin NEW_CLASSES_V7 Ljava/util/List;
L436:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L441:   astore_3

        .stack append Object java/util/Iterator
L442:   aload_3
L443:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L448:   ifeq L509
L451:   aload_3
L452:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L457:   checkcast java/lang/String
L460:   astore 4
L462:   aload_1
L463:   aload 4
L465:   invokedynamic [_548]
L470:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L473:   ifeq L506
L476:   aload_1
L477:   aload 4
L479:   invokedynamic [_565]
L484:   iconst_1
L485:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L488:   ifne L506
L491:   aload_1
L492:   aload 4
L494:   invokedynamic [_565]
L499:   iconst_1
L500:   invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L503:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L506:   goto L442

        .stack chop 1
L509:   ldc_w "LIGHTNING_ROD"
L512:   aload_1
L513:   ldc_w "classes.thor.icon"
L516:   ldc ""
L518:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L521:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L524:   ifeq L537
L527:   aload_1
L528:   ldc_w "classes.thor.icon"
L531:   ldc_w "GOLDEN_AXE"
L534:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L537:   new java/util/ArrayList
L540:   dup
L541:   aload_1
L542:   ldc_w "menu.class-lore"
L545:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L548:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L551:   astore_3
L552:   aload_3
L553:   ldc_w "{type}"
L556:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L561:   ifne L605
L564:   aload_3
L565:   ldc_w "{lock}"
L568:   invokeinterface InterfaceMethod java/util/List indexOf (Ljava/lang/Object;)I 2
L573:   istore 4
L575:   aload_3
L576:   iload 4
L578:   ifge L585
L581:   iconst_0
L582:   goto L589

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack Object java/util/List
        .end stack
L585:   iload 4
L587:   iconst_1
L588:   iadd

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Integer
            stack Object java/util/List Integer
        .end stack
L589:   ldc_w "{type}"
L592:   invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L597:   aload_1
L598:   ldc_w "menu.class-lore"
L601:   aload_3
L602:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 1
L605:   ldc_w "&8Select Your Class"
L608:   aload_1
L609:   ldc_w "menu.title"
L612:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L615:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L618:   ifeq L631
L621:   aload_1
L622:   ldc_w "menu.title"
L625:   ldc_w "&8Select Your Class &7({selected}/{slots})"
L628:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L631:   aload_1
L632:   ldc_w "abilities.vanish-on-kill.speed-level"
L635:   iconst_3
L636:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L639:   iconst_1
L640:   if_icmpne L654
L643:   aload_1
L644:   ldc_w "abilities.vanish-on-kill.speed-level"
L647:   iconst_3
L648:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L651:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L654:   bipush 8
L656:   istore_2

        .stack chop 1
L657:   iload_2
L658:   bipush 8
L660:   if_icmpne L864
L663:   ldc_w "healer"
L666:   ldc_w "common"
L669:   ldc_w "knight"
L672:   ldc_w "common"
L675:   ldc_w "assassin"
L678:   ldc_w "rare"
L681:   ldc_w "berserker"
L684:   ldc_w "rare"
L687:   ldc_w "bloodlust"
L690:   ldc_w "epic"
L693:   ldc_w "thor"
L696:   ldc_w "legendary"
L699:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L702:   astore_3
L703:   aload_3
L704:   invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L709:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L714:   astore 4

        .stack append Object java/util/Map Object java/util/Iterator
L716:   aload 4
L718:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L723:   ifeq L861
L726:   aload 4
L728:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L733:   checkcast java/util/Map$Entry
L736:   astore 5
L738:   aload 5
L740:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L745:   checkcast java/lang/String
L748:   invokedynamic [_548]
L753:   astore 6
L755:   aload_1
L756:   aload 6
L758:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L761:   ifeq L797
L764:   aload_1
L765:   aload 6
L767:   invokedynamic [_637]
L772:   iconst_1
L773:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L776:   ifne L797
L779:   aload_1
L780:   aload 6
L782:   invokedynamic [_637]
L787:   aload 5
L789:   invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L794:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Object java/util/Map$Entry Object java/lang/String
L797:   aload_1
L798:   aload 6
L800:   invokedynamic [_641]
L805:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L808:   astore 7
L810:   aload 7
L812:   invokeinterface InterfaceMethod java/util/List size ()I 1
L817:   iconst_1
L818:   if_icmpne L858
L821:   aload 7
L823:   iconst_0
L824:   invokeinterface InterfaceMethod java/util/List get (I)Ljava/lang/Object; 2
L829:   checkcast java/lang/String
L832:   ldc_w "[task]"
L835:   invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L838:   ifeq L858
L841:   aload_1
L842:   aload 6
L844:   invokedynamic [_641]
L849:   ldc_w "&7Win &fKOTH&7 for a &6Special Class Roll&7."
L852:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L855:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 2
L858:   goto L716

        .stack chop 1
L861:   bipush 9
L863:   istore_2

        .stack chop 1
L864:   iload_2
L865:   bipush 9
L867:   if_icmpne L976
L870:   ldc_w "&8[&6Seasons&8] "
L873:   aload_1
L874:   ldc_w "messages.prefix"
L877:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L880:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L883:   ifeq L896
L886:   aload_1
L887:   ldc_w "messages.prefix"
L890:   ldc_w "&8[&6Class&8] "
L893:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L896:   ldc_w "common"
L899:   aload_1
L900:   ldc_w "classes.knight.rarity"
L903:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L906:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L909:   ifeq L922
L912:   aload_1
L913:   ldc_w "classes.knight.rarity"
L916:   ldc_w "rare"
L919:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L922:   ldc_w "rare"
L925:   aload_1
L926:   ldc_w "classes.berserker.rarity"
L929:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L932:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L935:   ifeq L948
L938:   aload_1
L939:   ldc_w "classes.berserker.rarity"
L942:   ldc_w "common"
L945:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L948:   aload_1
L949:   ldc_w "abilities.vanish-on-kill.speed-seconds"
L952:   bipush 10
L954:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L957:   iconst_5
L958:   if_icmpne L973
L961:   aload_1
L962:   ldc_w "abilities.vanish-on-kill.speed-seconds"
L965:   bipush 10
L967:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L970:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L973:   bipush 10
L975:   istore_2

        .stack same
L976:   iload_2
L977:   bipush 10
L979:   if_icmpne L990
L982:   aload_0
L983:   aload_1
L984:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin migrateV11 (Lorg/bukkit/configuration/file/FileConfiguration;)V
L987:   bipush 11
L989:   istore_2

        .stack same
L990:   iload_2
L991:   bipush 11
L993:   if_icmpne L1004
L996:   aload_0
L997:   aload_1
L998:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin addUpgrades (Lorg/bukkit/configuration/file/FileConfiguration;)V
L1001:  bipush 12
L1003:  istore_2

        .stack same
L1004:  iload_2
L1005:  bipush 12
L1007:  if_icmpne L1326
L1010:  ldc_w "assassin"
L1013:  iconst_2
L1014:  anewarray java/lang/String
L1017:  dup
L1018:  iconst_0
L1019:  ldc_w "rare"
L1022:  aastore
L1023:  dup
L1024:  iconst_1
L1025:  ldc_w "legendary"
L1028:  aastore
L1029:  ldc_w "bloodlust"
L1032:  iconst_2
L1033:  anewarray java/lang/String
L1036:  dup
L1037:  iconst_0
L1038:  ldc_w "epic"
L1041:  aastore
L1042:  dup
L1043:  iconst_1
L1044:  ldc_w "legendary"
L1047:  aastore
L1048:  ldc_w "thor"
L1051:  iconst_2
L1052:  anewarray java/lang/String
L1055:  dup
L1056:  iconst_0
L1057:  ldc_w "legendary"
L1060:  aastore
L1061:  dup
L1062:  iconst_1
L1063:  ldc_w "epic"
L1066:  aastore
L1067:  invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L1070:  astore_3
L1071:  aload_3
L1072:  invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L1077:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L1082:  astore 4

        .stack append Object java/util/Map Object java/util/Iterator
L1084:  aload 4
L1086:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L1091:  ifeq L1168
L1094:  aload 4
L1096:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L1101:  checkcast java/util/Map$Entry
L1104:  astore 5
L1106:  aload 5
L1108:  invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L1113:  checkcast java/lang/String
L1116:  invokedynamic [_677]
L1121:  astore 6
L1123:  aload 5
L1125:  invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L1130:  checkcast [Ljava/lang/String;
L1133:  iconst_0
L1134:  aaload
L1135:  aload_1
L1136:  aload 6
L1138:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L1141:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1144:  ifeq L1165
L1147:  aload_1
L1148:  aload 6
L1150:  aload 5
L1152:  invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L1157:  checkcast [Ljava/lang/String;
L1160:  iconst_1
L1161:  aaload
L1162:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same_extended
L1165:  goto L1084

        .stack chop 1
L1168:  aload_1
L1169:  ldc_w "abilities.sanctuary.self-heal-multiplier"
L1172:  ldc2_w 7.5e0
L1175:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1178:  ldc2_w 3e0
L1181:  dcmpl
L1182:  ifne L1198
L1185:  aload_1
L1186:  ldc_w "abilities.sanctuary.self-heal-multiplier"
L1189:  ldc2_w 7.5e0
L1192:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L1195:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1198:  aload_1
L1199:  ldc_w "abilities.sanctuary.team-heal-multiplier"
L1202:  ldc2_w 3.75e0
L1205:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1208:  ldc2_w 1.5e0
L1211:  dcmpl
L1212:  ifne L1228
L1215:  aload_1
L1216:  ldc_w "abilities.sanctuary.team-heal-multiplier"
L1219:  ldc2_w 3.75e0
L1222:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L1225:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1228:  aload_1
L1229:  ldc_w "abilities.bloodlust.damage-per-stack"
L1232:  bipush 30
L1234:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L1237:  bipush 10
L1239:  if_icmpne L1254
L1242:  aload_1
L1243:  ldc_w "abilities.bloodlust.damage-per-stack"
L1246:  bipush 30
L1248:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1251:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1254:  aload_1
L1255:  ldc_w "abilities.bloodlust.chain.damage-per-hit"
L1258:  ldc2_w 9e0
L1261:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1264:  ldc2_w 3e0
L1267:  dcmpl
L1268:  ifne L1283
L1271:  aload_1
L1272:  ldc_w "abilities.bloodlust.chain.damage-per-hit"
L1275:  bipush 9
L1277:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1280:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1283:  aload_1
L1284:  ldc_w "upgrade.class-menu"
L1287:  aconst_null
L1288:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1291:  aload_1
L1292:  ldc_w "upgrade.menu.class-lore"
L1295:  aconst_null
L1296:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1299:  aload_1
L1300:  ldc_w "upgrade.menu.class-name"
L1303:  aconst_null
L1304:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1307:  aload_1
L1308:  ldc_w "upgrade.menu.status"
L1311:  aconst_null
L1312:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1315:  aload_1
L1316:  ldc_w "upgrade.next-line"
L1319:  aconst_null
L1320:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1323:  bipush 13
L1325:  istore_2

        .stack chop 1
L1326:  iload_2
L1327:  bipush 13
L1329:  if_icmpne L1715
L1332:  aload_1
L1333:  ldc "abilities.thor.weapons"
L1335:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L1338:  ifeq L1362
L1341:  aload_1
L1342:  ldc "abilities.thor.weapons"
L1344:  ldc_w "sword"
L1347:  ldc_w "axe"
L1350:  ldc_w "bow"
L1353:  ldc_w "crossbow"
L1356:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1359:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1362:  aload_1
L1363:  ldc_w "abilities.thor.hit-damage"
L1366:  aconst_null
L1367:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1370:  aload_1
L1371:  ldc_w "abilities.thor.smash-damage"
L1374:  aconst_null
L1375:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1378:  aload_1
L1379:  ldc_w "abilities.bloodlust.chain.max-hits"
L1382:  iconst_0
L1383:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L1386:  iconst_5
L1387:  if_icmpne L1401
L1390:  aload_1
L1391:  ldc_w "abilities.bloodlust.chain.max-hits"
L1394:  iconst_0
L1395:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1398:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1401:  aload_1
L1402:  ldc_w "abilities.bleed.damage"
L1405:  ldc2_w 2e0
L1408:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1411:  dconst_1
L1412:  dcmpl
L1413:  ifne L1429
L1416:  aload_1
L1417:  ldc_w "abilities.bleed.damage"
L1420:  ldc2_w 2e0
L1423:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L1426:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1429:  aload_1
L1430:  ldc_w "abilities.bleed.damage-every-seconds"
L1433:  ldc2_w 5e0
L1436:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L1439:  ldc2_w 2.5e0
L1442:  dcmpl
L1443:  ifne L1457
L1446:  aload_1
L1447:  ldc_w "abilities.bleed.damage-every-seconds"
L1450:  iconst_5
L1451:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L1454:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1457:  new java/util/ArrayList
L1460:  dup
L1461:  aload_1
L1462:  ldc_w "menu.class-lore"
L1465:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L1468:  invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L1471:  astore_3
L1472:  aload_3
L1473:  ldc_w "&8Ability"
L1476:  invokeinterface InterfaceMethod java/util/List remove (Ljava/lang/Object;)Z 2
L1481:  ifeq L1514
L1484:  aload_3
L1485:  iconst_0
L1486:  aload_3
L1487:  ldc_w "{effects}"
L1490:  invokeinterface InterfaceMethod java/util/List indexOf (Ljava/lang/Object;)I 2
L1495:  invokestatic Method java/lang/Math max (II)I
L1498:  ldc_w "&fAbility"
L1501:  invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3
L1506:  aload_1
L1507:  ldc_w "menu.class-lore"
L1510:  aload_3
L1511:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Object java/util/List
L1514:  ldc_w "&8\u00B7 &f{effect}"
L1517:  aload_1
L1518:  ldc_w "menu.effect-line"
L1521:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L1524:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1527:  ifeq L1540
L1530:  aload_1
L1531:  ldc_w "menu.effect-line"
L1534:  ldc_w "&8\u00B7 &7{effect}"
L1537:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1540:  ldc_w "&8How to upgrade"
L1543:  aload_1
L1544:  ldc_w "upgrade.lore.upgrade-header"
L1547:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L1550:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1553:  ifeq L1566
L1556:  aload_1
L1557:  ldc_w "upgrade.lore.upgrade-header"
L1560:  ldc_w "&fHow to upgrade"
L1563:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L1566:  aload_0
L1567:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L1570:  astore 4
L1572:  aload_1
L1573:  aload 4
L1575:  ldc_w "assassin"
L1578:  ldc_w "&7Strike from the shadows."
L1581:  ldc_w "&7Vanish completely after a kill."
L1584:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1587:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescriptionIf (Lorg/bukkit/configuration/file/FileConfiguration;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L1590:  aload_1
L1591:  aload 4
L1593:  ldc_w "bloodlust"
L1596:  ldc_w "&7Every hit and kill makes you"
L1599:  ldc_w "&7stronger and faster."
L1602:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1605:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescriptionIf (Lorg/bukkit/configuration/file/FileConfiguration;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L1608:  ldc_w "thor-strike"
L1611:  ldc_w "thor-smash"
L1614:  ldc_w "thor-struck"
L1617:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1620:  invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L1625:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Iterator
L1627:  aload 5
L1629:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L1634:  ifeq L1712
L1637:  aload 5
L1639:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L1644:  checkcast java/lang/String
L1647:  astore 6
L1649:  aload_1
L1650:  aload 6
L1652:  invokedynamic [_792]
L1657:  ldc ""
L1659:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L1662:  astore 7
L1664:  aload 7
L1666:  ldc_w "damage on {player})"
L1669:  invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L1672:  ifne L1686
L1675:  aload 7
L1677:  ldc_w "{prefix}&3\u26A1 &7You were struck by &f{attacker}&7's lightning."
L1680:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1683:  ifeq L1709

        .stack append Object java/lang/String Object java/lang/String
L1686:  aload_1
L1687:  aload 6
L1689:  invokedynamic [_792]
L1694:  aload 4
L1696:  aload 6
L1698:  invokedynamic [_792]
L1703:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L1706:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 2
L1709:  goto L1627

        .stack chop 1
L1712:  bipush 14
L1714:  istore_2

        .stack chop 2
L1715:  iload_2
L1716:  bipush 14
L1718:  if_icmpne L1732
L1721:  aload_1
L1722:  ldc_w "abilities.bloodlust.chain.weakness"
L1725:  aconst_null
L1726:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L1729:  bipush 15
L1731:  istore_2

        .stack same
L1732:  iload_2
L1733:  bipush 15
L1735:  if_icmpne L2014
L1738:  aload_0
L1739:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L1742:  astore_3
L1743:  ldc_w "berserker"
L1746:  ldc_w "&7Fewer hearts, harder hits."
L1749:  ldc_w "&7Every kill earns an extra heart."
L1752:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1755:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;)Ljava/util/List;
L1758:  ldc_w "knight"
L1761:  ldc_w "&7Master of the sword."
L1764:  ldc_w "&7Shrugs off hits."
L1767:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1770:  ldc_w "&7Master of the sword."
L1773:  ldc_w "&7Shrugs off hits and leaves"
L1776:  ldc_w "&7enemies bleeding."
L1779:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1782:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1785:  ldc_w "healer"
L1788:  ldc_w "&7Keeps your team alive."
L1791:  ldc_w "&7Heals teammates near you."
L1794:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1797:  ldc_w "&7Keeps your team alive."
L1800:  ldc_w "&7Sneak to channel Sanctuary."
L1803:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1806:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1809:  ldc_w "assassin"
L1812:  ldc_w "&7Strike, then disappear."
L1815:  ldc_w "&7Vanish and sprint away after a kill."
L1818:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1821:  ldc_w "&7Strike from the shadows."
L1824:  ldc_w "&7Vanish completely after a kill."
L1827:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1830:  ldc_w "&7Strike from the shadows. After a kill"
L1833:  ldc_w "&7you are completely invisible to other"
L1836:  ldc_w "&7players, armour and weapon included."
L1839:  ldc_w "&7Only your running trail shows."
L1842:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1845:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1848:  ldc_w "thor"
L1851:  ldc_w "&7Call down the storm."
L1854:  ldc_w "&7Your hits summon lightning."
L1857:  invokestatic InterfaceMethod java/util/List of [_774]
L1860:  ldc_w "&7Call down the storm with"
L1863:  ldc_w "&7swords, axes and bows."
L1866:  invokestatic InterfaceMethod java/util/List of [_774]
L1869:  invokestatic InterfaceMethod java/util/List of [_774]
L1872:  ldc_w "bloodlust"
L1875:  ldc_w "&7Every kill makes you stronger."
L1878:  ldc_w "&7Keep killing to keep the rage."
L1881:  invokestatic InterfaceMethod java/util/List of [_774]
L1884:  ldc_w "&7Every hit and kill makes you"
L1887:  ldc_w "&7stronger and faster."
L1890:  invokestatic InterfaceMethod java/util/List of [_774]
L1893:  ldc_w "&7Chain your hits and kills for huge"
L1896:  ldc_w "&7damage, but every chain hit costs you."
L1899:  invokestatic InterfaceMethod java/util/List of [_774]
L1902:  invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
L1905:  invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L1908:  astore 4
L1910:  aload 4
L1912:  invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L1917:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L1922:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object java/util/Map Object java/util/Iterator
L1924:  aload 5
L1926:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L1931:  ifeq L2011
L1934:  aload 5
L1936:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L1941:  checkcast java/util/Map$Entry
L1944:  astore 6
L1946:  aload 6
L1948:  invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L1953:  checkcast java/lang/String
L1956:  invokedynamic [_62]
L1961:  astore 7
L1963:  aload 6
L1965:  invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L1970:  checkcast java/util/List
L1973:  aload_1
L1974:  aload 7
L1976:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L1979:  invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L1984:  ifeq L2008
L1987:  aload_3
L1988:  aload 7
L1990:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isList (Ljava/lang/String;)Z
L1993:  ifeq L2008
L1996:  aload_1
L1997:  aload 7
L1999:  aload_3
L2000:  aload 7
L2002:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L2005:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same_extended
L2008:  goto L1924

        .stack chop 1
L2011:  bipush 16
L2013:  istore_2

        .stack chop 2
L2014:  iload_2
L2015:  bipush 17
L2017:  if_icmpge L2121
L2020:  aload_0
L2021:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L2024:  astore_3
L2025:  aload_1
L2026:  ldc "classes"
L2028:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L2031:  astore 4
L2033:  aload 4
L2035:  ifnull L2118
L2038:  aload 4
L2040:  iconst_0
L2041:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L2046:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L2051:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L2053:  aload 5
L2055:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2060:  ifeq L2118
L2063:  aload 5
L2065:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2070:  checkcast java/lang/String
L2073:  astore 6
L2075:  aload 6
L2077:  invokedynamic [_850]
L2082:  astore 7
L2084:  aload_1
L2085:  aload 7
L2087:  iconst_1
L2088:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2091:  ifne L2115
L2094:  aload_3
L2095:  aload 7
L2097:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isString (Ljava/lang/String;)Z
L2100:  ifeq L2115
L2103:  aload_1
L2104:  aload 7
L2106:  aload_3
L2107:  aload 7
L2109:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2112:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2115:  goto L2053

        .stack chop 1
L2118:  bipush 17
L2120:  istore_2

        .stack chop 2
L2121:  iload_2
L2122:  bipush 18
L2124:  if_icmpge L2292
L2127:  ldc_w "&8/"
L2130:  aload_1
L2131:  ldc_w "nametag.separator"
L2134:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2137:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L2140:  ifeq L2152
L2143:  aload_1
L2144:  ldc_w "nametag.separator"
L2147:  ldc ""
L2149:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2152:  aload_1
L2153:  ldc_w "nametag.default-color"
L2156:  iconst_1
L2157:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2160:  ifne L2173
L2163:  aload_1
L2164:  ldc_w "nametag.default-color"
L2167:  ldc_w "&f"
L2170:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2173:  aload_1
L2174:  ldc_w "nametag.special-color"
L2177:  iconst_1
L2178:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2181:  ifne L2194
L2184:  aload_1
L2185:  ldc_w "nametag.special-color"
L2188:  ldc_w "&e"
L2191:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2194:  aload_1
L2195:  ldc "classes"
L2197:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L2200:  astore_3
L2201:  aload_3
L2202:  ifnull L2289
L2205:  aload_3
L2206:  iconst_0
L2207:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L2212:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L2217:  astore 4

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L2219:  aload 4
L2221:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2226:  ifeq L2289
L2229:  aload 4
L2231:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2236:  checkcast java/lang/String
L2239:  astore 5
L2241:  aload 5
L2243:  invokedynamic [_850]
L2248:  astore 6
L2250:  aload_1
L2251:  aload 6
L2253:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2256:  astore 7
L2258:  aload 7
L2260:  ifnull L2286
L2263:  aload 7
L2265:  ldc_w "&[0-9a-f][A-Z]+"
L2268:  invokevirtual Method java/lang/String matches (Ljava/lang/String;)Z
L2271:  ifeq L2286
L2274:  aload_1
L2275:  aload 6
L2277:  aload 7
L2279:  iconst_2
L2280:  invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L2283:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same_extended
L2286:  goto L2219

        .stack chop 1
L2289:  bipush 18
L2291:  istore_2

        .stack chop 1
L2292:  iload_2
L2293:  bipush 19
L2295:  if_icmpge L2507
L2298:  aload_0
L2299:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin defaultConfig ()Lorg/bukkit/configuration/file/YamlConfiguration;
L2302:  astore_3
L2303:  aload_1
L2304:  ldc "classes"
L2306:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L2309:  astore 4
L2311:  aload 4
L2313:  ifnull L2396
L2316:  aload 4
L2318:  iconst_0
L2319:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L2324:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L2329:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L2331:  aload 5
L2333:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2338:  ifeq L2396
L2341:  aload 5
L2343:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2348:  checkcast java/lang/String
L2351:  astore 6
L2353:  aload 6
L2355:  invokedynamic [_875]
L2360:  astore 7
L2362:  aload_1
L2363:  aload 7
L2365:  iconst_1
L2366:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2369:  ifne L2393
L2372:  aload_3
L2373:  aload 7
L2375:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isString (Ljava/lang/String;)Z
L2378:  ifeq L2393
L2381:  aload_1
L2382:  aload 7
L2384:  aload_3
L2385:  aload 7
L2387:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2390:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2393:  goto L2331

        .stack chop 1
L2396:  ldc_w "menu.class-name"
L2399:  ldc_w "upgrade.menu.class-name"
L2402:  invokestatic InterfaceMethod java/util/List of [_774]
L2405:  invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L2410:  astore 5

        .stack append Object java/util/Iterator
L2412:  aload 5
L2414:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2419:  ifeq L2461
L2422:  aload 5
L2424:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2429:  checkcast java/lang/String
L2432:  astore 6
L2434:  ldc_w "{color}{name}"
L2437:  aload_1
L2438:  aload 6
L2440:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;)Ljava/lang/String;
L2443:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L2446:  ifeq L2458
L2449:  aload_1
L2450:  aload 6
L2452:  ldc_w "{color}{name}{symbol}"
L2455:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2458:  goto L2412

        .stack chop 1
L2461:  aload_1
L2462:  ldc_w "nametag.style"
L2465:  iconst_1
L2466:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2469:  ifne L2482
L2472:  aload_1
L2473:  ldc_w "nametag.style"
L2476:  ldc_w "letters"
L2479:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2482:  aload_1
L2483:  ldc_w "nametag.menu-symbol"
L2486:  iconst_1
L2487:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2490:  ifne L2504
L2493:  aload_1
L2494:  ldc_w "nametag.menu-symbol"
L2497:  iconst_1
L2498:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L2501:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2504:  bipush 19
L2506:  istore_2

        .stack chop 2
L2507:  iload_2
L2508:  bipush 20
L2510:  if_icmpge L2538
L2513:  aload_1
L2514:  ldc_w "menu.first-pick-defaults-only"
L2517:  iconst_1
L2518:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L2521:  ifne L2535
L2524:  aload_1
L2525:  ldc_w "menu.first-pick-defaults-only"
L2528:  iconst_1
L2529:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L2532:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2535:  bipush 20
L2537:  istore_2

        .stack same
L2538:  iload_2
L2539:  bipush 21
L2541:  if_icmpge L2836
L2544:  aload_1
L2545:  ldc_w "classes.assassin.effects"
L2548:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L2551:  astore_3
L2552:  aload_1
L2553:  ldc_w "classes.assassin"
L2556:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L2559:  ifeq L2781
L2562:  new java/util/ArrayList
L2565:  dup
L2566:  invokespecial Method java/util/ArrayList <init> ()V
L2569:  astore 4
L2571:  iconst_0
L2572:  istore 5
L2574:  iconst_0
L2575:  istore 6
L2577:  iconst_0
L2578:  istore 7
L2580:  aload_3
L2581:  invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L2586:  astore 8

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List Object java/util/List Integer Integer Integer Object java/util/Iterator
            stack
        .end stack
L2588:  aload 8
L2590:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2595:  ifeq L2708
L2598:  aload 8
L2600:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2605:  checkcast java/lang/String
L2608:  astore 9
L2610:  aload 9
L2612:  getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L2615:  invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L2618:  astore 10
L2620:  aload 10
L2622:  ldc_w "BACKSTAB:20%"
L2625:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L2628:  ifne L2642
L2631:  aload 10
L2633:  ldc_w "BACKSTAB"
L2636:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L2639:  ifeq L2656

        .stack append Object java/lang/String Object java/lang/String
L2642:  aload 4
L2644:  ldc_w "BACKSTAB:30%"
L2647:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L2652:  pop
L2653:  goto L2588

        .stack same
L2656:  iload 5
L2658:  aload 10
L2660:  ldc_w "SPEED"
L2663:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L2666:  ior
L2667:  istore 5
L2669:  iload 6
L2671:  aload 10
L2673:  ldc_w "EXECUTE"
L2676:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L2679:  ior
L2680:  istore 6
L2682:  iload 7
L2684:  aload 10
L2686:  ldc_w "SMOKE_BOMB"
L2689:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L2692:  ior
L2693:  istore 7
L2695:  aload 4
L2697:  aload 9
L2699:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L2704:  pop
L2705:  goto L2588

        .stack chop 3
L2708:  iload 5
L2710:  ifne L2724
L2713:  aload 4
L2715:  iconst_0
L2716:  ldc_w "SPEED"
L2719:  invokeinterface InterfaceMethod java/util/List add (ILjava/lang/Object;)V 3

        .stack same
L2724:  iload 6
L2726:  ifne L2740
L2729:  aload 4
L2731:  ldc_w "EXECUTE:25%"
L2734:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L2739:  pop

        .stack same
L2740:  iload 7
L2742:  ifne L2756
L2745:  aload 4
L2747:  ldc_w "SMOKE_BOMB"
L2750:  invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L2755:  pop

        .stack same
L2756:  aload_1
L2757:  ldc_w "classes.assassin.effects"
L2760:  aload 4
L2762:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L2765:  aload_1
L2766:  ldc_w "classes.assassin.description"
L2769:  ldc_w "&7Strike from behind, finish the weak,"
L2772:  ldc_w "&7and vanish when the fight turns."
L2775:  invokestatic InterfaceMethod java/util/List of [_774]
L2778:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/util/List
            stack
        .end stack
L2781:  aload_1
L2782:  ldc_w "abilities.vanish-on-kill.invisibility-seconds"
L2785:  iconst_5
L2786:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L2789:  iconst_3
L2790:  if_icmpne L2804
L2793:  aload_1
L2794:  ldc_w "abilities.vanish-on-kill.invisibility-seconds"
L2797:  iconst_5
L2798:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L2801:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2804:  aload_1
L2805:  ldc_w "abilities.backstab.angle"
L2808:  ldc2_w 9e1
L2811:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L2814:  ldc2_w 1.1e2
L2817:  dcmpl
L2818:  ifne L2833
L2821:  aload_1
L2822:  ldc_w "abilities.backstab.angle"
L2825:  bipush 90
L2827:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L2830:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L2833:  bipush 21
L2835:  istore_2

        .stack chop 1
L2836:  iload_2
L2837:  bipush 22
L2839:  if_icmpge L3068
L2842:  aload_1
L2843:  ldc "classes"
L2845:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration isConfigurationSection (Ljava/lang/String;)Z
L2848:  ifeq L2866
L2851:  aload_1
L2852:  ldc "classes"
L2854:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L2857:  iconst_0
L2858:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L2863:  goto L2869

        .stack same
L2866:  invokestatic InterfaceMethod java/util/Set of ()Ljava/util/Set;

        .stack stack_1 Object java/util/Set
L2869:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L2874:  astore_3

        .stack append Object java/util/Iterator
L2875:  aload_3
L2876:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L2881:  ifeq L2979
L2884:  aload_3
L2885:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L2890:  checkcast java/lang/String
L2893:  astore 4
L2895:  aload 4
L2897:  invokedynamic [_677]
L2902:  astore 5
L2904:  aload 4
L2906:  ldc_w "bloodlust"
L2909:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L2912:  ifne L2926
L2915:  aload 4
L2917:  ldc_w "assassin"
L2920:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L2923:  ifeq L2930

        .stack append Object java/lang/String Object java/lang/String
L2926:  iconst_1
L2927:  goto L2931

        .stack same
L2930:  iconst_0

        .stack stack_1 Integer
L2931:  istore 6
L2933:  iload 6
L2935:  ifeq L2950
L2938:  aload_1
L2939:  aload 5
L2941:  ldc_w "legendary"
L2944:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L2947:  goto L2976

        .stack append Integer
L2950:  ldc_w "legendary"
L2953:  aload_1
L2954:  aload 5
L2956:  ldc ""
L2958:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L2961:  invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L2964:  ifeq L2976
L2967:  aload_1
L2968:  aload 5
L2970:  ldc_w "epic"
L2973:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack chop 3
L2976:  goto L2875

        .stack chop 1
L2979:  aload_1
L2980:  ldc_w "roll.rarities.legendary.weight"
L2983:  ldc2_w 8e0
L2986:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;D)D
L2989:  dstore_3
L2990:  aload_1
L2991:  ldc_w "roll.rarities.legendary.weight"
L2994:  dconst_1
L2995:  dload_3
L2996:  ldc2_w 2e0
L2999:  ddiv
L3000:  ldc2_w 1e1
L3003:  dmul
L3004:  invokestatic Method java/lang/Math round (D)J
L3007:  l2d
L3008:  ldc2_w 1e1
L3011:  ddiv
L3012:  invokestatic Method java/lang/Math max (DD)D
L3015:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L3018:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3021:  aload_1
L3022:  ldc_w "abilities.bloodlust.chain.min-charge"
L3025:  iconst_1
L3026:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3029:  ifne L3045
L3032:  aload_1
L3033:  ldc_w "abilities.bloodlust.chain.min-charge"
L3036:  ldc2_w 9e-1
L3039:  invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L3042:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack append Double
L3045:  aload_0
L3046:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3049:  dload_3
L3050:  aload_1
L3051:  ldc_w "roll.rarities.legendary.weight"
L3054:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getDouble (Ljava/lang/String;)D
L3057:  invokedynamic [_944]
L3062:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L3065:  bipush 22
L3067:  istore_2

        .stack chop 1
L3068:  iload_2
L3069:  bipush 23
L3071:  if_icmpge L3177
L3074:  aload_1
L3075:  ldc_w "abilities.bloodlust.window-seconds"
L3078:  bipush 15
L3080:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3083:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3086:  aload_1
L3087:  ldc_w "abilities.bloodlust.max-bonus"
L3090:  bipush 100
L3092:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3095:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3098:  aload_1
L3099:  ldc_w "abilities.bloodlust.victim-cooldown-seconds"
L3102:  iconst_1
L3103:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3106:  ifne L3121
L3109:  aload_1
L3110:  ldc_w "abilities.bloodlust.victim-cooldown-seconds"
L3113:  bipush 120
L3115:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3118:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3121:  aload_1
L3122:  ldc_w "abilities.bloodlust.require-full-armor"
L3125:  iconst_1
L3126:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3129:  ifne L3143
L3132:  aload_1
L3133:  ldc_w "abilities.bloodlust.require-full-armor"
L3136:  iconst_1
L3137:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L3140:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3143:  aload_1
L3144:  ldc_w "abilities.bloodlust.no-stack"
L3147:  iconst_1
L3148:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3151:  ifne L3164
L3154:  aload_1
L3155:  ldc_w "abilities.bloodlust.no-stack"
L3158:  ldc_w "&8No Bloodlust stack: &7{reason}"
L3161:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3164:  aload_0
L3165:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3168:  ldc_w "Classes: Bloodlust now 15s, max +100%, 2 min per-victim cooldown, full-armour victims only"
L3171:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L3174:  bipush 23
L3176:  istore_2

        .stack same
L3177:  iload_2
L3178:  bipush 24
L3180:  if_icmpge L3362
L3183:  aload_1
L3184:  ldc_w "abilities.bloodlust.chain.damage-per-hit"
L3187:  bipush 10
L3189:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3192:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3195:  aload_1
L3196:  ldc_w "abilities.bloodlust.chain.max-hits"
L3199:  iconst_0
L3200:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3203:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3206:  aload_1
L3207:  ldc_w "abilities.bloodlust.chain.broken"
L3210:  iconst_1
L3211:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3214:  ifne L3227
L3217:  aload_1
L3218:  ldc_w "abilities.bloodlust.chain.broken"
L3221:  ldc_w "&8Chain broken &7- {player} hit you back"
L3224:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3227:  aload_1
L3228:  ldc_w "abilities.bloodlust.damage-per-stack"
L3231:  bipush 20
L3233:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3236:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3239:  aload_1
L3240:  ldc_w "abilities.bloodlust.max-bonus"
L3243:  bipush 100
L3245:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3248:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3251:  aload_1
L3252:  ldc_w "abilities.bloodlust.max-stacks"
L3255:  iconst_5
L3256:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3259:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3262:  aload_1
L3263:  ldc_w "abilities.bloodlust.window-seconds"
L3266:  bipush 15
L3268:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3271:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3274:  ldc_w "classes.bloodlust.description"
L3277:  astore_3
L3278:  aload_1
L3279:  aload_3
L3280:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L3283:  ldc_w "&7Chain hits for huge damage, but"
L3286:  ldc_w "&7you lose \u00BD heart every chain hit."
L3289:  invokestatic InterfaceMethod java/util/List of [_774]
L3292:  invokeinterface InterfaceMethod java/util/List equals (Ljava/lang/Object;)Z 2
L3297:  ifne L3335
L3300:  aload_1
L3301:  aload_3
L3302:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L3305:  ldc_w "&7Combo one enemy for up to +60% damage,"
L3308:  ldc_w "&7but every chain hit costs you \u00BD heart."
L3311:  invokestatic InterfaceMethod java/util/List of [_774]
L3314:  invokeinterface InterfaceMethod java/util/List equals (Ljava/lang/Object;)Z 2
L3319:  ifne L3335
L3322:  aload_1
L3323:  aload_3
L3324:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L3327:  invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L3332:  ifeq L3349

        .stack append Object java/lang/String
L3335:  aload_1
L3336:  aload_3
L3337:  ldc_w "&7Combo one enemy for huge damage,"
L3340:  ldc_w "&7but every chain hit costs you \u00BD heart."
L3343:  invokestatic InterfaceMethod java/util/List of [_774]
L3346:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3349:  aload_0
L3350:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3353:  ldc_w "Classes: Bloodlust chain +10%/hit (no limit), one target, broken by their hit back; kills +20% (max +100%)"
L3356:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L3359:  bipush 24
L3361:  istore_2

        .stack chop 1
L3362:  aload_0
L3363:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin stripMaces ()Z
L3366:  ifeq L3373
L3369:  aload_0
L3370:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V

        .stack same
L3373:  iload_2
L3374:  bipush 24
L3376:  if_icmpne L3408
L3379:  aload_1
L3380:  ldc_w "config-version"
L3383:  iconst_1
L3384:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getInt (Ljava/lang/String;I)I
L3387:  bipush 24
L3389:  if_icmpeq L3408
L3392:  aload_1
L3393:  ldc_w "config-version"
L3396:  bipush 24
L3398:  invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L3401:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3404:  aload_0
L3405:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V

        .stack same
L3408:  iload_2
L3409:  iconst_4
L3410:  if_icmpge L3843
L3413:  aload_1
L3414:  ldc_w "season-id"
L3417:  ldc_w "season-1"
L3420:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L3423:  astore_3
L3424:  aload_1
L3425:  ldc_w "season-name"
L3428:  aconst_null
L3429:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L3432:  astore 4
L3434:  aload_1
L3435:  ldc_w "join-mode"
L3438:  ldc_w "gui"
L3441:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L3444:  astore 5
L3446:  aload_1
L3447:  ldc_w "world-hide.enabled"
L3450:  iconst_1
L3451:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getBoolean (Ljava/lang/String;Z)Z
L3454:  istore 6
L3456:  aload_1
L3457:  ldc_w "world-hide.worlds"
L3460:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L3463:  astore 7
L3465:  aload_1
L3466:  ldc_w "world-hide.worlds"
L3469:  iconst_1
L3470:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3473:  istore 8
L3475:  new java/util/LinkedHashMap
L3478:  dup
L3479:  invokespecial Method java/util/LinkedHashMap <init> ()V
L3482:  astore 9
L3484:  iload_2
L3485:  iconst_3
L3486:  if_icmplt L3498
L3489:  aload_1
L3490:  ldc "classes"
L3492:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L3495:  goto L3499

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Integer Object java/util/Map
            stack
        .end stack
L3498:  aconst_null

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L3499:  astore 10
L3501:  aload 10
L3503:  ifnull L3577
L3506:  aload 10
L3508:  iconst_1
L3509:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L3514:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L3519:  astore 11

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L3521:  aload 11
L3523:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L3528:  ifeq L3577
L3531:  aload 11
L3533:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L3538:  checkcast java/lang/String
L3541:  astore 12
L3543:  aload 10
L3545:  aload 12
L3547:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L3552:  ifne L3574
L3555:  aload 9
L3557:  aload 12
L3559:  aload 10
L3561:  aload 12
L3563:  invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection get (Ljava/lang/String;)Ljava/lang/Object; 2
L3568:  invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L3573:  pop

        .stack same
L3574:  goto L3521

        .stack chop 1
L3577:  new java/io/File
L3580:  dup
L3581:  aload_0
L3582:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L3585:  ldc_w "config.yml"
L3588:  invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L3591:  astore 11
        .catch java/io/IOException from L3593 to L3629 using L3632
L3593:  aload 11
L3595:  invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L3598:  new java/io/File
L3601:  dup
L3602:  aload_0
L3603:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L3606:  ldc_w "config-old.yml"
L3609:  invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L3612:  invokevirtual Method java/io/File toPath ()Ljava/nio/file/Path;
L3615:  iconst_1
L3616:  anewarray java/nio/file/CopyOption
L3619:  dup
L3620:  iconst_0
L3621:  getstatic Field java/nio/file/StandardCopyOption REPLACE_EXISTING Ljava/nio/file/StandardCopyOption;
L3624:  aastore
L3625:  invokestatic Method java/nio/file/Files copy (Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
L3628:  pop
L3629:  goto L3649

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer Object java/lang/String Object java/lang/String Object java/lang/String Integer Object java/util/List Integer Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Object java/io/File
            stack Object java/io/IOException
        .end stack
L3632:  astore 12
L3634:  aload_0
L3635:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3638:  getstatic Field java/util/logging/Level WARNING Ljava/util/logging/Level;
L3641:  ldc_w "Could not back up old config.yml"
L3644:  aload 12
L3646:  invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack same
L3649:  aload_0
L3650:  ldc_w "config.yml"
L3653:  iconst_1
L3654:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveResource (Ljava/lang/String;Z)V
L3657:  aload_0
L3658:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin reloadConfig ()V
L3661:  aload_0
L3662:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L3665:  astore_1
L3666:  aload_1
L3667:  ldc_w "season-id"
L3670:  aload_3
L3671:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3674:  aload 4
L3676:  ifnull L3688
L3679:  aload_1
L3680:  ldc_w "season-name"
L3683:  aload 4
L3685:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3688:  aload_1
L3689:  ldc_w "join-mode"
L3692:  aload 5
L3694:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3697:  aload_1
L3698:  ldc_w "world-hide.enabled"
L3701:  iload 6
L3703:  invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L3706:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3709:  iload 8
L3711:  ifeq L3723
L3714:  aload_1
L3715:  ldc_w "world-hide.worlds"
L3718:  aload 7
L3720:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L3723:  aload 9
L3725:  invokeinterface InterfaceMethod java/util/Map isEmpty ()Z 1
L3730:  ifne L3828
L3733:  aload_1
L3734:  ldc "classes"
L3736:  aconst_null
L3737:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3740:  aload 9
L3742:  invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L3747:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L3752:  astore 12

        .stack append Object java/util/Iterator
L3754:  aload 12
L3756:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L3761:  ifeq L3828
L3764:  aload 12
L3766:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L3771:  checkcast java/util/Map$Entry
L3774:  astore 13
L3776:  aload 13
L3778:  invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L3783:  checkcast java/lang/String
L3786:  astore 14
L3788:  aload 14
L3790:  ldc_w ".slot"
L3793:  invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L3796:  ifeq L3802
L3799:  goto L3754

        .stack append Object java/util/Map$Entry Object java/lang/String
L3802:  aload_1
L3803:  aload 14
L3805:  invokedynamic [_548]
L3810:  aload 14
L3812:  aload 13
L3814:  invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L3819:  invokestatic Method com/season/abilities/SeasonAbilitiesPlugin convertOldText (Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
L3822:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3825:  goto L3754

        .stack chop 3
L3828:  aload_0
L3829:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V
L3832:  aload_0
L3833:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L3836:  ldc_w "config.yml upgraded to the new layout (old file saved as config-old.yml)."
L3839:  invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L3842:  return

        .stack full
            locals Object com/season/abilities/SeasonAbilitiesPlugin Object org/bukkit/configuration/file/FileConfiguration Integer
            stack
        .end stack
L3843:  aload_0
L3844:  getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L3847:  invokevirtual Method com/season/abilities/SplitConfig bundledMerged ()Lorg/bukkit/configuration/file/YamlConfiguration;
L3850:  astore_3
L3851:  iconst_0
L3852:  istore 4
L3854:  aload_3
L3855:  iconst_1
L3856:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getKeys (Z)Ljava/util/Set;
L3859:  invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L3864:  astore 5

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Integer Object java/util/Iterator
L3866:  aload 5
L3868:  invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L3873:  ifeq L3949
L3876:  aload 5
L3878:  invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L3883:  checkcast java/lang/String
L3886:  astore 6
L3888:  aload 6
L3890:  ldc "classes"
L3892:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L3895:  ifne L3866
L3898:  aload 6
L3900:  ldc_w "classes."
L3903:  invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L3906:  ifne L3866
L3909:  aload_3
L3910:  aload 6
L3912:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isConfigurationSection (Ljava/lang/String;)Z
L3915:  ifeq L3921
L3918:  goto L3866

        .stack append Object java/lang/String
L3921:  aload_1
L3922:  aload 6
L3924:  iconst_1
L3925:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration contains (Ljava/lang/String;Z)Z
L3928:  ifne L3946
L3931:  aload_1
L3932:  aload 6
L3934:  aload_3
L3935:  aload 6
L3937:  invokevirtual Method org/bukkit/configuration/file/YamlConfiguration get (Ljava/lang/String;)Ljava/lang/Object;
L3940:  invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L3943:  iconst_1
L3944:  istore 4

        .stack chop 1
L3946:  goto L3866

        .stack chop 1
L3949:  iload 4
L3951:  ifeq L3958
L3954:  aload_0
L3955:  invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin saveConfig ()V

        .stack same
L3958:  return
L3959:  
        .linenumbertable
            L0 235
            L5 236
            L14 237
            L19 239
            L34 240
            L53 241
            L64 242
            L69 243
            L77 245
            L87 246
            L98 247
            L106 249
            L108 251
            L113 253
            L128 254
            L147 255
            L158 256
            L185 257
            L193 259
            L196 261
            L202 263
            L207 264
            L223 265
            L228 266
            L260 267
            L287 268
            L298 269
            L335 270
            L347 271
            L369 273
            L372 275
            L375 277
            L391 278
            L404 279
            L415 280
            L424 282
            L427 284
            L433 286
            L462 287
            L491 288
            L506 290
            L509 291
            L527 292
            L537 294
            L552 295
            L564 296
            L575 297
            L597 298
            L605 300
            L621 301
            L631 303
            L643 304
            L654 306
            L657 308
            L663 310
            L703 312
            L738 313
            L755 314
            L779 315
            L797 317
            L810 318
            L841 319
            L858 321
            L861 322
            L864 324
            L870 326
            L886 327
            L896 329
            L912 330
            L922 332
            L938 333
            L948 335
            L961 336
            L973 338
            L976 340
            L982 341
            L987 342
            L990 344
            L996 346
            L1001 347
            L1004 349
            L1010 351
            L1071 355
            L1106 356
            L1123 357
            L1147 358
            L1165 360
            L1168 361
            L1185 362
            L1198 364
            L1215 365
            L1228 367
            L1242 368
            L1254 370
            L1271 371
            L1283 374
            L1291 375
            L1299 376
            L1307 377
            L1315 378
            L1323 379
            L1326 381
            L1332 383
            L1341 384
            L1362 386
            L1370 387
            L1378 388
            L1390 389
            L1401 391
            L1416 392
            L1429 394
            L1446 395
            L1457 397
            L1472 398
            L1484 399
            L1506 400
            L1514 402
            L1530 403
            L1540 405
            L1556 406
            L1566 408
            L1572 409
            L1590 410
            L1608 411
            L1649 412
            L1664 413
            L1686 414
            L1709 416
            L1712 417
            L1715 419
            L1721 420
            L1729 421
            L1732 423
            L1738 425
            L1743 426
            L1752 427
            L1767 428
            L1779 429
            L1782 428
            L1794 430
            L1803 431
            L1806 430
            L1818 432
            L1827 433
            L1842 434
            L1845 432
            L1857 436
            L1866 437
            L1869 436
            L1881 438
            L1890 439
            L1899 440
            L1902 438
            L1905 426
            L1910 441
            L1946 442
            L1963 443
            L1996 444
            L2008 446
            L2011 447
            L2014 449
            L2020 451
            L2025 452
            L2033 453
            L2038 454
            L2075 455
            L2084 456
            L2103 457
            L2115 459
            L2118 461
            L2121 463
            L2127 465
            L2143 466
            L2152 468
            L2163 469
            L2173 471
            L2184 472
            L2194 474
            L2201 475
            L2205 476
            L2241 477
            L2250 478
            L2258 479
            L2274 480
            L2286 482
            L2289 484
            L2292 486
            L2298 488
            L2303 489
            L2311 490
            L2316 491
            L2353 492
            L2362 493
            L2381 494
            L2393 496
            L2396 498
            L2434 499
            L2449 500
            L2458 502
            L2461 503
            L2472 504
            L2482 506
            L2493 507
            L2504 509
            L2507 511
            L2513 513
            L2524 514
            L2535 516
            L2538 518
            L2544 520
            L2552 521
            L2562 522
            L2571 523
            L2580 524
            L2610 525
            L2620 526
            L2642 527
            L2653 528
            L2656 530
            L2669 531
            L2682 532
            L2695 533
            L2705 534
            L2708 535
            L2724 536
            L2740 537
            L2756 538
            L2765 539
            L2775 540
            L2778 539
            L2781 542
            L2793 543
            L2804 545
            L2821 546
            L2833 548
            L2836 550
            L2842 552
            L2895 553
            L2904 554
            L2933 555
            L2950 556
            L2976 557
            L2979 558
            L2990 559
            L3021 560
            L3045 561
            L3054 562
            L3062 561
            L3065 563
            L3068 565
            L3074 567
            L3086 568
            L3098 569
            L3121 570
            L3143 571
            L3164 572
            L3174 573
            L3177 575
            L3183 577
            L3195 578
            L3206 579
            L3227 580
            L3239 581
            L3251 582
            L3262 583
            L3274 584
            L3278 585
            L3302 586
            L3324 587
            L3335 588
            L3349 590
            L3359 591
            L3362 593
            L3373 594
            L3392 595
            L3404 596
            L3408 598
            L3413 599
            L3424 600
            L3434 601
            L3446 602
            L3456 603
            L3465 604
            L3475 606
            L3484 607
            L3501 608
            L3506 609
            L3543 610
            L3555 611
            L3574 613
            L3577 616
            L3593 618
            L3629 622
            L3632 620
            L3634 621
            L3649 623
            L3657 624
            L3661 625
            L3666 626
            L3674 627
            L3679 628
            L3688 630
            L3697 631
            L3709 632
            L3714 633
            L3723 635
            L3733 636
            L3740 637
            L3776 638
            L3788 639
            L3799 640
            L3802 642
            L3825 643
            L3828 645
            L3832 646
            L3842 647
            L3843 651
            L3851 652
            L3854 653
            L3888 654
            L3918 655
            L3921 657
            L3931 658
            L3943 659
            L3946 661
            L3949 662
            L3954 663
            L3958 665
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
L62:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection [_33] 2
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
L116:   invokedynamic [_1082]
L121:   invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L126:   istore 10
L128:   iload 9
L130:   ifne L199
L133:   iload 10
L135:   ifeq L199
L138:   iconst_1
L139:   istore 4
L141:   aload 8
L143:   invokedynamic [_1086]
L148:   invokeinterface InterfaceMethod java/util/List replaceAll (Ljava/util/function/UnaryOperator;)V 2
L153:   aload 7
L155:   ldc_w "effects"
L158:   aload 8
L160:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L165:   ldc_w "Weaver"
L168:   aload 7
L170:   ldc_w "name"
L173:   ldc ""
L175:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L180:   invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L183:   ifeq L199
L186:   aload 7
L188:   ldc_w "name"
L191:   ldc_w "Webwalker"
L194:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3

        .stack append Object java/util/List Integer Integer
L199:   aload 6
L201:   invokevirtual Method java/lang/String toLowerCase ()Ljava/lang/String;
L204:   astore 11
L206:   iconst_m1
L207:   istore 12
L209:   aload 11
L211:   invokevirtual Method java/lang/String hashCode ()I
L214:   lookupswitch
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
L414:   invokedynamic [_1108]
L419:   invokeinterface InterfaceMethod java/util/List replaceAll (Ljava/util/function/UnaryOperator;)V 2
L424:   aload 7
L426:   ldc_w "effects"
L429:   aload 8
L431:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L436:   goto L717

        .stack same
L439:   aload 8
L441:   invokedynamic [_1109]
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
L493:   ldc_w "&7Shrugs off hits."
L496:   invokestatic InterfaceMethod java/util/List of [_774]
L499:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L502:   goto L717

        .stack same_extended
L505:   aload 8
L507:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L512:   invokedynamic [_1124]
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
L605:   invokestatic InterfaceMethod java/util/List of [_774]
L608:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L611:   goto L717

        .stack same
L614:   aload 8
L616:   invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L621:   invokedynamic [_1131]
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
L668:   invokestatic InterfaceMethod java/util/List of [_774]
L671:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L674:   goto L717

        .stack same
L677:   aload 7
L679:   aload_2
L680:   aload 6
L682:   ldc_w "&7Every kill makes you stronger."
L685:   ldc_w "&7Keep killing to keep the rage."
L688:   invokestatic InterfaceMethod java/util/List of [_774]
L691:   invokestatic Method com/season/abilities/SeasonAbilitiesPlugin replaceDescription (Lorg/bukkit/configuration/ConfigurationSection;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
L694:   goto L717

        .stack same
L697:   aload 7
L699:   aload_2
L700:   aload 6
L702:   ldc_w "&7Call down the storm."
L705:   ldc_w "&7Your hits summon lightning."
L708:   invokestatic InterfaceMethod java/util/List of [_774]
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
L752:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getConfigurationSection [_33]
L755:   aload_3
L756:   ldc_w "webwalker"
L759:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection createSection [_33] 2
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
            L0 669
            L5 670
            L12 671
            L20 672
            L23 673
            L59 674
            L69 675
            L74 676
            L77 678
            L96 679
            L109 680
            L128 681
            L138 682
            L141 683
            L153 684
            L165 685
            L186 686
            L199 689
            L412 691
            L424 692
            L436 693
            L439 695
            L451 696
            L462 697
            L473 698
            L485 699
            L502 700
            L505 702
            L525 703
            L536 705
            L547 706
            L559 707
            L581 708
            L594 710
            L611 711
            L614 713
            L634 714
            L645 716
            L657 717
            L674 718
            L677 719
            L688 720
            L691 719
            L697 721
            L708 722
            L711 721
            L717 726
            L720 727
            L748 728
            L767 731
            L772 732
            L786 733
            L798 735
            L810 736
            L821 738
            L837 739
            L847 741
            L855 743
            L868 744
            L881 745
            L893 746
            L906 747
            L919 748
            L931 749
            L947 750
            L960 751
            L972 752
            L1001 753
            L1010 755
            L1020 756
            L1030 757
            L1040 758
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
L8:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection [_33]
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
L60:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection [_33] 2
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
L122:   invokedynamic [_1191]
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
L177:   invokedynamic [_1198]
L182:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isConfigurationSection (Ljava/lang/String;)Z
L185:   ifeq L230
L188:   aload 6
L190:   ldc_w "upgrade.effects"
L193:   aload_2
L194:   aload 5
L196:   invokedynamic [_1199]
L201:   invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getList (Ljava/lang/String;)Ljava/util/List;
L204:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3
L209:   aload 6
L211:   ldc_w "upgrade.description"
L214:   aload_2
L215:   aload 5
L217:   invokedynamic [_1203]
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
            L0 762
            L5 763
            L12 764
            L20 765
            L21 767
            L57 768
            L67 769
            L100 770
            L103 772
            L115 773
            L134 774
            L139 775
            L155 776
            L174 777
            L188 778
            L209 779
            L230 781
            L233 782
        .end linenumbertable
    .end code
.end method

.method private static replaceDescriptionIf : (Lorg/bukkit/configuration/file/FileConfiguration;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List;)V
    .code stack 4 locals 5
L0:     aload_2
L1:     invokedynamic [_62]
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
            L0 785
            L8 786
            L32 787
            L44 789
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/configuration/file/FileConfiguration;Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;)V
.end method

.method private static addIfMissing : (Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L6:     aload_1
L7:     invokedynamic [_1204]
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
            L0 792
            L20 793
            L28 795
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
L20:    invokedynamic [_62]
L25:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration isList (Ljava/lang/String;)Z
L28:    ifeq L50
L31:    aload_0
L32:    ldc_w "description"
L35:    aload_1
L36:    aload_2
L37:    invokedynamic [_62]
L42:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getStringList (Ljava/lang/String;)Ljava/util/List;
L45:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection set (Ljava/lang/String;Ljava/lang/Object;)V 3

        .stack same
L50:    return
L51:    
        .linenumbertable
            L0 798
            L31 799
            L50 801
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
L28:    invokedynamic [_1210]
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
            L0 804
            L8 805
            L9 807
            L22 808
            L41 809
            L49 810
            L55 812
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
            L0 815
            L4 816
            L5 818
            L37 819
            L47 820
            L61 822
            L64 823
        .end linenumbertable
    .end code
.end method

.method private defaultConfig : ()Lorg/bukkit/configuration/file/YamlConfiguration;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/SeasonAbilitiesPlugin splitConfig Lcom/season/abilities/SplitConfig;
L4:     invokevirtual Method com/season/abilities/SplitConfig bundledMerged [_150]
L7:     areturn
L8:     
        .linenumbertable
            L0 826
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
L169:   invokedynamic [_1227]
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
L202:   invokedynamic [_1231]
L207:   invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L212:   invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L217:   areturn

        .stack same
L218:   aload_1
L219:   areturn
L220:   
        .linenumbertable
            L0 831
            L12 832
            L22 833
            L140 834
            L146 835
            L152 836
            L158 837
            L178 833
            L179 840
            L184 842
            L196 843
            L218 845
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
            L0 849
            L34 850
            L46 849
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
            L0 855
            L7 856
            L14 858
            L21 859
            L28 861
            L35 862
            L42 864
            L49 865
            L56 867
            L63 868
            L70 870
            L77 871
            L84 873
            L91 874
            L98 876
            L105 877
            L112 879
            L119 880
            L126 882
            L133 883
            L140 884
            L154 885
            L161 888
            L168 889
            L175 891
            L179 892
        .end linenumbertable
    .end code
.end method

.method public static getInstance : ()Lcom/season/abilities/SeasonAbilitiesPlugin;
    .code stack 1 locals 0
L0:     getstatic Field com/season/abilities/SeasonAbilitiesPlugin instance Lcom/season/abilities/SeasonAbilitiesPlugin;
L3:     areturn
L4:     
        .linenumbertable
            L0 895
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
            L0 899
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
            L0 903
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
            L0 911
            L5 912
            L20 913
            L34 914
            L35 917
            L47 918
            L52 919
            L56 920
            L81 921
            L89 922
            L124 920
            L130 927
            L140 931
            L143 929
            L144 930
            L158 932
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
            L0 935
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
            L0 939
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
            L0 943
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
            L0 947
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
            L0 951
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
            L0 955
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
            L0 959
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
            L0 963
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
            L0 967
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
            L0 843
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
            L0 808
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
            L0 792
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
            L0 773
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
            L0 713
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
            L0 702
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
            L0 695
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
            L0 691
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
            L0 683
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
            L0 680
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
            L0 254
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
            L0 240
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
            L0 71
            L18 72
            L24 71
        .end linenumbertable
    .end code
.end method
.sourcefile "SeasonAbilitiesPlugin.java"
.bootstrapmethods
.innerclasses
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_33] = Utf8 (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
.const [_58] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.effects" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_62] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.description" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_150] = Utf8 ()Lorg/bukkit/configuration/file/YamlConfiguration;
.const [_309] = Utf8 (Lorg/bukkit/event/Listener;Lorg/bukkit/plugin/Plugin;)V
.const [_427] = Utf8 (Lcom/season/abilities/clazz/ClassManager;Lcom/season/abilities/menu/ResetToken;Lcom/season/abilities/clazz/ClassEditor;Lcom/season/abilities/effect/WebwalkerService;Lcom/season/abilities/ability/BypassService;Lcom/season/abilities/menu/ExtraToken;Lcom/season/abilities/roll/ClassRoll;Lcom/season/abilities/roll/RollMenu;)V
.const [_496] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "SeasonAbilities enabled (season: \u0001, join-mode: \u0001, world-hide: \u0001)" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
.const [_514] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1419] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_535] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1423] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_548] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_555] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_565] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.special" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_637] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.rarity" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_641] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.unlock-task" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_677] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "classes.\u0001.rarity" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_774] = Utf8 (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
.const [_792] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "messages.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_850] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1491] String "classes.\u0001.tag" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_875] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1491] String "classes.\u0001.symbol" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_944] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1491] String "Classes: Bloodlust + Assassin are now the only Legendary classes (legendary weight \u0001 -> \u0001)" : makeConcatWithConstants (DD)Ljava/lang/String;
.const [_1082] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1446] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_1086] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_1450] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/UnaryOperator;
.const [_1108] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_1454] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/UnaryOperator;
.const [_1109] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_1457] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/UnaryOperator;
.const [_1124] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1460] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_1131] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1463] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_1191] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1466] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_1198] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1491] String "classes.\u0001.upgrade" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_1199] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1491] String "classes.\u0001.upgrade.effects" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_1203] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1491] String "classes.\u0001.upgrade.description" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_1204] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1475] MethodType (Ljava/lang/String;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_1210] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1498] MethodType (Ljava/lang/Object;)Z [_1478] MethodType (Ljava/lang/String;)Z : test ()Ljava/util/function/Predicate;
.const [_1227] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_1491] String "&\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_1231] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1498] MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_1483] MethodType (Ljava/lang/Object;)Ljava/lang/Object; : apply ()Ljava/util/function/Function;
.const [_1419] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateConfig$0 (Ljava/lang/String;)Z
.const [_1423] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateConfig$1 (Ljava/lang/String;)Z
.const [_1446] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$2 (Ljava/lang/String;)Z
.const [_1450] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$3 (Ljava/lang/String;)Ljava/lang/String;
.const [_1454] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$4 (Ljava/lang/String;)Ljava/lang/String;
.const [_1457] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$5 (Ljava/lang/String;)Ljava/lang/String;
.const [_1460] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$6 (Ljava/lang/String;)Z
.const [_1463] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$migrateV11$7 (Ljava/lang/String;)Z
.const [_1466] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$addUpgrades$8 (Ljava/lang/String;)Z
.const [_1475] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$addIfMissing$9 (Ljava/lang/String;Ljava/lang/String;)Z
.const [_1478] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$addGuideLine$10 (Ljava/lang/String;)Z
.const [_1483] = MethodHandle invokeStatic Method com/season/abilities/SeasonAbilitiesPlugin lambda$convertOldText$11 (Ljava/lang/Object;)Ljava/lang/Object;
.const [_1491] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;
.const [_1498] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;
.end class
