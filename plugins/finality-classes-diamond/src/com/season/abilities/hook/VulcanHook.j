.version 65 0
.class public final super com/season/abilities/hook/VulcanHook
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private static final FLAG_EVENT Ljava/lang/String; = "me.frep.vulcan.api.event.VulcanFlagEvent"
.field private static final PUNISH_EVENT Ljava/lang/String; = "me.frep.vulcan.api.event.VulcanPunishEvent"
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final webwalker Lcom/season/abilities/effect/WebwalkerService;
.field private hooked Z

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;Lcom/season/abilities/effect/WebwalkerService;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/hook/VulcanHook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     aload_0
L10:    aload_2
L11:    putfield Field com/season/abilities/hook/VulcanHook webwalker Lcom/season/abilities/effect/WebwalkerService;
L14:    return
L15:    
        .linenumbertable
            L0 34
            L4 35
            L9 36
            L14 37
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/VulcanHook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "anticheat.vulcan"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/hook/VulcanHook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "anticheat.vulcan"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 40
            L13 41
        .end linenumbertable
    .end code
.end method

.method public hook : ()V
    .code stack 2 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/VulcanHook hooked Z
L4:     ifne L20
L7:     invokestatic Method org/bukkit/Bukkit getPluginManager ()Lorg/bukkit/plugin/PluginManager;
L10:    ldc "Vulcan"
L12:    invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager getPlugin (Ljava/lang/String;)Lorg/bukkit/plugin/Plugin; 2
L17:    ifnonnull L21

        .stack same
L20:    return

        .stack same
L21:    aload_0
L22:    ldc "me.frep.vulcan.api.event.VulcanFlagEvent"
L24:    invokevirtual Method com/season/abilities/hook/VulcanHook register (Ljava/lang/String;)Z
L27:    istore_1
L28:    aload_0
L29:    ldc "me.frep.vulcan.api.event.VulcanPunishEvent"
L31:    invokevirtual Method com/season/abilities/hook/VulcanHook register (Ljava/lang/String;)Z
L34:    istore_2
L35:    aload_0
L36:    iload_1
L37:    ifne L44
L40:    iload_2
L41:    ifeq L48

        .stack full
            locals Object com/season/abilities/hook/VulcanHook Integer Integer
            stack Object com/season/abilities/hook/VulcanHook
        .end stack
L44:    iconst_1
L45:    goto L49

        .stack stack_1 Object com/season/abilities/hook/VulcanHook
L48:    iconst_0

        .stack full
            locals Object com/season/abilities/hook/VulcanHook Integer Integer
            stack Object com/season/abilities/hook/VulcanHook Integer
        .end stack
L49:    putfield Field com/season/abilities/hook/VulcanHook hooked Z
L52:    aload_0
L53:    getfield Field com/season/abilities/hook/VulcanHook hooked Z
L56:    ifeq L74
L59:    aload_0
L60:    getfield Field com/season/abilities/hook/VulcanHook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L63:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L66:    ldc "Hooked into Vulcan \u2014 class movement (Webwalker) won't be flagged."
L68:    invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V
L71:    goto L86

        .stack same
L74:    aload_0
L75:    getfield Field com/season/abilities/hook/VulcanHook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L78:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L81:    ldc "Vulcan found, but its API events couldn't be loaded. Class exemptions are off."
L83:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L86:    return
L87:    
        .linenumbertable
            L0 45
            L20 46
            L21 48
            L28 49
            L35 50
            L52 51
            L59 52
            L74 54
            L86 56
        .end linenumbertable
    .end code
.end method

.method private register : (Ljava/lang/String;)Z
    .code stack 7 locals 5
        .catch java/lang/Throwable from L0 to L36 using L67
L0:     invokestatic Method org/bukkit/Bukkit getPluginManager ()Lorg/bukkit/plugin/PluginManager;
L3:     ldc "Vulcan"
L5:     invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager getPlugin (Ljava/lang/String;)Lorg/bukkit/plugin/Plugin; 2
L10:    invokeinterface InterfaceMethod org/bukkit/plugin/Plugin getClass ()Ljava/lang/Class; 1
L15:    invokevirtual Method java/lang/Class getClassLoader ()Ljava/lang/ClassLoader;
L18:    astore_2
L19:    aload_1
L20:    iconst_1
L21:    aload_2
L22:    invokestatic Method java/lang/Class forName (Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
L25:    astore_3
L26:    ldc Class org/bukkit/event/Event
L28:    aload_3
L29:    invokevirtual Method java/lang/Class isAssignableFrom (Ljava/lang/Class;)Z
L32:    ifne L37
L35:    iconst_0
L36:    ireturn
        .catch java/lang/Throwable from L37 to L66 using L67

        .stack append Object java/lang/ClassLoader Object java/lang/Class
L37:    aload_0
L38:    invokedynamic [_99]
L43:    astore 4
L45:    invokestatic Method org/bukkit/Bukkit getPluginManager ()Lorg/bukkit/plugin/PluginManager;
L48:    aload_3
L49:    aload_0
L50:    getstatic Field org/bukkit/event/EventPriority HIGHEST Lorg/bukkit/event/EventPriority;
L53:    aload 4
L55:    aload_0
L56:    getfield Field com/season/abilities/hook/VulcanHook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L59:    iconst_0
L60:    invokeinterface InterfaceMethod org/bukkit/plugin/PluginManager registerEvent (Ljava/lang/Class;Lorg/bukkit/event/Listener;Lorg/bukkit/event/EventPriority;Lorg/bukkit/plugin/EventExecutor;Lorg/bukkit/plugin/Plugin;Z)V 7
L65:    iconst_1
L66:    ireturn

        .stack full
            locals Object com/season/abilities/hook/VulcanHook Object java/lang/String
            stack Object java/lang/Throwable
        .end stack
L67:    astore_2
L68:    iconst_0
L69:    ireturn
L70:    
        .linenumbertable
            L0 61
            L19 62
            L26 63
            L35 64
            L37 66
            L45 67
            L65 69
            L67 70
            L68 71
        .end linenumbertable
    .end code
.end method

.method private handle : (Lorg/bukkit/event/Event;)V
    .code stack 6 locals 11
L0:     aload_1
L1:     instanceof org/bukkit/event/Cancellable
L4:     ifeq L21
L7:     aload_1
L8:     checkcast org/bukkit/event/Cancellable
L11:    astore_2
L12:    aload_2
L13:    invokeinterface InterfaceMethod org/bukkit/event/Cancellable isCancelled ()Z 1
L18:    ifeq L22

        .stack same
L21:    return

        .stack append Object org/bukkit/event/Cancellable
L22:    aload_0
L23:    invokevirtual Method com/season/abilities/hook/VulcanHook cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L26:    astore_3
L27:    aload_3
L28:    ldc "enabled"
L30:    iconst_1
L31:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L36:    ifne L40
L39:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L40:    aload_1
L41:    invokevirtual Method java/lang/Object getClass ()Ljava/lang/Class;
L44:    invokevirtual Method java/lang/Class getName ()Ljava/lang/String;
L47:    ldc "me.frep.vulcan.api.event.VulcanPunishEvent"
L49:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L52:    istore 4
L54:    iload 4
L56:    ifeq L72
L59:    aload_3
L60:    ldc "block-punishments"
L62:    iconst_1
L63:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L68:    ifne L72
L71:    return

        .stack append Integer
L72:    aload_1
L73:    ldc "getPlayer"
L75:    invokestatic Method com/season/abilities/hook/VulcanHook call (Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
L78:    astore 5
L80:    aload 5
L82:    instanceof org/bukkit/entity/Player
L85:    ifeq L98
L88:    aload 5
L90:    checkcast org/bukkit/entity/Player
L93:    astore 6
L95:    goto L99

        .stack append Object java/lang/Object
L98:    return

        .stack append Object org/bukkit/entity/Player
L99:    aload_1
L100:   ldc "getCheck"
L102:   invokestatic Method com/season/abilities/hook/VulcanHook call (Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
L105:   astore 7
L107:   aload 7
L109:   ldc "getCategory"
L111:   invokestatic Method com/season/abilities/hook/VulcanHook call (Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
L114:   invokestatic Method com/season/abilities/hook/VulcanHook str (Ljava/lang/Object;)Ljava/lang/String;
L117:   astore 8
L119:   aload 7
L121:   ldc "getName"
L123:   invokestatic Method com/season/abilities/hook/VulcanHook call (Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
L126:   invokestatic Method com/season/abilities/hook/VulcanHook str (Ljava/lang/Object;)Ljava/lang/String;
L129:   astore 9
L131:   aload 7
L133:   ldc "getType"
L135:   invokestatic Method com/season/abilities/hook/VulcanHook call (Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
L138:   invokestatic Method com/season/abilities/hook/VulcanHook str (Ljava/lang/Object;)Ljava/lang/String;
L141:   astore 10
L143:   aload_0
L144:   aload 6
L146:   aload 8
L148:   aload 9
L150:   invokevirtual Method com/season/abilities/hook/VulcanHook exempt (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/lang/String;)Z
L153:   ifne L157
L156:   return

        .stack full
            locals Object com/season/abilities/hook/VulcanHook Object org/bukkit/event/Event Object org/bukkit/event/Cancellable Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/Object Object org/bukkit/entity/Player Object java/lang/Object Object java/lang/String Object java/lang/String Object java/lang/String
            stack
        .end stack
L157:   aload_2
L158:   iconst_1
L159:   invokeinterface InterfaceMethod org/bukkit/event/Cancellable setCancelled (Z)V 2
L164:   aload_3
L165:   ldc "debug"
L167:   iconst_0
L168:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L173:   ifeq L216
L176:   aload_0
L177:   getfield Field com/season/abilities/hook/VulcanHook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L180:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L183:   iload 4
L185:   ifeq L193
L188:   ldc "punishment"
L190:   goto L195

        .stack stack_1 Object java/util/logging/Logger
L193:   ldc "flag"

        .stack full
            locals Object com/season/abilities/hook/VulcanHook Object org/bukkit/event/Event Object org/bukkit/event/Cancellable Object org/bukkit/configuration/ConfigurationSection Integer Object java/lang/Object Object org/bukkit/entity/Player Object java/lang/Object Object java/lang/String Object java/lang/String Object java/lang/String
            stack Object java/util/logging/Logger Object java/lang/String
        .end stack
L195:   aload 6
L197:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L202:   aload 9
L204:   aload 10
L206:   aload 8
L208:   invokedynamic [_180]
L213:   invokevirtual Method java/util/logging/Logger info (Ljava/lang/String;)V

        .stack same
L216:   return
L217:   
        .linenumbertable
            L0 76
            L21 77
            L22 79
            L27 80
            L39 81
            L40 83
            L54 84
            L71 85
            L72 87
            L80 88
            L98 89
            L99 91
            L107 92
            L119 93
            L131 94
            L143 96
            L156 97
            L157 99
            L164 100
            L176 101
            L216 104
        .end linenumbertable
    .end code
.end method

.method private exempt : (Lorg/bukkit/entity/Player;Ljava/lang/String;Ljava/lang/String;)Z
    .code stack 6 locals 9
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/hook/VulcanHook cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore 4
L6:     lconst_0
L7:     aload 4
L9:     ldc "webwalker-exempt-ms"
L11:    ldc2_w 2000L
L14:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getLong (Ljava/lang/String;J)J 4
L19:    invokestatic Method java/lang/Math max (JJ)J
L22:    lstore 5
L24:    aload_0
L25:    getfield Field com/season/abilities/hook/VulcanHook webwalker Lcom/season/abilities/effect/WebwalkerService;
L28:    aload_1
L29:    lload 5
L31:    invokevirtual Method com/season/abilities/effect/WebwalkerService recentlyInWeb (Lorg/bukkit/entity/Player;J)Z
L34:    ifne L52
L37:    aload_0
L38:    getfield Field com/season/abilities/hook/VulcanHook webwalker Lcom/season/abilities/effect/WebwalkerService;
L41:    aload_1
L42:    lload 5
L44:    invokevirtual Method com/season/abilities/effect/WebwalkerService recentlyLavaBoosted (Lorg/bukkit/entity/Player;J)Z
L47:    ifne L52
L50:    iconst_0
L51:    ireturn

        .stack append Object org/bukkit/configuration/ConfigurationSection Long
L52:    aload 4
L54:    ldc "webwalker-categories"
L56:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L61:    invokestatic Method com/season/abilities/hook/VulcanHook lower (Ljava/util/List;)Ljava/util/List;
L64:    astore 7
L66:    aload 4
L68:    ldc "webwalker-checks"
L70:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L75:    invokestatic Method com/season/abilities/hook/VulcanHook lower (Ljava/util/List;)Ljava/util/List;
L78:    astore 8
L80:    aload 7
L82:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L87:    ifeq L102
L90:    aload 8
L92:    invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L97:    ifeq L102
L100:   iconst_1
L101:   ireturn

        .stack append Object java/util/List Object java/util/List
L102:   aload_2
L103:   invokevirtual Method java/lang/String isEmpty ()Z
L106:   ifeq L118
L109:   aload_3
L110:   invokevirtual Method java/lang/String isEmpty ()Z
L113:   ifeq L118
L116:   iconst_1
L117:   ireturn

        .stack same
L118:   aload 7
L120:   aload_2
L121:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L124:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L127:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L132:   ifne L152
L135:   aload 8
L137:   aload_3
L138:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L141:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L144:   invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L149:   ifeq L156

        .stack same
L152:   iconst_1
L153:   goto L157

        .stack same
L156:   iconst_0

        .stack stack_1 Integer
L157:   ireturn
L158:   
        .linenumbertable
            L0 108
            L6 109
            L24 110
            L50 111
            L52 113
            L66 114
            L80 115
            L100 116
            L102 119
            L116 120
            L118 122
        .end linenumbertable
    .end code
.end method

.method private static lower : (Ljava/util/List;)Ljava/util/List;
    .code stack 2 locals 1
L0:     aload_0
L1:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L6:     invokedynamic [_242]
L11:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L16:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L21:    areturn
L22:    
        .linenumbertable
            L0 126
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Ljava/lang/String;>;)Ljava/util/List<Ljava/lang/String;>;
.end method

.method private static call : (Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .code stack 3 locals 3
L0:     aload_0
L1:     ifnonnull L6
L4:     aconst_null
L5:     areturn
        .catch java/lang/Throwable from L6 to L33 using L34

        .stack same
L6:     aload_0
L7:     invokevirtual Method java/lang/Object getClass ()Ljava/lang/Class;
L10:    aload_1
L11:    iconst_0
L12:    anewarray java/lang/Class
L15:    invokevirtual Method java/lang/Class getMethod (Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
L18:    astore_2
L19:    aload_2
L20:    iconst_1
L21:    invokevirtual Method java/lang/reflect/Method setAccessible (Z)V
L24:    aload_2
L25:    aload_0
L26:    iconst_0
L27:    anewarray java/lang/Object
L30:    invokevirtual Method java/lang/reflect/Method invoke (Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
L33:    areturn

        .stack stack_1 Object java/lang/Throwable
L34:    astore_2
L35:    aconst_null
L36:    areturn
L37:    
        .linenumbertable
            L0 130
            L4 131
            L6 134
            L19 135
            L24 136
            L34 137
            L35 138
        .end linenumbertable
    .end code
.end method

.method private static str : (Ljava/lang/Object;)Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     ifnonnull L10
L4:     ldc_w ""
L7:     goto L14

        .stack same
L10:    aload_0
L11:    invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L14:    areturn
L15:    
        .linenumbertable
            L0 143
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$lower$1 : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L4:     invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L7:     areturn
L8:     
        .linenumbertable
            L0 126
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$register$0 : (Lorg/bukkit/event/Listener;Lorg/bukkit/event/Event;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     aload_2
L2:     invokevirtual Method com/season/abilities/hook/VulcanHook handle (Lorg/bukkit/event/Event;)V
L5:     return
L6:     
        .linenumbertable
            L0 66
        .end linenumbertable
    .end code
    .exceptions org/bukkit/event/EventException
.end method
.sourcefile "VulcanHook.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_99] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Lorg/bukkit/event/Listener;Lorg/bukkit/event/Event;)V [_304] MethodType (Lorg/bukkit/event/Listener;Lorg/bukkit/event/Event;)V : execute (Lcom/season/abilities/hook/VulcanHook;)Lorg/bukkit/plugin/EventExecutor;
.const [_180] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "[Vulcan] Ignored \u0001 for \u0001 (\u0001 \u0001, \u0001) \u2014 Webwalker" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_242] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_311] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_304] = MethodHandle invokeVirtual Method com/season/abilities/hook/VulcanHook lambda$register$0 (Lorg/bukkit/event/Listener;Lorg/bukkit/event/Event;)V
.const [_311] = MethodHandle invokeStatic Method com/season/abilities/hook/VulcanHook lambda$lower$1 (Ljava/lang/String;)Ljava/lang/String;
.end class
