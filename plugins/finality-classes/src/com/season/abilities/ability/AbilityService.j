.version 65 0
.class public final super com/season/abilities/ability/AbilityService
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private final healthKey Lorg/bukkit/NamespacedKey;
.field private final berserkBaseline Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Integer;>;
.end fieldattributes
.field private final berserkEarned Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Integer;>;
.end fieldattributes
.field private final berserkLifeKills Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Integer;>;
.end fieldattributes
.field private final ownKills Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Integer;>;
.end fieldattributes
.field private warnedNoPvpStats Z
.field private final thorHits Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Integer;>;
.end fieldattributes
.field private final bloodlust Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Lcom/season/abilities/ability/AbilityService$Stacks;>;
.end fieldattributes
.field private final chains Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Lcom/season/abilities/ability/AbilityService$Chain;>;
.end fieldattributes
.field private final cleanseReady Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;
.end fieldattributes
.field private final smokeReady Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;
.end fieldattributes
.field private final hidden Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;
.end fieldattributes
.field private final lastStep Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Lorg/bukkit/Location;>;
.end fieldattributes
.field private final sanctuary Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Lcom/season/abilities/ability/AbilityService$Sanct;>;
.end fieldattributes
.field private final teamHeal Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Double;>;
.end fieldattributes
.field private final speedKey Lorg/bukkit/NamespacedKey;
.field private bleed Lcom/season/abilities/ability/BleedService;
.field private fastTask Lorg/bukkit/scheduler/BukkitTask;
.field private secondTask Lorg/bukkit/scheduler/BukkitTask;
.field private bypass Lcom/season/abilities/ability/BypassService;
.field private ticks J
.field private final berserkRestored Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Ljava/util/UUID;>;
.end fieldattributes
.field private volatile berserkDirty Z
.field private berserkSaveTask Lorg/bukkit/scheduler/BukkitTask;
.field private final thorCooldown Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;
.end fieldattributes
.field private final bloodAlerts Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;
.end fieldattributes
.field private final chainWeakness Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Ljava/util/UUID;>;
.end fieldattributes
.field private chainSpeedKey Lorg/bukkit/NamespacedKey;
.field private final bloodVictims Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Long;>;>;
.end fieldattributes
.field private static final NEGATIVE Ljava/util/Set; .fieldattributes
    .signature Ljava/util/Set<Ljava/lang/String;>;
.end fieldattributes
.field private static final GEAR [Lorg/bukkit/inventory/EquipmentSlot;
.field private final repairAcc Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Ljava/lang/Double;>;
.end fieldattributes

.method public setBypass : (Lcom/season/abilities/ability/BypassService;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/ability/AbilityService bypass Lcom/season/abilities/ability/BypassService;
L5:     return
L6:     
        .linenumbertable
            L0 94
            L5 95
        .end linenumbertable
    .end code
.end method

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
    .code stack 5 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/concurrent/ConcurrentHashMap
L8:     dup
L9:     invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L12:    putfield Field com/season/abilities/ability/AbilityService berserkBaseline Ljava/util/Map;
L15:    aload_0
L16:    new java/util/concurrent/ConcurrentHashMap
L19:    dup
L20:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L23:    putfield Field com/season/abilities/ability/AbilityService berserkEarned Ljava/util/Map;
L26:    aload_0
L27:    new java/util/concurrent/ConcurrentHashMap
L30:    dup
L31:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L34:    putfield Field com/season/abilities/ability/AbilityService berserkLifeKills Ljava/util/Map;
L37:    aload_0
L38:    new java/util/concurrent/ConcurrentHashMap
L41:    dup
L42:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L45:    putfield Field com/season/abilities/ability/AbilityService ownKills Ljava/util/Map;
L48:    aload_0
L49:    new java/util/concurrent/ConcurrentHashMap
L52:    dup
L53:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L56:    putfield Field com/season/abilities/ability/AbilityService thorHits Ljava/util/Map;
L59:    aload_0
L60:    new java/util/concurrent/ConcurrentHashMap
L63:    dup
L64:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L67:    putfield Field com/season/abilities/ability/AbilityService bloodlust Ljava/util/Map;
L70:    aload_0
L71:    new java/util/concurrent/ConcurrentHashMap
L74:    dup
L75:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L78:    putfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L81:    aload_0
L82:    new java/util/concurrent/ConcurrentHashMap
L85:    dup
L86:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L89:    putfield Field com/season/abilities/ability/AbilityService cleanseReady Ljava/util/Map;
L92:    aload_0
L93:    new java/util/concurrent/ConcurrentHashMap
L96:    dup
L97:    invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L100:   putfield Field com/season/abilities/ability/AbilityService smokeReady Ljava/util/Map;
L103:   aload_0
L104:   new java/util/concurrent/ConcurrentHashMap
L107:   dup
L108:   invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L111:   putfield Field com/season/abilities/ability/AbilityService hidden Ljava/util/Map;
L114:   aload_0
L115:   new java/util/concurrent/ConcurrentHashMap
L118:   dup
L119:   invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L122:   putfield Field com/season/abilities/ability/AbilityService lastStep Ljava/util/Map;
L125:   aload_0
L126:   new java/util/concurrent/ConcurrentHashMap
L129:   dup
L130:   invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L133:   putfield Field com/season/abilities/ability/AbilityService sanctuary Ljava/util/Map;
L136:   aload_0
L137:   new java/util/concurrent/ConcurrentHashMap
L140:   dup
L141:   invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L144:   putfield Field com/season/abilities/ability/AbilityService teamHeal Ljava/util/Map;
L147:   aload_0
L148:   invokestatic Method java/util/concurrent/ConcurrentHashMap newKeySet ()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
L151:   putfield Field com/season/abilities/ability/AbilityService berserkRestored Ljava/util/Set;
L154:   aload_0
L155:   new java/util/concurrent/ConcurrentHashMap
L158:   dup
L159:   invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L162:   putfield Field com/season/abilities/ability/AbilityService thorCooldown Ljava/util/Map;
L165:   aload_0
L166:   new java/util/concurrent/ConcurrentHashMap
L169:   dup
L170:   invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L173:   putfield Field com/season/abilities/ability/AbilityService bloodAlerts Ljava/util/Map;
L176:   aload_0
L177:   invokestatic Method java/util/concurrent/ConcurrentHashMap newKeySet ()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
L180:   putfield Field com/season/abilities/ability/AbilityService chainWeakness Ljava/util/Set;
L183:   aload_0
L184:   new java/util/concurrent/ConcurrentHashMap
L187:   dup
L188:   invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L191:   putfield Field com/season/abilities/ability/AbilityService bloodVictims Ljava/util/Map;
L194:   aload_0
L195:   new java/util/concurrent/ConcurrentHashMap
L198:   dup
L199:   invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L202:   putfield Field com/season/abilities/ability/AbilityService repairAcc Ljava/util/Map;
L205:   aload_0
L206:   aload_1
L207:   putfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L210:   aload_0
L211:   aload_2
L212:   putfield Field com/season/abilities/ability/AbilityService classManager Lcom/season/abilities/clazz/ClassManager;
L215:   aload_0
L216:   new org/bukkit/NamespacedKey
L219:   dup
L220:   aload_1
L221:   ldc "class_health"
L223:   invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L226:   putfield Field com/season/abilities/ability/AbilityService healthKey Lorg/bukkit/NamespacedKey;
L229:   aload_0
L230:   new org/bukkit/NamespacedKey
L233:   dup
L234:   aload_1
L235:   ldc "bloodlust_speed"
L237:   invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L240:   putfield Field com/season/abilities/ability/AbilityService speedKey Lorg/bukkit/NamespacedKey;
L243:   aload_0
L244:   invokevirtual Method com/season/abilities/ability/AbilityService loadBerserk ()V
L247:   return
L248:   
        .linenumbertable
            L0 98
            L4 69
            L15 70
            L26 72
            L37 74
            L48 76
            L59 77
            L70 78
            L81 79
            L92 81
            L103 83
            L114 84
            L125 85
            L136 86
            L147 108
            L154 562
            L165 629
            L176 673
            L183 819
            L194 1277
            L205 99
            L210 100
            L215 101
            L229 102
            L243 103
            L247 104
        .end linenumbertable
    .end code
.end method

.method private berserkFile : ()Ljava/io/File;
    .code stack 4 locals 1
L0:     new java/io/File
L3:     dup
L4:     aload_0
L5:     getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L8:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L11:    ldc "berserk.yml"
L13:    invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L16:    areturn
L17:    
        .linenumbertable
            L0 112
        .end linenumbertable
    .end code
.end method

.method private loadBerserk : ()V
    .code stack 3 locals 8
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/ability/AbilityService berserkFile ()Ljava/io/File;
L4:     astore_1
L5:     aload_1
L6:     invokevirtual Method java/io/File exists ()Z
L9:     ifne L13
L12:    return

        .stack append Object java/io/File
L13:    aload_1
L14:    invokestatic Method org/bukkit/configuration/file/YamlConfiguration loadConfiguration (Ljava/io/File;)Lorg/bukkit/configuration/file/YamlConfiguration;
L17:    astore_2
L18:    aload_2
L19:    ldc "life-kills"
L21:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L24:    astore_3
L25:    aload_3
L26:    ifnonnull L30
L29:    return

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object org/bukkit/configuration/ConfigurationSection
L30:    aload_3
L31:    iconst_0
L32:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L37:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L42:    astore 4

        .stack append Object java/util/Iterator
L44:    aload 4
L46:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L51:    ifeq L125
L54:    aload 4
L56:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L61:    checkcast java/lang/String
L64:    astore 5
        .catch java/lang/IllegalArgumentException from L66 to L117 using L120
L66:    aload 5
L68:    invokestatic Method java/util/UUID fromString (Ljava/lang/String;)Ljava/util/UUID;
L71:    astore 6
L73:    aload_3
L74:    aload 5
L76:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;)I 2
L81:    istore 7
L83:    iload 7
L85:    ifle L117
L88:    aload_0
L89:    getfield Field com/season/abilities/ability/AbilityService berserkLifeKills Ljava/util/Map;
L92:    aload 6
L94:    iload 7
L96:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L99:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L104:   pop
L105:   aload_0
L106:   getfield Field com/season/abilities/ability/AbilityService berserkRestored Ljava/util/Set;
L109:   aload 6
L111:   invokeinterface InterfaceMethod java/util/Set add (Ljava/lang/Object;)Z 2
L116:   pop

        .stack append Object java/lang/String
L117:   goto L122

        .stack stack_1 Object java/lang/IllegalArgumentException
L120:   astore 6

        .stack chop 1
L122:   goto L44

        .stack chop 1
L125:   aload_0
L126:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L129:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L132:   aload_0
L133:   getfield Field com/season/abilities/ability/AbilityService berserkLifeKills Ljava/util/Map;
L136:   invokeinterface InterfaceMethod java/util/Map size ()I 1
L141:   invokedynamic [_125]
L146:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L149:   return
L150:   
        .linenumbertable
            L0 117
            L5 118
            L12 119
            L13 121
            L14 122
            L18 123
            L25 124
            L29 125
            L30 127
            L66 129
            L73 130
            L83 131
            L88 132
            L105 133
            L117 136
            L120 135
            L122 137
            L125 138
            L149 139
        .end linenumbertable
    .end code
.end method

.method public synchronized saveBerserk : ()V
    .code stack 2 locals 3
L0:     new org/bukkit/configuration/file/YamlConfiguration
L3:     dup
L4:     invokespecial Method org/bukkit/configuration/file/YamlConfiguration <init> ()V
L7:     astore_1
L8:     aload_0
L9:     getfield Field com/season/abilities/ability/AbilityService berserkLifeKills Ljava/util/Map;
L12:    aload_1
L13:    invokedynamic [_134]
L18:    invokeinterface InterfaceMethod java/util/Map forEach (Ljava/util/function/BiConsumer;)V 2
        .catch java/io/IOException from L23 to L47 using L50
L23:    aload_0
L24:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L27:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L30:    invokevirtual Method java/io/File mkdirs ()Z
L33:    pop
L34:    aload_1
L35:    aload_0
L36:    invokevirtual Method com/season/abilities/ability/AbilityService berserkFile ()Ljava/io/File;
L39:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration save (Ljava/io/File;)V
L42:    aload_0
L43:    iconst_0
L44:    putfield Field com/season/abilities/ability/AbilityService berserkDirty Z
L47:    goto L70

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/configuration/file/YamlConfiguration
            stack Object java/io/IOException
        .end stack
L50:    astore_2
L51:    aload_0
L52:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L55:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L58:    aload_2
L59:    invokevirtual Method java/io/IOException getMessage ()Ljava/lang/String;
L62:    invokedynamic [_140]
L67:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L70:    return
L71:    
        .linenumbertable
            L0 142
            L8 143
            L23 149
            L34 150
            L42 151
            L47 154
            L50 152
            L51 153
            L70 155
        .end linenumbertable
    .end code
.end method

.method private markBerserkDirty : ()V
    .code stack 2 locals 1
L0:     aload_0
L1:     iconst_1
L2:     putfield Field com/season/abilities/ability/AbilityService berserkDirty Z
L5:     return
L6:     
        .linenumbertable
            L0 158
            L5 159
        .end linenumbertable
    .end code
.end method

.method public setBleed : (Lcom/season/abilities/ability/BleedService;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     putfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L5:     return
L6:     
        .linenumbertable
            L0 162
            L5 163
        .end linenumbertable
    .end code
.end method

.method private cfg : (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     aload_1
L8:     invokedynamic [_150]
L13:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L16:    astore_2
L17:    aload_2
L18:    ifnull L25
L21:    aload_2
L22:    goto L41

        .stack append Object org/bukkit/configuration/ConfigurationSection
L25:    aload_0
L26:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L29:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L32:    aload_1
L33:    invokedynamic [_150]
L38:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L41:    areturn
L42:    
        .linenumbertable
            L0 166
            L17 167
        .end linenumbertable
    .end code
.end method

.method private cls : (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService classManager Lcom/season/abilities/clazz/ClassManager;
L4:     aload_1
L5:     invokevirtual Method com/season/abilities/clazz/ClassManager classSet (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L8:     areturn
L9:     
        .linenumbertable
            L0 172
        .end linenumbertable
    .end code
.end method

.method public start : ()V
    .code stack 8 locals 1
L0:     aload_0
L1:     invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L4:     aload_0
L5:     getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L8:     aload_0
L9:     invokedynamic [_158]
L14:    ldc2_w 20L
L17:    ldc2_w 20L
L20:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskTimer (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;JJ)Lorg/bukkit/scheduler/BukkitTask; 7
L25:    putfield Field com/season/abilities/ability/AbilityService secondTask Lorg/bukkit/scheduler/BukkitTask;
L28:    aload_0
L29:    invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L32:    aload_0
L33:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L36:    aload_0
L37:    invokedynamic [_163]
L42:    ldc2_w 2L
L45:    ldc2_w 2L
L48:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskTimer (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;JJ)Lorg/bukkit/scheduler/BukkitTask; 7
L53:    putfield Field com/season/abilities/ability/AbilityService fastTask Lorg/bukkit/scheduler/BukkitTask;
L56:    aload_0
L57:    invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L60:    aload_0
L61:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L64:    aload_0
L65:    invokedynamic [_167]
L70:    ldc2_w 200L
L73:    ldc2_w 200L
L76:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskTimer (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;JJ)Lorg/bukkit/scheduler/BukkitTask; 7
L81:    putfield Field com/season/abilities/ability/AbilityService berserkSaveTask Lorg/bukkit/scheduler/BukkitTask;
L84:    return
L85:    
        .linenumbertable
            L0 176
            L28 177
            L56 178
            L84 183
        .end linenumbertable
    .end code
.end method

.method public stop : ()V
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService berserkSaveTask Lorg/bukkit/scheduler/BukkitTask;
L4:     ifnull L21
L7:     aload_0
L8:     getfield Field com/season/abilities/ability/AbilityService berserkSaveTask Lorg/bukkit/scheduler/BukkitTask;
L11:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitTask cancel ()V 1
L16:    aload_0
L17:    aconst_null
L18:    putfield Field com/season/abilities/ability/AbilityService berserkSaveTask Lorg/bukkit/scheduler/BukkitTask;

        .stack same
L21:    aload_0
L22:    invokevirtual Method com/season/abilities/ability/AbilityService saveBerserk ()V
L25:    aload_0
L26:    getfield Field com/season/abilities/ability/AbilityService secondTask Lorg/bukkit/scheduler/BukkitTask;
L29:    ifnull L46
L32:    aload_0
L33:    getfield Field com/season/abilities/ability/AbilityService secondTask Lorg/bukkit/scheduler/BukkitTask;
L36:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitTask cancel ()V 1
L41:    aload_0
L42:    aconst_null
L43:    putfield Field com/season/abilities/ability/AbilityService secondTask Lorg/bukkit/scheduler/BukkitTask;

        .stack same
L46:    aload_0
L47:    getfield Field com/season/abilities/ability/AbilityService fastTask Lorg/bukkit/scheduler/BukkitTask;
L50:    ifnull L67
L53:    aload_0
L54:    getfield Field com/season/abilities/ability/AbilityService fastTask Lorg/bukkit/scheduler/BukkitTask;
L57:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitTask cancel ()V 1
L62:    aload_0
L63:    aconst_null
L64:    putfield Field com/season/abilities/ability/AbilityService fastTask Lorg/bukkit/scheduler/BukkitTask;

        .stack same
L67:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L70:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L75:    astore_1

        .stack append Object java/util/Iterator
L76:    aload_1
L77:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L82:    ifeq L136
L85:    aload_1
L86:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L91:    checkcast org/bukkit/entity/Player
L94:    astore_2
L95:    aload_0
L96:    aload_2
L97:    invokevirtual Method com/season/abilities/ability/AbilityService removeHealthModifier (Lorg/bukkit/entity/Player;)V
L100:   aload_0
L101:   aload_2
L102:   invokevirtual Method com/season/abilities/ability/AbilityService removeSpeedModifier (Lorg/bukkit/entity/Player;)V
L105:   aload_0
L106:   getfield Field com/season/abilities/ability/AbilityService hidden Ljava/util/Map;
L109:   aload_2
L110:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L115:   invokeinterface InterfaceMethod java/util/Map containsKey (Ljava/lang/Object;)Z 2
L120:   ifeq L128
L123:   aload_0
L124:   aload_2
L125:   invokevirtual Method com/season/abilities/ability/AbilityService showGear (Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L128:   aload_0
L129:   aload_2
L130:   invokevirtual Method com/season/abilities/ability/AbilityService endSanctuaryEffects (Lorg/bukkit/entity/Player;)V
L133:   goto L76

        .stack chop 2
L136:   return
L137:   
        .linenumbertable
            L0 188
            L7 189
            L16 190
            L21 192
            L25 193
            L32 194
            L41 195
            L46 197
            L53 198
            L62 199
            L67 201
            L95 202
            L100 203
            L105 204
            L123 205
            L128 207
            L133 208
            L136 209
        .end linenumbertable
    .end code
.end method

.method private everySecond : ()V
    .code stack 5 locals 3
L0:     aload_0
L1:     dup
L2:     getfield Field com/season/abilities/ability/AbilityService ticks J
L5:     ldc2_w 20L
L8:     ladd
L9:     putfield Field com/season/abilities/ability/AbilityService ticks J
L12:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L15:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L20:    astore_1

        .stack append Object java/util/Iterator
L21:    aload_1
L22:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L27:    ifeq L53
L30:    aload_1
L31:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L36:    checkcast org/bukkit/entity/Player
L39:    astore_2
L40:    aload_0
L41:    aload_2
L42:    invokevirtual Method com/season/abilities/ability/AbilityService syncHealth (Lorg/bukkit/entity/Player;)V
L45:    aload_0
L46:    aload_2
L47:    invokevirtual Method com/season/abilities/ability/AbilityService showBloodlust (Lorg/bukkit/entity/Player;)V
L50:    goto L21

        .stack chop 1
L53:    aload_0
L54:    invokevirtual Method com/season/abilities/ability/AbilityService healingAura ()V
L57:    return
L58:    
        .linenumbertable
            L0 214
            L12 215
            L40 216
            L45 217
            L50 218
            L53 219
            L57 220
        .end linenumbertable
    .end code
.end method

.method public syncHealth : (Lorg/bukkit/entity/Player;)V
    .code stack 9 locals 7
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/ability/AbilityService cls (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L5:     astore_2
L6:     dconst_0
L7:     dstore_3
L8:     aload_1
L9:     getstatic Field org/bukkit/attribute/Attribute MAX_HEALTH Lorg/bukkit/attribute/Attribute;
L12:    invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L17:    astore 5
L19:    aload 5
L21:    ifnonnull L25
L24:    return

        .stack append Object com/season/abilities/clazz/ClassSet Double Object org/bukkit/attribute/AttributeInstance
L25:    aload_2
L26:    invokevirtual Method com/season/abilities/clazz/ClassSet isEmpty ()Z
L29:    ifne L104
L32:    aload_2
L33:    ldc_w "max_health"
L36:    invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L39:    dstore_3
L40:    aload_2
L41:    ldc_w "berserk"
L44:    invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L47:    ifeq L72
L50:    dload_3
L51:    aload_0
L52:    aload_1
L53:    aload_2
L54:    aload 5
L56:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getBaseValue ()D 1
L61:    dload_3
L62:    dadd
L63:    invokevirtual Method com/season/abilities/ability/AbilityService berserkEarned (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/ClassSet;D)I
L66:    i2d
L67:    dadd
L68:    dstore_3
L69:    goto L104

        .stack same
L72:    aload_0
L73:    getfield Field com/season/abilities/ability/AbilityService berserkBaseline Ljava/util/Map;
L76:    aload_1
L77:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L82:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L87:    pop
L88:    aload_0
L89:    getfield Field com/season/abilities/ability/AbilityService berserkEarned Ljava/util/Map;
L92:    aload_1
L93:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L98:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L103:   pop

        .stack same
L104:   aload 5
L106:   aload_0
L107:   getfield Field com/season/abilities/ability/AbilityService healthKey Lorg/bukkit/NamespacedKey;
L110:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getModifier (Lnet/kyori/adventure/key/Key;)Lorg/bukkit/attribute/AttributeModifier; 2
L115:   astore 6
L117:   dload_3
L118:   dconst_0
L119:   dcmpl
L120:   ifne L140
L123:   aload 6
L125:   ifnull L139
L128:   aload 5
L130:   aload_0
L131:   getfield Field com/season/abilities/ability/AbilityService healthKey Lorg/bukkit/NamespacedKey;
L134:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack append Object org/bukkit/attribute/AttributeModifier
L139:   return

        .stack same
L140:   aload 6
L142:   ifnull L156
L145:   aload 6
L147:   invokevirtual Method org/bukkit/attribute/AttributeModifier getAmount ()D
L150:   dload_3
L151:   dcmpl
L152:   ifne L156
L155:   return

        .stack same
L156:   aload 6
L158:   ifnull L172
L161:   aload 5
L163:   aload_0
L164:   getfield Field com/season/abilities/ability/AbilityService healthKey Lorg/bukkit/NamespacedKey;
L167:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack same
L172:   aload 5
L174:   new org/bukkit/attribute/AttributeModifier
L177:   dup
L178:   aload_0
L179:   getfield Field com/season/abilities/ability/AbilityService healthKey Lorg/bukkit/NamespacedKey;
L182:   dload_3
L183:   getstatic Field org/bukkit/attribute/AttributeModifier$Operation ADD_NUMBER Lorg/bukkit/attribute/AttributeModifier$Operation;
L186:   getstatic Field org/bukkit/inventory/EquipmentSlotGroup ANY Lorg/bukkit/inventory/EquipmentSlotGroup;
L189:   invokespecial Method org/bukkit/attribute/AttributeModifier <init> (Lorg/bukkit/NamespacedKey;DLorg/bukkit/attribute/AttributeModifier$Operation;Lorg/bukkit/inventory/EquipmentSlotGroup;)V
L192:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance addTransientModifier (Lorg/bukkit/attribute/AttributeModifier;)V 2
L197:   aload_1
L198:   invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L203:   aload 5
L205:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getValue ()D 1
L210:   dcmpl
L211:   ifle L227
L214:   aload_1
L215:   aload 5
L217:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getValue ()D 1
L222:   invokeinterface InterfaceMethod org/bukkit/entity/Player setHealth (D)V 3

        .stack same
L227:   return
L228:   
        .linenumbertable
            L0 226
            L6 227
            L8 228
            L19 229
            L24 230
            L25 232
            L32 233
            L40 234
            L50 235
            L72 237
            L88 238
            L104 241
            L117 242
            L123 243
            L128 244
            L139 246
            L140 248
            L155 249
            L156 251
            L161 252
            L172 254
            L197 256
            L214 257
            L227 259
        .end linenumbertable
    .end code
.end method

.method private berserkEarned : (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/ClassSet;D)I
    .code stack 10 locals 16
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L6:     astore 5
L8:     aload_0
L9:     aload_1
L10:    invokevirtual Method com/season/abilities/ability/AbilityService statKills (Lorg/bukkit/entity/Player;)Ljava/lang/Integer;
L13:    astore 6
L15:    aload 6
L17:    ifnonnull L42
L20:    aload_0
L21:    getfield Field com/season/abilities/ability/AbilityService berserkEarned Ljava/util/Map;
L24:    aload 5
L26:    iconst_0
L27:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L30:    invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L35:    checkcast java/lang/Integer
L38:    invokevirtual Method java/lang/Integer intValue ()I
L41:    ireturn

        .stack append Object java/util/UUID Object java/lang/Integer
L42:    aload_0
L43:    getfield Field com/season/abilities/ability/AbilityService berserkBaseline Ljava/util/Map;
L46:    aload 5
L48:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L53:    checkcast java/lang/Integer
L56:    astore 7
L58:    aload 7
L60:    ifnull L76
L63:    aload 6
L65:    invokevirtual Method java/lang/Integer intValue ()I
L68:    aload 7
L70:    invokevirtual Method java/lang/Integer intValue ()I
L73:    if_icmpge L94

        .stack append Object java/lang/Integer
L76:    aload_0
L77:    getfield Field com/season/abilities/ability/AbilityService berserkBaseline Ljava/util/Map;
L80:    aload 5
L82:    aload 6
L84:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L89:    pop
L90:    aload 6
L92:    astore 7

        .stack same
L94:    aload 6
L96:    invokevirtual Method java/lang/Integer intValue ()I
L99:    aload 7
L101:   invokevirtual Method java/lang/Integer intValue ()I
L104:   if_icmple L156
L107:   aload_0
L108:   getfield Field com/season/abilities/ability/AbilityService berserkLifeKills Ljava/util/Map;
L111:   aload 5
L113:   aload 6
L115:   invokevirtual Method java/lang/Integer intValue ()I
L118:   aload 7
L120:   invokevirtual Method java/lang/Integer intValue ()I
L123:   isub
L124:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L127:   invokedynamic [_220]
L132:   invokeinterface InterfaceMethod java/util/Map merge (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object; 4
L137:   pop
L138:   aload_0
L139:   getfield Field com/season/abilities/ability/AbilityService berserkBaseline Ljava/util/Map;
L142:   aload 5
L144:   aload 6
L146:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L151:   pop
L152:   aload_0
L153:   invokevirtual Method com/season/abilities/ability/AbilityService markBerserkDirty ()V

        .stack same
L156:   aload_2
L157:   ldc_w "berserk"
L160:   invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L163:   dstore 8
L165:   dconst_0
L166:   aload_0
L167:   invokevirtual Method com/season/abilities/ability/AbilityService berserkMaxHealth ()D
L170:   dload_3
L171:   dsub
L172:   invokestatic Method java/lang/Math max (DD)D
L175:   d2i
L176:   istore 10
L178:   iload 10
L180:   i2d
L181:   aload_0
L182:   getfield Field com/season/abilities/ability/AbilityService berserkLifeKills Ljava/util/Map;
L185:   aload 5
L187:   iconst_0
L188:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L191:   invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L196:   checkcast java/lang/Integer
L199:   invokevirtual Method java/lang/Integer intValue ()I
L202:   i2d
L203:   dload 8
L205:   dmul
L206:   ldc2_w 2e0
L209:   dmul
L210:   invokestatic Method java/lang/Math floor (D)D
L213:   invokestatic Method java/lang/Math min (DD)D
L216:   d2i
L217:   istore 11
L219:   aload_0
L220:   getfield Field com/season/abilities/ability/AbilityService berserkEarned Ljava/util/Map;
L223:   aload 5
L225:   iconst_0
L226:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L229:   invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L234:   checkcast java/lang/Integer
L237:   invokevirtual Method java/lang/Integer intValue ()I
L240:   istore 12
L242:   aload_0
L243:   getfield Field com/season/abilities/ability/AbilityService berserkEarned Ljava/util/Map;
L246:   aload 5
L248:   iload 11
L250:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L253:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L258:   pop
L259:   iload 11
L261:   iload 12
L263:   if_icmple L361
L266:   iload 11
L268:   iload 12
L270:   isub
L271:   istore 13
L273:   dload_3
L274:   iload 11
L276:   i2d
L277:   dadd
L278:   dstore 14
L280:   invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L283:   aload_0
L284:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L287:   aload_1
L288:   iload 13
L290:   dload 14
L292:   invokedynamic [_229]
L297:   invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTask (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;)Lorg/bukkit/scheduler/BukkitTask; 3
L302:   pop
L303:   aload_0
L304:   getfield Field com/season/abilities/ability/AbilityService berserkRestored Ljava/util/Set;
L307:   aload 5
L309:   invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L314:   ifeq L325
L317:   iload 12
L319:   ifne L325
L322:   iload 11
L324:   ireturn

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object com/season/abilities/clazz/ClassSet Double Object java/util/UUID Object java/lang/Integer Object java/lang/Integer Double Integer Integer Integer Integer Double
            stack
        .end stack
L325:   aload_0
L326:   aload_1
L327:   ldc_w "berserk-gain"
L330:   ldc_w "gain"
L333:   iload 13
L335:   i2d
L336:   ldc2_w 2e0
L339:   ddiv
L340:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L343:   ldc_w "hearts"
L346:   dload 14
L348:   ldc2_w 2e0
L351:   ddiv
L352:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L355:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L358:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V

        .stack chop 2
L361:   iload 11
L363:   ireturn
L364:   
        .linenumbertable
            L0 267
            L8 268
            L15 269
            L20 270
            L42 272
            L58 273
            L76 274
            L90 275
            L94 277
            L107 278
            L138 279
            L152 280
            L156 282
            L165 283
            L178 284
            L219 285
            L242 286
            L259 287
            L266 288
            L273 289
            L280 290
            L303 295
            L322 296
            L325 298
            L340 299
            L352 300
            L355 298
            L361 302
        .end linenumbertable
    .end code
.end method

.method private statKills : (Lorg/bukkit/entity/Player;)Ljava/lang/Integer;
    .code stack 3 locals 6
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService bypass Lcom/season/abilities/ability/BypassService;
L4:     ifnull L41
L7:     aload_0
L8:     getfield Field com/season/abilities/ability/AbilityService bypass Lcom/season/abilities/ability/BypassService;
L11:    aload_1
L12:    invokevirtual Method com/season/abilities/ability/BypassService isBypassed (Lorg/bukkit/entity/Player;)Z
L15:    ifeq L41
L18:    aload_0
L19:    getfield Field com/season/abilities/ability/AbilityService ownKills Ljava/util/Map;
L22:    aload_1
L23:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L28:    iconst_0
L29:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L32:    invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L37:    checkcast java/lang/Integer
L40:    areturn

        .stack same
L41:    aload_0
L42:    ldc_w "berserk"
L45:    invokevirtual Method com/season/abilities/ability/AbilityService cfg (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L48:    ldc_w "kills-placeholder"
L51:    ldc_w "%slipcorpvpstats_kills%"
L54:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L59:    astore_2
L60:    aload_2
L61:    ifnull L131
L64:    aload_2
L65:    invokevirtual Method java/lang/String isBlank ()Z
L68:    ifne L131
L71:    invokestatic Method com/season/abilities/hook/Papi enabled ()Z
L74:    ifeq L131
L77:    aload_1
L78:    aload_2
L79:    invokestatic Method com/season/abilities/hook/Papi apply (Lorg/bukkit/OfflinePlayer;Ljava/lang/String;)Ljava/lang/String;
L82:    astore_3
L83:    aload_3
L84:    ifnonnull L93
L87:    ldc_w ""
L90:    goto L103

        .stack append Object java/lang/String Object java/lang/String
L93:    aload_3
L94:    ldc_w "[^0-9]"
L97:    ldc_w ""
L100:   invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L103:   astore 4
L105:   aload_3
L106:   invokestatic Method com/season/abilities/hook/Papi isBlank (Ljava/lang/String;)Z
L109:   ifne L131
L112:   aload 4
L114:   invokevirtual Method java/lang/String isEmpty ()Z
L117:   ifne L131
        .catch java/lang/NumberFormatException from L120 to L128 using L129
L120:   aload 4
L122:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;)I
L125:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L128:   areturn

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/lang/String Object java/lang/String Object java/lang/String
            stack Object java/lang/NumberFormatException
        .end stack
L129:   astore 5

        .stack chop 2
L131:   aload_0
L132:   ldc_w "berserk"
L135:   invokevirtual Method com/season/abilities/ability/AbilityService cfg (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L138:   ldc_w "fallback-own-kills"
L141:   iconst_1
L142:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L147:   ifne L152
L150:   aconst_null
L151:   areturn

        .stack same
L152:   aload_0
L153:   getfield Field com/season/abilities/ability/AbilityService warnedNoPvpStats Z
L156:   ifne L180
L159:   aload_0
L160:   iconst_1
L161:   putfield Field com/season/abilities/ability/AbilityService warnedNoPvpStats Z
L164:   aload_0
L165:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L168:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L171:   aload_2
L172:   invokedynamic [_258]
L177:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L180:   aload_0
L181:   getfield Field com/season/abilities/ability/AbilityService ownKills Ljava/util/Map;
L184:   aload_1
L185:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L190:   iconst_0
L191:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L194:   invokeinterface InterfaceMethod java/util/Map getOrDefault (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L199:   checkcast java/lang/Integer
L202:   areturn
L203:   
        .linenumbertable
            L0 307
            L18 308
            L41 310
            L60 311
            L77 312
            L83 313
            L105 314
            L120 316
            L129 317
            L131 322
            L150 323
            L152 325
            L159 326
            L164 327
            L180 330
        .end linenumbertable
    .end code
.end method

.method private berserkMaxHealth : ()D
    .code stack 6 locals 1
L0:     dconst_1
L1:     aload_0
L2:     ldc_w "berserk"
L5:     invokevirtual Method com/season/abilities/ability/AbilityService cfg (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L8:     ldc_w "max-hearts"
L11:    ldc2_w 1.2e1
L14:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L19:    invokestatic Method java/lang/Math max (DD)D
L22:    ldc2_w 2e0
L25:    dmul
L26:    dreturn
L27:    
        .linenumbertable
            L0 335
        .end linenumbertable
    .end code
.end method

.method private removeHealthModifier : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 3
L0:     aload_1
L1:     getstatic Field org/bukkit/attribute/Attribute MAX_HEALTH Lorg/bukkit/attribute/Attribute;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L9:     astore_2
L10:    aload_2
L11:    ifnull L37
L14:    aload_2
L15:    aload_0
L16:    getfield Field com/season/abilities/ability/AbilityService healthKey Lorg/bukkit/NamespacedKey;
L19:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getModifier (Lnet/kyori/adventure/key/Key;)Lorg/bukkit/attribute/AttributeModifier; 2
L24:    ifnull L37
L27:    aload_2
L28:    aload_0
L29:    getfield Field com/season/abilities/ability/AbilityService healthKey Lorg/bukkit/NamespacedKey;
L32:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack append Object org/bukkit/attribute/AttributeInstance
L37:    return
L38:    
        .linenumbertable
            L0 339
            L10 340
            L27 341
            L37 343
        .end linenumbertable
    .end code
.end method

.method private healingAura : ()V
    .code stack 12 locals 16
L0:     aload_0
L1:     ldc_w "healing-aura"
L4:     invokevirtual Method com/season/abilities/ability/AbilityService cfg (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L7:     astore_1
L8:     iconst_1
L9:     aload_1
L10:    ldc_w "every-seconds"
L13:    bipush 10
L15:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L20:    invokestatic Method java/lang/Math max (II)I
L23:    istore_2
L24:    aload_0
L25:    getfield Field com/season/abilities/ability/AbilityService ticks J
L28:    ldc2_w 20L
L31:    ldiv
L32:    iload_2
L33:    i2l
L34:    lrem
L35:    lconst_0
L36:    lcmp
L37:    ifeq L41
L40:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection Integer
L41:    aload_1
L42:    ldc_w "radius"
L45:    ldc2_w 6e0
L48:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L53:    dstore_3
L54:    iconst_1
L55:    aload_1
L56:    ldc_w "regen-seconds"
L59:    iconst_5
L60:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L65:    invokestatic Method java/lang/Math max (II)I
L68:    istore 5
L70:    iconst_0
L71:    aload_1
L72:    ldc_w "regen-level"
L75:    iconst_1
L76:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L81:    iconst_1
L82:    isub
L83:    invokestatic Method java/lang/Math max (II)I
L86:    istore 6
L88:    aload_1
L89:    ldc_w "heal-self"
L92:    iconst_1
L93:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L98:    istore 7
L100:   aload_1
L101:   ldc_w "particles"
L104:   iconst_1
L105:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L110:   istore 8
L112:   aload_0
L113:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L116:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L119:   ldc_w "teams.placeholder"
L122:   ldc_w "%betterteams_name%"
L125:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L128:   astore 9
L130:   invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L133:   invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L138:   astore 10

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/configuration/ConfigurationSection Integer Double Integer Integer Integer Integer Object java/lang/String Object java/util/Iterator
            stack
        .end stack
L140:   aload 10
L142:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L147:   ifeq L447
L150:   aload 10
L152:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L157:   checkcast org/bukkit/entity/Player
L160:   astore 11
L162:   aload_0
L163:   aload 11
L165:   invokevirtual Method com/season/abilities/ability/AbilityService cls (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L168:   ldc_w "healing_aura"
L171:   invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L174:   ifeq L140
L177:   aload 11
L179:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L184:   ifeq L190
L187:   goto L140

        .stack append Object org/bukkit/entity/Player
L190:   iconst_0
L191:   istore 12
L193:   aload 11
L195:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L200:   invokeinterface InterfaceMethod org/bukkit/World getPlayers ()Ljava/util/List; 1
L205:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L210:   astore 13

        .stack append Integer Object java/util/Iterator
L212:   aload 13
L214:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L219:   ifeq L419
L222:   aload 13
L224:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L229:   checkcast org/bukkit/entity/Player
L232:   astore 14
L234:   aload 14
L236:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L241:   ifne L212
L244:   aload 14
L246:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L251:   aload 11
L253:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L258:   invokevirtual Method org/bukkit/Location distanceSquared (Lorg/bukkit/Location;)D
L261:   dload_3
L262:   dload_3
L263:   dmul
L264:   dcmpl
L265:   ifle L271
L268:   goto L212

        .stack append Object org/bukkit/entity/Player
L271:   aload 14
L273:   aload 11
L275:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L280:   istore 15
L282:   iload 15
L284:   ifeq L292
L287:   iload 7
L289:   ifeq L212

        .stack append Integer
L292:   iload 15
L294:   ifne L312
L297:   aload 11
L299:   aload 14
L301:   aload 9
L303:   invokestatic Method com/season/abilities/hook/Teams sameTeam (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;Ljava/lang/String;)Z
L306:   ifne L312
L309:   goto L212

        .stack same
L312:   aload 14
L314:   new org/bukkit/potion/PotionEffect
L317:   dup
L318:   getstatic Field org/bukkit/potion/PotionEffectType REGENERATION Lorg/bukkit/potion/PotionEffectType;
L321:   iload 5
L323:   bipush 20
L325:   imul
L326:   iload 6
L328:   iconst_1
L329:   iconst_0
L330:   iconst_1
L331:   invokespecial Method org/bukkit/potion/PotionEffect <init> (Lorg/bukkit/potion/PotionEffectType;IIZZZ)V
L334:   invokeinterface InterfaceMethod org/bukkit/entity/Player addPotionEffect (Lorg/bukkit/potion/PotionEffect;)Z 2
L339:   pop
L340:   iload 8
L342:   ifeq L386
L345:   aload 14
L347:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L352:   getstatic Field org/bukkit/Particle HEART Lorg/bukkit/Particle;
L355:   aload 14
L357:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L362:   dconst_0
L363:   ldc2_w 2.1e0
L366:   dconst_0
L367:   invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L370:   iconst_2
L371:   ldc2_w 3e-1
L374:   ldc2_w 1e-1
L377:   ldc2_w 3e-1
L380:   dconst_0
L381:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12

        .stack same_extended
L386:   iload 15
L388:   ifne L416
L391:   iinc 12 1
L394:   aload_0
L395:   aload 14
L397:   ldc_w "healer-received"
L400:   ldc_w "healer"
L403:   aload 11
L405:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L410:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L413:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V

        .stack chop 2
L416:   goto L212

        .stack chop 1
L419:   iload 12
L421:   ifle L444
L424:   aload_0
L425:   aload 11
L427:   ldc_w "healer-pulse"
L430:   ldc_w "count"
L433:   iload 12
L435:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L438:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L441:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V

        .stack chop 2
L444:   goto L140

        .stack chop 1
L447:   return
L448:   
        .linenumbertable
            L0 348
            L8 349
            L24 350
            L40 351
            L41 353
            L54 354
            L70 355
            L88 356
            L100 357
            L112 358
            L130 360
            L162 361
            L187 362
            L190 364
            L193 365
            L234 366
            L268 367
            L271 369
            L282 370
            L309 371
            L312 373
            L340 374
            L345 375
            L386 377
            L391 378
            L394 379
            L416 381
            L419 382
            L424 383
            L444 385
            L447 386
        .end linenumbertable
    .end code
.end method

.method private static weaponOf : (Lorg/bukkit/inventory/ItemStack;)Ljava/lang/String;
    .code stack 2 locals 3
L0:     aload_0
L1:     ifnonnull L6
L4:     aconst_null
L5:     areturn

        .stack same
L6:     aload_0
L7:     invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L10:    astore_1
L11:    aload_1
L12:    invokevirtual Method org/bukkit/Material name ()Ljava/lang/String;
L15:    astore_2
L16:    aload_2
L17:    ldc_w "_SWORD"
L20:    invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L23:    ifeq L30
L26:    ldc_w "sword"
L29:    areturn

        .stack append Object org/bukkit/Material Object java/lang/String
L30:    aload_2
L31:    ldc_w "_AXE"
L34:    invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L37:    ifeq L44
L40:    ldc_w "axe"
L43:    areturn

        .stack same
L44:    aload_2
L45:    ldc_w "_SPEAR"
L48:    invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L51:    ifeq L58
L54:    ldc_w "spear"
L57:    areturn

        .stack same
L58:    getstatic Field com/season/abilities/ability/AbilityService$1 $SwitchMap$org$bukkit$Material [I
L61:    aload_1
L62:    invokevirtual Method org/bukkit/Material ordinal ()I
L65:    iaload
L66:    tableswitch 1
            L96
            L102
            L108
            L114
            default : L120

        .stack same
L96:    ldc_w "mace"
L99:    goto L121

        .stack same
L102:   ldc_w "trident"
L105:   goto L121

        .stack same
L108:   ldc_w "bow"
L111:   goto L121

        .stack same
L114:   ldc_w "crossbow"
L117:   goto L121

        .stack same
L120:   aconst_null

        .stack stack_1 Object java/lang/String
L121:   areturn
L122:   
        .linenumbertable
            L0 391
            L4 392
            L6 394
            L11 395
            L16 396
            L26 397
            L30 399
            L40 400
            L44 402
            L54 403
            L58 405
            L96 406
            L102 407
            L108 408
            L114 409
            L120 410
            L121 405
        .end linenumbertable
    .end code
.end method

.method private static hitOf : (Lorg/bukkit/entity/Entity;)Lcom/season/abilities/ability/AbilityService$Hit;
    .code stack 5 locals 5
L0:     aload_0
L1:     instanceof org/bukkit/entity/Player
L4:     ifeq L36
L7:     aload_0
L8:     checkcast org/bukkit/entity/Player
L11:    astore_1
L12:    new com/season/abilities/ability/AbilityService$Hit
L15:    dup
L16:    aload_1
L17:    aload_1
L18:    invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L23:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItemInMainHand ()Lorg/bukkit/inventory/ItemStack; 1
L28:    invokestatic Method com/season/abilities/ability/AbilityService weaponOf (Lorg/bukkit/inventory/ItemStack;)Ljava/lang/String;
L31:    iconst_1
L32:    invokespecial Method com/season/abilities/ability/AbilityService$Hit <init> (Lorg/bukkit/entity/Player;Ljava/lang/String;Z)V
L35:    areturn

        .stack same
L36:    aload_0
L37:    instanceof org/bukkit/entity/Projectile
L40:    ifeq L126
L43:    aload_0
L44:    checkcast org/bukkit/entity/Projectile
L47:    astore_1
L48:    aload_1
L49:    invokeinterface InterfaceMethod org/bukkit/entity/Projectile getShooter ()Lorg/bukkit/projectiles/ProjectileSource; 1
L54:    astore_3
L55:    aload_3
L56:    instanceof org/bukkit/entity/Player
L59:    ifeq L126
L62:    aload_3
L63:    checkcast org/bukkit/entity/Player
L66:    astore_2
L67:    aconst_null
L68:    astore_3
L69:    aload_1
L70:    instanceof org/bukkit/entity/Trident
L73:    ifeq L83
L76:    ldc_w "trident"
L79:    astore_3
L80:    goto L115

        .stack append Object org/bukkit/entity/Projectile Object org/bukkit/entity/Player Object java/lang/String
L83:    aload_1
L84:    instanceof org/bukkit/entity/AbstractArrow
L87:    ifeq L115
L90:    aload_1
L91:    checkcast org/bukkit/entity/AbstractArrow
L94:    astore 4
L96:    aload 4
L98:    invokeinterface InterfaceMethod org/bukkit/entity/AbstractArrow getWeapon ()Lorg/bukkit/inventory/ItemStack; 1
L103:   invokestatic Method com/season/abilities/ability/AbilityService weaponOf (Lorg/bukkit/inventory/ItemStack;)Ljava/lang/String;
L106:   astore_3
L107:   aload_3
L108:   ifnonnull L115
L111:   ldc_w "bow"
L114:   astore_3

        .stack same
L115:   new com/season/abilities/ability/AbilityService$Hit
L118:   dup
L119:   aload_2
L120:   aload_3
L121:   iconst_0
L122:   invokespecial Method com/season/abilities/ability/AbilityService$Hit <init> (Lorg/bukkit/entity/Player;Ljava/lang/String;Z)V
L125:   areturn

        .stack chop 3
L126:   aconst_null
L127:   areturn
L128:   
        .linenumbertable
            L0 419
            L12 420
            L36 422
            L67 423
            L69 424
            L76 425
            L83 426
            L96 427
            L107 428
            L111 429
            L115 432
            L126 434
        .end linenumbertable
    .end code
.end method

.method public onDamage : (Lorg/bukkit/event/entity/EntityDamageByEntityEvent;)V
    .code stack 10 locals 22
L0:     invokestatic Method com/season/abilities/ability/BleedService isApplying ()Z
L3:     ifeq L7
L6:     return

        .stack same
L7:     aload_1
L8:     invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getDamager ()Lorg/bukkit/entity/Entity;
L11:    invokestatic Method com/season/abilities/ability/AbilityService hitOf (Lorg/bukkit/entity/Entity;)Lcom/season/abilities/ability/AbilityService$Hit;
L14:    astore_2
L15:    aload_1
L16:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getEntity ()Lorg/bukkit/entity/Entity;
L19:    astore 5
L21:    aload 5
L23:    instanceof org/bukkit/entity/Player
L26:    ifeq L41
L29:    aload 5
L31:    checkcast org/bukkit/entity/Player
L34:    astore 4
L36:    aload 4
L38:    goto L42

        .stack append Object com/season/abilities/ability/AbilityService$Hit
L41:    aconst_null

        .stack stack_1 Object org/bukkit/entity/Player
L42:    astore_3
L43:    aload_2
L44:    ifnull L187
L47:    aload_3
L48:    ifnull L187
L51:    aload_1
L52:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getDamager ()Lorg/bukkit/entity/Entity;
L55:    instanceof org/bukkit/entity/ThrownPotion
L58:    ifne L187
L61:    aload_0
L62:    getfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L65:    aload_3
L66:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L71:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L76:    checkcast com/season/abilities/ability/AbilityService$Chain
L79:    astore 4
L81:    aload 4
L83:    ifnull L187
L86:    aload_2
L87:    invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L90:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L95:    aload 4
L97:    invokevirtual Method com/season/abilities/ability/AbilityService$Chain target ()Ljava/util/UUID;
L100:   invokevirtual Method java/util/UUID equals (Ljava/lang/Object;)Z
L103:   ifeq L187
L106:   aload_0
L107:   getfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L110:   aload_3
L111:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L116:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L121:   pop
L122:   aload_0
L123:   aload_3
L124:   invokevirtual Method com/season/abilities/ability/AbilityService endChain (Lorg/bukkit/entity/Player;)V
L127:   aload_0
L128:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L131:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L134:   ldc_w "abilities.bloodlust.chain.broken"
L137:   ldc_w "&8Chain broken &7- {player} hit you back"
L140:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L143:   astore 5
L145:   aload 5
L147:   ifnull L187
L150:   aload 5
L152:   invokevirtual Method java/lang/String isBlank ()Z
L155:   ifne L187
L158:   aload_3
L159:   aload 5
L161:   ldc_w "{player}"
L164:   aload_2
L165:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L168:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L173:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L176:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L179:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L182:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendActionBar (Lnet/kyori/adventure/text/Component;)V 2

        .stack append Object org/bukkit/entity/Player
L187:   aload_2
L188:   ifnonnull L196
L191:   aload_3
L192:   ifnonnull L196
L195:   return

        .stack same
L196:   aload_1
L197:   invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getDamage ()D
L200:   dstore 4
L202:   dconst_0
L203:   dstore 6
L205:   aload_2
L206:   ifnull L1009
L209:   aload_2
L210:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L213:   aload_3
L214:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L219:   ifne L1009
L222:   aload_0
L223:   aload_2
L224:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L227:   invokevirtual Method com/season/abilities/ability/AbilityService cls (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L230:   astore 8
L232:   dconst_0
L233:   dstore 9
L235:   aload 8
L237:   ifnull L279
L240:   dload 9
L242:   aload 8
L244:   ldc_w "damage"
L247:   invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L250:   dadd
L251:   dstore 9
L253:   aload_2
L254:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L257:   ifnull L279
L260:   dload 9
L262:   aload 8
L264:   aload_2
L265:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L268:   invokedynamic [_363]
L273:   invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L276:   dadd
L277:   dstore 9

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/event/entity/EntityDamageByEntityEvent Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Double Double Object com/season/abilities/clazz/ClassSet Double
            stack
        .end stack
L279:   aload_0
L280:   getfield Field com/season/abilities/ability/AbilityService bloodlust Ljava/util/Map;
L283:   aload_2
L284:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L287:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L292:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L297:   checkcast com/season/abilities/ability/AbilityService$Stacks
L300:   astore 11
L302:   iconst_0
L303:   istore 12
L305:   aload 11
L307:   ifnull L343
L310:   invokestatic Method java/lang/System currentTimeMillis ()J
L313:   aload 11
L315:   invokevirtual Method com/season/abilities/ability/AbilityService$Stacks expiresAt ()J
L318:   lcmp
L319:   ifgt L343
L322:   dload 9
L324:   aload_0
L325:   aload 11
L327:   invokevirtual Method com/season/abilities/ability/AbilityService$Stacks count ()I
L330:   invokevirtual Method com/season/abilities/ability/AbilityService killBonus (I)D
L333:   dadd
L334:   dstore 9
L336:   aload 11
L338:   invokevirtual Method com/season/abilities/ability/AbilityService$Stacks count ()I
L341:   istore 12

        .stack append Object com/season/abilities/ability/AbilityService$Stacks Integer
L343:   aload 8
L345:   ifnull L609
L348:   aload_3
L349:   ifnull L609
L352:   aload 8
L354:   ldc_w "bloodlust"
L357:   invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L360:   ifeq L609
L363:   aload_2
L364:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L367:   aload_3
L368:   aload_0
L369:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L372:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L375:   ldc_w "teams.placeholder"
L378:   ldc_w "%betterteams_name%"
L381:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L384:   invokestatic Method com/season/abilities/hook/Teams sameTeam (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;Ljava/lang/String;)Z
L387:   ifne L609
L390:   aload_2
L391:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit melee ()Z
L394:   ifeq L427
L397:   aload_2
L398:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L401:   invokestatic Method com/season/abilities/util/AttackStrength of (Lorg/bukkit/entity/Player;)F
L404:   f2d
L405:   aload_0
L406:   ldc_w "bloodlust.chain"
L409:   invokevirtual Method com/season/abilities/ability/AbilityService cfg (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L412:   ldc_w "min-charge"
L415:   ldc2_w 9e-1
L418:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L423:   dcmpl
L424:   iflt L431

        .stack same_extended
L427:   iconst_1
L428:   goto L432

        .stack same
L431:   iconst_0

        .stack stack_1 Integer
L432:   istore 13
L434:   iload 13
L436:   ifeq L451
L439:   aload_0
L440:   aload_2
L441:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L444:   aload_3
L445:   invokevirtual Method com/season/abilities/ability/AbilityService chain (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)I
L448:   goto L452

        .stack append Integer
L451:   iconst_0

        .stack stack_1 Integer
L452:   istore 14
L454:   aload_0
L455:   ldc_w "bloodlust.chain"
L458:   invokevirtual Method com/season/abilities/ability/AbilityService cfg (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L461:   ldc_w "max-hits"
L464:   iconst_0
L465:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L470:   istore 15
L472:   iload 15
L474:   ifle L487
L477:   iload 15
L479:   iload 14
L481:   invokestatic Method java/lang/Math min (II)I
L484:   goto L489

        .stack append Integer Integer
L487:   iload 14

        .stack stack_1 Integer
L489:   istore 16
L491:   iload 16
L493:   i2d
L494:   aload_0
L495:   ldc_w "bloodlust"
L498:   invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L501:   ldc_w "chain.damage-per-hit"
L504:   ldc2_w 9e0
L507:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L512:   dmul
L513:   dstore 17
L515:   dload 9
L517:   dload 17
L519:   dadd
L520:   dstore 9
L522:   iload 12
L524:   iconst_5
L525:   iload 14
L527:   invokestatic Method java/lang/Math min (II)I
L530:   invokestatic Method java/lang/Math max (II)I
L533:   istore 19
L535:   dload 17
L537:   aload_0
L538:   iload 12
L540:   invokevirtual Method com/season/abilities/ability/AbilityService killBonus (I)D
L543:   dadd
L544:   dstore 20
L546:   dload 20
L548:   dconst_0
L549:   dcmpl
L550:   ifle L568
L553:   aload_0
L554:   aload_2
L555:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L558:   aload_3
L559:   iload 14
L561:   iload 12
L563:   dload 20
L565:   invokevirtual Method com/season/abilities/ability/AbilityService bloodAlert (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;IID)V

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/event/entity/EntityDamageByEntityEvent Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Double Double Object com/season/abilities/clazz/ClassSet Double Object com/season/abilities/ability/AbilityService$Stacks Integer Integer Integer Integer Integer Double Integer Double
            stack
        .end stack
L568:   iload 19
L570:   ifle L609
L573:   aload_0
L574:   ldc_w "bloodlust"
L577:   invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L580:   ldc_w "blood-effect"
L583:   iconst_1
L584:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L589:   ifeq L609
L592:   aload_0
L593:   getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L596:   ifnull L609
L599:   aload_0
L600:   getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L603:   aload_3
L604:   iload 19
L606:   invokevirtual Method com/season/abilities/ability/BleedService effect (Lorg/bukkit/entity/LivingEntity;I)V

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/event/entity/EntityDamageByEntityEvent Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Double Double Object com/season/abilities/clazz/ClassSet Double Object com/season/abilities/ability/AbilityService$Stacks Integer
            stack
        .end stack
L609:   aload 8
L611:   ifnull L696
L614:   aload_3
L615:   ifnull L696
L618:   aload_2
L619:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit melee ()Z
L622:   ifeq L696
L625:   aload 8
L627:   ldc_w "backstab"
L630:   invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L633:   ifeq L696
L636:   aload_0
L637:   aload_2
L638:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L641:   aload_3
L642:   invokevirtual Method com/season/abilities/ability/AbilityService behind (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)Z
L645:   ifeq L696
L648:   aload 8
L650:   ldc_w "backstab"
L653:   invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L656:   dstore 13
L658:   dload 9
L660:   dload 13
L662:   dadd
L663:   dstore 9
L665:   aload_0
L666:   aload_2
L667:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L670:   ldc_w "assassin-backstab"
L673:   ldc_w "percent"
L676:   dload 13
L678:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L681:   ldc_w "player"
L684:   aload_3
L685:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L690:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L693:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V

        .stack same_extended
L696:   aload 8
L698:   ifnull L840
L701:   aload_3
L702:   ifnull L840
L705:   aload 8
L707:   ldc_w "execute"
L710:   invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L713:   ifeq L840
L716:   aload_3
L717:   getstatic Field org/bukkit/attribute/Attribute MAX_HEALTH Lorg/bukkit/attribute/Attribute;
L720:   invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L725:   ifnull L745
L728:   aload_3
L729:   getstatic Field org/bukkit/attribute/Attribute MAX_HEALTH Lorg/bukkit/attribute/Attribute;
L732:   invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L737:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getValue ()D 1
L742:   goto L748

        .stack same
L745:   ldc2_w 2e1

        .stack stack_1 Double
L748:   dstore 13
L750:   dload 13
L752:   dconst_0
L753:   dcmpl
L754:   ifle L840
L757:   aload_3
L758:   invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L763:   dload 13
L765:   ddiv
L766:   ldc2_w 1e2
L769:   dmul
L770:   aload_0
L771:   ldc_w "execute"
L774:   invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L777:   ldc_w "below-health-percent"
L780:   ldc2_w 3e1
L783:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L788:   dcmpg
L789:   ifgt L840
L792:   aload 8
L794:   ldc_w "execute"
L797:   invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L800:   dstore 15
L802:   dload 9
L804:   dload 15
L806:   dadd
L807:   dstore 9
L809:   aload_0
L810:   aload_2
L811:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L814:   ldc_w "assassin-execute"
L817:   ldc_w "percent"
L820:   dload 15
L822:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L825:   ldc_w "player"
L828:   aload_3
L829:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L834:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L837:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V

        .stack same_extended
L840:   dload 4
L842:   dconst_0
L843:   dconst_1
L844:   dload 9
L846:   ldc2_w 1e2
L849:   ddiv
L850:   dadd
L851:   invokestatic Method java/lang/Math max (DD)D
L854:   dmul
L855:   aload 8
L857:   aload_2
L858:   aload_1
L859:   invokestatic Method com/season/abilities/ability/AbilityService strengthCut (Lcom/season/abilities/clazz/ClassSet;Lcom/season/abilities/ability/AbilityService$Hit;Lorg/bukkit/event/entity/EntityDamageByEntityEvent;)D
L862:   dsub
L863:   dconst_0
L864:   invokestatic Method java/lang/Math max (DD)D
L867:   dstore 4
L869:   aload_0
L870:   getfield Field com/season/abilities/ability/AbilityService sanctuary Ljava/util/Map;
L873:   aload_2
L874:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L877:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L882:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L887:   checkcast com/season/abilities/ability/AbilityService$Sanct
L890:   astore 13
L892:   aload 13
L894:   ifnull L938
L897:   aload 13
L899:   getfield Field com/season/abilities/ability/AbilityService$Sanct active Z
L902:   ifeq L938
L905:   dload 4
L907:   dconst_0
L908:   dconst_1
L909:   aload_0
L910:   ldc_w "sanctuary"
L913:   invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L916:   ldc_w "damage-reduction"
L919:   ldc2_w 7.5e1
L922:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L927:   ldc2_w 1e2
L930:   ddiv
L931:   dsub
L932:   invokestatic Method java/lang/Math max (DD)D
L935:   dmul
L936:   dstore 4

        .stack append Object com/season/abilities/ability/AbilityService$Sanct
L938:   aload 8
L940:   ifnull L969
L943:   aload_3
L944:   ifnull L969
L947:   aload 8
L949:   ldc_w "thor"
L952:   invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L955:   ifeq L969
L958:   dload 6
L960:   aload_0
L961:   aload_2
L962:   aload_3
L963:   invokevirtual Method com/season/abilities/ability/AbilityService thor (Lcom/season/abilities/ability/AbilityService$Hit;Lorg/bukkit/entity/Player;)D
L966:   dadd
L967:   dstore 6

        .stack same
L969:   aload 8
L971:   ifnull L1009
L974:   aload_3
L975:   ifnull L1009
L978:   aload_2
L979:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit melee ()Z
L982:   ifeq L1009
L985:   aload 8
L987:   ldc_w "bleed"
L990:   invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L993:   ifeq L1009
L996:   aload_0
L997:   getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L1000:  ifnull L1009
L1003:  aload_0
L1004:  aload_2
L1005:  aload_3
L1006:  invokevirtual Method com/season/abilities/ability/AbilityService tryBleed (Lcom/season/abilities/ability/AbilityService$Hit;Lorg/bukkit/entity/Player;)V

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/event/entity/EntityDamageByEntityEvent Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Double Double
            stack
        .end stack
L1009:  aload_3
L1010:  ifnull L1206
L1013:  aload_2
L1014:  ifnull L1206
L1017:  aload_2
L1018:  invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L1021:  aload_3
L1022:  invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L1027:  ifne L1206
L1030:  aload_0
L1031:  aload_3
L1032:  invokevirtual Method com/season/abilities/ability/AbilityService cls (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L1035:  astore 8
L1037:  aload 8
L1039:  ifnull L1206
L1042:  aload 8
L1044:  ldc_w "protection"
L1047:  invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L1050:  dstore 9
L1052:  aload_2
L1053:  invokevirtual Method com/season/abilities/ability/AbilityService$Hit melee ()Z
L1056:  ifeq L1085
L1059:  ldc_w "mace"
L1062:  aload_2
L1063:  invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L1066:  invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L1069:  ifne L1085
L1072:  dload 9
L1074:  aload 8
L1076:  ldc_w "melee_protection"
L1079:  invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L1082:  dadd
L1083:  dstore 9

        .stack append Object com/season/abilities/clazz/ClassSet Double
L1085:  aload_2
L1086:  invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L1089:  ifnull L1160
L1092:  aload 8
L1094:  aload_2
L1095:  invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L1098:  invokedynamic [_413]
L1103:  invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L1106:  dstore 11
L1108:  dload 9
L1110:  dload 11
L1112:  dadd
L1113:  dstore 9
L1115:  dload 11
L1117:  dconst_0
L1118:  dcmpl
L1119:  ifle L1160
L1122:  aload_0
L1123:  aload_3
L1124:  ldc_w "protection-proc"
L1127:  ldc_w "percent"
L1130:  dload 11
L1132:  invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L1135:  ldc_w "weapon"
L1138:  aload_2
L1139:  invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L1142:  ldc_w "attacker"
L1145:  aload_2
L1146:  invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L1149:  invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L1154:  invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L1157:  invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V

        .stack same_extended
L1160:  ldc2_w -1e2
L1163:  ldc2_w 9e1
L1166:  dload 9
L1168:  invokestatic Method java/lang/Math min (DD)D
L1171:  invokestatic Method java/lang/Math max (DD)D
L1174:  dstore 9
L1176:  dload 4
L1178:  dconst_1
L1179:  dload 9
L1181:  ldc2_w 1e2
L1184:  ddiv
L1185:  dsub
L1186:  dmul
L1187:  dstore 4
L1189:  dload 6
L1191:  dconst_1
L1192:  dconst_0
L1193:  dload 9
L1195:  invokestatic Method java/lang/Math max (DD)D
L1198:  ldc2_w 1e2
L1201:  ddiv
L1202:  dsub
L1203:  dmul
L1204:  dstore 6

        .stack chop 2
L1206:  aload_1
L1207:  dconst_0
L1208:  dload 4
L1210:  dload 6
L1212:  dadd
L1213:  invokestatic Method java/lang/Math max (DD)D
L1216:  invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent setDamage (D)V
L1219:  return
L1220:  
        .linenumbertable
            L0 439
            L6 440
            L7 442
            L15 443
            L43 444
            L61 445
            L81 446
            L106 447
            L122 448
            L127 449
            L145 450
            L187 453
            L195 454
            L196 456
            L202 457
            L205 460
            L222 461
            L232 462
            L235 463
            L240 464
            L253 465
            L260 466
            L279 469
            L302 470
            L305 471
            L322 472
            L336 473
            L343 477
            L364 478
            L372 479
            L384 478
            L390 481
            L409 482
            L434 483
            L454 484
            L472 485
            L491 486
            L515 487
            L522 488
            L535 489
            L546 490
            L553 491
            L568 493
            L599 494
            L609 498
            L638 499
            L648 500
            L658 501
            L665 502
            L685 503
            L690 502
            L696 506
            L716 507
            L728 508
            L750 509
            L792 510
            L802 511
            L809 512
            L829 513
            L834 512
            L840 516
            L869 519
            L892 520
            L905 521
            L938 525
            L958 526
            L969 530
            L1003 531
            L1009 536
            L1030 537
            L1037 538
            L1042 539
            L1052 540
            L1072 541
            L1085 543
            L1092 544
            L1108 545
            L1115 546
            L1122 547
            L1132 548
            L1139 549
            L1146 550
            L1154 547
            L1160 553
            L1176 554
            L1189 555
            L1206 558
            L1219 559
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method private thor : (Lcom/season/abilities/ability/AbilityService$Hit;Lorg/bukkit/entity/Player;)D
    .code stack 8 locals 16
L0:     aload_0
L1:     ldc_w "thor"
L4:     invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L7:     astore_3
L8:     aload_1
L9:     invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L12:    astore 4
L14:    aload_1
L15:    invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L18:    astore 5
L20:    aload 5
L22:    ifnonnull L27
L25:    dconst_0
L26:    dreturn

        .stack append Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/entity/Player Object java/lang/String
L27:    invokestatic Method java/lang/System currentTimeMillis ()J
L30:    lstore 6
L32:    aload_0
L33:    getfield Field com/season/abilities/ability/AbilityService thorCooldown Ljava/util/Map;
L36:    aload 4
L38:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L43:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L48:    checkcast java/lang/Long
L51:    astore 8
L53:    aload 8
L55:    ifnull L71
L58:    lload 6
L60:    aload 8
L62:    invokevirtual Method java/lang/Long longValue ()J
L65:    lcmp
L66:    ifge L71
L69:    dconst_0
L70:    dreturn

        .stack append Long Object java/lang/Long
L71:    aload_3
L72:    ldc_w "weapons"
L75:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isList (Ljava/lang/String;)Z 2
L80:    ifeq L95
L83:    aload_3
L84:    ldc_w "weapons"
L87:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L92:    goto L150

        .stack same
L95:    aload_3
L96:    ldc_w "weapons"
L99:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection isConfigurationSection (Ljava/lang/String;)Z 2
L104:   ifeq L132
L107:   new java/util/ArrayList
L110:   dup
L111:   aload_3
L112:   ldc_w "weapons"
L115:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection [_148] 2
L120:   iconst_0
L121:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L126:   invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L129:   goto L150

        .stack same
L132:   ldc_w "sword"
L135:   ldc_w "axe"
L138:   ldc_w "mace"
L141:   ldc_w "bow"
L144:   ldc_w "crossbow"
L147:   invokestatic InterfaceMethod java/util/List of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

        .stack stack_1 Object java/util/List
L150:   astore 9
L152:   aload 9
L154:   aload 5
L156:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L161:   ifne L166
L164:   dconst_0
L165:   dreturn

        .stack append Object java/util/List
L166:   aload_1
L167:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit melee ()Z
L170:   ifeq L212
L173:   ldc_w "mace"
L176:   aload 5
L178:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L181:   ifeq L212
L184:   aload 4
L186:   invokeinterface InterfaceMethod org/bukkit/entity/Player getFallDistance ()F 1
L191:   f2d
L192:   aload_3
L193:   ldc_w "smash-min-fall"
L196:   ldc2_w 1.5e0
L199:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L204:   dcmpl
L205:   iflt L212
L208:   iconst_1
L209:   goto L213

        .stack same
L212:   iconst_0

        .stack stack_1 Integer
L213:   istore 10
L215:   iload 10
L217:   istore 11
L219:   iload 10
L221:   ifne L283
L224:   iconst_1
L225:   aload_3
L226:   ldc_w "every-hits"
L229:   iconst_5
L230:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L235:   invokestatic Method java/lang/Math max (II)I
L238:   istore 12
L240:   aload_0
L241:   getfield Field com/season/abilities/ability/AbilityService thorHits Ljava/util/Map;
L244:   aload 4
L246:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L251:   iconst_1
L252:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L255:   invokedynamic [_220]
L260:   invokeinterface InterfaceMethod java/util/Map merge (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object; 4
L265:   checkcast java/lang/Integer
L268:   invokevirtual Method java/lang/Integer intValue ()I
L271:   istore 13
L273:   iload 13
L275:   iload 12
L277:   if_icmplt L283
L280:   iconst_1
L281:   istore 11

        .stack append Integer Integer
L283:   iload 11
L285:   ifne L290
L288:   dconst_0
L289:   dreturn

        .stack same
L290:   aload_0
L291:   getfield Field com/season/abilities/ability/AbilityService thorHits Ljava/util/Map;
L294:   aload 4
L296:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L301:   iconst_0
L302:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L305:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L310:   pop
L311:   iconst_0
L312:   aload_3
L313:   ldc_w "cooldown-seconds"
L316:   bipush 30
L318:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L323:   invokestatic Method java/lang/Math max (II)I
L326:   istore 12
L328:   aload_0
L329:   getfield Field com/season/abilities/ability/AbilityService thorCooldown Ljava/util/Map;
L332:   aload 4
L334:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L339:   lload 6
L341:   iload 12
L343:   i2l
L344:   ldc2_w 1000L
L347:   lmul
L348:   ladd
L349:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L352:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L357:   pop
L358:   aload_3
L359:   ldc_w "true-damage"
L362:   ldc2_w 4e0
L365:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L370:   dstore 13
L372:   aload_2
L373:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L378:   aload_2
L379:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L384:   invokeinterface InterfaceMethod org/bukkit/World strikeLightningEffect (Lorg/bukkit/Location;)Lorg/bukkit/entity/LightningStrike; 2
L389:   pop
L390:   aload_0
L391:   getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L394:   ifnull L428
L397:   dload 13
L399:   dconst_0
L400:   dcmpl
L401:   ifle L428
L404:   invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L407:   aload_0
L408:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L411:   aload_0
L412:   aload_2
L413:   aload 4
L415:   dload 13
L417:   invokedynamic [_457]
L422:   invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTask (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;)Lorg/bukkit/scheduler/BukkitTask; 3
L427:   pop

        .stack append Integer Double
L428:   ldc_w "damage"
L431:   dload 13
L433:   ldc2_w 2e0
L436:   ddiv
L437:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L440:   ldc_w "player"
L443:   aload_2
L444:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L449:   ldc_w "attacker"
L452:   aload 4
L454:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L459:   ldc_w "cooldown"
L462:   iload 12
L464:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L467:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L470:   astore 15
L472:   aload_0
L473:   aload 4
L475:   iload 10
L477:   ifeq L486
L480:   ldc_w "thor-smash"
L483:   goto L489

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/entity/Player Object java/lang/String Long Object java/lang/Long Object java/util/List Integer Integer Integer Double Object java/util/Map
            stack Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player
        .end stack
L486:   ldc_w "thor-strike"

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/entity/Player Object java/lang/String Long Object java/lang/Long Object java/util/List Integer Integer Integer Double Object java/util/Map
            stack Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/lang/String
        .end stack
L489:   aload 15
L491:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V
L494:   aload_0
L495:   aload_2
L496:   ldc_w "thor-struck"
L499:   aload 15
L501:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V
L504:   dconst_0
L505:   dreturn
L506:   
        .linenumbertable
            L0 569
            L8 570
            L14 571
            L20 572
            L25 573
            L27 575
            L32 576
            L53 577
            L69 578
            L71 580
            L95 581
            L132 582
            L152 583
            L164 584
            L166 586
            L186 587
            L215 588
            L219 589
            L224 590
            L240 591
            L273 592
            L280 593
            L283 596
            L288 597
            L290 599
            L311 600
            L328 601
            L358 602
            L372 603
            L390 604
            L404 605
            L428 611
            L454 612
            L467 611
            L472 613
            L494 614
            L504 615
        .end linenumbertable
    .end code
.end method

.method private behind : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)Z
    .code stack 6 locals 7
L0:     aload_2
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L6:     invokevirtual Method org/bukkit/Location getDirection ()Lorg/bukkit/util/Vector;
L9:     iconst_0
L10:    invokevirtual Method org/bukkit/util/Vector setY (I)Lorg/bukkit/util/Vector;
L13:    astore_3
L14:    aload_1
L15:    invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L20:    invokevirtual Method org/bukkit/Location toVector ()Lorg/bukkit/util/Vector;
L23:    aload_2
L24:    invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L29:    invokevirtual Method org/bukkit/Location toVector ()Lorg/bukkit/util/Vector;
L32:    invokevirtual Method org/bukkit/util/Vector subtract (Lorg/bukkit/util/Vector;)Lorg/bukkit/util/Vector;
L35:    iconst_0
L36:    invokevirtual Method org/bukkit/util/Vector setY (I)Lorg/bukkit/util/Vector;
L39:    astore 4
L41:    aload_3
L42:    invokevirtual Method org/bukkit/util/Vector lengthSquared ()D
L45:    ldc2_w 1e-6
L48:    dcmpg
L49:    iflt L64
L52:    aload 4
L54:    invokevirtual Method org/bukkit/util/Vector lengthSquared ()D
L57:    ldc2_w 1e-6
L60:    dcmpg
L61:    ifge L66

        .stack append Object org/bukkit/util/Vector Object org/bukkit/util/Vector
L64:    iconst_0
L65:    ireturn

        .stack same
L66:    aload_3
L67:    aload 4
L69:    invokevirtual Method org/bukkit/util/Vector angle (Lorg/bukkit/util/Vector;)F
L72:    f2d
L73:    invokestatic Method java/lang/Math toDegrees (D)D
L76:    dstore 5
L78:    dload 5
L80:    aload_0
L81:    ldc_w "backstab"
L84:    invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L87:    ldc_w "angle"
L90:    ldc2_w 1.1e2
L93:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L98:    dcmpl
L99:    iflt L106
L102:   iconst_1
L103:   goto L107

        .stack append Double
L106:   iconst_0

        .stack stack_1 Integer
L107:   ireturn
L108:   
        .linenumbertable
            L0 620
            L14 621
            L41 622
            L64 623
            L66 625
            L78 626
        .end linenumbertable
    .end code
.end method

.method private bloodAlert : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;IID)V
    .code stack 11 locals 14
L0:     invokestatic Method java/lang/System currentTimeMillis ()J
L3:     lstore 7
L5:     dconst_0
L6:     aload_0
L7:     ldc_w "bloodlust"
L10:    invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L13:    ldc_w "alert-every-seconds"
L16:    ldc2_w 2e0
L19:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L24:    invokestatic Method java/lang/Math max (DD)D
L27:    ldc2_w 1e3
L30:    dmul
L31:    d2l
L32:    lstore 9
L34:    aload_1
L35:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L40:    invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L43:    aload_2
L44:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L49:    invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L52:    invokedynamic [_486]
L57:    astore 11
L59:    aload_0
L60:    getfield Field com/season/abilities/ability/AbilityService bloodAlerts Ljava/util/Map;
L63:    aload 11
L65:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L70:    checkcast java/lang/Long
L73:    astore 12
L75:    aload 12
L77:    ifnull L95
L80:    lload 7
L82:    aload 12
L84:    invokevirtual Method java/lang/Long longValue ()J
L87:    lsub
L88:    lload 9
L90:    lcmp
L91:    ifge L95
L94:    return

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object org/bukkit/entity/Player Integer Integer Double Long Long Object java/lang/String Object java/lang/Long
            stack
        .end stack
L95:    aload_0
L96:    getfield Field com/season/abilities/ability/AbilityService bloodAlerts Ljava/util/Map;
L99:    aload 11
L101:   lload 7
L103:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L106:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L111:   pop
L112:   ldc_w "player"
L115:   aload_2
L116:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L121:   ldc_w "attacker"
L124:   aload_1
L125:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L130:   ldc_w "chain"
L133:   iload_3
L134:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L137:   ldc_w "stacks"
L140:   iload 4
L142:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L145:   ldc_w "bonus"
L148:   dload 5
L150:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L153:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L156:   astore 13
L158:   aload_0
L159:   aload_1
L160:   ldc_w "bloodlust-hit"
L163:   aload 13
L165:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V
L168:   aload_0
L169:   aload_2
L170:   ldc_w "bloodlust-hit-received"
L173:   aload 13
L175:   invokevirtual Method com/season/abilities/ability/AbilityService notify (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V
L178:   return
L179:   
        .linenumbertable
            L0 633
            L5 634
            L34 635
            L59 636
            L75 637
            L94 638
            L95 640
            L112 641
            L134 642
            L150 643
            L153 641
            L158 644
            L168 645
            L178 646
        .end linenumbertable
    .end code
.end method

.method private chain : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)I
    .code stack 8 locals 12
L0:     aload_0
L1:     ldc_w "bloodlust.chain"
L4:     invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L7:     astore_3
L8:     aload_3
L9:     ldc_w "enabled"
L12:    iconst_1
L13:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L18:    ifne L23
L21:    iconst_0
L22:    ireturn

        .stack append Object org/bukkit/configuration/ConfigurationSection
L23:    invokestatic Method java/lang/System currentTimeMillis ()J
L26:    lstore 4
L28:    ldc2_w 5e-1
L31:    aload_3
L32:    ldc_w "reset-seconds"
L35:    ldc2_w 3e0
L38:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L43:    invokestatic Method java/lang/Math max (DD)D
L46:    ldc2_w 1e3
L49:    dmul
L50:    d2l
L51:    lstore 6
L53:    aload_0
L54:    getfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L57:    aload_1
L58:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L63:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L68:    checkcast com/season/abilities/ability/AbilityService$Chain
L71:    astore 8
L73:    aload 8
L75:    ifnull L113
L78:    lload 4
L80:    aload 8
L82:    invokevirtual Method com/season/abilities/ability/AbilityService$Chain lastHit ()J
L85:    lsub
L86:    lload 6
L88:    lcmp
L89:    ifgt L113
L92:    aload_2
L93:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L98:    aload 8
L100:   invokevirtual Method com/season/abilities/ability/AbilityService$Chain target ()Ljava/util/UUID;
L103:   invokevirtual Method java/util/UUID equals (Ljava/lang/Object;)Z
L106:   ifeq L113
L109:   iconst_1
L110:   goto L114

        .stack append Long Long Object com/season/abilities/ability/AbilityService$Chain
L113:   iconst_0

        .stack stack_1 Integer
L114:   istore 9
L116:   iload 9
L118:   ifeq L129
L121:   aload 8
L123:   invokevirtual Method com/season/abilities/ability/AbilityService$Chain hits ()I
L126:   goto L130

        .stack append Integer
L129:   iconst_0

        .stack stack_1 Integer
L130:   iconst_1
L131:   iadd
L132:   istore 10
L134:   aload_0
L135:   getfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L138:   aload_1
L139:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L144:   new com/season/abilities/ability/AbilityService$Chain
L147:   dup
L148:   iload 10
L150:   lload 4
L152:   aload_2
L153:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L158:   invokespecial Method com/season/abilities/ability/AbilityService$Chain <init> (IJLjava/util/UUID;)V
L161:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L166:   pop
L167:   iconst_0
L168:   iload 10
L170:   iconst_0
L171:   aload_3
L172:   ldc_w "starts-after-hits"
L175:   iconst_2
L176:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L181:   invokestatic Method java/lang/Math max (II)I
L184:   isub
L185:   invokestatic Method java/lang/Math max (II)I
L188:   istore 11
L190:   iload 11
L192:   ifle L203
L195:   aload_0
L196:   aload_1
L197:   iload 11
L199:   aload_3
L200:   invokevirtual Method com/season/abilities/ability/AbilityService chainPenalty (Lorg/bukkit/entity/Player;ILorg/bukkit/configuration/ConfigurationSection;)V

        .stack append Integer Integer
L203:   iload 11
L205:   ireturn
L206:   
        .linenumbertable
            L0 655
            L8 656
            L21 657
            L23 659
            L28 660
            L53 661
            L73 663
            L116 664
            L134 665
            L167 666
            L190 667
            L195 668
            L203 670
        .end linenumbertable
    .end code
.end method

.method private chainPenalty : (Lorg/bukkit/entity/Player;ILorg/bukkit/configuration/ConfigurationSection;)V
    .code stack 8 locals 15
L0:     aload_1
L1:     getstatic Field org/bukkit/attribute/Attribute ATTACK_SPEED Lorg/bukkit/attribute/Attribute;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L9:     astore 4
L11:    aload 4
L13:    ifnull L120
L16:    aload_0
L17:    getfield Field com/season/abilities/ability/AbilityService chainSpeedKey Lorg/bukkit/NamespacedKey;
L20:    ifnonnull L41
L23:    aload_0
L24:    new org/bukkit/NamespacedKey
L27:    dup
L28:    aload_0
L29:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L32:    ldc_w "bloodlust_chain_speed"
L35:    invokespecial Method org/bukkit/NamespacedKey <init> (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)V
L38:    putfield Field com/season/abilities/ability/AbilityService chainSpeedKey Lorg/bukkit/NamespacedKey;

        .stack append Object org/bukkit/attribute/AttributeInstance
L41:    aload 4
L43:    aload_0
L44:    getfield Field com/season/abilities/ability/AbilityService chainSpeedKey Lorg/bukkit/NamespacedKey;
L47:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getModifier (Lnet/kyori/adventure/key/Key;)Lorg/bukkit/attribute/AttributeModifier; 2
L52:    ifnull L66
L55:    aload 4
L57:    aload_0
L58:    getfield Field com/season/abilities/ability/AbilityService chainSpeedKey Lorg/bukkit/NamespacedKey;
L61:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack same
L66:    iload_2
L67:    i2d
L68:    aload_3
L69:    ldc_w "attack-speed-per-hit"
L72:    ldc2_w 3e0
L75:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L80:    dmul
L81:    dstore 5
L83:    dload 5
L85:    dconst_0
L86:    dcmpl
L87:    ifle L120
L90:    aload 4
L92:    new org/bukkit/attribute/AttributeModifier
L95:    dup
L96:    aload_0
L97:    getfield Field com/season/abilities/ability/AbilityService chainSpeedKey Lorg/bukkit/NamespacedKey;
L100:   dload 5
L102:   ldc2_w 1e2
L105:   ddiv
L106:   getstatic Field org/bukkit/attribute/AttributeModifier$Operation ADD_SCALAR Lorg/bukkit/attribute/AttributeModifier$Operation;
L109:   getstatic Field org/bukkit/inventory/EquipmentSlotGroup ANY Lorg/bukkit/inventory/EquipmentSlotGroup;
L112:   invokespecial Method org/bukkit/attribute/AttributeModifier <init> (Lorg/bukkit/NamespacedKey;DLorg/bukkit/attribute/AttributeModifier$Operation;Lorg/bukkit/inventory/EquipmentSlotGroup;)V
L115:   invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance addTransientModifier (Lorg/bukkit/attribute/AttributeModifier;)V 2

        .stack same
L120:   iload_2
L121:   aload_3
L122:   ldc_w "heavy-from-chain"
L125:   bipush 7
L127:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L132:   if_icmplt L150
L135:   aload_3
L136:   ldc_w "self-damage-heavy"
L139:   ldc2_w 2e0
L142:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L147:   goto L160

        .stack same
L150:   aload_3
L151:   ldc_w "self-damage"
L154:   dconst_1
L155:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L160:   dstore 5
L162:   dload 5
L164:   dconst_0
L165:   dcmpl
L166:   ifle L300
L169:   aload_1
L170:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L175:   ifne L300
L178:   aload_3
L179:   ldc_w "self-damage-can-kill"
L182:   iconst_0
L183:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L188:   ifeq L195
L191:   dconst_0
L192:   goto L196

        .stack append Double
L195:   dconst_1

        .stack stack_1 Double
L196:   dstore 7
L198:   aload_1
L199:   invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L204:   dstore 9
L206:   aload_1
L207:   invokeinterface InterfaceMethod org/bukkit/entity/Player getAbsorptionAmount ()D 1
L212:   dstore 11
L214:   dload 11
L216:   dconst_0
L217:   dcmpl
L218:   ifle L248
L221:   dload 11
L223:   dload 5
L225:   invokestatic Method java/lang/Math min (DD)D
L228:   dstore 13
L230:   aload_1
L231:   dload 11
L233:   dload 13
L235:   dsub
L236:   invokeinterface InterfaceMethod org/bukkit/entity/Player setAbsorptionAmount (D)V 3
L241:   dload 5
L243:   dload 13
L245:   dsub
L246:   dstore 5

        .stack append Double Double Double
L248:   dload 5
L250:   dconst_0
L251:   dcmpl
L252:   ifle L300
L255:   dload 7
L257:   dload 9
L259:   dload 5
L261:   dsub
L262:   invokestatic Method java/lang/Math max (DD)D
L265:   dstore 13
L267:   dload 13
L269:   dconst_0
L270:   dcmpg
L271:   ifgt L284
L274:   aload_1
L275:   dconst_0
L276:   invokeinterface InterfaceMethod org/bukkit/entity/Player setHealth (D)V 3
L281:   goto L300

        .stack append Double
L284:   dload 13
L286:   dload 9
L288:   dcmpg
L289:   ifge L300
L292:   aload_1
L293:   dload 13
L295:   invokeinterface InterfaceMethod org/bukkit/entity/Player setHealth (D)V 3

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Integer Object org/bukkit/configuration/ConfigurationSection Object org/bukkit/attribute/AttributeInstance Double
            stack
        .end stack
L300:   return
L301:   
        .linenumbertable
            L0 678
            L11 679
            L16 680
            L23 681
            L41 683
            L55 684
            L66 686
            L83 687
            L90 688
            L120 693
            L150 694
            L162 695
            L178 696
            L198 697
            L206 698
            L214 699
            L221 700
            L230 701
            L241 702
            L248 704
            L255 705
            L267 706
            L274 707
            L284 708
            L292 709
            L300 713
        .end linenumbertable
    .end code
.end method

.method private tickChains : ()V
    .code stack 6 locals 8
L0:     invokestatic Method java/lang/System currentTimeMillis ()J
L3:     lstore_1
L4:     ldc2_w 5e-1
L7:     aload_0
L8:     ldc_w "bloodlust.chain"
L11:    invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L14:    ldc_w "reset-seconds"
L17:    ldc2_w 3e0
L20:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L25:    invokestatic Method java/lang/Math max (DD)D
L28:    ldc2_w 1e3
L31:    dmul
L32:    d2l
L33:    lstore_3
L34:    aload_0
L35:    getfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L38:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L43:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L48:    astore 5

        .stack append Long Long Object java/util/Iterator
L50:    aload 5
L52:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L57:    ifeq L141
L60:    aload 5
L62:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L67:    checkcast java/util/Map$Entry
L70:    astore 6
L72:    lload_1
L73:    aload 6
L75:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L80:    checkcast com/season/abilities/ability/AbilityService$Chain
L83:    invokevirtual Method com/season/abilities/ability/AbilityService$Chain lastHit ()J
L86:    lsub
L87:    lload_3
L88:    lcmp
L89:    ifgt L95
L92:    goto L50

        .stack append Object java/util/Map$Entry
L95:    aload_0
L96:    getfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L99:    aload 6
L101:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L106:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L111:   pop
L112:   aload 6
L114:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L119:   checkcast java/util/UUID
L122:   invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L125:   astore 7
L127:   aload 7
L129:   ifnull L138
L132:   aload_0
L133:   aload 7
L135:   invokevirtual Method com/season/abilities/ability/AbilityService endChain (Lorg/bukkit/entity/Player;)V

        .stack chop 1
L138:   goto L50

        .stack chop 1
L141:   return
L142:   
        .linenumbertable
            L0 717
            L4 718
            L34 719
            L72 720
            L92 721
            L95 723
            L112 724
            L127 725
            L132 726
            L138 728
            L141 729
        .end linenumbertable
    .end code
.end method

.method private endChain : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService chainWeakness Ljava/util/Set;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L15:    ifeq L48
L18:    aload_1
L19:    getstatic Field org/bukkit/potion/PotionEffectType WEAKNESS Lorg/bukkit/potion/PotionEffectType;
L22:    invokeinterface InterfaceMethod org/bukkit/entity/Player getPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Lorg/bukkit/potion/PotionEffect; 2
L27:    astore_2
L28:    aload_2
L29:    ifnull L48
L32:    aload_2
L33:    invokevirtual Method org/bukkit/potion/PotionEffect isAmbient ()Z
L36:    ifeq L48
L39:    aload_1
L40:    getstatic Field org/bukkit/potion/PotionEffectType WEAKNESS Lorg/bukkit/potion/PotionEffectType;
L43:    invokeinterface InterfaceMethod org/bukkit/entity/Player removePotionEffect (Lorg/bukkit/potion/PotionEffectType;)V 2

        .stack same
L48:    aload_1
L49:    getstatic Field org/bukkit/attribute/Attribute ATTACK_SPEED Lorg/bukkit/attribute/Attribute;
L52:    invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L57:    astore_2
L58:    aload_2
L59:    ifnull L92
L62:    aload_0
L63:    getfield Field com/season/abilities/ability/AbilityService chainSpeedKey Lorg/bukkit/NamespacedKey;
L66:    ifnull L92
L69:    aload_2
L70:    aload_0
L71:    getfield Field com/season/abilities/ability/AbilityService chainSpeedKey Lorg/bukkit/NamespacedKey;
L74:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getModifier (Lnet/kyori/adventure/key/Key;)Lorg/bukkit/attribute/AttributeModifier; 2
L79:    ifnull L92
L82:    aload_2
L83:    aload_0
L84:    getfield Field com/season/abilities/ability/AbilityService chainSpeedKey Lorg/bukkit/NamespacedKey;
L87:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack append Object org/bukkit/attribute/AttributeInstance
L92:    return
L93:    
        .linenumbertable
            L0 732
            L18 733
            L28 734
            L39 735
            L48 738
            L58 739
            L82 740
            L92 742
        .end linenumbertable
    .end code
.end method

.method private tryBleed : (Lcom/season/abilities/ability/AbilityService$Hit;Lorg/bukkit/entity/Player;)V
    .code stack 8 locals 19
L0:     aload_0
L1:     ldc_w "bleed"
L4:     invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L7:     astore_3
L8:     aload_3
L9:     ldc_w "weapons"
L12:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L17:    astore 4
L19:    aload 4
L21:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L26:    ifne L51
L29:    aload_1
L30:    invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L33:    ifnull L50
L36:    aload 4
L38:    aload_1
L39:    invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L42:    invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L47:    ifne L51

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/util/List
L50:    return

        .stack same
L51:    invokestatic Method java/util/concurrent/ThreadLocalRandom current ()Ljava/util/concurrent/ThreadLocalRandom;
L54:    astore 5
L56:    aload 5
L58:    ldc2_w 1e2
L61:    invokevirtual Method java/util/concurrent/ThreadLocalRandom nextDouble (D)D
L64:    dstore 6
L66:    aload_3
L67:    ldc_w "deep-wound-chance"
L70:    ldc2_w 2e0
L73:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L78:    dstore 8
L80:    aload_3
L81:    ldc_w "chance"
L84:    ldc2_w 1.5e1
L87:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L92:    dstore 10
L94:    iconst_0
L95:    istore 14
L97:    dload 6
L99:    dload 8
L101:   dcmpg
L102:   ifge L125
L105:   aload_3
L106:   ldc_w "deep-wound-seconds"
L109:   ldc2_w 3e1
L112:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L117:   dstore 12
L119:   iconst_1
L120:   istore 14
L122:   goto L187

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/concurrent/ThreadLocalRandom Double Double Double Top Top Integer
            stack
        .end stack
L125:   dload 6
L127:   dload 8
L129:   dload 10
L131:   dadd
L132:   dcmpg
L133:   ifge L186
L136:   aload_3
L137:   ldc_w "min-seconds"
L140:   dconst_1
L141:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L146:   dstore 15
L148:   dload 15
L150:   aload_3
L151:   ldc_w "max-seconds-per-proc"
L154:   ldc2_w 5e0
L157:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L162:   invokestatic Method java/lang/Math max (DD)D
L165:   dstore 17
L167:   dload 15
L169:   aload 5
L171:   invokevirtual Method java/util/concurrent/ThreadLocalRandom nextDouble ()D
L174:   dload 17
L176:   dload 15
L178:   dsub
L179:   dmul
L180:   dadd
L181:   dstore 12
L183:   goto L187

        .stack same
L186:   return

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/concurrent/ThreadLocalRandom Double Double Double Double Integer
            stack
        .end stack
L187:   aload_0
L188:   getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L191:   aload_2
L192:   aload_1
L193:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L196:   dload 12
L198:   invokevirtual Method com/season/abilities/ability/BleedService addBleed (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)I
L201:   istore 15
L203:   ldc_w "player"
L206:   aload_2
L207:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L212:   ldc_w "attacker"
L215:   aload_1
L216:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L219:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L224:   ldc_w "seconds"
L227:   iload 15
L229:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L232:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L235:   astore 16
L237:   aload_0
L238:   aload_1
L239:   invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L242:   iload 14
L244:   ifeq L253
L247:   ldc_w "knight-deep-wound"
L250:   goto L256

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/concurrent/ThreadLocalRandom Double Double Double Double Integer Integer Object java/util/Map
            stack Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player
        .end stack
L253:   ldc_w "knight-bleed"

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/concurrent/ThreadLocalRandom Double Double Double Double Integer Integer Object java/util/Map
            stack Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/lang/String
        .end stack
L256:   aload 16
L258:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]
L261:   aload_0
L262:   aload_2
L263:   iload 14
L265:   ifeq L274
L268:   ldc_w "bleed-deep-received"
L271:   goto L277

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/concurrent/ThreadLocalRandom Double Double Double Double Integer Integer Object java/util/Map
            stack Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player
        .end stack
L274:   ldc_w "bleed-received"

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Object java/util/List Object java/util/concurrent/ThreadLocalRandom Double Double Double Double Integer Integer Object java/util/Map
            stack Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/lang/String
        .end stack
L277:   aload 16
L279:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]
L282:   return
L283:   
        .linenumbertable
            L0 745
            L8 746
            L19 747
            L50 748
            L51 750
            L56 751
            L66 752
            L80 753
            L94 755
            L97 756
            L105 757
            L119 758
            L125 759
            L136 760
            L148 761
            L167 762
            L183 763
            L186 764
            L187 766
            L203 767
            L229 768
            L232 767
            L237 769
            L261 770
            L282 771
        .end linenumbertable
    .end code
.end method

.method public onDeath : (Lorg/bukkit/event/entity/PlayerDeathEvent;)V
    .code stack 3 locals 4
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/entity/PlayerDeathEvent getEntity ()Lorg/bukkit/entity/Player;
L4:     astore_2
L5:     aload_0
L6:     getfield Field com/season/abilities/ability/AbilityService berserkBaseline Ljava/util/Map;
L9:     aload_2
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L15:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L20:    pop
L21:    aload_0
L22:    getfield Field com/season/abilities/ability/AbilityService berserkEarned Ljava/util/Map;
L25:    aload_2
L26:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L31:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L36:    pop
L37:    aload_0
L38:    getfield Field com/season/abilities/ability/AbilityService berserkLifeKills Ljava/util/Map;
L41:    aload_2
L42:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L47:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L52:    ifnull L59
L55:    aload_0
L56:    invokevirtual Method com/season/abilities/ability/AbilityService markBerserkDirty ()V

        .stack append Object org/bukkit/entity/Player
L59:    aload_0
L60:    getfield Field com/season/abilities/ability/AbilityService berserkRestored Ljava/util/Set;
L63:    aload_2
L64:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L69:    invokeinterface InterfaceMethod java/util/Set remove (Ljava/lang/Object;)Z 2
L74:    pop
L75:    aload_0
L76:    getfield Field com/season/abilities/ability/AbilityService bloodlust Ljava/util/Map;
L79:    aload_2
L80:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L85:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L90:    pop
L91:    aload_0
L92:    getfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L95:    aload_2
L96:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L101:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L106:   pop
L107:   aload_0
L108:   aload_2
L109:   invokevirtual Method com/season/abilities/ability/AbilityService endChain (Lorg/bukkit/entity/Player;)V
L112:   aload_0
L113:   getfield Field com/season/abilities/ability/AbilityService thorHits Ljava/util/Map;
L116:   aload_2
L117:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L122:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L127:   pop
L128:   aload_0
L129:   aload_2
L130:   invokevirtual Method com/season/abilities/ability/AbilityService removeSpeedModifier (Lorg/bukkit/entity/Player;)V
L133:   aload_0
L134:   getfield Field com/season/abilities/ability/AbilityService hidden Ljava/util/Map;
L137:   aload_2
L138:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L143:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L148:   ifnull L156
L151:   aload_0
L152:   aload_2
L153:   invokevirtual Method com/season/abilities/ability/AbilityService showGear (Lorg/bukkit/entity/Player;)V

        .stack same_extended
L156:   aload_2
L157:   invokeinterface InterfaceMethod org/bukkit/entity/Player getKiller ()Lorg/bukkit/entity/Player; 1
L162:   astore_3
L163:   aload_3
L164:   ifnull L183
L167:   aload_3
L168:   aload_2
L169:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L174:   ifne L183
L177:   aload_0
L178:   aload_3
L179:   aload_2
L180:   invokevirtual Method com/season/abilities/ability/AbilityService handleKill (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L183:   return
L184:   
        .linenumbertable
            L0 777
            L5 778
            L21 779
            L37 780
            L55 781
            L59 783
            L75 784
            L91 785
            L107 786
            L112 787
            L128 788
            L133 789
            L151 790
            L156 793
            L163 794
            L177 795
            L183 797
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onMobDeath : (Lorg/bukkit/event/entity/EntityDeathEvent;)V
    .code stack 3 locals 3
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/entity/EntityDeathEvent getEntity ()Lorg/bukkit/entity/LivingEntity;
L4:     instanceof org/bukkit/entity/Player
L7:     ifeq L11
L10:    return

        .stack same
L11:    aload_1
L12:    invokevirtual Method org/bukkit/event/entity/EntityDeathEvent getEntity ()Lorg/bukkit/entity/LivingEntity;
L15:    invokeinterface InterfaceMethod org/bukkit/entity/LivingEntity getKiller ()Lorg/bukkit/entity/Player; 1
L20:    astore_2
L21:    aload_2
L22:    ifnull L49
L25:    aload_0
L26:    getfield Field com/season/abilities/ability/AbilityService bypass Lcom/season/abilities/ability/BypassService;
L29:    ifnull L49
L32:    aload_0
L33:    getfield Field com/season/abilities/ability/AbilityService bypass Lcom/season/abilities/ability/BypassService;
L36:    aload_2
L37:    invokevirtual Method com/season/abilities/ability/BypassService isBypassed (Lorg/bukkit/entity/Player;)Z
L40:    ifeq L49
L43:    aload_0
L44:    aload_2
L45:    aconst_null
L46:    invokevirtual Method com/season/abilities/ability/AbilityService handleKill (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V

        .stack append Object org/bukkit/entity/Player
L49:    return
L50:    
        .linenumbertable
            L0 802
            L10 803
            L11 805
            L21 806
            L43 807
            L49 809
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method private killBonus : (I)D
    .code stack 6 locals 6
L0:     iload_1
L1:     i2d
L2:     aload_0
L3:     ldc_w "bloodlust"
L6:     invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L9:     ldc_w "damage-per-stack"
L12:    ldc2_w 3e1
L15:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L20:    dmul
L21:    dstore_2
L22:    aload_0
L23:    ldc_w "bloodlust"
L26:    invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L29:    ldc_w "max-bonus"
L32:    ldc2_w 1e2
L35:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L40:    dstore 4
L42:    dload 4
L44:    dconst_0
L45:    dcmpl
L46:    ifle L58
L49:    dload 4
L51:    dload_2
L52:    invokestatic Method java/lang/Math min (DD)D
L55:    goto L59

        .stack append Double Double
L58:    dload_2

        .stack stack_1 Double
L59:    dreturn
L60:    
        .linenumbertable
            L0 813
            L22 814
            L42 815
        .end linenumbertable
    .end code
.end method

.method private bloodlustDenied : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)Ljava/lang/String;
    .code stack 7 locals 10
L0:     aload_2
L1:     ifnonnull L6
L4:     aconst_null
L5:     areturn

        .stack same
L6:     aload_0
L7:     ldc_w "bloodlust"
L10:    invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L13:    astore_3
L14:    aload_1
L15:    aload_2
L16:    aload_0
L17:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L23:    ldc_w "teams.placeholder"
L26:    ldc_w "%betterteams_name%"
L29:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L32:    invokestatic Method com/season/abilities/hook/Teams sameTeam (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;Ljava/lang/String;)Z
L35:    ifeq L42
L38:    ldc_w "they're your teammate"
L41:    areturn

        .stack append Object org/bukkit/configuration/ConfigurationSection
L42:    aload_3
L43:    ldc_w "require-full-armor"
L46:    iconst_1
L47:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L52:    ifeq L203
L55:    aload_2
L56:    invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L61:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getArmorContents ()[Lorg/bukkit/inventory/ItemStack; 1
L66:    astore 4
L68:    iconst_4
L69:    anewarray java/lang/String
L72:    dup
L73:    iconst_0
L74:    ldc_w "_BOOTS"
L77:    aastore
L78:    dup
L79:    iconst_1
L80:    ldc_w "_LEGGINGS"
L83:    aastore
L84:    dup
L85:    iconst_2
L86:    ldc_w "_CHESTPLATE"
L89:    aastore
L90:    dup
L91:    iconst_3
L92:    ldc_w "_HELMET"
L95:    aastore
L96:    astore 5
L98:    iconst_0
L99:    istore 6

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Object [Ljava/lang/String; Integer
L101:   iload 6
L103:   iconst_4
L104:   if_icmpge L203
L107:   aload 4
L109:   arraylength
L110:   iload 6
L112:   if_icmple L123
L115:   aload 4
L117:   iload 6
L119:   aaload
L120:   goto L124

        .stack same
L123:   aconst_null

        .stack stack_1 Object org/bukkit/inventory/ItemStack
L124:   astore 7
L126:   aload 7
L128:   ifnonnull L137
L131:   ldc_w ""
L134:   goto L145

        .stack append Object org/bukkit/inventory/ItemStack
L137:   aload 7
L139:   invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L142:   invokevirtual Method org/bukkit/Material name ()Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L145:   astore 8
L147:   aload 7
L149:   ifnull L193
L152:   aload 7
L154:   invokevirtual Method org/bukkit/inventory/ItemStack getType ()Lorg/bukkit/Material;
L157:   invokevirtual Method org/bukkit/Material isAir ()Z
L160:   ifne L193
L163:   aload 8
L165:   aload 5
L167:   iload 6
L169:   aaload
L170:   invokevirtual Method java/lang/String endsWith (Ljava/lang/String;)Z
L173:   ifne L197
L176:   iload 6
L178:   iconst_3
L179:   if_icmpne L193
L182:   aload 8
L184:   ldc_w "TURTLE_HELMET"
L187:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L190:   ifne L197

        .stack append Object java/lang/String
L193:   ldc_w "they weren't wearing full armour"
L196:   areturn

        .stack chop 2
L197:   iinc 6 1
L200:   goto L101

        .stack chop 3
L203:   lconst_0
L204:   aload_3
L205:   ldc_w "victim-cooldown-seconds"
L208:   ldc2_w 120L
L211:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getLong (Ljava/lang/String;J)J 4
L216:   invokestatic Method java/lang/Math max (JJ)J
L219:   ldc2_w 1000L
L222:   lmul
L223:   lstore 4
L225:   lload 4
L227:   lconst_0
L228:   lcmp
L229:   ifle L357
L232:   aload_0
L233:   getfield Field com/season/abilities/ability/AbilityService bloodVictims Ljava/util/Map;
L236:   aload_1
L237:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L242:   invokedynamic [_583]
L247:   invokeinterface InterfaceMethod java/util/Map computeIfAbsent (Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object; 3
L252:   checkcast java/util/Map
L255:   astore 6
L257:   invokestatic Method java/lang/System currentTimeMillis ()J
L260:   lstore 7
L262:   aload 6
L264:   invokeinterface InterfaceMethod java/util/Map values ()Ljava/util/Collection; 1
L269:   lload 7
L271:   lload 4
L273:   invokedynamic [_586]
L278:   invokeinterface InterfaceMethod java/util/Collection removeIf (Ljava/util/function/Predicate;)Z 2
L283:   pop
L284:   aload 6
L286:   aload_2
L287:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L292:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L297:   checkcast java/lang/Long
L300:   astore 9
L302:   aload 9
L304:   ifnull L338
L307:   aload_2
L308:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L313:   lload 4
L315:   lload 7
L317:   aload 9
L319:   invokevirtual Method java/lang/Long longValue ()J
L322:   lsub
L323:   lsub
L324:   ldc2_w 999L
L327:   ladd
L328:   ldc2_w 1000L
L331:   ldiv
L332:   invokedynamic [_590]
L337:   areturn

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection Long Object java/util/Map Long Object java/lang/Long
            stack
        .end stack
L338:   aload 6
L340:   aload_2
L341:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L346:   lload 7
L348:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L351:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L356:   pop

        .stack chop 3
L357:   aconst_null
L358:   areturn
L359:   
        .linenumbertable
            L0 823
            L6 824
            L14 825
            L38 826
            L42 827
            L55 828
            L68 829
            L98 830
            L107 831
            L126 832
            L147 833
            L193 834
            L197 830
            L203 838
            L225 839
            L232 840
            L257 841
            L262 842
            L284 843
            L302 844
            L338 845
            L357 847
        .end linenumbertable
    .end code
.end method

.method private handleKill : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V
    .code stack 11 locals 12
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/ability/AbilityService cls (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L5:     astore_3
L6:     aload_3
L7:     invokevirtual Method com/season/abilities/clazz/ClassSet isEmpty ()Z
L10:    ifeq L14
L13:    return

        .stack append Object com/season/abilities/clazz/ClassSet
L14:    aload_3
L15:    ldc_w "berserk"
L18:    invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L21:    ifeq L72
L24:    aload_0
L25:    getfield Field com/season/abilities/ability/AbilityService ownKills Ljava/util/Map;
L28:    aload_1
L29:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L34:    iconst_1
L35:    invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L38:    invokedynamic [_220]
L43:    invokeinterface InterfaceMethod java/util/Map merge (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object; 4
L48:    pop
L49:    invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L52:    aload_0
L53:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L56:    aload_0
L57:    aload_1
L58:    invokedynamic [_596]
L63:    ldc2_w 5L
L66:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L71:    pop

        .stack same
L72:    aload_3
L73:    ldc_w "vanish_on_kill"
L76:    invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L79:    ifeq L204
L82:    aload_0
L83:    ldc_w "vanish-on-kill"
L86:    invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L89:    astore 4
L91:    aload 4
L93:    ldc_w "invisibility-seconds"
L96:    iconst_3
L97:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L102:   istore 5
L104:   aload_0
L105:   aload_1
L106:   ldc_w "assassin-vanish"
L109:   ldc_w "invisibility"
L112:   iload 5
L114:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L117:   ldc_w "speed"
L120:   aload 4
L122:   ldc_w "speed-seconds"
L125:   bipush 10
L127:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L132:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L135:   ldc_w "level"
L138:   aload 4
L140:   ldc_w "speed-level"
L143:   iconst_3
L144:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L149:   invokestatic Method com/season/abilities/util/Text roman (I)Ljava/lang/String;
L152:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L155:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]
L158:   aload_0
L159:   aload_1
L160:   iload 5
L162:   aload 4
L164:   ldc_w "speed-seconds"
L167:   bipush 10
L169:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L174:   aload 4
L176:   ldc_w "speed-level"
L179:   iconst_3
L180:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L185:   aload 4
L187:   ldc_w "hide-gear"
L190:   iconst_1
L191:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L196:   invokevirtual Method com/season/abilities/ability/AbilityService vanish (Lorg/bukkit/entity/Player;IIIZ)V
L199:   aload_0
L200:   aload_1
L201:   invokevirtual Method com/season/abilities/ability/AbilityService cleanse (Lorg/bukkit/entity/Player;)V

        .stack same_extended
L204:   aload_3
L205:   ldc_w "bloodlust"
L208:   invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L211:   ifeq L223
L214:   aload_0
L215:   aload_1
L216:   aload_2
L217:   invokevirtual Method com/season/abilities/ability/AbilityService bloodlustDenied (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)Ljava/lang/String;
L220:   goto L224

        .stack same
L223:   aconst_null

        .stack stack_1 Object java/lang/String
L224:   astore 4
L226:   aload 4
L228:   ifnull L284
L231:   aload_0
L232:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L235:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L238:   ldc_w "abilities.bloodlust.no-stack"
L241:   ldc_w "&8No Bloodlust stack: &7{reason}"
L244:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L247:   astore 5
L249:   aload 5
L251:   ifnull L284
L254:   aload 5
L256:   invokevirtual Method java/lang/String isBlank ()Z
L259:   ifne L284
L262:   aload_1
L263:   aload 5
L265:   ldc_w "{reason}"
L268:   aload 4
L270:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L273:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L276:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L279:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendActionBar (Lnet/kyori/adventure/text/Component;)V 2

        .stack append Object java/lang/String
L284:   aload_3
L285:   ldc_w "bloodlust"
L288:   invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L291:   ifeq L502
L294:   aload 4
L296:   ifnonnull L502
L299:   aload_0
L300:   ldc_w "bloodlust"
L303:   invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L306:   astore 5
L308:   iconst_1
L309:   aload 5
L311:   ldc_w "max-stacks"
L314:   iconst_5
L315:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L320:   invokestatic Method java/lang/Math max (II)I
L323:   istore 6
L325:   iconst_1
L326:   aload 5
L328:   ldc_w "window-seconds"
L331:   bipush 30
L333:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L338:   invokestatic Method java/lang/Math max (II)I
L341:   i2l
L342:   ldc2_w 1000L
L345:   lmul
L346:   lstore 7
L348:   aload_0
L349:   getfield Field com/season/abilities/ability/AbilityService bloodlust Ljava/util/Map;
L352:   aload_1
L353:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L358:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L363:   checkcast com/season/abilities/ability/AbilityService$Stacks
L366:   astore 9
L368:   aload 9
L370:   ifnull L393
L373:   invokestatic Method java/lang/System currentTimeMillis ()J
L376:   aload 9
L378:   invokevirtual Method com/season/abilities/ability/AbilityService$Stacks expiresAt ()J
L381:   lcmp
L382:   ifgt L393
L385:   aload 9
L387:   invokevirtual Method com/season/abilities/ability/AbilityService$Stacks count ()I
L390:   goto L394

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object org/bukkit/entity/Player Object com/season/abilities/clazz/ClassSet Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Integer Long Object [_364]
            stack
        .end stack
L393:   iconst_0

        .stack stack_1 Integer
L394:   istore 10
L396:   iload 6
L398:   iload 10
L400:   iconst_1
L401:   iadd
L402:   invokestatic Method java/lang/Math min (II)I
L405:   istore 11
L407:   aload_0
L408:   getfield Field com/season/abilities/ability/AbilityService bloodlust Ljava/util/Map;
L411:   aload_1
L412:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L417:   new [_364]
L420:   dup
L421:   iload 11
L423:   invokestatic Method java/lang/System currentTimeMillis ()J
L426:   lload 7
L428:   ladd
L429:   invokespecial Method [_364] <init> (IJ)V
L432:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L437:   pop
L438:   aload_0
L439:   aload_1
L440:   iload 11
L442:   invokevirtual Method com/season/abilities/ability/AbilityService applySpeedModifier (Lorg/bukkit/entity/Player;I)V
L445:   aload_0
L446:   aload_1
L447:   ldc_w "bloodlust-stack"
L450:   ldc_w "stacks"
L453:   iload 11
L455:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L458:   ldc_w "bonus"
L461:   aload_0
L462:   iload 11
L464:   invokevirtual Method com/season/abilities/ability/AbilityService killBonus (I)D
L467:   invokestatic Method java/lang/Math round (D)J
L470:   invokestatic Method java/lang/String valueOf (J)Ljava/lang/String;
L473:   ldc_w "time"
L476:   aload 5
L478:   ldc_w "window-seconds"
L481:   bipush 30
L483:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L488:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L491:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L494:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]
L497:   aload_0
L498:   aload_1
L499:   invokevirtual Method com/season/abilities/ability/AbilityService showBloodlust (Lorg/bukkit/entity/Player;)V

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object org/bukkit/entity/Player Object com/season/abilities/clazz/ClassSet Object java/lang/String
            stack
        .end stack
L502:   return
L503:   
        .linenumbertable
            L0 851
            L6 852
            L13 853
            L14 855
            L24 856
            L49 858
            L72 864
            L82 865
            L91 866
            L104 867
            L114 868
            L127 869
            L144 870
            L152 867
            L158 871
            L199 872
            L204 876
            L226 877
            L231 878
            L249 879
            L284 881
            L299 882
            L308 883
            L325 884
            L348 885
            L368 886
            L396 887
            L407 888
            L438 889
            L445 890
            L455 891
            L464 892
            L483 893
            L491 890
            L497 894
            L502 896
        .end linenumbertable
    .end code
.end method

.method private notify : [_626]
    .code stack 4 locals 7
L0:     aload_0
L1:     aload_1
L2:     aload_2
L3:     invokevirtual Method com/season/abilities/ability/AbilityService playSound (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
L6:     aload_0
L7:     getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L10:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L13:    ldc_w "abilities.notifications"
L16:    ldc_w "chat"
L19:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L22:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L25:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L28:    astore 4
L30:    aload 4
L32:    ldc_w "off"
L35:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L38:    ifeq L42
L41:    return

        .stack append Object java/lang/String
L42:    aload_0
L43:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L46:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L49:    aload_2
L50:    invokedynamic [_633]
L55:    ldc_w ""
L58:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L61:    astore 5
L63:    aload 5
L65:    ifnull L76
L68:    aload 5
L70:    invokevirtual Method java/lang/String isBlank ()Z
L73:    ifeq L77

        .stack append Object java/lang/String
L76:    return

        .stack same
L77:    aload_0
L78:    getfield Field com/season/abilities/ability/AbilityService classManager Lcom/season/abilities/clazz/ClassManager;
L81:    aload_1
L82:    aconst_null
L83:    invokevirtual Method com/season/abilities/clazz/ClassManager placeholders (Lorg/bukkit/entity/Player;Lcom/season/abilities/clazz/PlayerClass;)Ljava/util/Map;
L86:    astore 6
L88:    aload 6
L90:    aload_3
L91:    invokeinterface InterfaceMethod java/util/Map putAll (Ljava/util/Map;)V 2
L96:    aload 4
L98:    ldc_w "chat"
L101:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L104:   ifne L118
L107:   aload 4
L109:   ldc_w "both"
L112:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L115:   ifeq L131

        .stack append Object java/util/Map
L118:   aload_1
L119:   aload 5
L121:   aload 6
L123:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L126:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendMessage (Lnet/kyori/adventure/text/Component;)V 2

        .stack same
L131:   aload 4
L133:   ldc_w "actionbar"
L136:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L139:   ifne L153
L142:   aload 4
L144:   ldc_w "both"
L147:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L150:   ifeq L175

        .stack same
L153:   aload_1
L154:   aload 5
L156:   ldc_w "{prefix}"
L159:   ldc_w ""
L162:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L165:   aload 6
L167:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L170:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendActionBar (Lnet/kyori/adventure/text/Component;)V 2

        .stack same
L175:   return
L176:   
        .linenumbertable
            L0 903
            L6 904
            L30 905
            L41 906
            L42 908
            L63 909
            L76 910
            L77 912
            L88 913
            L96 914
            L118 915
            L131 917
            L153 918
            L175 920
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
.end method

.method private playSound : (Lorg/bukkit/entity/Player;Ljava/lang/String;)V
    .code stack 8 locals 6
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc_w "abilities.sounds.enabled"
L10:    iconst_1
L11:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getBoolean (Ljava/lang/String;Z)Z
L14:    ifne L18
L17:    return

        .stack same
L18:    aload_0
L19:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L22:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_1845]
L25:    aload_2
L26:    invokedynamic [_645]
L31:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection [_148]
L34:    astore_3
L35:    aload_3
L36:    ifnonnull L40
L39:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L40:    aload_3
L41:    ldc_w "sound"
L44:    ldc_w ""
L47:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L52:    astore 4
L54:    aload 4
L56:    ifnull L67
L59:    aload 4
L61:    invokevirtual Method java/lang/String isBlank ()Z
L64:    ifeq L68

        .stack append Object java/lang/String
L67:    return
        .catch java/lang/Exception from L68 to L110 using L113

        .stack same
L68:    aload_1
L69:    aload_1
L70:    invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L75:    aload 4
L77:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L80:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L83:    aload_3
L84:    ldc_w "volume"
L87:    dconst_1
L88:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L93:    d2f
L94:    aload_3
L95:    ldc_w "pitch"
L98:    dconst_1
L99:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L104:   d2f
L105:   invokeinterface InterfaceMethod org/bukkit/entity/Player playSound (Lorg/bukkit/Location;Ljava/lang/String;FF)V 5
L110:   goto L115

        .stack stack_1 Object java/lang/Exception
L113:   astore 5

        .stack same
L115:   return
L116:   
        .linenumbertable
            L0 924
            L17 925
            L18 927
            L35 928
            L39 929
            L40 931
            L54 932
            L67 933
            L68 936
            L88 937
            L105 936
            L110 940
            L113 938
            L115 941
        .end linenumbertable
    .end code
.end method

.method private showBloodlust : (Lorg/bukkit/entity/Player;)V
    .code stack 13 locals 7
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService bloodlust Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L15:    checkcast [_364]
L18:    astore_2
L19:    aload_2
L20:    ifnonnull L24
L23:    return

        .stack append Object [_364]
L24:    aload_2
L25:    invokevirtual Method [_364] expiresAt ()J
L28:    invokestatic Method java/lang/System currentTimeMillis ()J
L31:    lsub
L32:    lstore_3
L33:    lload_3
L34:    lconst_0
L35:    lcmp
L36:    ifgt L106
L39:    aload_0
L40:    getfield Field com/season/abilities/ability/AbilityService bloodlust Ljava/util/Map;
L43:    aload_1
L44:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L49:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L54:    pop
L55:    aload_0
L56:    aload_1
L57:    invokevirtual Method com/season/abilities/ability/AbilityService removeSpeedModifier (Lorg/bukkit/entity/Player;)V
L60:    aload_0
L61:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L64:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_1845]
L67:    ldc_w "abilities.bloodlust.ended"
L70:    ldc_w ""
L73:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString [_1430]
L76:    astore 5
L78:    aload 5
L80:    ifnull L105
L83:    aload 5
L85:    invokevirtual Method java/lang/String isBlank ()Z
L88:    ifne L105
L91:    aload_1
L92:    aload 5
L94:    invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L97:    invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L100:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendActionBar (Lnet/kyori/adventure/text/Component;)V 2

        .stack append Long Object java/lang/String
L105:   return

        .stack chop 1
L106:   aload_0
L107:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L110:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_1845]
L113:   ldc_w "abilities.bloodlust.actionbar"
L116:   ldc_w "&4Bloodlust &c{stacks}x &8\u00B7 &f+{bonus}% damage &8\u00B7 &7{time}s"
L119:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString [_1430]
L122:   astore 5
L124:   aload 5
L126:   ifnull L137
L129:   aload 5
L131:   invokevirtual Method java/lang/String isBlank ()Z
L134:   ifeq L138

        .stack append Object java/lang/String
L137:   return

        .stack same
L138:   aload_0
L139:   ldc_w "bloodlust"
L142:   invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L145:   ldc_w "damage-per-stack"
L148:   bipush 30
L150:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L155:   istore 6
L157:   aload_1
L158:   aload 5
L160:   ldc_w "stacks"
L163:   aload_2
L164:   invokevirtual Method [_364] count ()I
L167:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L170:   ldc_w "bonus"
L173:   aload_0
L174:   aload_2
L175:   invokevirtual Method [_364] count ()I
L178:   invokevirtual Method com/season/abilities/ability/AbilityService killBonus (I)D
L181:   invokestatic Method java/lang/Math round (D)J
L184:   invokestatic Method java/lang/String valueOf (J)Ljava/lang/String;
L187:   ldc_w "speed"
L190:   aload_0
L191:   aload_2
L192:   invokevirtual Method [_364] count ()I
L195:   invokevirtual Method com/season/abilities/ability/AbilityService speedPercent (I)D
L198:   invokestatic Method com/season/abilities/ability/Abilities hearts (D)Ljava/lang/String;
L201:   ldc_w "time"
L204:   lload_3
L205:   ldc2_w 999L
L208:   ladd
L209:   ldc2_w 1000L
L212:   ldiv
L213:   invokestatic Method java/lang/String valueOf (J)Ljava/lang/String;
L216:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L219:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L222:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendActionBar (Lnet/kyori/adventure/text/Component;)V 2
L227:   return
L228:   
        .linenumbertable
            L0 944
            L19 945
            L23 946
            L24 948
            L33 949
            L39 950
            L55 951
            L60 952
            L78 953
            L91 954
            L105 956
            L106 958
            L124 960
            L137 961
            L138 963
            L157 964
            L164 965
            L175 966
            L192 967
            L213 968
            L216 964
            L227 969
        .end linenumbertable
    .end code
.end method

.method private speedPercent : (I)D
    .code stack 8 locals 3
L0:     aload_0
L1:     ldc_w "bloodlust"
L4:     invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L7:     astore_2
L8:     aload_2
L9:     ldc_w "attack-speed-max"
L12:    ldc2_w 2.5e1
L15:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L20:    iload_1
L21:    i2d
L22:    aload_2
L23:    ldc_w "attack-speed-per-kill"
L26:    ldc2_w 5e0
L29:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L34:    dmul
L35:    invokestatic Method java/lang/Math min (DD)D
L38:    dreturn
L39:    
        .linenumbertable
            L0 974
            L8 975
        .end linenumbertable
    .end code
.end method

.method private applySpeedModifier : (Lorg/bukkit/entity/Player;I)V
    .code stack 8 locals 6
L0:     aload_1
L1:     getstatic Field org/bukkit/attribute/Attribute ATTACK_SPEED Lorg/bukkit/attribute/Attribute;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L9:     astore_3
L10:    aload_3
L11:    ifnonnull L15
L14:    return

        .stack append Object org/bukkit/attribute/AttributeInstance
L15:    aload_0
L16:    aload_1
L17:    invokevirtual Method com/season/abilities/ability/AbilityService removeSpeedModifier (Lorg/bukkit/entity/Player;)V
L20:    aload_0
L21:    iload_2
L22:    invokevirtual Method com/season/abilities/ability/AbilityService speedPercent (I)D
L25:    dstore 4
L27:    dload 4
L29:    dconst_0
L30:    dcmpg
L31:    ifgt L35
L34:    return

        .stack append Double
L35:    aload_3
L36:    new org/bukkit/attribute/AttributeModifier
L39:    dup
L40:    aload_0
L41:    getfield Field com/season/abilities/ability/AbilityService speedKey Lorg/bukkit/NamespacedKey;
L44:    dload 4
L46:    ldc2_w 1e2
L49:    ddiv
L50:    getstatic Field org/bukkit/attribute/AttributeModifier$Operation ADD_SCALAR Lorg/bukkit/attribute/AttributeModifier$Operation;
L53:    getstatic Field org/bukkit/inventory/EquipmentSlotGroup ANY Lorg/bukkit/inventory/EquipmentSlotGroup;
L56:    invokespecial Method org/bukkit/attribute/AttributeModifier <init> (Lorg/bukkit/NamespacedKey;DLorg/bukkit/attribute/AttributeModifier$Operation;Lorg/bukkit/inventory/EquipmentSlotGroup;)V
L59:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance addTransientModifier (Lorg/bukkit/attribute/AttributeModifier;)V 2
L64:    return
L65:    
        .linenumbertable
            L0 979
            L10 980
            L14 981
            L15 983
            L20 984
            L27 985
            L34 986
            L35 988
            L64 990
        .end linenumbertable
    .end code
.end method

.method private removeSpeedModifier : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 3
L0:     aload_1
L1:     getstatic Field org/bukkit/attribute/Attribute ATTACK_SPEED Lorg/bukkit/attribute/Attribute;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L9:     astore_2
L10:    aload_2
L11:    ifnull L37
L14:    aload_2
L15:    aload_0
L16:    getfield Field com/season/abilities/ability/AbilityService speedKey Lorg/bukkit/NamespacedKey;
L19:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getModifier (Lnet/kyori/adventure/key/Key;)Lorg/bukkit/attribute/AttributeModifier; 2
L24:    ifnull L37
L27:    aload_2
L28:    aload_0
L29:    getfield Field com/season/abilities/ability/AbilityService speedKey Lorg/bukkit/NamespacedKey;
L32:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance removeModifier (Lnet/kyori/adventure/key/Key;)V 2

        .stack append Object org/bukkit/attribute/AttributeInstance
L37:    return
L38:    
        .linenumbertable
            L0 993
            L10 994
            L27 995
            L37 997
        .end linenumbertable
    .end code
.end method

.method private vanish : (Lorg/bukkit/entity/Player;IIIZ)V
    .code stack 9 locals 6
L0:     aload_1
L1:     new org/bukkit/potion/PotionEffect
L4:     dup
L5:     getstatic Field org/bukkit/potion/PotionEffectType INVISIBILITY Lorg/bukkit/potion/PotionEffectType;
L8:     iload_2
L9:     bipush 20
L11:    imul
L12:    iconst_0
L13:    iconst_0
L14:    iconst_0
L15:    iconst_1
L16:    invokespecial Method org/bukkit/potion/PotionEffect <init> (Lorg/bukkit/potion/PotionEffectType;IIZZZ)V
L19:    invokeinterface InterfaceMethod org/bukkit/entity/Player addPotionEffect (Lorg/bukkit/potion/PotionEffect;)Z 2
L24:    pop
L25:    iload 5
L27:    ifeq L64
L30:    aload_0
L31:    getfield Field com/season/abilities/ability/AbilityService hidden Ljava/util/Map;
L34:    aload_1
L35:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L40:    invokestatic Method java/lang/System currentTimeMillis ()J
L43:    iload_2
L44:    i2l
L45:    ldc2_w 1000L
L48:    lmul
L49:    ladd
L50:    invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L53:    invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L58:    pop
L59:    aload_0
L60:    aload_1
L61:    invokevirtual Method com/season/abilities/ability/AbilityService hideGear (Lorg/bukkit/entity/Player;)V

        .stack same_extended
L64:    aload_1
L65:    new org/bukkit/potion/PotionEffect
L68:    dup
L69:    getstatic Field org/bukkit/potion/PotionEffectType SPEED Lorg/bukkit/potion/PotionEffectType;
L72:    iload_3
L73:    bipush 20
L75:    imul
L76:    iconst_0
L77:    iload 4
L79:    iconst_1
L80:    isub
L81:    invokestatic Method java/lang/Math max (II)I
L84:    iconst_0
L85:    iconst_0
L86:    iconst_1
L87:    invokespecial Method org/bukkit/potion/PotionEffect <init> (Lorg/bukkit/potion/PotionEffectType;IIZZZ)V
L90:    invokeinterface InterfaceMethod org/bukkit/entity/Player addPotionEffect (Lorg/bukkit/potion/PotionEffect;)Z 2
L95:    pop
L96:    return
L97:    
        .linenumbertable
            L0 1003
            L25 1004
            L30 1005
            L59 1006
            L64 1010
            L81 1011
            L90 1010
            L96 1012
        .end linenumbertable
    .end code
.end method

.method public onSmokeBomb : (Lorg/bukkit/event/entity/EntityDamageByEntityEvent;)V
    .code stack 9 locals 15
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getEntity ()Lorg/bukkit/entity/Entity;
L4:     astore_3
L5:     aload_3
L6:     instanceof org/bukkit/entity/Player
L9:     ifeq L23
L12:    aload_3
L13:    checkcast org/bukkit/entity/Player
L16:    astore_2
L17:    invokestatic Method com/season/abilities/ability/BleedService isApplying ()Z
L20:    ifeq L24

        .stack same
L23:    return

        .stack append Object org/bukkit/entity/Player
L24:    aload_1
L25:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getDamager ()Lorg/bukkit/entity/Entity;
L28:    invokestatic Method com/season/abilities/ability/AbilityService hitOf (Lorg/bukkit/entity/Entity;)Lcom/season/abilities/ability/AbilityService$Hit;
L31:    astore_3
L32:    aload_3
L33:    ifnull L49
L36:    aload_3
L37:    invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L40:    aload_2
L41:    invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L46:    ifeq L50

        .stack append Object com/season/abilities/ability/AbilityService$Hit
L49:    return

        .stack same
L50:    aload_0
L51:    aload_2
L52:    invokevirtual Method com/season/abilities/ability/AbilityService cls (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L55:    astore 4
L57:    aload 4
L59:    ifnull L73
L62:    aload 4
L64:    ldc_w "smoke_bomb"
L67:    invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L70:    ifne L74

        .stack append Object com/season/abilities/clazz/ClassSet
L73:    return

        .stack same
L74:    aload_0
L75:    ldc_w "smoke-bomb"
L78:    invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L81:    astore 5
L83:    aload_2
L84:    invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L89:    aload_1
L90:    invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent getFinalDamage ()D
L93:    dsub
L94:    dstore 6
L96:    dload 6
L98:    dconst_0
L99:    dcmpg
L100:   ifle L126
L103:   dload 6
L105:   aload 5
L107:   ldc_w "below-hearts"
L110:   ldc2_w 4e0
L113:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L118:   ldc2_w 2e0
L121:   dmul
L122:   dcmpl
L123:   ifle L127

        .stack append Object org/bukkit/configuration/ConfigurationSection Double
L126:   return

        .stack same
L127:   invokestatic Method java/lang/System currentTimeMillis ()J
L130:   lstore 8
L132:   aload_0
L133:   getfield Field com/season/abilities/ability/AbilityService smokeReady Ljava/util/Map;
L136:   aload_2
L137:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L142:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L147:   checkcast java/lang/Long
L150:   astore 10
L152:   aload 10
L154:   ifnull L169
L157:   lload 8
L159:   aload 10
L161:   invokevirtual Method java/lang/Long longValue ()J
L164:   lcmp
L165:   ifge L169
L168:   return

        .stack append Long Object java/lang/Long
L169:   iconst_0
L170:   aload 5
L172:   ldc_w "cooldown-seconds"
L175:   bipush 60
L177:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L182:   invokestatic Method java/lang/Math max (II)I
L185:   istore 11
L187:   aload_0
L188:   getfield Field com/season/abilities/ability/AbilityService smokeReady Ljava/util/Map;
L191:   aload_2
L192:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L197:   lload 8
L199:   iload 11
L201:   i2l
L202:   ldc2_w 1000L
L205:   lmul
L206:   ladd
L207:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L210:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L215:   pop
L216:   aload 5
L218:   ldc_w "invisibility-seconds"
L221:   iconst_3
L222:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L227:   istore 12
L229:   aload 5
L231:   ldc_w "speed-seconds"
L234:   iconst_5
L235:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L240:   istore 13
L242:   aload 5
L244:   ldc_w "speed-level"
L247:   iconst_3
L248:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L253:   istore 14
L255:   invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L258:   aload_0
L259:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L262:   aload_0
L263:   aload_2
L264:   iload 12
L266:   iload 13
L268:   iload 14
L270:   aload 5
L272:   iload 11
L274:   invokedynamic [_674]
L279:   invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTask (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;)Lorg/bukkit/scheduler/BukkitTask; 3
L284:   pop
L285:   return
L286:   
        .linenumbertable
            L0 1017
            L23 1018
            L24 1020
            L32 1021
            L49 1022
            L50 1024
            L57 1025
            L73 1026
            L74 1028
            L83 1029
            L96 1030
            L126 1031
            L127 1033
            L132 1034
            L152 1035
            L168 1036
            L169 1038
            L187 1039
            L216 1040
            L229 1041
            L242 1042
            L255 1044
            L285 1060
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method private cleanse : (Lorg/bukkit/entity/Player;)V
    .code stack 8 locals 10
L0:     aload_0
L1:     ldc_w "vanish-on-kill"
L4:     invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L7:     astore_2
L8:     aload_2
L9:     ldc_w "cleanse"
L12:    iconst_1
L13:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L18:    ifne L22
L21:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L22:    invokestatic Method java/lang/System currentTimeMillis ()J
L25:    lstore_3
L26:    aload_0
L27:    getfield Field com/season/abilities/ability/AbilityService cleanseReady Ljava/util/Map;
L30:    aload_1
L31:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L36:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L41:    checkcast java/lang/Long
L44:    astore 5
L46:    aload 5
L48:    ifnull L62
L51:    lload_3
L52:    aload 5
L54:    invokevirtual Method java/lang/Long longValue ()J
L57:    lcmp
L58:    ifge L62
L61:    return

        .stack append Long Object java/lang/Long
L62:    iconst_0
L63:    istore 6
L65:    aload_1
L66:    invokeinterface InterfaceMethod org/bukkit/entity/Player getActivePotionEffects ()Ljava/util/Collection; 1
L71:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L76:    astore 7

        .stack append Integer Object java/util/Iterator
L78:    aload 7
L80:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L85:    ifeq L168
L88:    aload 7
L90:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L95:    checkcast org/bukkit/potion/PotionEffect
L98:    astore 8
L100:   aload 8
L102:   invokevirtual Method org/bukkit/potion/PotionEffect getType ()Lorg/bukkit/potion/PotionEffectType;
L105:   invokevirtual Method org/bukkit/potion/PotionEffectType getKey ()Lorg/bukkit/NamespacedKey;
L108:   invokevirtual Method org/bukkit/NamespacedKey getKey ()Ljava/lang/String;
L111:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L114:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L117:   astore 9
L119:   getstatic Field com/season/abilities/ability/AbilityService NEGATIVE Ljava/util/Set;
L122:   aload 9
L124:   invokeinterface InterfaceMethod java/util/Set contains (Ljava/lang/Object;)Z 2
L129:   ifeq L165
L132:   aload 9
L134:   ldc_w "weaving"
L137:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L140:   ifeq L151
L143:   aload 8
L145:   invokevirtual Method org/bukkit/potion/PotionEffect isInfinite ()Z
L148:   ifne L165

        .stack append Object org/bukkit/potion/PotionEffect Object java/lang/String
L151:   aload_1
L152:   aload 8
L154:   invokevirtual Method org/bukkit/potion/PotionEffect getType ()Lorg/bukkit/potion/PotionEffectType;
L157:   invokeinterface InterfaceMethod org/bukkit/entity/Player removePotionEffect (Lorg/bukkit/potion/PotionEffectType;)V 2
L162:   iinc 6 1

        .stack chop 2
L165:   goto L78

        .stack chop 1
L168:   aload_1
L169:   invokeinterface InterfaceMethod org/bukkit/entity/Player getFireTicks ()I 1
L174:   ifle L187
L177:   aload_1
L178:   iconst_0
L179:   invokeinterface InterfaceMethod org/bukkit/entity/Player setFireTicks (I)V 2
L184:   iinc 6 1

        .stack same
L187:   aload_0
L188:   getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L191:   ifnull L226
L194:   aload_0
L195:   getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L198:   aload_1
L199:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L204:   invokevirtual Method com/season/abilities/ability/BleedService isBleeding (Ljava/util/UUID;)Z
L207:   ifeq L226
L210:   aload_0
L211:   getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L214:   aload_1
L215:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L220:   invokevirtual Method com/season/abilities/ability/BleedService clear (Ljava/util/UUID;)V
L223:   iinc 6 1

        .stack same
L226:   aload_0
L227:   getfield Field com/season/abilities/ability/AbilityService cleanseReady Ljava/util/Map;
L230:   aload_1
L231:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L236:   lload_3
L237:   iconst_0
L238:   aload_2
L239:   ldc_w "cleanse-cooldown-seconds"
L242:   bipush 40
L244:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L249:   invokestatic Method java/lang/Math max (II)I
L252:   i2l
L253:   ldc2_w 1000L
L256:   lmul
L257:   ladd
L258:   invokestatic Method java/lang/Long valueOf (J)Ljava/lang/Long;
L261:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L266:   pop
L267:   iload 6
L269:   ifle L300
L272:   aload_0
L273:   aload_1
L274:   ldc_w "assassin-cleanse"
L277:   ldc_w "cooldown"
L280:   aload_2
L281:   ldc_w "cleanse-cooldown-seconds"
L284:   bipush 40
L286:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L291:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L294:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L297:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]

        .stack same_extended
L300:   return
L301:   
        .linenumbertable
            L0 1068
            L8 1069
            L21 1070
            L22 1072
            L26 1073
            L46 1074
            L61 1075
            L62 1077
            L65 1078
            L100 1079
            L119 1080
            L151 1081
            L162 1082
            L165 1084
            L168 1085
            L177 1086
            L184 1087
            L187 1089
            L210 1090
            L223 1091
            L226 1093
            L267 1094
            L272 1095
            L300 1097
        .end linenumbertable
    .end code
.end method

.method private hideGear : (Lorg/bukkit/entity/Player;)V
    .code stack 5 locals 7
L0:     new java/util/EnumMap
L3:     dup
L4:     ldc_w Class org/bukkit/inventory/EquipmentSlot
L7:     invokespecial Method java/util/EnumMap <init> (Ljava/lang/Class;)V
L10:    astore_2
L11:    getstatic Field com/season/abilities/ability/AbilityService GEAR [Lorg/bukkit/inventory/EquipmentSlot;
L14:    astore_3
L15:    aload_3
L16:    arraylength
L17:    istore 4
L19:    iconst_0
L20:    istore 5

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/util/Map Object [Lorg/bukkit/inventory/EquipmentSlot; Integer Integer
            stack
        .end stack
L22:    iload 5
L24:    iload 4
L26:    if_icmpge L60
L29:    aload_3
L30:    iload 5
L32:    aaload
L33:    astore 6
L35:    aload_2
L36:    aload 6
L38:    new org/bukkit/inventory/ItemStack
L41:    dup
L42:    getstatic Field org/bukkit/Material AIR Lorg/bukkit/Material;
L45:    invokespecial Method org/bukkit/inventory/ItemStack <init> (Lorg/bukkit/Material;)V
L48:    invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L53:    pop
L54:    iinc 5 1
L57:    goto L22

        .stack chop 3
L60:    aload_1
L61:    invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L66:    invokeinterface InterfaceMethod org/bukkit/World getPlayers ()Ljava/util/List; 1
L71:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L76:    astore_3

        .stack append Object java/util/Iterator
L77:    aload_3
L78:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L83:    ifeq L148
L86:    aload_3
L87:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L92:    checkcast org/bukkit/entity/Player
L95:    astore 4
L97:    aload 4
L99:    aload_1
L100:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L105:   ifne L145
L108:   aload 4
L110:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L115:   aload_1
L116:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L121:   invokevirtual Method org/bukkit/Location distanceSquared (Lorg/bukkit/Location;)D
L124:   ldc2_w 1.6384e4
L127:   dcmpg
L128:   ifge L145
        .catch java/lang/Throwable from L131 to L140 using L143
L131:   aload 4
L133:   aload_1
L134:   aload_2
L135:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendEquipmentChange (Lorg/bukkit/entity/LivingEntity;Ljava/util/Map;)V 3
L140:   goto L145

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/util/Map Object java/util/Iterator Object org/bukkit/entity/Player
            stack Object java/lang/Throwable
        .end stack
L143:   astore 5

        .stack chop 1
L145:   goto L77

        .stack chop 1
L148:   return
L149:   
        .linenumbertable
            L0 1106
            L11 1107
            L35 1108
            L54 1107
            L60 1110
            L97 1111
            L131 1113
            L140 1116
            L143 1114
            L145 1118
            L148 1119
        .end linenumbertable
    .end code
.end method

.method private showGear : (Lorg/bukkit/entity/Player;)V
    .code stack 5 locals 8
L0:     new java/util/EnumMap
L3:     dup
L4:     ldc_w Class org/bukkit/inventory/EquipmentSlot
L7:     invokespecial Method java/util/EnumMap <init> (Ljava/lang/Class;)V
L10:    astore_2
L11:    getstatic Field com/season/abilities/ability/AbilityService GEAR [Lorg/bukkit/inventory/EquipmentSlot;
L14:    astore_3
L15:    aload_3
L16:    arraylength
L17:    istore 4
L19:    iconst_0
L20:    istore 5

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/util/Map Object [Lorg/bukkit/inventory/EquipmentSlot; Integer Integer
            stack
        .end stack
L22:    iload 5
L24:    iload 4
L26:    if_icmpge L85
L29:    aload_3
L30:    iload 5
L32:    aaload
L33:    astore 6
L35:    aload_1
L36:    invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L41:    aload 6
L43:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getItem (Lorg/bukkit/inventory/EquipmentSlot;)Lorg/bukkit/inventory/ItemStack; 2
L48:    astore 7
L50:    aload_2
L51:    aload 6
L53:    aload 7
L55:    ifnonnull L71
L58:    new org/bukkit/inventory/ItemStack
L61:    dup
L62:    getstatic Field org/bukkit/Material AIR Lorg/bukkit/Material;
L65:    invokespecial Method org/bukkit/inventory/ItemStack <init> (Lorg/bukkit/Material;)V
L68:    goto L73

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/util/Map Object [Lorg/bukkit/inventory/EquipmentSlot; Integer Integer Object org/bukkit/inventory/EquipmentSlot Object org/bukkit/inventory/ItemStack
            stack Object java/util/Map Object org/bukkit/inventory/EquipmentSlot
        .end stack
L71:    aload 7

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/util/Map Object [Lorg/bukkit/inventory/EquipmentSlot; Integer Integer Object org/bukkit/inventory/EquipmentSlot Object org/bukkit/inventory/ItemStack
            stack Object java/util/Map Object org/bukkit/inventory/EquipmentSlot Object org/bukkit/inventory/ItemStack
        .end stack
L73:    invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L78:    pop
L79:    iinc 5 1
L82:    goto L22

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/util/Map
            stack
        .end stack
L85:    aload_1
L86:    invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L91:    invokeinterface InterfaceMethod org/bukkit/World getPlayers ()Ljava/util/List; 1
L96:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L101:   astore_3

        .stack append Object java/util/Iterator
L102:   aload_3
L103:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L108:   ifeq L150
L111:   aload_3
L112:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L117:   checkcast org/bukkit/entity/Player
L120:   astore 4
L122:   aload 4
L124:   aload_1
L125:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L130:   ifne L147
        .catch java/lang/Throwable from L133 to L142 using L145
L133:   aload 4
L135:   aload_1
L136:   aload_2
L137:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendEquipmentChange (Lorg/bukkit/entity/LivingEntity;Ljava/util/Map;)V 3
L142:   goto L147

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/entity/Player Object java/util/Map Object java/util/Iterator Object org/bukkit/entity/Player
            stack Object java/lang/Throwable
        .end stack
L145:   astore 5

        .stack chop 1
L147:   goto L102

        .stack chop 1
L150:   aload_0
L151:   getfield Field com/season/abilities/ability/AbilityService lastStep Ljava/util/Map;
L154:   aload_1
L155:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L160:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L165:   pop
L166:   return
L167:   
        .linenumbertable
            L0 1122
            L11 1123
            L35 1124
            L50 1125
            L79 1123
            L85 1127
            L122 1128
            L133 1130
            L142 1133
            L145 1131
            L147 1135
            L150 1136
            L166 1137
        .end linenumbertable
    .end code
.end method

.method private tickVanish : ()V
    .code stack 12 locals 10
L0:     invokestatic Method java/lang/System currentTimeMillis ()J
L3:     lstore_1
L4:     aload_0
L5:     ldc_w "vanish-on-kill"
L8:     invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L11:    astore_3
L12:    aload_0
L13:    getfield Field com/season/abilities/ability/AbilityService hidden Ljava/util/Map;
L16:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L21:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L26:    astore 4

        .stack append Long Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L28:    aload 4
L30:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L35:    ifeq L376
L38:    aload 4
L40:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L45:    checkcast java/util/Map$Entry
L48:    astore 5
L50:    aload 5
L52:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L57:    checkcast java/util/UUID
L60:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L63:    astore 6
L65:    aload 6
L67:    ifnonnull L90
L70:    aload_0
L71:    getfield Field com/season/abilities/ability/AbilityService hidden Ljava/util/Map;
L74:    aload 5
L76:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L81:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L86:    pop
L87:    goto L28

        .stack append Object java/util/Map$Entry Object org/bukkit/entity/Player
L90:    lload_1
L91:    aload 5
L93:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L98:    checkcast java/lang/Long
L101:   invokevirtual Method java/lang/Long longValue ()J
L104:   lcmp
L105:   ifge L121
L108:   aload 6
L110:   getstatic Field org/bukkit/potion/PotionEffectType INVISIBILITY Lorg/bukkit/potion/PotionEffectType;
L113:   invokeinterface InterfaceMethod org/bukkit/entity/Player hasPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Z 2
L118:   ifne L147

        .stack same
L121:   aload_0
L122:   getfield Field com/season/abilities/ability/AbilityService hidden Ljava/util/Map;
L125:   aload 5
L127:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L132:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L137:   pop
L138:   aload_0
L139:   aload 6
L141:   invokevirtual Method com/season/abilities/ability/AbilityService showGear (Lorg/bukkit/entity/Player;)V
L144:   goto L28

        .stack same
L147:   aload_0
L148:   aload 6
L150:   invokevirtual Method com/season/abilities/ability/AbilityService hideGear (Lorg/bukkit/entity/Player;)V
L153:   aload_3
L154:   ldc_w "footsteps"
L157:   iconst_1
L158:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L163:   ifne L169
L166:   goto L28

        .stack same
L169:   aload 6
L171:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L176:   astore 7
L178:   aload_0
L179:   getfield Field com/season/abilities/ability/AbilityService lastStep Ljava/util/Map;
L182:   aload 6
L184:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L189:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L194:   checkcast org/bukkit/Location
L197:   astore 8
L199:   aload 8
L201:   ifnull L236
L204:   aload 8
L206:   invokevirtual Method org/bukkit/Location getWorld ()Lorg/bukkit/World;
L209:   aload 7
L211:   invokevirtual Method org/bukkit/Location getWorld ()Lorg/bukkit/World;
L214:   invokeinterface InterfaceMethod org/bukkit/World equals (Ljava/lang/Object;)Z 2
L219:   ifeq L236
L222:   aload 8
L224:   aload 7
L226:   invokevirtual Method org/bukkit/Location distanceSquared (Lorg/bukkit/Location;)D
L229:   ldc2_w 3.6e-1
L232:   dcmpl
L233:   ifle L373

        .stack append Object org/bukkit/Location Object org/bukkit/Location
L236:   aload_0
L237:   getfield Field com/season/abilities/ability/AbilityService lastStep Ljava/util/Map;
L240:   aload 6
L242:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L247:   aload 7
L249:   invokevirtual Method org/bukkit/Location clone ()Lorg/bukkit/Location;
L252:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L257:   pop
L258:   aload 6
L260:   invokeinterface InterfaceMethod org/bukkit/entity/Player isOnGround ()Z 1
L265:   ifeq L373
        .catch java/lang/Exception from L268 to L329 using L332
L268:   aload_3
L269:   ldc_w "footstep-particle"
L272:   ldc_w "SMOKE"
L275:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString [_1430] 3
L280:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L283:   invokevirtual Method java/lang/String toUpperCase (Ljava/util/Locale;)Ljava/lang/String;
L286:   invokestatic Method org/bukkit/Particle valueOf (Ljava/lang/String;)Lorg/bukkit/Particle;
L289:   astore 9
L291:   aload 6
L293:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L298:   aload 9
L300:   aload 7
L302:   invokevirtual Method org/bukkit/Location clone ()Lorg/bukkit/Location;
L305:   dconst_0
L306:   ldc2_w 5e-2
L309:   dconst_0
L310:   invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L313:   iconst_3
L314:   ldc2_w 1.2e-1
L317:   dconst_0
L318:   ldc2_w 1.2e-1
L321:   ldc2_w 3e-3
L324:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12
L329:   goto L373

        .stack stack_1_extended Object java/lang/Exception
L332:   astore 9
L334:   aload 6
L336:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L341:   getstatic Field org/bukkit/Particle SMOKE Lorg/bukkit/Particle;
L344:   aload 7
L346:   invokevirtual Method org/bukkit/Location clone ()Lorg/bukkit/Location;
L349:   dconst_0
L350:   ldc2_w 5e-2
L353:   dconst_0
L354:   invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L357:   iconst_3
L358:   ldc2_w 1.2e-1
L361:   dconst_0
L362:   ldc2_w 1.2e-1
L365:   ldc2_w 3e-3
L368:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12

        .stack full
            locals Object com/season/abilities/ability/AbilityService Long Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
            stack
        .end stack
L373:   goto L28

        .stack chop 1
L376:   return
L377:   
        .linenumbertable
            L0 1141
            L4 1142
            L12 1143
            L50 1144
            L65 1145
            L70 1146
            L87 1147
            L90 1149
            L121 1150
            L138 1151
            L144 1152
            L147 1154
            L153 1155
            L166 1156
            L169 1158
            L178 1159
            L199 1160
            L236 1161
            L258 1162
            L268 1164
            L291 1165
            L329 1168
            L332 1166
            L334 1167
            L373 1171
            L376 1172
        .end linenumbertable
    .end code
.end method

.method private everyTwoTicks : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/ability/AbilityService tickChains ()V
L4:     aload_0
L5:     invokevirtual Method com/season/abilities/ability/AbilityService tickVanish ()V
L8:     aload_0
L9:     invokevirtual Method com/season/abilities/ability/AbilityService tickSanctuary ()V
L12:    return
L13:    
        .linenumbertable
            L0 1177
            L4 1178
            L8 1179
            L12 1180
        .end linenumbertable
    .end code
.end method

.method private tickSanctuary : ()V
    .code stack 12 locals 17
L0:     aload_0
L1:     ldc_w "sanctuary"
L4:     invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L7:     astore_1
L8:     invokestatic Method java/lang/System currentTimeMillis ()J
L11:    lstore_2
L12:    iconst_1
L13:    aload_1
L14:    ldc_w "duration-seconds"
L17:    bipush 10
L19:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L24:    invokestatic Method java/lang/Math max (II)I
L27:    bipush 20
L29:    imul
L30:    istore 4
L32:    invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L35:    invokeinterface InterfaceMethod java/util/Collection iterator ()Ljava/util/Iterator; 1
L40:    astore 5

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/configuration/ConfigurationSection Long Integer Object java/util/Iterator
            stack
        .end stack
L42:    aload 5
L44:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L49:    ifeq L732
L52:    aload 5
L54:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L59:    checkcast org/bukkit/entity/Player
L62:    astore 6
L64:    aload 6
L66:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L71:    astore 7
L73:    aload 6
L75:    invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L80:    ifne L102
L83:    aload_0
L84:    aload 6
L86:    invokevirtual Method com/season/abilities/ability/AbilityService cls (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L89:    ldc_w "sanctuary"
L92:    invokevirtual Method com/season/abilities/clazz/ClassSet hasCustom (Ljava/lang/String;)Z
L95:    ifeq L102
L98:    iconst_1
L99:    goto L103

        .stack append Object org/bukkit/entity/Player Object java/util/UUID
L102:   iconst_0

        .stack stack_1 Integer
L103:   istore 8
L105:   aload_0
L106:   getfield Field com/season/abilities/ability/AbilityService sanctuary Ljava/util/Map;
L109:   aload 7
L111:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L116:   checkcast com/season/abilities/ability/AbilityService$Sanct
L119:   astore 9
L121:   iload 8
L123:   ifne L154
L126:   aload 9
L128:   ifnull L42
L131:   aload 9
L133:   getfield Field com/season/abilities/ability/AbilityService$Sanct active Z
L136:   ifeq L42
L139:   aload 9
L141:   iconst_0
L142:   putfield Field com/season/abilities/ability/AbilityService$Sanct active Z
L145:   aload_0
L146:   aload 6
L148:   invokevirtual Method com/season/abilities/ability/AbilityService endSanctuaryEffects (Lorg/bukkit/entity/Player;)V
L151:   goto L42

        .stack append Integer Object com/season/abilities/ability/AbilityService$Sanct
L154:   aload 9
L156:   ifnonnull L182
L159:   new com/season/abilities/ability/AbilityService$Sanct
L162:   dup
L163:   invokespecial Method com/season/abilities/ability/AbilityService$Sanct <init> ()V
L166:   astore 9
L168:   aload_0
L169:   getfield Field com/season/abilities/ability/AbilityService sanctuary Ljava/util/Map;
L172:   aload 7
L174:   aload 9
L176:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L181:   pop

        .stack same
L182:   aload 6
L184:   invokeinterface InterfaceMethod org/bukkit/entity/Player isSneaking ()Z 1
L189:   ifne L247
L192:   aload 9
L194:   getfield Field com/season/abilities/ability/AbilityService$Sanct active Z
L197:   ifeq L42
L200:   aload 9
L202:   iconst_0
L203:   putfield Field com/season/abilities/ability/AbilityService$Sanct active Z
L206:   aload_0
L207:   aload 6
L209:   invokevirtual Method com/season/abilities/ability/AbilityService endSanctuaryEffects (Lorg/bukkit/entity/Player;)V
L212:   aload_0
L213:   aload 6
L215:   ldc_w "sanctuary-paused"
L218:   ldc_w "left"
L221:   iload 4
L223:   aload 9
L225:   getfield Field com/season/abilities/ability/AbilityService$Sanct usedTicks I
L228:   isub
L229:   bipush 19
L231:   iadd
L232:   bipush 20
L234:   idiv
L235:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L238:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L241:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]
L244:   goto L42

        .stack same_extended
L247:   aload 6
L249:   invokestatic Method com/season/abilities/ability/AbilityService maxHealth (Lorg/bukkit/entity/Player;)D
L252:   dstore 10
L254:   aload 9
L256:   getfield Field com/season/abilities/ability/AbilityService$Sanct active Z
L259:   ifne L407
L262:   lload_2
L263:   aload 9
L265:   getfield Field com/season/abilities/ability/AbilityService$Sanct cooldownUntil J
L268:   lcmp
L269:   ifge L341
L272:   lload_2
L273:   aload 9
L275:   getfield Field com/season/abilities/ability/AbilityService$Sanct lastWarn J
L278:   lsub
L279:   ldc2_w 4000L
L282:   lcmp
L283:   ifle L42
L286:   aload 9
L288:   lload_2
L289:   putfield Field com/season/abilities/ability/AbilityService$Sanct lastWarn J
L292:   aload 6
L294:   aload_0
L295:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L298:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_1845]
L301:   ldc_w "messages.sanctuary-cooldown"
L304:   ldc_w "&dSanctuary &8\u00B7 &7ready in &f{time}"
L307:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString [_1430]
L310:   ldc_w "time"
L313:   aload 9
L315:   getfield Field com/season/abilities/ability/AbilityService$Sanct cooldownUntil J
L318:   lload_2
L319:   lsub
L320:   ldc2_w 1000L
L323:   ldiv
L324:   invokestatic Method com/season/abilities/ability/AbilityService time (J)Ljava/lang/String;
L327:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L330:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L333:   invokeinterface InterfaceMethod org/bukkit/entity/Player sendActionBar (Lnet/kyori/adventure/text/Component;)V 2
L338:   goto L42

        .stack append Double
L341:   aload 6
L343:   invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L348:   dload 10
L350:   ldc2_w 1e-2
L353:   dsub
L354:   dcmpl
L355:   iflt L369
L358:   aload 6
L360:   invokestatic Method com/season/abilities/ability/AbilityService armourDamaged (Lorg/bukkit/entity/Player;)Z
L363:   ifne L369
L366:   goto L42

        .stack same
L369:   aload 9
L371:   iconst_1
L372:   putfield Field com/season/abilities/ability/AbilityService$Sanct active Z
L375:   aload_0
L376:   aload 6
L378:   ldc_w "sanctuary-start"
L381:   ldc_w "left"
L384:   iload 4
L386:   aload 9
L388:   getfield Field com/season/abilities/ability/AbilityService$Sanct usedTicks I
L391:   isub
L392:   bipush 19
L394:   iadd
L395:   bipush 20
L397:   idiv
L398:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L401:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L404:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]

        .stack same
L407:   aload 9
L409:   dup
L410:   getfield Field com/season/abilities/ability/AbilityService$Sanct usedTicks I
L413:   iconst_2
L414:   iadd
L415:   putfield Field com/season/abilities/ability/AbilityService$Sanct usedTicks I
L418:   iconst_0
L419:   aload_1
L420:   ldc_w "slowness-level"
L423:   iconst_4
L424:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L429:   iconst_1
L430:   isub
L431:   invokestatic Method java/lang/Math max (II)I
L434:   istore 12
L436:   aload 6
L438:   new org/bukkit/potion/PotionEffect
L441:   dup
L442:   getstatic Field org/bukkit/potion/PotionEffectType SLOWNESS Lorg/bukkit/potion/PotionEffectType;
L445:   bipush 10
L447:   iload 12
L449:   iconst_1
L450:   iconst_0
L451:   iconst_0
L452:   invokespecial Method org/bukkit/potion/PotionEffect <init> (Lorg/bukkit/potion/PotionEffectType;IIZZZ)V
L455:   invokeinterface InterfaceMethod org/bukkit/entity/Player addPotionEffect (Lorg/bukkit/potion/PotionEffect;)Z 2
L460:   pop
L461:   aload_1
L462:   ldc_w "self-heal-multiplier"
L465:   ldc2_w 7.5e0
L468:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L473:   dstore 13
L475:   aload 9
L477:   dup
L478:   getfield Field com/season/abilities/ability/AbilityService$Sanct heal D
L481:   dconst_0
L482:   dload 13
L484:   dconst_1
L485:   dsub
L486:   invokestatic Method java/lang/Math max (DD)D
L489:   ldc2_w 2e0
L492:   dmul
L493:   ldc2_w 5e1
L496:   ddiv
L497:   dadd
L498:   putfield Field com/season/abilities/ability/AbilityService$Sanct heal D
L501:   aload 9
L503:   getfield Field com/season/abilities/ability/AbilityService$Sanct heal D
L506:   dconst_1
L507:   dcmpl
L508:   iflt L596
L511:   aload 9
L513:   getfield Field com/season/abilities/ability/AbilityService$Sanct heal D
L516:   invokestatic Method java/lang/Math floor (D)D
L519:   dstore 15
L521:   aload 9
L523:   dup
L524:   getfield Field com/season/abilities/ability/AbilityService$Sanct heal D
L527:   dload 15
L529:   dsub
L530:   putfield Field com/season/abilities/ability/AbilityService$Sanct heal D
L533:   aload 6
L535:   dload 10
L537:   aload 6
L539:   invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L544:   dload 15
L546:   dadd
L547:   invokestatic Method java/lang/Math min (DD)D
L550:   invokeinterface InterfaceMethod org/bukkit/entity/Player setHealth (D)V 3
L555:   aload 6
L557:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L562:   getstatic Field org/bukkit/Particle HEART Lorg/bukkit/Particle;
L565:   aload 6
L567:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L572:   dconst_0
L573:   ldc2_w 2e0
L576:   dconst_0
L577:   invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L580:   iconst_1
L581:   ldc2_w 3e-1
L584:   ldc2_w 1e-1
L587:   ldc2_w 3e-1
L590:   dconst_0
L591:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12

        .stack append Integer Double
L596:   aload_0
L597:   aload 6
L599:   aload_1
L600:   invokevirtual Method com/season/abilities/ability/AbilityService healTeam (Lorg/bukkit/entity/Player;Lorg/bukkit/configuration/ConfigurationSection;)V
L603:   aload_0
L604:   aload 6
L606:   aload_1
L607:   iconst_1
L608:   invokevirtual Method com/season/abilities/ability/AbilityService repairArmour (Lorg/bukkit/entity/Player;Lorg/bukkit/configuration/ConfigurationSection;Z)V
L611:   aload 9
L613:   getfield Field com/season/abilities/ability/AbilityService$Sanct usedTicks I
L616:   iload 4
L618:   if_icmpge L646
L621:   aload 6
L623:   invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L628:   dload 10
L630:   ldc2_w 1e-2
L633:   dsub
L634:   dcmpl
L635:   iflt L729
L638:   aload 6
L640:   invokestatic Method com/season/abilities/ability/AbilityService armourDamaged (Lorg/bukkit/entity/Player;)Z
L643:   ifne L729

        .stack same
L646:   aload 9
L648:   iconst_0
L649:   putfield Field com/season/abilities/ability/AbilityService$Sanct active Z
L652:   aload 9
L654:   iconst_0
L655:   putfield Field com/season/abilities/ability/AbilityService$Sanct usedTicks I
L658:   aload 9
L660:   dconst_0
L661:   putfield Field com/season/abilities/ability/AbilityService$Sanct heal D
L664:   aload 9
L666:   lload_2
L667:   iconst_0
L668:   aload_1
L669:   ldc_w "cooldown-seconds"
L672:   sipush 300
L675:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L680:   invokestatic Method java/lang/Math max (II)I
L683:   i2l
L684:   ldc2_w 1000L
L687:   lmul
L688:   ladd
L689:   putfield Field com/season/abilities/ability/AbilityService$Sanct cooldownUntil J
L692:   aload_0
L693:   aload 6
L695:   invokevirtual Method com/season/abilities/ability/AbilityService endSanctuaryEffects (Lorg/bukkit/entity/Player;)V
L698:   aload_0
L699:   aload 6
L701:   ldc_w "sanctuary-end"
L704:   ldc_w "cooldown"
L707:   aload_1
L708:   ldc_w "cooldown-seconds"
L711:   sipush 300
L714:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L719:   i2l
L720:   invokestatic Method com/season/abilities/ability/AbilityService time (J)Ljava/lang/String;
L723:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L726:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]

        .stack full
            locals Object com/season/abilities/ability/AbilityService Object org/bukkit/configuration/ConfigurationSection Long Integer Object java/util/Iterator
            stack
        .end stack
L729:   goto L42

        .stack chop 1
L732:   return
L733:   
        .linenumbertable
            L0 1188
            L8 1189
            L12 1190
            L32 1191
            L64 1192
            L73 1193
            L105 1194
            L121 1195
            L126 1196
            L139 1197
            L145 1198
            L154 1202
            L159 1203
            L168 1204
            L182 1206
            L192 1207
            L200 1208
            L206 1209
            L212 1210
            L247 1214
            L254 1215
            L262 1216
            L272 1217
            L286 1218
            L292 1219
            L324 1220
            L330 1219
            L341 1224
            L366 1225
            L369 1227
            L375 1228
            L407 1231
            L418 1232
            L436 1233
            L461 1235
            L475 1236
            L501 1237
            L511 1238
            L521 1239
            L533 1240
            L555 1241
            L596 1243
            L603 1244
            L611 1245
            L646 1246
            L652 1247
            L658 1248
            L664 1249
            L692 1250
            L698 1251
            L729 1253
            L732 1254
        .end linenumbertable
    .end code
.end method

.method private healTeam : (Lorg/bukkit/entity/Player;Lorg/bukkit/configuration/ConfigurationSection;)V
    .code stack 7 locals 12
L0:     aload_2
L1:     ldc_w "team-heal-multiplier"
L4:     ldc2_w 3.75e0
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L12:    dstore_3
L13:    dload_3
L14:    dconst_1
L15:    dcmpg
L16:    ifgt L20
L19:    return

        .stack append Double
L20:    aload_0
L21:    ldc_w "healing-aura"
L24:    invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L27:    ldc_w "radius"
L30:    ldc2_w 6e0
L33:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L38:    dstore 5
L40:    aload_0
L41:    getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L44:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_1845]
L47:    ldc_w "teams.placeholder"
L50:    ldc_w "%betterteams_name%"
L53:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString [_1430]
L56:    astore 7
L58:    aload_1
L59:    invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L64:    invokeinterface InterfaceMethod org/bukkit/World getPlayers ()Ljava/util/List; 1
L69:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L74:    astore 8

        .stack append Double Object java/lang/String Object java/util/Iterator
L76:    aload 8
L78:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L83:    ifeq L259
L86:    aload 8
L88:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L93:    checkcast org/bukkit/entity/Player
L96:    astore 9
L98:    aload 9
L100:   aload_1
L101:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L106:   ifne L76
L109:   aload 9
L111:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L116:   ifne L76
L119:   aload 9
L121:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L126:   aload_1
L127:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L132:   invokevirtual Method org/bukkit/Location distanceSquared (Lorg/bukkit/Location;)D
L135:   dload 5
L137:   dload 5
L139:   dmul
L140:   dcmpl
L141:   ifgt L76
L144:   aload_1
L145:   aload 9
L147:   aload 7
L149:   invokestatic Method com/season/abilities/hook/Teams sameTeam (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;Ljava/lang/String;)Z
L152:   ifne L158
L155:   goto L76

        .stack append Object org/bukkit/entity/Player
L158:   aload_0
L159:   getfield Field com/season/abilities/ability/AbilityService teamHeal Ljava/util/Map;
L162:   aload 9
L164:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L169:   dload_3
L170:   dconst_1
L171:   dsub
L172:   ldc2_w 2e0
L175:   dmul
L176:   ldc2_w 5e1
L179:   ddiv
L180:   invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L183:   invokedynamic [_766]
L188:   invokeinterface InterfaceMethod java/util/Map merge (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object; 4
L193:   checkcast java/lang/Double
L196:   invokevirtual Method java/lang/Double doubleValue ()D
L199:   dstore 10
L201:   dload 10
L203:   dconst_1
L204:   dcmpl
L205:   iflt L256
L208:   aload_0
L209:   getfield Field com/season/abilities/ability/AbilityService teamHeal Ljava/util/Map;
L212:   aload 9
L214:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L219:   dload 10
L221:   dconst_1
L222:   dsub
L223:   invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L226:   invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L231:   pop
L232:   aload 9
L234:   aload 9
L236:   invokestatic Method com/season/abilities/ability/AbilityService maxHealth (Lorg/bukkit/entity/Player;)D
L239:   aload 9
L241:   invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L246:   dconst_1
L247:   dadd
L248:   invokestatic Method java/lang/Math min (DD)D
L251:   invokeinterface InterfaceMethod org/bukkit/entity/Player setHealth (D)V 3

        .stack chop 1
L256:   goto L76

        .stack chop 1
L259:   return
L260:   
        .linenumbertable
            L0 1257
            L13 1258
            L19 1259
            L20 1261
            L40 1262
            L58 1263
            L98 1264
            L121 1265
            L149 1266
            L155 1267
            L158 1269
            L201 1270
            L208 1271
            L232 1272
            L256 1274
            L259 1275
        .end linenumbertable
    .end code
.end method

.method private repairArmour : (Lorg/bukkit/entity/Player;Lorg/bukkit/configuration/ConfigurationSection;Z)V
    .code stack 6 locals 18
L0:     aload_2
L1:     ldc_w "repair"
L4:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection [_148] 2
L9:     astore 4
L11:    aload 4
L13:    ifnull L31
L16:    aload 4
L18:    ldc_w "enabled"
L21:    iconst_1
L22:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L27:    ifne L31
L30:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L31:    aload 4
L33:    ifnonnull L42
L36:    ldc2_w 1.12e3
L39:    goto L55

        .stack same
L42:    aload 4
L44:    ldc_w "points"
L47:    ldc2_w 1.12e3
L50:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L55:    dstore 5
L57:    dconst_1
L58:    aload_2
L59:    ldc_w "duration-seconds"
L62:    bipush 10
L64:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L69:    i2d
L70:    ldc2_w 1e1
L73:    dmul
L74:    invokestatic Method java/lang/Math max (DD)D
L77:    dstore 7
L79:    dload 5
L81:    dload 7
L83:    ddiv
L84:    dstore 9
L86:    aload_0
L87:    aload_1
L88:    dload 9
L90:    invokevirtual Method com/season/abilities/ability/AbilityService repairStep (Lorg/bukkit/entity/Player;D)V
L93:    aload 4
L95:    ifnonnull L104
L98:    ldc2_w 5e-1
L101:   goto L117

        .stack append Double Double Double
L104:   aload 4
L106:   ldc_w "team-multiplier"
L109:   ldc2_w 5e-1
L112:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L117:   dstore 11
L119:   dload 11
L121:   dconst_0
L122:   dcmpg
L123:   ifgt L127
L126:   return

        .stack append Double
L127:   aload_0
L128:   ldc_w "healing-aura"
L131:   invokevirtual Method com/season/abilities/ability/AbilityService cfg [_148]
L134:   ldc_w "radius"
L137:   ldc2_w 6e0
L140:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L145:   dstore 13
L147:   aload_0
L148:   getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L151:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig [_1845]
L154:   ldc_w "teams.placeholder"
L157:   ldc_w "%betterteams_name%"
L160:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString [_1430]
L163:   astore 15
L165:   aload_1
L166:   invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L171:   invokeinterface InterfaceMethod org/bukkit/World getPlayers ()Ljava/util/List; 1
L176:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L181:   astore 16

        .stack append Double Object java/lang/String Object java/util/Iterator
L183:   aload 16
L185:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L190:   ifeq L276
L193:   aload 16
L195:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L200:   checkcast org/bukkit/entity/Player
L203:   astore 17
L205:   aload 17
L207:   aload_1
L208:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L213:   ifne L273
L216:   aload 17
L218:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L223:   ifne L273
L226:   aload 17
L228:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L233:   aload_1
L234:   invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L239:   invokevirtual Method org/bukkit/Location distanceSquared (Lorg/bukkit/Location;)D
L242:   dload 13
L244:   dload 13
L246:   dmul
L247:   dcmpg
L248:   ifgt L273
L251:   aload_1
L252:   aload 17
L254:   aload 15
L256:   invokestatic Method com/season/abilities/hook/Teams sameTeam (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;Ljava/lang/String;)Z
L259:   ifeq L273
L262:   aload_0
L263:   aload 17
L265:   dload 9
L267:   dload 11
L269:   dmul
L270:   invokevirtual Method com/season/abilities/ability/AbilityService repairStep (Lorg/bukkit/entity/Player;D)V

        .stack same_extended
L273:   goto L183

        .stack chop 1
L276:   return
L277:   
        .linenumbertable
            L0 1284
            L11 1285
            L30 1286
            L31 1288
            L57 1289
            L79 1290
            L86 1291
            L93 1292
            L119 1293
            L126 1294
            L127 1296
            L147 1297
            L165 1298
            L205 1299
            L228 1300
            L256 1301
            L262 1302
            L273 1304
            L276 1305
        .end linenumbertable
    .end code
.end method

.method private static armourDamaged : (Lorg/bukkit/entity/Player;)Z
    .code stack 2 locals 7
L0:     aload_0
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L6:     invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getArmorContents ()[Lorg/bukkit/inventory/ItemStack; 1
L11:    astore_1
L12:    aload_1
L13:    arraylength
L14:    istore_2
L15:    iconst_0
L16:    istore_3

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Integer Integer
L17:    iload_3
L18:    iload_2
L19:    if_icmpge L72
L22:    aload_1
L23:    iload_3
L24:    aaload
L25:    astore 4
L27:    aload 4
L29:    ifnull L66
L32:    aload 4
L34:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L37:    astore 6
L39:    aload 6
L41:    instanceof org/bukkit/inventory/meta/Damageable
L44:    ifeq L66
L47:    aload 6
L49:    checkcast org/bukkit/inventory/meta/Damageable
L52:    astore 5
L54:    aload 5
L56:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/Damageable getDamage ()I 1
L61:    ifle L66
L64:    iconst_1
L65:    ireturn

        .stack same
L66:    iinc 3 1
L69:    goto L17

        .stack chop 3
L72:    iconst_0
L73:    ireturn
L74:    
        .linenumbertable
            L0 1308
            L27 1309
            L64 1310
            L66 1308
            L72 1313
        .end linenumbertable
    .end code
.end method

.method private repairStep : (Lorg/bukkit/entity/Player;D)V
    .code stack 6 locals 14
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService repairAcc Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L10:    dload_2
L11:    invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L14:    invokedynamic [_766]
L19:    invokeinterface InterfaceMethod java/util/Map merge (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object; 4
L24:    checkcast java/lang/Double
L27:    invokevirtual Method java/lang/Double doubleValue ()D
L30:    dstore 4
L32:    dload 4
L34:    invokestatic Method java/lang/Math floor (D)D
L37:    d2i
L38:    istore 6
L40:    iload 6
L42:    ifgt L46
L45:    return

        .stack append Double Integer
L46:    aload_0
L47:    getfield Field com/season/abilities/ability/AbilityService repairAcc Ljava/util/Map;
L50:    aload_1
L51:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L56:    dload 4
L58:    iload 6
L60:    i2d
L61:    dsub
L62:    invokestatic Method java/lang/Double valueOf (D)Ljava/lang/Double;
L65:    invokeinterface InterfaceMethod java/util/Map put [_1067] 3
L70:    pop
L71:    aload_1
L72:    invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L77:    invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory getArmorContents ()[Lorg/bukkit/inventory/ItemStack; 1
L82:    astore 7
L84:    new java/util/ArrayList
L87:    dup
L88:    invokespecial Method java/util/ArrayList <init> ()V
L91:    astore 8
L93:    iconst_0
L94:    istore 9

        .stack append Object [Lorg/bukkit/inventory/ItemStack; Object java/util/List Integer
L96:    iload 9
L98:    aload 7
L100:   arraylength
L101:   if_icmpge L167
L104:   aload 7
L106:   iload 9
L108:   aaload
L109:   astore 10
L111:   aload 10
L113:   ifnull L161
L116:   aload 10
L118:   invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L121:   astore 12
L123:   aload 12
L125:   instanceof org/bukkit/inventory/meta/Damageable
L128:   ifeq L161
L131:   aload 12
L133:   checkcast org/bukkit/inventory/meta/Damageable
L136:   astore 11
L138:   aload 11
L140:   invokeinterface InterfaceMethod org/bukkit/inventory/meta/Damageable getDamage ()I 1
L145:   ifle L161
L148:   aload 8
L150:   iload 9
L152:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L155:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L160:   pop

        .stack same_extended
L161:   iinc 9 1
L164:   goto L96

        .stack chop 1
L167:   aload 8
L169:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L174:   ifeq L178
L177:   return

        .stack same
L178:   iconst_1
L179:   iload 6
L181:   aload 8
L183:   invokeinterface InterfaceMethod java/util/List size ()I 1
L188:   idiv
L189:   invokestatic Method java/lang/Math max (II)I
L192:   istore 9
L194:   aload 8
L196:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L201:   astore 10

        .stack append Integer Object java/util/Iterator
L203:   aload 10
L205:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L210:   ifeq L277
L213:   aload 10
L215:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L220:   checkcast java/lang/Integer
L223:   invokevirtual Method java/lang/Integer intValue ()I
L226:   istore 11
L228:   aload 7
L230:   iload 11
L232:   aaload
L233:   astore 12
L235:   aload 12
L237:   invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L240:   checkcast org/bukkit/inventory/meta/Damageable
L243:   astore 13
L245:   aload 13
L247:   iconst_0
L248:   aload 13
L250:   invokeinterface InterfaceMethod org/bukkit/inventory/meta/Damageable getDamage ()I 1
L255:   iload 9
L257:   isub
L258:   invokestatic Method java/lang/Math max (II)I
L261:   invokeinterface InterfaceMethod org/bukkit/inventory/meta/Damageable setDamage (I)V 2
L266:   aload 12
L268:   aload 13
L270:   invokevirtual Method org/bukkit/inventory/ItemStack setItemMeta (Lorg/bukkit/inventory/meta/ItemMeta;)Z
L273:   pop
L274:   goto L203

        .stack chop 1
L277:   aload_1
L278:   invokeinterface InterfaceMethod org/bukkit/entity/Player getInventory ()Lorg/bukkit/inventory/PlayerInventory; 1
L283:   aload 7
L285:   invokeinterface InterfaceMethod org/bukkit/inventory/PlayerInventory setArmorContents ([Lorg/bukkit/inventory/ItemStack;)V 2
L290:   return
L291:   
        .linenumbertable
            L0 1317
            L32 1318
            L40 1319
            L45 1320
            L46 1322
            L71 1323
            L84 1324
            L93 1325
            L104 1326
            L111 1327
            L148 1328
            L161 1325
            L167 1331
            L177 1332
            L178 1334
            L194 1335
            L228 1336
            L235 1337
            L245 1338
            L266 1339
            L274 1340
            L277 1341
            L290 1342
        .end linenumbertable
    .end code
.end method

.method private endSanctuaryEffects : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 3
L0:     aload_1
L1:     getstatic Field org/bukkit/potion/PotionEffectType SLOWNESS Lorg/bukkit/potion/PotionEffectType;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Lorg/bukkit/potion/PotionEffect; 2
L9:     astore_2
L10:    aload_2
L11:    ifnull L39
L14:    aload_2
L15:    invokevirtual Method org/bukkit/potion/PotionEffect isAmbient ()Z
L18:    ifeq L39
L21:    aload_2
L22:    invokevirtual Method org/bukkit/potion/PotionEffect getDuration ()I
L25:    bipush 10
L27:    if_icmpgt L39
L30:    aload_1
L31:    getstatic Field org/bukkit/potion/PotionEffectType SLOWNESS Lorg/bukkit/potion/PotionEffectType;
L34:    invokeinterface InterfaceMethod org/bukkit/entity/Player removePotionEffect (Lorg/bukkit/potion/PotionEffectType;)V 2

        .stack append Object org/bukkit/potion/PotionEffect
L39:    return
L40:    
        .linenumbertable
            L0 1345
            L10 1346
            L30 1347
            L39 1349
        .end linenumbertable
    .end code
.end method

.method private static maxHealth : (Lorg/bukkit/entity/Player;)D
    .code stack 2 locals 2
L0:     aload_0
L1:     getstatic Field org/bukkit/attribute/Attribute MAX_HEALTH Lorg/bukkit/attribute/Attribute;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getAttribute (Lorg/bukkit/attribute/Attribute;)Lorg/bukkit/attribute/AttributeInstance; 2
L9:     astore_1
L10:    aload_1
L11:    ifnonnull L20
L14:    ldc2_w 2e1
L17:    goto L26

        .stack append Object org/bukkit/attribute/AttributeInstance
L20:    aload_1
L21:    invokeinterface InterfaceMethod org/bukkit/attribute/AttributeInstance getValue ()D 1

        .stack stack_1 Double
L26:    dreturn
L27:    
        .linenumbertable
            L0 1352
            L10 1353
        .end linenumbertable
    .end code
.end method

.method private static time : (J)Ljava/lang/String;
    .code stack 6 locals 2
L0:     lconst_0
L1:     lload_0
L2:     invokestatic Method java/lang/Math max (JJ)J
L5:     lstore_0
L6:     lload_0
L7:     ldc2_w 60L
L10:    lcmp
L11:    iflt L32
L14:    lload_0
L15:    ldc2_w 60L
L18:    ldiv
L19:    lload_0
L20:    ldc2_w 60L
L23:    lrem
L24:    invokedynamic [_800]
L29:    goto L38

        .stack same
L32:    lload_0
L33:    invokedynamic [_801]

        .stack stack_1 Object java/lang/String
L38:    areturn
L39:    
        .linenumbertable
            L0 1357
            L6 1358
        .end linenumbertable
    .end code
.end method

.method public onFall : (Lorg/bukkit/event/entity/EntityDamageEvent;)V
    .code stack 11 locals 5
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/entity/EntityDamageEvent getCause ()Lorg/bukkit/event/entity/EntityDamageEvent$DamageCause;
L4:     getstatic Field org/bukkit/event/entity/EntityDamageEvent$DamageCause FALL Lorg/bukkit/event/entity/EntityDamageEvent$DamageCause;
L7:     if_acmpne L30
L10:    aload_1
L11:    invokevirtual Method org/bukkit/event/entity/EntityDamageEvent getEntity ()Lorg/bukkit/entity/Entity;
L14:    astore_3
L15:    aload_3
L16:    instanceof org/bukkit/entity/Player
L19:    ifeq L30
L22:    aload_3
L23:    checkcast org/bukkit/entity/Player
L26:    astore_2
L27:    goto L31

        .stack same
L30:    return

        .stack append Object org/bukkit/entity/Player
L31:    aload_0
L32:    aload_2
L33:    invokevirtual Method com/season/abilities/ability/AbilityService cls (Lorg/bukkit/entity/Player;)Lcom/season/abilities/clazz/ClassSet;
L36:    ldc_w "fall_protection"
L39:    invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L42:    dstore_3
L43:    dload_3
L44:    dconst_0
L45:    dcmpl
L46:    ifle L75
L49:    aload_1
L50:    aload_1
L51:    invokevirtual Method org/bukkit/event/entity/EntityDamageEvent getDamage ()D
L54:    dconst_0
L55:    dconst_1
L56:    ldc2_w 1e2
L59:    dload_3
L60:    invokestatic Method java/lang/Math min (DD)D
L63:    ldc2_w 1e2
L66:    ddiv
L67:    dsub
L68:    invokestatic Method java/lang/Math max (DD)D
L71:    dmul
L72:    invokevirtual Method org/bukkit/event/entity/EntityDamageEvent setDamage (D)V

        .stack append Double
L75:    return
L76:    
        .linenumbertable
            L0 1365
            L10 1366
            L30 1367
            L31 1369
            L43 1370
            L49 1371
            L75 1373
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; HIGH
            ignoreCancelled = boolean 1
        .end annotation
    .end runtime
.end method

.method public onRespawn : (Lorg/bukkit/event/player/PlayerRespawnEvent;)V
    .code stack 5 locals 2
L0:     invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L3:     aload_0
L4:     getfield Field com/season/abilities/ability/AbilityService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L7:     aload_0
L8:     aload_1
L9:     invokedynamic [_812]
L14:    lconst_1
L15:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L20:    pop
L21:    return
L22:    
        .linenumbertable
            L0 1379
            L21 1380
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onJoin : (Lorg/bukkit/event/player/PlayerJoinEvent;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method org/bukkit/event/player/PlayerJoinEvent getPlayer ()Lorg/bukkit/entity/Player;
L5:     invokevirtual Method com/season/abilities/ability/AbilityService syncHealth (Lorg/bukkit/entity/Player;)V
L8:     return
L9:     
        .linenumbertable
            L0 1384
            L8 1385
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onQuit : (Lorg/bukkit/event/player/PlayerQuitEvent;)V
    .code stack 2 locals 4
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L9:     astore_2
L10:    aload_0
L11:    getfield Field com/season/abilities/ability/AbilityService thorHits Ljava/util/Map;
L14:    aload_2
L15:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L20:    pop
L21:    aload_0
L22:    getfield Field com/season/abilities/ability/AbilityService bloodlust Ljava/util/Map;
L25:    aload_2
L26:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L31:    pop
L32:    aload_0
L33:    getfield Field com/season/abilities/ability/AbilityService chains Ljava/util/Map;
L36:    aload_2
L37:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L42:    pop
L43:    aload_0
L44:    aload_1
L45:    invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L48:    invokevirtual Method com/season/abilities/ability/AbilityService endChain (Lorg/bukkit/entity/Player;)V
L51:    aload_0
L52:    aload_1
L53:    invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L56:    invokevirtual Method com/season/abilities/ability/AbilityService removeSpeedModifier (Lorg/bukkit/entity/Player;)V
L59:    aload_0
L60:    getfield Field com/season/abilities/ability/AbilityService hidden Ljava/util/Map;
L63:    aload_2
L64:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L69:    ifnull L80
L72:    aload_0
L73:    aload_1
L74:    invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L77:    invokevirtual Method com/season/abilities/ability/AbilityService showGear (Lorg/bukkit/entity/Player;)V

        .stack append Object java/util/UUID
L80:    aload_0
L81:    aload_1
L82:    invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L85:    invokevirtual Method com/season/abilities/ability/AbilityService endSanctuaryEffects (Lorg/bukkit/entity/Player;)V
L88:    aload_0
L89:    getfield Field com/season/abilities/ability/AbilityService sanctuary Ljava/util/Map;
L92:    aload_2
L93:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L98:    checkcast com/season/abilities/ability/AbilityService$Sanct
L101:   astore_3
L102:   aload_3
L103:   ifnull L111
L106:   aload_3
L107:   iconst_0
L108:   putfield Field com/season/abilities/ability/AbilityService$Sanct active Z

        .stack append Object com/season/abilities/ability/AbilityService$Sanct
L111:   aload_0
L112:   aload_1
L113:   invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L116:   invokevirtual Method com/season/abilities/ability/AbilityService removeHealthModifier (Lorg/bukkit/entity/Player;)V
L119:   return
L120:   
        .linenumbertable
            L0 1389
            L10 1390
            L21 1391
            L32 1392
            L43 1393
            L51 1394
            L59 1395
            L72 1396
            L80 1398
            L88 1399
            L102 1400
            L106 1401
            L111 1404
            L119 1405
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method

.method private synthetic lambda$onRespawn$8 : (Lorg/bukkit/event/player/PlayerRespawnEvent;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method org/bukkit/event/player/PlayerRespawnEvent getPlayer ()Lorg/bukkit/entity/Player;
L5:     invokevirtual Method com/season/abilities/ability/AbilityService syncHealth (Lorg/bukkit/entity/Player;)V
L8:     return
L9:     
        .linenumbertable
            L0 1379
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$onSmokeBomb$7 : (Lorg/bukkit/entity/Player;IIILorg/bukkit/configuration/ConfigurationSection;I)V
    .code stack 12 locals 8
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L18
L9:     aload_1
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L15:    ifeq L19

        .stack same
L18:    return

        .stack same
L19:    aload_0
L20:    aload_1
L21:    iload_2
L22:    iload_3
L23:    iload 4
L25:    aload 5
L27:    ldc_w "hide-gear"
L30:    iconst_1
L31:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L36:    invokevirtual Method com/season/abilities/ability/AbilityService vanish (Lorg/bukkit/entity/Player;IIIZ)V
L39:    aload 5
L41:    ldc_w "particles"
L44:    iconst_1
L45:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L50:    ifeq L127
L53:    aload_1
L54:    invokeinterface InterfaceMethod org/bukkit/entity/Player getLocation ()Lorg/bukkit/Location; 1
L59:    dconst_0
L60:    dconst_1
L61:    dconst_0
L62:    invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L65:    astore 7
L67:    aload_1
L68:    invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L73:    getstatic Field org/bukkit/Particle LARGE_SMOKE Lorg/bukkit/Particle;
L76:    aload 7
L78:    bipush 40
L80:    ldc2_w 6e-1
L83:    ldc2_w 8e-1
L86:    ldc2_w 6e-1
L89:    ldc2_w 2e-2
L92:    invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12
L97:    aload_1
L98:    invokeinterface InterfaceMethod org/bukkit/entity/Player getWorld ()Lorg/bukkit/World; 1
L103:   getstatic Field org/bukkit/Particle SMOKE Lorg/bukkit/Particle;
L106:   aload 7
L108:   bipush 60
L110:   ldc2_w 8e-1
L113:   ldc2_w 6e-1
L116:   ldc2_w 8e-1
L119:   ldc2_w 5e-2
L122:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDD)V 12

        .stack same_extended
L127:   aload_0
L128:   aload_1
L129:   ldc_w "assassin-smoke-bomb"
L132:   ldc_w "invisibility"
L135:   iload_2
L136:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L139:   ldc_w "speed"
L142:   iload_3
L143:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L146:   ldc_w "level"
L149:   iload 4
L151:   invokestatic Method com/season/abilities/util/Text roman (I)Ljava/lang/String;
L154:   ldc_w "cooldown"
L157:   iload 6
L159:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;
L162:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L165:   invokevirtual Method com/season/abilities/ability/AbilityService notify [_626]
L168:   return
L169:   
        .linenumbertable
            L0 1045
            L18 1046
            L19 1048
            L39 1049
            L53 1050
            L67 1051
            L97 1052
            L127 1054
            L136 1055
            L143 1056
            L151 1057
            L159 1058
            L162 1054
            L168 1059
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$handleKill$6 : (Lorg/bukkit/entity/Player;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L14
L9:     aload_0
L10:    aload_1
L11:    invokevirtual Method com/season/abilities/ability/AbilityService syncHealth (Lorg/bukkit/entity/Player;)V

        .stack same
L14:    return
L15:    
        .linenumbertable
            L0 859
            L9 860
            L14 862
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$bloodlustDenied$5 : (JJLjava/lang/Long;)Z
    .code stack 4 locals 5
L0:     lload_0
L1:     aload 4
L3:     invokevirtual Method java/lang/Long longValue ()J
L6:     lsub
L7:     lload_2
L8:     lcmp
L9:     ifle L16
L12:    iconst_1
L13:    goto L17

        .stack same
L16:    iconst_0

        .stack stack_1 Integer
L17:    ireturn
L18:    
        .linenumbertable
            L0 842
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$bloodlustDenied$4 : (Ljava/util/UUID;)Ljava/util/Map;
    .code stack 2 locals 1
L0:     new java/util/concurrent/ConcurrentHashMap
L3:     dup
L4:     invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L7:     areturn
L8:     
        .linenumbertable
            L0 840
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$thor$3 : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)V
    .code stack 5 locals 5
L0:     aload_1
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L28
L9:     aload_1
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L15:    ifne L28
L18:    aload_0
L19:    getfield Field com/season/abilities/ability/AbilityService bleed Lcom/season/abilities/ability/BleedService;
L22:    aload_1
L23:    aload_2
L24:    dload_3
L25:    invokevirtual Method com/season/abilities/ability/BleedService trueDamage (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)V

        .stack same
L28:    return
L29:    
        .linenumbertable
            L0 606
            L18 607
            L28 609
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$berserkEarned$2 : (Lorg/bukkit/entity/Player;ID)V
    .code stack 5 locals 4
L0:     aload_0
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L6:     ifeq L37
L9:     aload_0
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L15:    ifne L37
L18:    aload_0
L19:    aload_0
L20:    invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L25:    iload_1
L26:    i2d
L27:    dadd
L28:    dload_2
L29:    invokestatic Method java/lang/Math min (DD)D
L32:    invokeinterface InterfaceMethod org/bukkit/entity/Player setHealth (D)V 3

        .stack same
L37:    return
L38:    
        .linenumbertable
            L0 291
            L18 292
            L37 294
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$start$1 : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/AbilityService berserkDirty Z
L4:     ifeq L11
L7:     aload_0
L8:     invokevirtual Method com/season/abilities/ability/AbilityService saveBerserk ()V

        .stack same
L11:    return
L12:    
        .linenumbertable
            L0 179
            L7 180
            L11 182
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$saveBerserk$0 : (Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/util/UUID;Ljava/lang/Integer;)V
    .code stack 3 locals 3
L0:     aload_2
L1:     ifnull L25
L4:     aload_2
L5:     invokevirtual Method java/lang/Integer intValue ()I
L8:     ifle L25
L11:    aload_0
L12:    aload_1
L13:    invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L16:    invokedynamic [_845]
L21:    aload_2
L22:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V

        .stack same
L25:    return
L26:    
        .linenumbertable
            L0 144
            L11 145
            L25 147
        .end linenumbertable
    .end code
.end method

.method private static strengthCut : (Lcom/season/abilities/clazz/ClassSet;Lcom/season/abilities/ability/AbilityService$Hit;Lorg/bukkit/event/entity/EntityDamageByEntityEvent;)D
    .code stack 8 locals 9
        .catch java/lang/Throwable from L0 to L124 using L125
L0:     aload_0
L1:     ifnull L126
L4:     aload_1
L5:     ifnull L126
L8:     aload_1
L9:     invokevirtual Method com/season/abilities/ability/AbilityService$Hit melee ()Z
L12:    ifeq L126
L15:    aload_1
L16:    invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L19:    ifnull L126
L22:    aload_0
L23:    aload_1
L24:    invokevirtual Method com/season/abilities/ability/AbilityService$Hit weapon ()Ljava/lang/String;
L27:    ldc_w "_damage"
L30:    invokevirtual Method java/lang/String concat (Ljava/lang/String;)Ljava/lang/String;
L33:    invokevirtual Method com/season/abilities/clazz/ClassSet customValue (Ljava/lang/String;)D
L36:    dstore_3
L37:    dload_3
L38:    dconst_0
L39:    dcmpg
L40:    ifle L126
L43:    aload_1
L44:    invokevirtual Method com/season/abilities/ability/AbilityService$Hit attacker ()Lorg/bukkit/entity/Player;
L47:    astore 5
L49:    aload 5
L51:    getstatic Field org/bukkit/potion/PotionEffectType STRENGTH Lorg/bukkit/potion/PotionEffectType;
L54:    invokeinterface InterfaceMethod org/bukkit/entity/Player getPotionEffect (Lorg/bukkit/potion/PotionEffectType;)Lorg/bukkit/potion/PotionEffect; 2
L59:    astore 6
L61:    aload 6
L63:    ifnull L126
L66:    ldc2_w 3e0
L69:    aload 6
L71:    invokevirtual Method org/bukkit/potion/PotionEffect getAmplifier ()I
L74:    iconst_1
L75:    iadd
L76:    i2d
L77:    dmul
L78:    dstore 7
L80:    aload 5
L82:    invokestatic Method com/season/abilities/util/AttackStrength of (Lorg/bukkit/entity/Player;)F
L85:    f2d
L86:    dup2
L87:    dmul
L88:    ldc2_w 8e-1
L91:    dmul
L92:    ldc2_w 2e-1
L95:    dadd
L96:    dload 7
L98:    dmul
L99:    dstore 7
L101:   aload_2
L102:   invokevirtual Method org/bukkit/event/entity/EntityDamageByEntityEvent isCritical ()Z
L105:   ifeq L116
L108:   dload 7
L110:   ldc2_w 1.5e0
L113:   dmul
L114:   dstore 7

        .stack full
            locals Object com/season/abilities/clazz/ClassSet Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/event/entity/EntityDamageByEntityEvent Double Object org/bukkit/entity/Player Object org/bukkit/potion/PotionEffect Double
            stack
        .end stack
L116:   dload 7
L118:   dload_3
L119:   dmul
L120:   ldc2_w 1e2
L123:   ddiv
L124:   dreturn

        .stack full
            locals Object com/season/abilities/clazz/ClassSet Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/event/entity/EntityDamageByEntityEvent
            stack Object java/lang/Throwable
        .end stack
L125:   pop

        .stack full
            locals Object com/season/abilities/clazz/ClassSet Object com/season/abilities/ability/AbilityService$Hit Object org/bukkit/event/entity/EntityDamageByEntityEvent
            stack
        .end stack
L126:   dconst_0
L127:   dreturn
L128:   
    .end code
.end method

.method static <clinit> : ()V
    .code stack 4 locals 0
L0:     bipush 17
L2:     anewarray java/lang/String
L5:     dup
L6:     iconst_0
L7:     ldc_w "slowness"
L10:    aastore
L11:    dup
L12:    iconst_1
L13:    ldc_w "mining_fatigue"
L16:    aastore
L17:    dup
L18:    iconst_2
L19:    ldc_w "nausea"
L22:    aastore
L23:    dup
L24:    iconst_3
L25:    ldc_w "blindness"
L28:    aastore
L29:    dup
L30:    iconst_4
L31:    ldc_w "hunger"
L34:    aastore
L35:    dup
L36:    iconst_5
L37:    ldc_w "weakness"
L40:    aastore
L41:    dup
L42:    bipush 6
L44:    ldc_w "poison"
L47:    aastore
L48:    dup
L49:    bipush 7
L51:    ldc_w "wither"
L54:    aastore
L55:    dup
L56:    bipush 8
L58:    ldc_w "levitation"
L61:    aastore
L62:    dup
L63:    bipush 9
L65:    ldc_w "unluck"
L68:    aastore
L69:    dup
L70:    bipush 10
L72:    ldc_w "darkness"
L75:    aastore
L76:    dup
L77:    bipush 11
L79:    ldc_w "bad_omen"
L82:    aastore
L83:    dup
L84:    bipush 12
L86:    ldc_w "infested"
L89:    aastore
L90:    dup
L91:    bipush 13
L93:    ldc_w "oozing"
L96:    aastore
L97:    dup
L98:    bipush 14
L100:   ldc_w "weaving"
L103:   aastore
L104:   dup
L105:   bipush 15
L107:   ldc_w "wind_charged"
L110:   aastore
L111:   dup
L112:   bipush 16
L114:   ldc_w "instant_damage"
L117:   aastore
L118:   invokestatic InterfaceMethod java/util/Set of ([Ljava/lang/Object;)Ljava/util/Set;
L121:   putstatic Field com/season/abilities/ability/AbilityService NEGATIVE Ljava/util/Set;
L124:   bipush 6
L126:   anewarray org/bukkit/inventory/EquipmentSlot
L129:   dup
L130:   iconst_0
L131:   getstatic Field org/bukkit/inventory/EquipmentSlot HEAD Lorg/bukkit/inventory/EquipmentSlot;
L134:   aastore
L135:   dup
L136:   iconst_1
L137:   getstatic Field org/bukkit/inventory/EquipmentSlot CHEST Lorg/bukkit/inventory/EquipmentSlot;
L140:   aastore
L141:   dup
L142:   iconst_2
L143:   getstatic Field org/bukkit/inventory/EquipmentSlot LEGS Lorg/bukkit/inventory/EquipmentSlot;
L146:   aastore
L147:   dup
L148:   iconst_3
L149:   getstatic Field org/bukkit/inventory/EquipmentSlot FEET Lorg/bukkit/inventory/EquipmentSlot;
L152:   aastore
L153:   dup
L154:   iconst_4
L155:   getstatic Field org/bukkit/inventory/EquipmentSlot HAND Lorg/bukkit/inventory/EquipmentSlot;
L158:   aastore
L159:   dup
L160:   iconst_5
L161:   getstatic Field org/bukkit/inventory/EquipmentSlot OFF_HAND Lorg/bukkit/inventory/EquipmentSlot;
L164:   aastore
L165:   putstatic Field com/season/abilities/ability/AbilityService GEAR [Lorg/bukkit/inventory/EquipmentSlot;
L168:   return
L169:   
        .linenumbertable
            L0 1062
            L124 1099
        .end linenumbertable
    .end code
.end method
.sourcefile "AbilityService.java"
.nestmembers com/season/abilities/ability/AbilityService$1 com/season/abilities/ability/AbilityService$Hit com/season/abilities/ability/AbilityService$Sanct com/season/abilities/ability/AbilityService$Chain [_364]
.bootstrapmethods
.innerclasses
    java/util/concurrent/ConcurrentHashMap$KeySetView java/util/concurrent/ConcurrentHashMap KeySetView public static final
    org/bukkit/attribute/AttributeModifier$Operation org/bukkit/attribute/AttributeModifier Operation public static final enum
    com/season/abilities/ability/AbilityService$1 [0] [0] static synthetic
    com/season/abilities/ability/AbilityService$Hit com/season/abilities/ability/AbilityService Hit private static final
    com/season/abilities/ability/AbilityService$Chain com/season/abilities/ability/AbilityService Chain private static final
    [_364] com/season/abilities/ability/AbilityService Stacks private static final
    com/season/abilities/ability/AbilityService$Sanct com/season/abilities/ability/AbilityService Sanct private static final
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    org/bukkit/event/entity/EntityDamageEvent$DamageCause org/bukkit/event/entity/EntityDamageEvent DamageCause public static final enum
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_125] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Restored Berserk progress for \u0001 player(s)." : makeConcatWithConstants (I)Ljava/lang/String;
.const [_134] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;Ljava/lang/Object;)V [_1868] MethodType (Ljava/util/UUID;Ljava/lang/Integer;)V : accept (Lorg/bukkit/configuration/file/YamlConfiguration;)Ljava/util/function/BiConsumer;
.const [_140] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Could not save berserk.yml: \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_148] = Utf8 (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
.const [_150] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "abilities.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_158] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_1830] MethodType ()V : run (Lcom/season/abilities/ability/AbilityService;)Ljava/lang/Runnable;
.const [_163] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_1823] MethodType ()V : run (Lcom/season/abilities/ability/AbilityService;)Ljava/lang/Runnable;
.const [_167] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_1817] MethodType ()V : run (Lcom/season/abilities/ability/AbilityService;)Ljava/lang/Runnable;
.const [_220] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType [_1067] [_1738] MethodType (Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer; : apply ()Ljava/util/function/BiFunction;
.const [_229] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_1724] MethodType ()V : run (Lorg/bukkit/entity/Player;ID)Ljava/lang/Runnable;
.const [_258] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Berserk: couldn't read \u0001 (is PlaceholderAPI + PVPStats installed?) \u2014 counting player kills directly instead." : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_363] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001_damage" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_364] = Class [_1551]
.const [_413] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001_protection" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_457] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_1462] MethodType ()V : run (Lcom/season/abilities/ability/AbilityService;Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)Ljava/lang/Runnable;
.const [_486] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001>\u0001" : makeConcatWithConstants [_1430]
.const [_583] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_1306] MethodType (Ljava/util/UUID;)Ljava/util/Map; : apply ()Ljava/util/function/Function;
.const [_586] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_1292] MethodType (Ljava/lang/Long;)Z : test (JJ)Ljava/util/function/Predicate;
.const [_590] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "you killed \u0001 too recently (\u0001s)" : makeConcatWithConstants (Ljava/lang/String;J)Ljava/lang/String;
.const [_596] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_1274] MethodType ()V : run (Lcom/season/abilities/ability/AbilityService;Lorg/bukkit/entity/Player;)Ljava/lang/Runnable;
.const [_626] = Utf8 (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/util/Map;)V
.const [_633] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "messages.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_645] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "abilities.sounds.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_674] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1002] MethodType ()V [_1174] MethodType ()V : run (Lcom/season/abilities/ability/AbilityService;Lorg/bukkit/entity/Player;IIILorg/bukkit/configuration/ConfigurationSection;I)Ljava/lang/Runnable;
.const [_766] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1002] MethodType [_1067] [_1057] MethodType (Ljava/lang/Double;Ljava/lang/Double;)Ljava/lang/Double; : apply ()Ljava/util/function/BiFunction;
.const [_800] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_967] String "\u0001m \u0001s" : makeConcatWithConstants (JJ)Ljava/lang/String;
.const [_801] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_967] String "\u0001s" : makeConcatWithConstants (J)Ljava/lang/String;
.const [_812] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory [_1002] MethodType ()V [_992] MethodType ()V : run (Lcom/season/abilities/ability/AbilityService;Lorg/bukkit/event/player/PlayerRespawnEvent;)Ljava/lang/Runnable;
.const [_845] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants [_967] String "life-kills.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_967] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;
.const [_992] = MethodHandle invokeVirtual Method com/season/abilities/ability/AbilityService lambda$onRespawn$8 (Lorg/bukkit/event/player/PlayerRespawnEvent;)V
.const [_1002] = Utf8 (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;
.const [_1057] = MethodHandle invokeStatic Method java/lang/Double sum (DD)D
.const [_1067] = Utf8 (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.const [_1174] = MethodHandle invokeVirtual Method com/season/abilities/ability/AbilityService lambda$onSmokeBomb$7 (Lorg/bukkit/entity/Player;IIILorg/bukkit/configuration/ConfigurationSection;I)V
.const [_1274] = MethodHandle invokeVirtual Method com/season/abilities/ability/AbilityService lambda$handleKill$6 (Lorg/bukkit/entity/Player;)V
.const [_1292] = MethodHandle invokeStatic Method com/season/abilities/ability/AbilityService lambda$bloodlustDenied$5 (JJLjava/lang/Long;)Z
.const [_1306] = MethodHandle invokeStatic Method com/season/abilities/ability/AbilityService lambda$bloodlustDenied$4 (Ljava/util/UUID;)Ljava/util/Map;
.const [_1430] = Utf8 (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_1462] = MethodHandle invokeVirtual Method com/season/abilities/ability/AbilityService lambda$thor$3 (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)V
.const [_1551] = Utf8 com/season/abilities/ability/AbilityService$Stacks
.const [_1724] = MethodHandle invokeStatic Method com/season/abilities/ability/AbilityService lambda$berserkEarned$2 (Lorg/bukkit/entity/Player;ID)V
.const [_1738] = MethodHandle invokeStatic Method java/lang/Integer sum (II)I
.const [_1817] = MethodHandle invokeVirtual Method com/season/abilities/ability/AbilityService lambda$start$1 ()V
.const [_1823] = MethodHandle invokeVirtual Method com/season/abilities/ability/AbilityService everyTwoTicks ()V
.const [_1830] = MethodHandle invokeVirtual Method com/season/abilities/ability/AbilityService everySecond ()V
.const [_1845] = Utf8 ()Lorg/bukkit/configuration/file/FileConfiguration;
.const [_1868] = MethodHandle invokeStatic Method com/season/abilities/ability/AbilityService lambda$saveBerserk$0 (Lorg/bukkit/configuration/file/YamlConfiguration;Ljava/util/UUID;Ljava/lang/Integer;)V
.end class
