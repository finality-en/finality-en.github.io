.version 65 0
.class public final super com/season/abilities/hook/DiscordBot
.super java/lang/Object
.field private static final HTTP Ljava/net/http/HttpClient;

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 21
            L4 22
        .end linenumbertable
    .end code
.end method

.method public static send : (Lorg/bukkit/plugin/Plugin;Ljava/lang/String;Lcom/season/abilities/hook/DiscordBot$Embed;)V
    .code stack 4 locals 9
L0:     new java/io/File
L3:     dup
L4:     aload_0
L5:     invokeinterface InterfaceMethod org/bukkit/plugin/Plugin getDataFolder ()Ljava/io/File; 1
L10:    invokevirtual Method java/io/File getParentFile ()Ljava/io/File;
L13:    ldc "DiscordSRV/config.yml"
L15:    invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L18:    astore_3
L19:    aload_3
L20:    invokevirtual Method java/io/File isFile ()Z
L23:    ifne L27
L26:    return

        .stack append Object java/io/File
L27:    aload_3
L28:    invokestatic Method org/bukkit/configuration/file/YamlConfiguration loadConfiguration (Ljava/io/File;)Lorg/bukkit/configuration/file/YamlConfiguration;
L31:    astore 4
L33:    aload 4
L35:    ldc "BotToken"
L37:    ldc ""
L39:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L42:    astore 5
L44:    aload_1
L45:    ifnull L55
L48:    aload_1
L49:    invokevirtual Method java/lang/String isBlank ()Z
L52:    ifeq L67

        .stack append Object org/bukkit/configuration/file/YamlConfiguration Object java/lang/String
L55:    aload 4
L57:    ldc "Channels.global"
L59:    ldc ""
L61:    invokevirtual Method org/bukkit/configuration/file/YamlConfiguration getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L64:    goto L71

        .stack same
L67:    aload_1
L68:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L71:    astore 6
L73:    aload 5
L75:    ifnull L109
L78:    aload 5
L80:    invokevirtual Method java/lang/String isBlank ()Z
L83:    ifne L109
L86:    aload 5
L88:    ldc "BOTTOKEN"
L90:    invokevirtual Method java/lang/String contains (Ljava/lang/CharSequence;)Z
L93:    ifne L109
L96:    aload 6
L98:    ifnull L109
L101:   aload 6
L103:   invokevirtual Method java/lang/String isBlank ()Z
L106:   ifeq L110

        .stack append Object java/lang/String
L109:   return

        .stack same
L110:   new java/lang/StringBuilder
L113:   dup
L114:   ldc "{\"allowed_mentions\":{\"parse\":[]},\"embeds\":[{"
L116:   invokespecial Method java/lang/StringBuilder <init> (Ljava/lang/String;)V
L119:   astore 7
L121:   aload 7
L123:   ldc "\"color\":"
L125:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L128:   aload_2
L129:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed color ()I
L132:   invokevirtual Method java/lang/StringBuilder append (I)Ljava/lang/StringBuilder;
L135:   pop
L136:   aload_2
L137:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed description ()Ljava/lang/String;
L140:   ifnull L176
L143:   aload_2
L144:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed description ()Ljava/lang/String;
L147:   invokevirtual Method java/lang/String isBlank ()Z
L150:   ifne L176
L153:   aload 7
L155:   ldc ",\"description\":\""
L157:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L160:   aload_2
L161:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed description ()Ljava/lang/String;
L164:   invokestatic Method com/season/abilities/hook/DiscordBot esc (Ljava/lang/String;)Ljava/lang/String;
L167:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L170:   bipush 34
L172:   invokevirtual Method java/lang/StringBuilder append (C)Ljava/lang/StringBuilder;
L175:   pop

        .stack append Object java/lang/StringBuilder
L176:   aload_2
L177:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed author ()Ljava/lang/String;
L180:   ifnull L264
L183:   aload_2
L184:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed author ()Ljava/lang/String;
L187:   invokevirtual Method java/lang/String isBlank ()Z
L190:   ifne L264
L193:   aload 7
L195:   ldc ",\"author\":{\"name\":\""
L197:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L200:   aload_2
L201:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed author ()Ljava/lang/String;
L204:   invokestatic Method com/season/abilities/hook/DiscordBot esc (Ljava/lang/String;)Ljava/lang/String;
L207:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L210:   bipush 34
L212:   invokevirtual Method java/lang/StringBuilder append (C)Ljava/lang/StringBuilder;
L215:   pop
L216:   aload_2
L217:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed authorIcon ()Ljava/lang/String;
L220:   ifnull L256
L223:   aload_2
L224:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed authorIcon ()Ljava/lang/String;
L227:   invokevirtual Method java/lang/String isBlank ()Z
L230:   ifne L256
L233:   aload 7
L235:   ldc ",\"icon_url\":\""
L237:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L240:   aload_2
L241:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed authorIcon ()Ljava/lang/String;
L244:   invokestatic Method com/season/abilities/hook/DiscordBot esc (Ljava/lang/String;)Ljava/lang/String;
L247:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L250:   bipush 34
L252:   invokevirtual Method java/lang/StringBuilder append (C)Ljava/lang/StringBuilder;
L255:   pop

        .stack same_extended
L256:   aload 7
L258:   bipush 125
L260:   invokevirtual Method java/lang/StringBuilder append (C)Ljava/lang/StringBuilder;
L263:   pop

        .stack same
L264:   aload_2
L265:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed thumbnail ()Ljava/lang/String;
L268:   ifnull L304
L271:   aload_2
L272:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed thumbnail ()Ljava/lang/String;
L275:   invokevirtual Method java/lang/String isBlank ()Z
L278:   ifne L304
L281:   aload 7
L283:   ldc ",\"thumbnail\":{\"url\":\""
L285:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L288:   aload_2
L289:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed thumbnail ()Ljava/lang/String;
L292:   invokestatic Method com/season/abilities/hook/DiscordBot esc (Ljava/lang/String;)Ljava/lang/String;
L295:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L298:   ldc "\"}"
L300:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L303:   pop

        .stack same
L304:   aload_2
L305:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed footer ()Ljava/lang/String;
L308:   ifnull L344
L311:   aload_2
L312:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed footer ()Ljava/lang/String;
L315:   invokevirtual Method java/lang/String isBlank ()Z
L318:   ifne L344
L321:   aload 7
L323:   ldc ",\"footer\":{\"text\":\""
L325:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L328:   aload_2
L329:   invokevirtual Method com/season/abilities/hook/DiscordBot$Embed footer ()Ljava/lang/String;
L332:   invokestatic Method com/season/abilities/hook/DiscordBot esc (Ljava/lang/String;)Ljava/lang/String;
L335:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L338:   ldc "\"}"
L340:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L343:   pop

        .stack same
L344:   aload 7
L346:   ldc "}]}"
L348:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L351:   pop
        .catch java/lang/IllegalArgumentException from L352 to L461 using L464
L352:   aload 6
L354:   invokedynamic [_118]
L359:   invokestatic Method java/net/URI create (Ljava/lang/String;)Ljava/net/URI;
L362:   invokestatic Method java/net/http/HttpRequest newBuilder (Ljava/net/URI;)Ljava/net/http/HttpRequest$Builder;
L365:   ldc2_w 15L
L368:   invokestatic Method java/time/Duration ofSeconds (J)Ljava/time/Duration;
L371:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder timeout (Ljava/time/Duration;)Ljava/net/http/HttpRequest$Builder; 2
L376:   ldc "Content-Type"
L378:   ldc "application/json"
L380:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder header (Ljava/lang/String;Ljava/lang/String;)Ljava/net/http/HttpRequest$Builder; 3
L385:   ldc "Authorization"
L387:   aload 5
L389:   invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L392:   invokedynamic [_157]
L397:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder header (Ljava/lang/String;Ljava/lang/String;)Ljava/net/http/HttpRequest$Builder; 3
L402:   ldc "User-Agent"
L404:   ldc "DiscordBot (finality, 1.0)"
L406:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder header (Ljava/lang/String;Ljava/lang/String;)Ljava/net/http/HttpRequest$Builder; 3
L411:   aload 7
L413:   invokevirtual Method java/lang/StringBuilder toString ()Ljava/lang/String;
L416:   invokestatic Method java/net/http/HttpRequest$BodyPublishers ofString (Ljava/lang/String;)Ljava/net/http/HttpRequest$BodyPublisher;
L419:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder POST (Ljava/net/http/HttpRequest$BodyPublisher;)Ljava/net/http/HttpRequest$Builder; 2
L424:   invokeinterface InterfaceMethod java/net/http/HttpRequest$Builder build ()Ljava/net/http/HttpRequest; 1
L429:   astore 8
L431:   getstatic Field com/season/abilities/hook/DiscordBot HTTP Ljava/net/http/HttpClient;
L434:   aload 8
L436:   invokestatic Method java/net/http/HttpResponse$BodyHandlers ofString ()Ljava/net/http/HttpResponse$BodyHandler;
L439:   invokevirtual Method java/net/http/HttpClient sendAsync (Ljava/net/http/HttpRequest;Ljava/net/http/HttpResponse$BodyHandler;)Ljava/util/concurrent/CompletableFuture;
L442:   aload_0
L443:   invokedynamic [_194]
L448:   invokevirtual Method java/util/concurrent/CompletableFuture thenAccept (Ljava/util/function/Consumer;)Ljava/util/concurrent/CompletableFuture;
L451:   aload_0
L452:   invokedynamic [_204]
L457:   invokevirtual Method java/util/concurrent/CompletableFuture exceptionally (Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;
L460:   pop
L461:   goto L482

        .stack stack_1_extended Object java/lang/IllegalArgumentException
L464:   astore 8
L466:   aload_0
L467:   invokeinterface InterfaceMethod org/bukkit/plugin/Plugin getLogger ()Ljava/util/logging/Logger; 1
L472:   aload 6
L474:   invokedynamic [_218]
L479:   invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L482:   return
L483:   
        .linenumbertable
            L0 30
            L19 31
            L26 32
            L27 34
            L33 35
            L44 36
            L73 37
            L109 38
            L110 40
            L121 41
            L136 42
            L153 43
            L176 45
            L193 46
            L216 47
            L233 48
            L256 50
            L264 52
            L281 53
            L304 55
            L321 56
            L344 58
            L352 60
            L368 61
            L380 62
            L389 63
            L406 64
            L413 65
            L424 66
            L431 67
            L457 71
            L461 77
            L464 75
            L466 76
            L482 78
        .end linenumbertable
    .end code
.end method

.method public static md : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     ifnonnull L9
L4:     ldc ""
L6:     goto L17

        .stack same
L9:     aload_0
L10:    ldc "([*_~`|>\\\\])"
L12:    ldc "\\\\$1"
L14:    invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L17:    areturn
L18:    
        .linenumbertable
            L0 82
        .end linenumbertable
    .end code
.end method

.method public static plain : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     ifnonnull L9
L4:     ldc ""
L6:     goto L24

        .stack same
L9:     aload_0
L10:    ldc "(?i)[&\u00A7](#[0-9a-f]{6}|x([&\u00A7][0-9a-f]){6}|[0-9a-fk-or])"
L12:    ldc ""
L14:    invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L17:    ldc "<[^>]+>"
L19:    ldc ""
L21:    invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L24:    areturn
L25:    
        .linenumbertable
            L0 87
        .end linenumbertable
    .end code
.end method

.method public static color : (Ljava/lang/String;I)I
    .code stack 3 locals 3
        .catch java/lang/Exception from L0 to L16 using L17
L0:     aload_0
L1:     ldc "#"
L3:     ldc ""
L5:     invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L8:     invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L11:    bipush 16
L13:    invokestatic Method java/lang/Integer parseInt (Ljava/lang/String;I)I
L16:    ireturn

        .stack stack_1 Object java/lang/Exception
L17:    astore_2
L18:    iload_1
L19:    ireturn
L20:    
        .linenumbertable
            L0 92
            L17 93
            L18 94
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
L22:    if_icmpge L176
L25:    aload_2
L26:    iload 4
L28:    caload
L29:    istore 5
L31:    iload 5
L33:    lookupswitch
            9 : L119
            10 : L105
            13 : L116
            34 : L84
            92 : L94
            default : L130

        .stack append Integer
L84:    aload_1
L85:    ldc "\\\""
L87:    invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L90:    pop
L91:    goto L170

        .stack same
L94:    aload_1
L95:    ldc_w "\\\\"
L98:    invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L101:   pop
L102:   goto L170

        .stack same
L105:   aload_1
L106:   ldc_w "\\n"
L109:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L112:   pop
L113:   goto L170

        .stack same
L116:   goto L170

        .stack same
L119:   aload_1
L120:   ldc_w "\\t"
L123:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L126:   pop
L127:   goto L170

        .stack same
L130:   iload 5
L132:   bipush 32
L134:   if_icmpge L163
L137:   aload_1
L138:   ldc_w "\\u%04x"
L141:   iconst_1
L142:   anewarray java/lang/Object
L145:   dup
L146:   iconst_0
L147:   iload 5
L149:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L152:   aastore
L153:   invokestatic Method java/lang/String format (Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
L156:   invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L159:   pop
L160:   goto L170

        .stack same
L163:   aload_1
L164:   iload 5
L166:   invokevirtual Method java/lang/StringBuilder append (C)Ljava/lang/StringBuilder;
L169:   pop

        .stack chop 1
L170:   iinc 4 1
L173:   goto L19

        .stack chop 3
L176:   aload_1
L177:   invokevirtual Method java/lang/StringBuilder toString ()Ljava/lang/String;
L180:   areturn
L181:   
        .linenumbertable
            L0 99
            L8 100
            L31 101
            L84 102
            L94 103
            L105 104
            L116 105
            L119 106
            L130 108
            L137 109
            L163 111
            L170 100
            L176 116
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$send$1 : (Lorg/bukkit/plugin/Plugin;Ljava/lang/Throwable;)Ljava/lang/Void;
    .code stack 2 locals 2
L0:     aload_0
L1:     invokeinterface InterfaceMethod org/bukkit/plugin/Plugin getLogger ()Ljava/util/logging/Logger; 1
L6:     aload_1
L7:     invokevirtual Method java/lang/Throwable getMessage ()Ljava/lang/String;
L10:    invokedynamic [_277]
L15:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V
L18:    aconst_null
L19:    areturn
L20:    
        .linenumbertable
            L0 72
            L18 73
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$send$0 : (Lorg/bukkit/plugin/Plugin;Ljava/net/http/HttpResponse;)V
    .code stack 3 locals 2
L0:     aload_1
L1:     invokeinterface InterfaceMethod java/net/http/HttpResponse statusCode ()I 1
L6:     sipush 300
L9:     if_icmplt L41
L12:    aload_0
L13:    invokeinterface InterfaceMethod org/bukkit/plugin/Plugin getLogger ()Ljava/util/logging/Logger; 1
L18:    aload_1
L19:    invokeinterface InterfaceMethod java/net/http/HttpResponse statusCode ()I 1
L24:    aload_1
L25:    invokeinterface InterfaceMethod java/net/http/HttpResponse body ()Ljava/lang/Object; 1
L30:    checkcast java/lang/String
L33:    invokedynamic [_287]
L38:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L41:    return
L42:    
        .linenumbertable
            L0 68
            L12 69
            L41 71
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 3 locals 0
L0:     invokestatic Method java/net/http/HttpClient newBuilder ()Ljava/net/http/HttpClient$Builder;
L3:     ldc2_w 10L
L6:     invokestatic Method java/time/Duration ofSeconds (J)Ljava/time/Duration;
L9:     invokeinterface InterfaceMethod java/net/http/HttpClient$Builder connectTimeout (Ljava/time/Duration;)Ljava/net/http/HttpClient$Builder; 2
L14:    invokeinterface InterfaceMethod java/net/http/HttpClient$Builder build ()Ljava/net/http/HttpClient; 1
L19:    putstatic Field com/season/abilities/hook/DiscordBot HTTP Ljava/net/http/HttpClient;
L22:    return
L23:    
        .linenumbertable
            L0 19
        .end linenumbertable
    .end code
.end method
.sourcefile "DiscordBot.java"
.nestmembers com/season/abilities/hook/DiscordBot$Embed
.bootstrapmethods
.innerclasses
    com/season/abilities/hook/DiscordBot$Embed com/season/abilities/hook/DiscordBot Embed public static final
    java/net/http/HttpRequest$Builder java/net/http/HttpRequest Builder public static interface abstract
    java/net/http/HttpRequest$BodyPublishers java/net/http/HttpRequest BodyPublishers public static
    java/net/http/HttpRequest$BodyPublisher java/net/http/HttpRequest BodyPublisher public static interface abstract
    java/net/http/HttpResponse$BodyHandlers java/net/http/HttpResponse BodyHandlers public static
    java/net/http/HttpResponse$BodyHandler java/net/http/HttpResponse BodyHandler public static interface abstract
    java/net/http/HttpClient$Builder java/net/http/HttpClient Builder public static interface abstract
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_118] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "https://discord.com/api/v10/channels/\u0001/messages" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_157] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Bot \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_194] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)V [_328] MethodType (Ljava/net/http/HttpResponse;)V : accept (Lorg/bukkit/plugin/Plugin;)Ljava/util/function/Consumer;
.const [_204] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_335] MethodType (Ljava/lang/Throwable;)Ljava/lang/Void; : apply (Lorg/bukkit/plugin/Plugin;)Ljava/util/function/Function;
.const [_218] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Bad Discord channel id: \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_277] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Couldn't post to Discord: \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_287] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "Discord returned \u0001: \u0001" : makeConcatWithConstants (ILjava/lang/String;)Ljava/lang/String;
.const [_328] = MethodHandle invokeStatic Method com/season/abilities/hook/DiscordBot lambda$send$0 (Lorg/bukkit/plugin/Plugin;Ljava/net/http/HttpResponse;)V
.const [_335] = MethodHandle invokeStatic Method com/season/abilities/hook/DiscordBot lambda$send$1 (Lorg/bukkit/plugin/Plugin;Ljava/lang/Throwable;)Ljava/lang/Void;
.end class
