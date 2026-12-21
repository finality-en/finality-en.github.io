.version 65 0
.class public final super com/season/abilities/hook/Nametags
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private static final TEAM_PREFIX Ljava/lang/String; = "fc_"
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final classManager Lcom/season/abilities/clazz/ClassManager;
.field private task Lorg/bukkit/scheduler/BukkitTask;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/clazz/ClassManager;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/hook/Nametags plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/hook/Nametags classManager Lcom/season/abilities/clazz/ClassManager;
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

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/Nametags plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "nametag"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/hook/Nametags plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "nametag"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 46
            L13 47
        .end linenumbertable
    .end code
.end method

.method public tag : (Ljava/util/UUID;)Ljava/lang/String;
    .code stack 5 locals 8
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/hook/Nametags cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore_2
L5:     aload_2
L6:     ldc "show"
L8:     ldc "all"
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L15:    invokevirtual Method java/lang/String toLowerCase ()Ljava/lang/String;
L18:    astore_3
L19:    new java/util/ArrayList
L22:    dup
L23:    invokespecial Method java/util/ArrayList <init> ()V
L26:    astore 4
L28:    aload_3
L29:    ldc "special"
L31:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L34:    ifne L110
L37:    aload_2
L38:    ldc "default-color"
L40:    ldc "&f"
L42:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L47:    astore 5
L49:    aload_0
L50:    getfield Field com/season/abilities/hook/Nametags classManager Lcom/season/abilities/clazz/ClassManager;
L53:    aload_1
L54:    invokevirtual Method com/season/abilities/clazz/ClassManager getDefaults (Ljava/util/UUID;)Ljava/util/List;
L57:    invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L62:    astore 6

        .stack full
            locals Object com/season/abilities/hook/Nametags Object java/util/UUID Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/util/List Object java/lang/String Object java/util/Iterator
            stack
        .end stack
L64:    aload 6
L66:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L71:    ifeq L110
L74:    aload 6
L76:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L81:    checkcast com/season/abilities/clazz/PlayerClass
L84:    astore 7
L86:    aload 4
L88:    aload 5
L90:    aload_0
L91:    aload 7
L93:    invokevirtual Method com/season/abilities/hook/Nametags mark (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;
L96:    invokedynamic [_95]
L101:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L106:   pop
L107:   goto L64

        .stack chop 2
L110:   aload_3
L111:   ldc "default"
L113:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L116:   ifne L152
L119:   aload_2
L120:   ldc "special-color"
L122:   ldc "&e"
L124:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L129:   astore 5
L131:   aload_0
L132:   getfield Field com/season/abilities/hook/Nametags classManager Lcom/season/abilities/clazz/ClassManager;
L135:   aload_1
L136:   invokevirtual Method com/season/abilities/clazz/ClassManager getSpecial (Ljava/util/UUID;)Ljava/util/Optional;
L139:   aload_0
L140:   aload 4
L142:   aload 5
L144:   invokedynamic [_111]
L149:   invokevirtual Method java/util/Optional ifPresent (Ljava/util/function/Consumer;)V

        .stack same
L152:   aload 4
L154:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L159:   ifeq L165
L162:   ldc ""
L164:   areturn

        .stack same
L165:   aload_2
L166:   ldc "format"
L168:   ldc "&8[{tags}&8] "
L170:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L175:   ldc "{tags}"
L177:   aload_2
L178:   ldc "separator"
L180:   ldc ""
L182:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L187:   aload 4
L189:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L192:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L195:   areturn
L196:   
        .linenumbertable
            L0 52
            L5 53
            L19 54
            L28 55
            L37 56
            L49 57
            L86 58
            L107 59
            L110 61
            L119 62
            L131 63
            L152 65
            L162 66
            L165 68
        .end linenumbertable
    .end code
.end method

.method private mark : (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;
    .code stack 3 locals 3
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/hook/Nametags cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "style"
L6:     ldc "letters"
L8:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L13:    ldc "symbols"
L15:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L18:    istore_2
L19:    iload_2
L20:    ifeq L43
L23:    aload_1
L24:    invokevirtual Method com/season/abilities/clazz/PlayerClass getSymbol ()Ljava/lang/String;
L27:    invokevirtual Method java/lang/String isEmpty ()Z
L30:    ifne L43
L33:    aload_1
L34:    invokevirtual Method com/season/abilities/clazz/PlayerClass getSymbol ()Ljava/lang/String;
L37:    invokestatic Method com/season/abilities/hook/Nametags plain (Ljava/lang/String;)Ljava/lang/String;
L40:    goto L50

        .stack append Integer
L43:    aload_1
L44:    invokevirtual Method com/season/abilities/clazz/PlayerClass getTag ()Ljava/lang/String;
L47:    invokestatic Method com/season/abilities/hook/Nametags plain (Ljava/lang/String;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L50:    areturn
L51:    
        .linenumbertable
            L0 73
            L19 74
        .end linenumbertable
    .end code
.end method

.method public menuSymbol : (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;
    .code stack 3 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/hook/Nametags cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "menu-symbol"
L6:     iconst_1
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ifeq L25
L15:    aload_1
L16:    invokevirtual Method com/season/abilities/clazz/PlayerClass getSymbol ()Ljava/lang/String;
L19:    invokevirtual Method java/lang/String isEmpty ()Z
L22:    ifeq L28

        .stack same
L25:    ldc ""
L27:    areturn

        .stack same
L28:    aload_1
L29:    invokevirtual Method com/season/abilities/clazz/PlayerClass getSymbol ()Ljava/lang/String;
L32:    invokedynamic [_169]
L37:    areturn
L38:    
        .linenumbertable
            L0 79
            L25 80
            L28 82
        .end linenumbertable
    .end code
.end method

.method private static plain : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     ldc "(?i)&#[0-9a-f]{6}|&[0-9a-fk-or]"
L3:     ldc ""
L5:     invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L8:     areturn
L9:     
        .linenumbertable
            L0 87
        .end linenumbertable
    .end code
.end method

.method public legacyTag : (Ljava/util/UUID;)Ljava/lang/String;
    .code stack 3 locals 2
L0:     bipush 38
L2:     aload_0
L3:     aload_1
L4:     invokevirtual Method com/season/abilities/hook/Nametags tag (Ljava/util/UUID;)Ljava/lang/String;
L7:     invokestatic Method org/bukkit/ChatColor translateAlternateColorCodes (CLjava/lang/String;)Ljava/lang/String;
L10:    areturn
L11:    
        .linenumbertable
            L0 92
        .end linenumbertable
    .end code
.end method

.method public start : ()V
    .code stack 8 locals 3
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/hook/Nametags stop ()V
L4:     aload_0
L5:     invokevirtual Method com/season/abilities/hook/Nametags cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L8:     ldc "above-head"
L10:    iconst_0
L11:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L16:    ifne L24
L19:    aload_0
L20:    invokevirtual Method com/season/abilities/hook/Nametags clearAll ()V
L23:    return

        .stack same
L24:    ldc2_w 20L
L27:    aload_0
L28:    invokevirtual Method com/season/abilities/hook/Nametags cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L31:    ldc "update-ticks"
L33:    ldc2_w 40L
L36:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getLong (Ljava/lang/String;J)J 4
L41:    invokestatic Method java/lang/Math max (JJ)J
L44:    lstore_1
L45:    aload_0
L46:    invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L49:    aload_0
L50:    getfield Field com/season/abilities/hook/Nametags plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L53:    aload_0
L54:    invokedynamic [_216]
L59:    ldc2_w 20L
L62:    lload_1
L63:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskTimer (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;JJ)Lorg/bukkit/scheduler/BukkitTask; 7
L68:    putfield Field com/season/abilities/hook/Nametags task Lorg/bukkit/scheduler/BukkitTask;
L71:    return
L72:    
        .linenumbertable
            L0 96
            L4 97
            L19 98
            L23 99
            L24 101
            L45 102
            L71 103
        .end linenumbertable
    .end code
.end method

.method public stop : ()V
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/Nametags task Lorg/bukkit/scheduler/BukkitTask;
L4:     ifnull L21
L7:     aload_0
L8:     getfield Field com/season/abilities/hook/Nametags task Lorg/bukkit/scheduler/BukkitTask;
L11:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitTask cancel ()V 1
L16:    aload_0
L17:    aconst_null
L18:    putfield Field com/season/abilities/hook/Nametags task Lorg/bukkit/scheduler/BukkitTask;

        .stack same
L21:    return
L22:    
        .linenumbertable
            L0 106
            L7 107
            L16 108
            L21 110
        .end linenumbertable
    .end code
.end method

.method public reload : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/hook/Nametags start ()V
L4:     return
L5:     
        .linenumbertable
            L0 114
            L4 115
        .end linenumbertable
    .end code
.end method

.method private update : (Lorg/bukkit/entity/Player;)V
    .code stack 3 locals 6
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/hook/Nametags cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "above-head"
L6:     iconst_0
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ifne L16
L15:    return

        .stack same
L16:    invokestatic Method org/bukkit/Bukkit getScoreboardManager ()Lorg/bukkit/scoreboard/ScoreboardManager;
L19:    invokeinterface InterfaceMethod org/bukkit/scoreboard/ScoreboardManager getMainScoreboard ()Lorg/bukkit/scoreboard/Scoreboard; 1
L24:    astore_2
L25:    aload_1
L26:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L31:    invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L34:    ldc_w "-"
L37:    ldc ""
L39:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L42:    iconst_0
L43:    bipush 13
L45:    invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L48:    invokedynamic [_265]
L53:    astore_3
L54:    aload_0
L55:    aload_1
L56:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L61:    invokevirtual Method com/season/abilities/hook/Nametags tag (Ljava/util/UUID;)Ljava/lang/String;
L64:    astore 4
L66:    aload_2
L67:    aload_3
L68:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Scoreboard getTeam (Ljava/lang/String;)Lorg/bukkit/scoreboard/Team; 2
L73:    astore 5
L75:    aload 4
L77:    invokevirtual Method java/lang/String isEmpty ()Z
L80:    ifeq L96
L83:    aload 5
L85:    ifnull L95
L88:    aload 5
L90:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Team unregister ()V 1

        .stack full
            locals Object com/season/abilities/hook/Nametags Object org/bukkit/entity/Player Object org/bukkit/scoreboard/Scoreboard Object java/lang/String Object java/lang/String Object org/bukkit/scoreboard/Team
            stack
        .end stack
L95:    return

        .stack same
L96:    aload 5
L98:    ifnonnull L110
L101:   aload_2
L102:   aload_3
L103:   invokeinterface InterfaceMethod org/bukkit/scoreboard/Scoreboard registerNewTeam (Ljava/lang/String;)Lorg/bukkit/scoreboard/Team; 2
L108:   astore 5

        .stack same
L110:   aload 5
L112:   aload 4
L114:   invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L117:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L120:   invokeinterface InterfaceMethod org/bukkit/scoreboard/Team prefix (Lnet/kyori/adventure/text/Component;)V 2
L125:   aload 5
L127:   aload_1
L128:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L133:   invokeinterface InterfaceMethod org/bukkit/scoreboard/Team hasEntry (Ljava/lang/String;)Z 2
L138:   ifne L154
L141:   aload 5
L143:   aload_1
L144:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L149:   invokeinterface InterfaceMethod org/bukkit/scoreboard/Team addEntry (Ljava/lang/String;)V 2

        .stack same
L154:   return
L155:   
        .linenumbertable
            L0 118
            L15 119
            L16 121
            L25 122
            L54 123
            L66 124
            L75 125
            L83 126
            L88 127
            L95 129
            L96 131
            L101 132
            L110 134
            L125 135
            L141 136
            L154 138
        .end linenumbertable
    .end code
.end method

.method public clearAll : ()V
    .code stack 3 locals 4
L0:     invokestatic Method org/bukkit/Bukkit getScoreboardManager ()Lorg/bukkit/scoreboard/ScoreboardManager;
L3:     invokeinterface InterfaceMethod org/bukkit/scoreboard/ScoreboardManager getMainScoreboard ()Lorg/bukkit/scoreboard/Scoreboard; 1
L8:     astore_1
L9:     new java/util/ArrayList
L12:    dup
L13:    aload_1
L14:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Scoreboard getTeams ()Ljava/util/Set; 1
L19:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V
L22:    invokevirtual Method java/util/ArrayList iterator ()Ljava/util/Iterator;
L25:    astore_2

        .stack append Object org/bukkit/scoreboard/Scoreboard Object java/util/Iterator
L26:    aload_2
L27:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L32:    ifeq L69
L35:    aload_2
L36:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L41:    checkcast org/bukkit/scoreboard/Team
L44:    astore_3
L45:    aload_3
L46:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Team getName ()Ljava/lang/String; 1
L51:    ldc_w "fc_"
L54:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L57:    ifeq L66
L60:    aload_3
L61:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Team unregister ()V 1

        .stack same
L66:    goto L26

        .stack chop 1
L69:    return
L70:    
        .linenumbertable
            L0 142
            L9 143
            L45 144
            L60 145
            L66 147
            L69 148
        .end linenumbertable
    .end code
.end method

.method public onJoin : (Lorg/bukkit/event/player/PlayerJoinEvent;)V
    .code stack 5 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/hook/Nametags cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "above-head"
L6:     iconst_0
L7:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L12:    ifeq L38
L15:    invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L18:    aload_0
L19:    getfield Field com/season/abilities/hook/Nametags plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L22:    aload_0
L23:    aload_1
L24:    invokedynamic [_320]
L29:    ldc2_w 10L
L32:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskLater (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;J)Lorg/bukkit/scheduler/BukkitTask; 5
L37:    pop

        .stack same
L38:    return
L39:    
        .linenumbertable
            L0 152
            L15 153
            L38 159
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onQuit : (Lorg/bukkit/event/player/PlayerQuitEvent;)V
    .code stack 4 locals 3
L0:     invokestatic Method org/bukkit/Bukkit getScoreboardManager ()Lorg/bukkit/scoreboard/ScoreboardManager;
L3:     invokeinterface InterfaceMethod org/bukkit/scoreboard/ScoreboardManager getMainScoreboard ()Lorg/bukkit/scoreboard/Scoreboard; 1
L8:     aload_1
L9:     invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L12:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L17:    invokevirtual Method java/util/UUID toString ()Ljava/lang/String;
L20:    ldc_w "-"
L23:    ldc ""
L25:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L28:    iconst_0
L29:    bipush 13
L31:    invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L34:    invokedynamic [_265]
L39:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Scoreboard getTeam (Ljava/lang/String;)Lorg/bukkit/scoreboard/Team; 2
L44:    astore_2
L45:    aload_2
L46:    ifnull L55
L49:    aload_2
L50:    invokeinterface InterfaceMethod org/bukkit/scoreboard/Team unregister ()V 1

        .stack append Object org/bukkit/scoreboard/Team
L55:    return
L56:    
        .linenumbertable
            L0 163
            L9 164
            L45 165
            L49 166
            L55 168
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method

.method private synthetic lambda$onJoin$2 : (Lorg/bukkit/event/player/PlayerJoinEvent;)V
    .code stack 2 locals 2
L0:     aload_1
L1:     invokevirtual Method org/bukkit/event/player/PlayerJoinEvent getPlayer ()Lorg/bukkit/entity/Player;
L4:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L9:     ifeq L20
L12:    aload_0
L13:    aload_1
L14:    invokevirtual Method org/bukkit/event/player/PlayerJoinEvent getPlayer ()Lorg/bukkit/entity/Player;
L17:    invokevirtual Method com/season/abilities/hook/Nametags update (Lorg/bukkit/entity/Player;)V

        .stack same
L20:    return
L21:    
        .linenumbertable
            L0 154
            L12 155
            L20 157
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$start$1 : ()V
    .code stack 2 locals 1
L0:     invokestatic Method org/bukkit/Bukkit getOnlinePlayers ()Ljava/util/Collection;
L3:     aload_0
L4:     invokedynamic [_349]
L9:     invokeinterface InterfaceMethod java/util/Collection forEach (Ljava/util/function/Consumer;)V 2
L14:    return
L15:    
        .linenumbertable
            L0 102
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$tag$0 : (Ljava/util/List;Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;)V
    .code stack 4 locals 4
L0:     aload_1
L1:     aload_2
L2:     aload_0
L3:     aload_3
L4:     invokevirtual Method com/season/abilities/hook/Nametags mark (Lcom/season/abilities/clazz/PlayerClass;)Ljava/lang/String;
L7:     invokedynamic [_95]
L12:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L17:    pop
L18:    return
L19:    
        .linenumbertable
            L0 63
        .end linenumbertable
    .end code
.end method
.sourcefile "Nametags.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_95] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_111] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_389] MethodType (Lcom/season/abilities/clazz/PlayerClass;)V : accept (Lcom/season/abilities/hook/Nametags;Ljava/util/List;Ljava/lang/String;)Ljava/util/function/Consumer;
.const [_169] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String " \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_216] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_397] MethodType ()V : run (Lcom/season/abilities/hook/Nametags;)Ljava/lang/Runnable;
.const [_265] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "fc_\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_320] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_402] MethodType ()V : run (Lcom/season/abilities/hook/Nametags;Lorg/bukkit/event/player/PlayerJoinEvent;)Ljava/lang/Runnable;
.const [_349] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_405] MethodType (Lorg/bukkit/entity/Player;)V : accept (Lcom/season/abilities/hook/Nametags;)Ljava/util/function/Consumer;
.const [_389] = MethodHandle invokeVirtual Method com/season/abilities/hook/Nametags lambda$tag$0 (Ljava/util/List;Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass;)V
.const [_397] = MethodHandle invokeVirtual Method com/season/abilities/hook/Nametags lambda$start$1 ()V
.const [_402] = MethodHandle invokeVirtual Method com/season/abilities/hook/Nametags lambda$onJoin$2 (Lorg/bukkit/event/player/PlayerJoinEvent;)V
.const [_405] = MethodHandle invokeVirtual Method com/season/abilities/hook/Nametags update (Lorg/bukkit/entity/Player;)V
.end class
