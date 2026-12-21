.version 65 0
.class public final super com/season/abilities/clazz/GuideCommand
.super java/lang/Object
.implements org/bukkit/command/TabExecutor
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     aload_1
L6:     putfield Field com/season/abilities/clazz/GuideCommand plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L9:     return
L10:    
        .linenumbertable
            L0 27
            L4 28
            L9 29
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/GuideCommand plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "guide"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/clazz/GuideCommand plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "guide"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 32
            L13 33
        .end linenumbertable
    .end code
.end method

.method private topics : ()Ljava/util/List;
    .code stack 4 locals 2
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/GuideCommand cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     ldc "topics"
L6:     invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L11:    astore_1
L12:    aload_1
L13:    ifnonnull L22
L16:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L19:    goto L36

        .stack append Object org/bukkit/configuration/ConfigurationSection
L22:    new java/util/ArrayList
L25:    dup
L26:    aload_1
L27:    iconst_0
L28:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L33:    invokespecial Method java/util/ArrayList <init> (Ljava/util/Collection;)V

        .stack stack_1 Object java/util/List
L36:    areturn
L37:    
        .linenumbertable
            L0 37
            L12 38
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public onCommand : (Lorg/bukkit/command/CommandSender;Lorg/bukkit/command/Command;Ljava/lang/String;[Ljava/lang/String;)Z
    .code stack 9 locals 12
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/GuideCommand cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L4:     astore 5
L6:     aload 5
L8:     ldc "url"
L10:    ldc "https://finality-en.github.io/"
L12:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L17:    astore 6
L19:    aload 4
L21:    arraylength
L22:    ifle L38
L25:    aload 4
L27:    iconst_0
L28:    aaload
L29:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L32:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L35:    goto L40

        .stack append Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
L38:    ldc ""

        .stack stack_1 Object java/lang/String
L40:    astore 7
L42:    aload 7
L44:    invokevirtual Method java/lang/String isEmpty ()Z
L47:    ifeq L70
L50:    aload 5
L52:    ldc "home-name"
L54:    ldc "the guide"
L56:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L61:    astore 8
L63:    aload 6
L65:    astore 9
L67:    goto L195

        .stack append Object java/lang/String
L70:    aload 5
L72:    aload 7
L74:    invokedynamic [_84]
L79:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L84:    astore 10
L86:    aload 10
L88:    ifnonnull L143
L91:    aload_1
L92:    aload 5
L94:    ldc "unknown"
L96:    ldc "{prefix}&7Unknown topic. Try: &f{topics}"
L98:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L103:   ldc "prefix"
L105:   aload_0
L106:   getfield Field com/season/abilities/clazz/GuideCommand plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L109:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L112:   ldc "messages.prefix"
L114:   ldc ""
L116:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L119:   ldc "topics"
L121:   ldc "&7, &f"
L123:   aload_0
L124:   invokevirtual Method com/season/abilities/clazz/GuideCommand topics ()Ljava/util/List;
L127:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L130:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L133:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L136:   invokeinterface InterfaceMethod org/bukkit/command/CommandSender sendMessage (Lnet/kyori/adventure/text/Component;)V 2
L141:   iconst_1
L142:   ireturn

        .stack append Top Top Object org/bukkit/configuration/ConfigurationSection
L143:   aload 10
L145:   ldc "name"
L147:   aload 7
L149:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L154:   astore 8
L156:   aload 10
L158:   ldc "path"
L160:   ldc ""
L162:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L167:   astore 11
L169:   aload 11
L171:   ldc "http"
L173:   invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L176:   ifeq L184
L179:   aload 11
L181:   goto L193

        .stack full
            locals Object com/season/abilities/clazz/GuideCommand Object org/bukkit/command/CommandSender Object org/bukkit/command/Command Object java/lang/String Object [Ljava/lang/String; Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String Object java/lang/String Top Object org/bukkit/configuration/ConfigurationSection Object java/lang/String
            stack
        .end stack
L184:   aload 6
L186:   aload 11
L188:   invokedynamic [_132]

        .stack stack_1 Object java/lang/String
L193:   astore 9

        .stack full
            locals Object com/season/abilities/clazz/GuideCommand Object org/bukkit/command/CommandSender Object org/bukkit/command/Command Object java/lang/String Object [Ljava/lang/String; Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String Object java/lang/String Object java/lang/String
            stack
        .end stack
L195:   ldc "prefix"
L197:   aload_0
L198:   getfield Field com/season/abilities/clazz/GuideCommand plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L201:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L204:   ldc "messages.prefix"
L206:   ldc ""
L208:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L211:   ldc "topic"
L213:   aload 8
L215:   ldc "url"
L217:   aload 9
L219:   ldc "topics"
L221:   ldc "&7, &f"
L223:   aload_0
L224:   invokevirtual Method com/season/abilities/clazz/GuideCommand topics ()Ljava/util/List;
L227:   invokestatic Method java/lang/String join (Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
L230:   invokestatic InterfaceMethod java/util/Map of (Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
L233:   astore 10
L235:   aload 5
L237:   ldc "message"
L239:   ldc "{prefix}&7Open {topic}: &b&n{url}"
L241:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L246:   aload 10
L248:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L251:   aload 9
L253:   invokestatic Method net/kyori/adventure/text/event/ClickEvent openUrl (Ljava/lang/String;)Lnet/kyori/adventure/text/event/ClickEvent;
L256:   invokeinterface InterfaceMethod net/kyori/adventure/text/Component clickEvent (Lnet/kyori/adventure/text/event/ClickEvent;)Lnet/kyori/adventure/text/Component; 2
L261:   aload 5
L263:   ldc "hover"
L265:   ldc "&7Click to open"
L267:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L272:   aload 10
L274:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L277:   invokestatic Method net/kyori/adventure/text/event/HoverEvent showText (Lnet/kyori/adventure/text/Component;)Lnet/kyori/adventure/text/event/HoverEvent;
L280:   invokeinterface InterfaceMethod net/kyori/adventure/text/Component hoverEvent (Lnet/kyori/adventure/text/event/HoverEventSource;)Lnet/kyori/adventure/text/Component; 2
L285:   astore 11
L287:   aload_1
L288:   aload 11
L290:   invokeinterface InterfaceMethod org/bukkit/command/CommandSender sendMessage (Lnet/kyori/adventure/text/Component;)V 2
L295:   aload 7
L297:   invokevirtual Method java/lang/String isEmpty ()Z
L300:   ifeq L337
L303:   aload_0
L304:   invokevirtual Method com/season/abilities/clazz/GuideCommand topics ()Ljava/util/List;
L307:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L312:   ifne L337
L315:   aload_1
L316:   aload 5
L318:   ldc "topics-line"
L320:   ldc "&8Topics: &f{topics} &8(/guide <topic>)"
L322:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L327:   aload 10
L329:   invokestatic Method com/season/abilities/util/Text chat (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
L332:   invokeinterface InterfaceMethod org/bukkit/command/CommandSender sendMessage (Lnet/kyori/adventure/text/Component;)V 2

        .stack append Object java/util/Map Object net/kyori/adventure/text/Component
L337:   iconst_1
L338:   ireturn
L339:   
        .linenumbertable
            L0 44
            L6 45
            L19 46
            L42 49
            L50 50
            L63 51
            L70 53
            L86 54
            L91 55
            L109 56
            L124 57
            L130 56
            L133 55
            L141 58
            L143 60
            L156 61
            L169 62
            L195 64
            L224 65
            L230 64
            L235 66
            L253 67
            L267 68
            L287 69
            L295 70
            L315 71
            L337 73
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

.method public onTabComplete : (Lorg/bukkit/command/CommandSender;Lorg/bukkit/command/Command;Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .code stack 2 locals 6
L0:     aload 4
L2:     arraylength
L3:     iconst_1
L4:     if_icmpne L46
L7:     aload 4
L9:     iconst_0
L10:    aaload
L11:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L14:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L17:    astore 5
L19:    aload_0
L20:    invokevirtual Method com/season/abilities/clazz/GuideCommand topics ()Ljava/util/List;
L23:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L28:    aload 5
L30:    invokedynamic [_178]
L35:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L40:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L45:    areturn

        .stack same
L46:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L49:    areturn
L50:    
        .linenumbertable
            L0 79
            L7 80
            L19 81
            L46 83
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/command/CommandSender;Lorg/bukkit/command/Command;Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List<Ljava/lang/String;>;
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

.method private static synthetic lambda$onTabComplete$0 : (Ljava/lang/String;Ljava/lang/String;)Z
    .code stack 2 locals 2
L0:     aload_1
L1:     aload_0
L2:     invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L5:     ireturn
L6:     
        .linenumbertable
            L0 81
        .end linenumbertable
    .end code
.end method
.sourcefile "GuideCommand.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_84] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "topics.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_132] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001\u0001" : makeConcatWithConstants [_61]
.const [_178] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_221] MethodType (Ljava/lang/String;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_221] = MethodHandle invokeStatic Method com/season/abilities/clazz/GuideCommand lambda$onTabComplete$0 (Ljava/lang/String;Ljava/lang/String;)Z
.const [_61] = Utf8 (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end class
