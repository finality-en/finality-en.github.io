.version 65 0
.class public final super com/season/abilities/util/Text
.super java/lang/Object
.field private static final MM Lnet/kyori/adventure/text/minimessage/MiniMessage;
.field private static final HEX Ljava/util/regex/Pattern;
.field private static final LEGACY Ljava/util/regex/Pattern;

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 18
            L4 19
        .end linenumbertable
    .end code
.end method

.method public static legacyToMini : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 4 locals 6
L0:     aload_0
L1:     ifnonnull L6
L4:     aconst_null
L5:     areturn

        .stack same
L6:     aload_0
L7:     sipush 167
L10:    bipush 38
L12:    invokevirtual Method java/lang/String replace (CC)Ljava/lang/String;
L15:    astore_0
L16:    aload_0
L17:    ldc "&[xX]&([0-9a-fA-F])&([0-9a-fA-F])&([0-9a-fA-F])&([0-9a-fA-F])&([0-9a-fA-F])&([0-9a-fA-F])"
L19:    ldc "&#$1$2$3$4$5$6"
L21:    invokevirtual Method java/lang/String replaceAll (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
L24:    astore_0
L25:    aload_0
L26:    bipush 38
L28:    invokevirtual Method java/lang/String indexOf (I)I
L31:    ifge L36
L34:    aload_0
L35:    areturn

        .stack same
L36:    getstatic Field com/season/abilities/util/Text HEX Ljava/util/regex/Pattern;
L39:    aload_0
L40:    invokevirtual Method java/util/regex/Pattern matcher (Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
L43:    astore_1
L44:    new java/lang/StringBuilder
L47:    dup
L48:    invokespecial Method java/lang/StringBuilder <init> ()V
L51:    astore_2

        .stack append Object java/util/regex/Matcher Object java/lang/StringBuilder
L52:    aload_1
L53:    invokevirtual Method java/util/regex/Matcher find ()Z
L56:    ifeq L81
L59:    aload_1
L60:    aload_2
L61:    aload_1
L62:    iconst_1
L63:    invokevirtual Method java/util/regex/Matcher group (I)Ljava/lang/String;
L66:    invokedynamic [_50]
L71:    invokestatic Method java/util/regex/Matcher quoteReplacement (Ljava/lang/String;)Ljava/lang/String;
L74:    invokevirtual Method java/util/regex/Matcher appendReplacement (Ljava/lang/StringBuilder;Ljava/lang/String;)Ljava/util/regex/Matcher;
L77:    pop
L78:    goto L52

        .stack same
L81:    aload_1
L82:    aload_2
L83:    invokevirtual Method java/util/regex/Matcher appendTail (Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
L86:    pop
L87:    getstatic Field com/season/abilities/util/Text LEGACY Ljava/util/regex/Pattern;
L90:    aload_2
L91:    invokevirtual Method java/lang/StringBuilder toString ()Ljava/lang/String;
L94:    invokevirtual Method java/util/regex/Pattern matcher (Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
L97:    astore_3
L98:    new java/lang/StringBuilder
L101:   dup
L102:   invokespecial Method java/lang/StringBuilder <init> ()V
L105:   astore 4

        .stack append Object java/util/regex/Matcher Object java/lang/StringBuilder
L107:   aload_3
L108:   invokevirtual Method java/util/regex/Matcher find ()Z
L111:   ifeq L520
L114:   aload_3
L115:   iconst_1
L116:   invokevirtual Method java/util/regex/Matcher group (I)Ljava/lang/String;
L119:   iconst_0
L120:   invokevirtual Method java/lang/String charAt (I)C
L123:   invokestatic Method java/lang/Character toLowerCase (C)C
L126:   tableswitch 48
            L396
            L401
            L406
            L411
            L416
            L421
            L426
            L431
            L436
            L441
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L501
            L446
            L451
            L456
            L461
            L466
            L471
            L501
            L501
            L501
            L501
            L476
            L481
            L486
            L491
            L496
            default : L501

        .stack same_extended
L396:   ldc "<reset><black>"
L398:   goto L503

        .stack same
L401:   ldc "<reset><dark_blue>"
L403:   goto L503

        .stack same
L406:   ldc "<reset><dark_green>"
L408:   goto L503

        .stack same
L411:   ldc "<reset><dark_aqua>"
L413:   goto L503

        .stack same
L416:   ldc "<reset><dark_red>"
L418:   goto L503

        .stack same
L421:   ldc "<reset><dark_purple>"
L423:   goto L503

        .stack same
L426:   ldc "<reset><gold>"
L428:   goto L503

        .stack same
L431:   ldc "<reset><gray>"
L433:   goto L503

        .stack same
L436:   ldc "<reset><dark_gray>"
L438:   goto L503

        .stack same
L441:   ldc "<reset><blue>"
L443:   goto L503

        .stack same
L446:   ldc "<reset><green>"
L448:   goto L503

        .stack same
L451:   ldc "<reset><aqua>"
L453:   goto L503

        .stack same
L456:   ldc "<reset><red>"
L458:   goto L503

        .stack same
L461:   ldc "<reset><light_purple>"
L463:   goto L503

        .stack same
L466:   ldc "<reset><yellow>"
L468:   goto L503

        .stack same
L471:   ldc "<reset><white>"
L473:   goto L503

        .stack same
L476:   ldc "<obfuscated>"
L478:   goto L503

        .stack same
L481:   ldc "<bold>"
L483:   goto L503

        .stack same
L486:   ldc "<strikethrough>"
L488:   goto L503

        .stack same
L491:   ldc "<underlined>"
L493:   goto L503

        .stack same
L496:   ldc "<italic>"
L498:   goto L503

        .stack same
L501:   ldc "<reset>"

        .stack stack_1 Object java/lang/String
L503:   astore 5
L505:   aload_3
L506:   aload 4
L508:   aload 5
L510:   invokestatic Method java/util/regex/Matcher quoteReplacement (Ljava/lang/String;)Ljava/lang/String;
L513:   invokevirtual Method java/util/regex/Matcher appendReplacement (Ljava/lang/StringBuilder;Ljava/lang/String;)Ljava/util/regex/Matcher;
L516:   pop
L517:   goto L107

        .stack same
L520:   aload_3
L521:   aload 4
L523:   invokevirtual Method java/util/regex/Matcher appendTail (Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
L526:   pop
L527:   aload 4
L529:   invokevirtual Method java/lang/StringBuilder toString ()Ljava/lang/String;
L532:   areturn
L533:   
        .linenumbertable
            L0 27
            L4 28
            L6 31
            L16 32
            L25 34
            L34 35
            L36 37
            L44 38
            L52 39
            L59 40
            L81 42
            L87 43
            L98 44
            L107 45
            L114 46
            L396 47
            L401 48
            L406 49
            L411 50
            L416 51
            L421 52
            L426 53
            L431 54
            L436 55
            L441 56
            L446 57
            L451 58
            L456 59
            L461 60
            L466 61
            L471 62
            L476 63
            L481 64
            L486 65
            L491 66
            L496 67
            L501 68
            L505 70
            L517 71
            L520 72
            L527 73
        .end linenumbertable
    .end code
.end method

.method public static apply : (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .code stack 3 locals 5
L0:     aload_0
L1:     ifnonnull L7
L4:     ldc ""
L6:     areturn

        .stack same
L7:     aload_0
L8:     astore_2
L9:     aload_1
L10:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L15:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L20:    astore_3

        .stack append Object java/lang/String Object java/util/Iterator
L21:    aload_3
L22:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L27:    ifeq L89
L30:    aload_3
L31:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L36:    checkcast java/util/Map$Entry
L39:    astore 4
L41:    aload_2
L42:    aload 4
L44:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L49:    checkcast java/lang/String
L52:    invokedynamic [_154]
L57:    aload 4
L59:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L64:    ifnonnull L72
L67:    ldc ""
L69:    goto L82

        .stack full
            locals Object java/lang/String Object java/util/Map Object java/lang/String Object java/util/Iterator Object java/util/Map$Entry
            stack Object java/lang/String Object java/lang/String
        .end stack
L72:    aload 4
L74:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L79:    checkcast java/lang/CharSequence

        .stack full
            locals Object java/lang/String Object java/util/Map Object java/lang/String Object java/util/Iterator Object java/util/Map$Entry
            stack Object java/lang/String Object java/lang/String Object java/lang/CharSequence
        .end stack
L82:    invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L85:    astore_2
L86:    goto L21

        .stack chop 2
L89:    aload_2
L90:    areturn
L91:    
        .linenumbertable
            L0 77
            L4 78
            L7 80
            L9 81
            L41 82
            L86 83
            L89 84
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Ljava/lang/String;
.end method

.method public static chat : (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
    .code stack 3 locals 2
L0:     getstatic Field com/season/abilities/util/Text MM Lnet/kyori/adventure/text/minimessage/MiniMessage;
L3:     aload_0
L4:     aload_1
L5:     invokestatic Method com/season/abilities/util/Text apply (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L8:     invokestatic Method com/season/abilities/util/Text legacyToMini (Ljava/lang/String;)Ljava/lang/String;
L11:    invokeinterface InterfaceMethod net/kyori/adventure/text/minimessage/MiniMessage deserialize (Ljava/lang/Object;)Lnet/kyori/adventure/text/Component; 2
L16:    areturn
L17:    
        .linenumbertable
            L0 89
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Lnet/kyori/adventure/text/Component;
.end method

.method public static item : (Ljava/lang/String;Ljava/util/Map;)Lnet/kyori/adventure/text/Component;
    .code stack 3 locals 2
L0:     getstatic Field com/season/abilities/util/Text MM Lnet/kyori/adventure/text/minimessage/MiniMessage;
L3:     aload_0
L4:     aload_1
L5:     invokestatic Method com/season/abilities/util/Text apply (Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
L8:     invokestatic Method com/season/abilities/util/Text legacyToMini (Ljava/lang/String;)Ljava/lang/String;
L11:    invokeinterface InterfaceMethod net/kyori/adventure/text/minimessage/MiniMessage deserialize (Ljava/lang/Object;)Lnet/kyori/adventure/text/Component; 2
L16:    getstatic Field net/kyori/adventure/text/format/TextDecoration ITALIC Lnet/kyori/adventure/text/format/TextDecoration;
L19:    getstatic Field net/kyori/adventure/text/format/TextDecoration$State FALSE Lnet/kyori/adventure/text/format/TextDecoration$State;
L22:    invokeinterface InterfaceMethod net/kyori/adventure/text/Component decorationIfAbsent (Lnet/kyori/adventure/text/format/TextDecoration;Lnet/kyori/adventure/text/format/TextDecoration$State;)Lnet/kyori/adventure/text/Component; 3
L27:    areturn
L28:    
        .linenumbertable
            L0 94
            L22 95
            L27 94
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Lnet/kyori/adventure/text/Component;
.end method

.method public static roman : (I)Ljava/lang/String;
    .code stack 1 locals 1
L0:     iload_0
L1:     tableswitch 1
            L56
            L61
            L66
            L71
            L76
            L81
            L86
            L91
            L96
            L101
            default : L106

        .stack same
L56:    ldc "I"
L58:    goto L110

        .stack same
L61:    ldc "II"
L63:    goto L110

        .stack same
L66:    ldc "III"
L68:    goto L110

        .stack same
L71:    ldc "IV"
L73:    goto L110

        .stack same
L76:    ldc "V"
L78:    goto L110

        .stack same
L81:    ldc "VI"
L83:    goto L110

        .stack same
L86:    ldc "VII"
L88:    goto L110

        .stack same
L91:    ldc "VIII"
L93:    goto L110

        .stack same
L96:    ldc "IX"
L98:    goto L110

        .stack same
L101:   ldc "X"
L103:   goto L110

        .stack same
L106:   iload_0
L107:   invokestatic Method java/lang/String valueOf (I)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L110:   areturn
L111:   
        .linenumbertable
            L0 99
            L56 100
            L61 101
            L66 102
            L71 103
            L76 104
            L81 105
            L86 106
            L91 107
            L96 108
            L101 109
            L106 110
            L110 99
        .end linenumbertable
    .end code
.end method

.method public static titleCase : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 3 locals 6
L0:     new java/lang/StringBuilder
L3:     dup
L4:     invokespecial Method java/lang/StringBuilder <init> ()V
L7:     astore_1
L8:     aload_0
L9:     bipush 45
L11:    bipush 95
L13:    invokevirtual Method java/lang/String replace (CC)Ljava/lang/String;
L16:    ldc "_"
L18:    invokevirtual Method java/lang/String split (Ljava/lang/String;)[Ljava/lang/String;
L21:    astore_2
L22:    aload_2
L23:    arraylength
L24:    istore_3
L25:    iconst_0
L26:    istore 4

        .stack full
            locals Object java/lang/String Object java/lang/StringBuilder Object [Ljava/lang/String; Integer Integer
            stack
        .end stack
L28:    iload 4
L30:    iload_3
L31:    if_icmpge L97
L34:    aload_2
L35:    iload 4
L37:    aaload
L38:    astore 5
L40:    aload 5
L42:    invokevirtual Method java/lang/String isEmpty ()Z
L45:    ifeq L51
L48:    goto L91

        .stack append Object java/lang/String
L51:    aload_1
L52:    invokevirtual Method java/lang/StringBuilder isEmpty ()Z
L55:    ifne L65
L58:    aload_1
L59:    bipush 32
L61:    invokevirtual Method java/lang/StringBuilder append (C)Ljava/lang/StringBuilder;
L64:    pop

        .stack same
L65:    aload_1
L66:    aload 5
L68:    iconst_0
L69:    invokevirtual Method java/lang/String charAt (I)C
L72:    invokestatic Method java/lang/Character toUpperCase (C)C
L75:    invokevirtual Method java/lang/StringBuilder append (C)Ljava/lang/StringBuilder;
L78:    aload 5
L80:    iconst_1
L81:    invokevirtual Method java/lang/String substring (I)Ljava/lang/String;
L84:    invokevirtual Method java/lang/String toLowerCase ()Ljava/lang/String;
L87:    invokevirtual Method java/lang/StringBuilder append (Ljava/lang/String;)Ljava/lang/StringBuilder;
L90:    pop

        .stack chop 1
L91:    iinc 4 1
L94:    goto L28

        .stack chop 3
L97:    aload_1
L98:    invokevirtual Method java/lang/StringBuilder toString ()Ljava/lang/String;
L101:   areturn
L102:   
        .linenumbertable
            L0 116
            L8 117
            L40 118
            L48 119
            L51 121
            L58 122
            L65 124
            L91 117
            L97 126
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 1 locals 0
L0:     invokestatic InterfaceMethod net/kyori/adventure/text/minimessage/MiniMessage miniMessage ()Lnet/kyori/adventure/text/minimessage/MiniMessage;
L3:     putstatic Field com/season/abilities/util/Text MM Lnet/kyori/adventure/text/minimessage/MiniMessage;
L6:     ldc "&#([0-9a-fA-F]{6})"
L8:     invokestatic Method java/util/regex/Pattern compile (Ljava/lang/String;)Ljava/util/regex/Pattern;
L11:    putstatic Field com/season/abilities/util/Text HEX Ljava/util/regex/Pattern;
L14:    ldc_w "&([0-9a-fA-Fk-oK-OrR])"
L17:    invokestatic Method java/util/regex/Pattern compile (Ljava/lang/String;)Ljava/util/regex/Pattern;
L20:    putstatic Field com/season/abilities/util/Text LEGACY Ljava/util/regex/Pattern;
L23:    return
L24:    
        .linenumbertable
            L0 14
            L6 15
            L14 16
        .end linenumbertable
    .end code
.end method
.sourcefile "Text.java"
.bootstrapmethods
.innerclasses
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    net/kyori/adventure/text/format/TextDecoration$State net/kyori/adventure/text/format/TextDecoration State public static final enum
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_50] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<reset><#\u0001>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_154] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "{\u0001}" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.end class
