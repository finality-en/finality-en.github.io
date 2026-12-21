.version 65 0
.class public final super com/season/abilities/hook/DiscordWebhook
.super java/lang/Object
.field private static final COLOR_CODES Ljava/util/regex/Pattern;
.field private static instance Lcom/season/abilities/hook/DiscordWebhook;
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final http Ljava/net/http/HttpClient;

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 4 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     invokestatic Method java/net/http/HttpClient newBuilder ()Ljava/net/http/HttpClient$Builder;
L8:     ldc2_w 10L
L11:    invokestatic Method java/time/Duration ofSeconds (J)Ljava/time/Duration;
L14:    invokeinterface InterfaceMethod java/net/http/HttpClient$Builder connectTimeout (Ljava/time/Duration;)Ljava/net/http/HttpClient$Builder; 2
L19:    invokeinterface InterfaceMethod java/net/http/HttpClient$Builder build ()Ljava/net/http/HttpClient; 1
L24:    putfield Field com/season/abilities/hook/DiscordWebhook http Ljava/net/http/HttpClient;
L27:    aload_0
L28:    aload_1
L29:    putfield Field com/season/abilities/hook/DiscordWebhook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L32:    aload_0
L33:    putstatic Field com/season/abilities/hook/DiscordWebhook instance Lcom/season/abilities/hook/DiscordWebhook;
L36:    return
L37:    
        .linenumbertable
            L0 27
            L4 25
            L27 28
            L32 29
            L36 30
        .end linenumbertable
    .end code
.end method

.method public static post : (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V
    .code stack 4 locals 3
L0:     getstatic Field com/season/abilities/hook/DiscordWebhook instance Lcom/season/abilities/hook/DiscordWebhook;
L3:     ifnull L15
L6:     getstatic Field com/season/abilities/hook/DiscordWebhook instance Lcom/season/abilities/hook/DiscordWebhook;
L9:     aload_0
L10:    aload_1
L11:    aload_2
L12:    invokevirtual Method com/season/abilities/hook/DiscordWebhook send (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V

        .stack same
L15:    return
L16:    
        .linenumbertable
            L0 34
            L6 35
            L15 37
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;Ljava/lang/String;)V
.end method

.method private send : (Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V
    .code stack 10 locals 12
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/DiscordWebhook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "discord"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore 4
L14:    aload 4
L16:    ifnull L32
L19:    aload 4
L21:    ldc "enabled"
L23:    iconst_1
L24:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L29:    ifne L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L32:    return

        .stack same
L33:    aload 4
L35:    ldc "webhook-url"
L37:    ldc ""
L39:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L44:    astore 5
L46:    aload 4
L48:    aload_1
L49:    invokedynamic [_79]
L54:    ldc ""
L56:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L61:    astore 6
L63:    aload 6
L65:    ifnull L76
L68:    aload 6
L70:    invokevirtual Method java/lang/String isBlank ()Z
L73:    ifeq L77

        .stack append Object java/lang/String Object java/lang/String
L76:    return

        .stack same
L77:    aload_2
L78:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L83:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L88:    astore 7

        .stack append Object java/util/Iterator
L90:    aload 7
L92:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L97:    ifeq L153
L100:   aload 7
L102:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L107:   checkcast java/util/Map$Entry
L110:   astore 8
L112:   aload 6
L114:   aload 8
L116:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L121:   checkcast java/lang/String
L124:   invokedynamic [_115]
L129:   aload 8
L131:   invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L136:   checkcast java/lang/String
L139:   invokestatic Method com/season/abilities/hook/DiscordWebhook plain (Ljava/lang/String;)Ljava/lang/String;
L142:   invokestatic Method com/season/abilities/hook/DiscordBot md (Ljava/lang/String;)Ljava/lang/String;
L145:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L148:   astore 6
L150:   goto L90

        .stack chop 1
L153:   ldc 5793266
L155:   istore 7
        .catch java/lang/NumberFormatException from L157 to L186 using L189
L157:   aload 4
L159:   aload_3
L160:   invokedynamic [_132]
L165:   ldc "5865f2"
L167:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L172:   ldc "#"
L174:   ldc ""
L176:   invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L179:   bipush 16
L181:   invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;I)I
L184:   istore 7
L186:   goto L191

        .stack full
            locals Object com/season/abilities/hook/DiscordWebhook Object java/lang/String Object java/util/Map Object java/lang/String Object org/bukkit/configuration/ConfigurationSection Object java/lang/String Object java/lang/String Integer
            stack Object java/lang/NumberFormatException
        .end stack
L189:   astore 8

        .stack same
L191:   aload 5
L193:   ifnull L204
L196:   aload 5
L198:   invokevirtual Method java/lang/String isBlank ()Z
L201:   ifeq L272

        .stack same
L204:   aload_2
L205:   ldc "uuid"
L207:   invokeinterface InterfaceMethod java/util/Map containsKey (Ljava/lang/Object;)Z 2
L212:   ifeq L234
L215:   aload_2
L216:   ldc "uuid"
L218:   invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L223:   checkcast java/lang/String
L226:   invokedynamic [_155]
L231:   goto L235

        .stack same
L234:   aconst_null

        .stack stack_1 Object java/lang/String
L235:   astore 8
L237:   aload_0
L238:   getfield Field com/season/abilities/hook/DiscordWebhook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L241:   aload 4
L243:   ldc "channel-id"
L245:   ldc ""
L247:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L252:   new com/season/abilities/hook/DiscordBot$Embed
L255:   dup
L256:   aload 6
L258:   iload 7
L260:   aconst_null
L261:   aconst_null
L262:   aload 8
L264:   aconst_null
L265:   invokespecial Method com/season/abilities/hook/DiscordBot$Embed <init> (Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
L268:   invokestatic Method com/season/abilities/hook/DiscordBot send (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;Lcom/season/abilities/hook/DiscordBot$Embed;)V
L271:   return

        .stack same
L272:   new java/lang/StringBuilder
L275:   dup
L276:   ldc "{"
L278:   invokespecial Method java/lang/StringBuilder <init> (Ljava/lang/String;)V
L281:   astore 8
L283:   aload 4
L285:   ldc "username"
L287:   ldc ""
L289:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L294:   astore 9
L296:   aload 9
L298:   ifnull L330
L301:   aload 9
L303:   invokevirtual Method java/lang/String isBlank ()Z
L306:   ifne L330
L309:   aload 8
L311:   ldc "\"username\":\""
L313:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L316:   aload 9
L318:   invokestatic Method com/season/abilities/hook/DiscordWebhook esc (Ljava/lang/String;)Ljava/lang/String;
L321:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L324:   ldc "\","
L326:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L329:   pop

        .stack append Object java/lang/StringBuilder Object java/lang/String
L330:   aload 4
L332:   ldc "avatar-url"
L334:   ldc ""
L336:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3
L341:   astore 10
L343:   aload 10
L345:   ifnull L377
L348:   aload 10
L350:   invokevirtual Method java/lang/String isBlank ()Z
L353:   ifne L377
L356:   aload 8
L358:   ldc "\"avatar_url\":\""
L360:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L363:   aload 10
L365:   invokestatic Method com/season/abilities/hook/DiscordWebhook esc (Ljava/lang/String;)Ljava/lang/String;
L368:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L371:   ldc "\","
L373:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L376:   pop

        .stack append Object java/lang/String
L377:   aload 8
L379:   ldc "\"allowed_mentions\":{\"parse\":[]},"
L381:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L384:   pop
L385:   aload 8
L387:   ldc "\"embeds\":[{\"description\":\""
L389:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L392:   aload 6
L394:   invokestatic Method com/season/abilities/hook/DiscordWebhook esc (Ljava/lang/String;)Ljava/lang/String;
L397:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L400:   ldc "\",\"color\":"
L402:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L405:   iload 7
L407:   invokevirtual Method java/lang/StringBuilder append (I)Ljava/lang/StringBuilder;
L410:   ldc "}]}"
L412:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L415:   pop
        .catch java/lang/IllegalArgumentException from L416 to L498 using L501
L416:   aload 5
L418:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L421:   invokestatic Method java/net/URI create (Ljava/lang/String;)Ljava/net/URI;
L424:   invokestatic Method java/net/http/HttpRequest newBuilder (Ljava/net/URI;)Ljava/net/http/HttpRequest$Builder;
L427:   ldc2_w 15L
L430:   invokestatic Method java/time/Duration ofSeconds (J)Ljava/time/Duration;
L433:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder timeout (Ljava/time/Duration;)Ljava/net/http/HttpRequest$Builder; 2
L438:   ldc "Content-Type"
L440:   ldc "application/json"
L442:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder header (Ljava/lang/String;Ljava/lang/String;)Ljava/net/http/HttpRequest$Builder; 3
L447:   aload 8
L449:   invokevirtual Method java/lang/StringBuilder toString ()Ljava/lang/String;
L452:   invokestatic Method java/net/http/HttpRequest$BodyPublishers ofString (Ljava/lang/String;)Ljava/net/http/HttpRequest$BodyPublisher;
L455:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder POST (Ljava/net/http/HttpRequest$BodyPublisher;)Ljava/net/http/HttpRequest$Builder; 2
L460:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder build ()Ljava/net/http/HttpRequest; 1
L465:   astore 11
L467:   aload_0
L468:   getfield Field com/season/abilities/hook/DiscordWebhook http Ljava/net/http/HttpClient;
L471:   aload 11
L473:   invokestatic Method java/net/http/HttpResponse$BodyHandlers ofString ()Ljava/net/http/HttpResponse$BodyHandler;
L476:   invokevirtual Method java/net/http/HttpClient sendAsync (Ljava/net/http/HttpRequest;Ljava/net/http/HttpResponse$BodyHandler;)Ljava/util/concurrent/CompletableFuture;
L479:   aload_0
L480:   invokedynamic [_257]
L485:   invokevirtual Method java/util/concurrent/CompletableFuture thenAccept (Ljava/util/function/Consumer;)Ljava/util/concurrent/CompletableFuture;
L488:   aload_0
L489:   invokedynamic [_267]
L494:   invokevirtual Method java/util/concurrent/CompletableFuture exceptionally (Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;
L497:   pop
L498:   goto L516

        .stack stack_1_extended Object java/lang/IllegalArgumentException
L501:   astore 11
L503:   aload_0
L504:   getfield Field com/season/abilities/hook/DiscordWebhook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L507:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L510:   ldc_w "discord.webhook-url isn't a valid URL."
L513:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L516:   return
L517:   
        .linenumbertable
            L0 40
            L14 41
            L32 42
            L33 44
            L46 45
            L63 46
            L76 47
            L77 49
            L112 50
            L150 51
            L153 52
            L157 54
            L186 57
            L189 55
            L191 59
            L204 60
            L237 61
            L271 62
            L272 64
            L283 65
            L296 66
            L309 67
            L330 69
            L343 70
            L356 71
            L377 73
            L385 74
            L416 77
            L430 78
            L442 79
            L449 80
            L460 81
            L467 82
            L494 86
            L498 92
            L501 90
            L503 91
            L516 93
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;Ljava/lang/String;)V
.end method

.method public static plain : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     ifnonnull L9
L4:     ldc ""
L6:     goto L29

        .stack same
L9:     getstatic Field com/season/abilities/hook/DiscordWebhook COLOR_CODES Ljava/util/regex/Pattern;
L12:    aload_0
L13:    invokevirtual Method java/util/regex/Pattern matcher (Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
L16:    ldc ""
L18:    invokevirtual Method java/util/regex/Matcher replaceAll (Ljava/lang/String;)Ljava/lang/String;
L21:    ldc_w "<[^>]+>"
L24:    ldc ""
L26:    invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L29:    areturn
L30:    
        .linenumbertable
            L0 97
        .end linenumbertable
    .end code
.end method

.method private static esc : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 6 locals 6
L0:     new java/lang/StringBuilder
L3:     dup
L4:     invokespecial Method java/lang/StringBuilder <init> ()V
L7:     astore_1
L8:     aload_0
L9:     invokevirtual Method java/lang/String toCharArray ()[C
L12:    astore_2
L13:    aload_2
L14:    arraylength
L15:    istore_3
L16:    iconst_0
L17:    istore 4

        .stack full
            locals Object java/lang/String Object java/lang/StringBuilder Object [C Integer Integer
            stack
        .end stack
L19:    iload 4
L21:    iload_3
L22:    if_icmpge L177
L25:    aload_2
L26:    iload 4
L28:    caload
L29:    istore 5
L31:    iload 5
L33:    lookupswitch
            9 : L120
            10 : L106
            13 : L117
            34 : L84
            92 : L95
            default : L131

        .stack append Integer
L84:    aload_1
L85:    ldc_w "\\\""
L88:    invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L91:    pop
L92:    goto L171

        .stack same
L95:    aload_1
L96:    ldc_w "\\\\"
L99:    invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L102:   pop
L103:   goto L171

        .stack same
L106:   aload_1
L107:   ldc_w "\\n"
L110:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L113:   pop
L114:   goto L171

        .stack same
L117:   goto L171

        .stack same
L120:   aload_1
L121:   ldc_w "\\t"
L124:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L127:   pop
L128:   goto L171

        .stack same
L131:   iload 5
L133:   bipush 32
L135:   if_icmpge L164
L138:   aload_1
L139:   ldc_w "\\u%04x"
L142:   iconst_1
L143:   anewarray java/lang/Object
L146:   dup
L147:   iconst_0
L148:   iload 5
L150:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L153:   aastore
L154:   invokestatic Method java/lang/String format (Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
L157:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L160:   pop
L161:   goto L171

        .stack same
L164:   aload_1
L165:   iload 5
L167:   invokevirtual Method java/lang/StringBuilder append (C)Ljava/lang/StringBuilder;
L170:   pop

        .stack chop 1
L171:   iinc 4 1
L174:   goto L19

        .stack chop 3
L177:   aload_1
L178:   invokevirtual Method java/lang/StringBuilder toString ()Ljava/lang/String;
L181:   areturn
L182:   
        .linenumbertable
            L0 101
            L8 102
            L31 103
            L84 104
            L95 105
            L106 106
            L117 107
            L120 108
            L131 110
            L138 111
            L164 113
            L171 102
            L177 118
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$send$1 : (Ljava/lang/Throwable;)Ljava/lang/Void;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/hook/DiscordWebhook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L7:     aload_1
L8:     invokevirtual Method java/lang/Throwable getMessage ()Ljava/lang/String;
L11:    invokedynamic [_338]
L16:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V
L19:    aconst_null
L20:    areturn
L21:    
        .linenumbertable
            L0 87
            L19 88
        .end linenumbertable
    .end code
.end method

.method private synthetic lambda$send$0 : (Ljava/net/http/HttpResponse;)V
    .code stack 3 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod java/net/http/HttpResponse statusCode ()I 1
L6:     sipush 300
L9:     if_icmplt L42
L12:    aload_0
L13:    getfield Field com/season/abilities/hook/DiscordWebhook plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L16:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L19:    aload_1
L20:    invokeinterface InterfaceMethod java/net/http/HttpResponse statusCode ()I 1
L25:    aload_1
L26:    invokeinterface InterfaceMethod java/net/http/HttpResponse body ()Ljava/lang/Object; 1
L31:    checkcast java/lang/String
L34:    invokedynamic [_348]
L39:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L42:    return
L43:    
        .linenumbertable
            L0 83
            L12 84
            L42 86
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 1 locals 0
L0:     ldc_w "(?i)[&\u00A7](#[0-9a-f]{6}|x([&\u00A7][0-9a-f]){6}|[0-9a-fk-or])"
L3:     invokestatic Method java/util/regex/Pattern compile (Ljava/lang/String;)Ljava/util/regex/Pattern;
L6:     putstatic Field com/season/abilities/hook/DiscordWebhook COLOR_CODES Ljava/util/regex/Pattern;
L9:     return
L10:    
        .linenumbertable
            L0 21
        .end linenumbertable
    .end code
.end method
.sourcefile "DiscordWebhook.java"
.bootstrapmethods
.innerclasses
    java/net/http/HttpClient$Builder java/net/http/HttpClient Builder public static interface abstract
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    com/season/abilities/hook/DiscordBot$Embed com/season/abilities/hook/DiscordBot Embed public static final
    java/net/http/HttpRequest$Builder java/net/http/HttpRequest Builder public static interface abstract
    java/net/http/HttpRequest$BodyPublishers java/net/http/HttpRequest BodyPublishers public static
    java/net/http/HttpRequest$BodyPublisher java/net/http/HttpRequest BodyPublisher public static interface abstract
    java/net/http/HttpResponse$BodyHandlers java/net/http/HttpResponse BodyHandlers public static
    java/net/http/HttpResponse$BodyHandler java/net/http/HttpResponse BodyHandler public static interface abstract
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_79] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "messages.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_115] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "{\u0001}" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_132] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "colors.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_155] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "https://mc-heads.net/avatar/\u0001/64" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_257] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_384] MethodType (Ljava/net/http/HttpResponse;)V : accept (Lcom/season/abilities/hook/DiscordWebhook;)Ljava/util/function/Consumer;
.const [_267] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_389] MethodType (Ljava/lang/Throwable;)Ljava/lang/Void; : apply (Lcom/season/abilities/hook/DiscordWebhook;)Ljava/util/function/Function;
.const [_338] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Couldn't post to Discord: \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_348] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Discord webhook returned \u0001: \u0001" : makeConcatWithConstants (ILjava/lang/String;)Ljava/lang/String;
.const [_384] = MethodHandle invokeVirtual Method com/season/abilities/hook/DiscordWebhook lambda$send$0 (Ljava/net/http/HttpResponse;)V
.const [_389] = MethodHandle invokeVirtual Method com/season/abilities/hook/DiscordWebhook lambda$send$1 (Ljava/lang/Throwable;)Ljava/lang/Void;
.end class
