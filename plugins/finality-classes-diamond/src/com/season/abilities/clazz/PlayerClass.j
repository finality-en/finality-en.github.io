.version 65 0
.class public final super com/season/abilities/clazz/PlayerClass
.super java/lang/Object
.field private final id Ljava/lang/String;
.field private final name Ljava/lang/String;
.field private final color Ljava/lang/String;
.field private final aliases Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private final enabled Z
.field private final permission Ljava/lang/String;
.field private final maxPlayers I
.field private final effects Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;
.end fieldattributes
.field private final icon Lorg/bukkit/Material;
.field private final slot I
.field private final description Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private final locked Z
.field private final unlockPermission Ljava/lang/String;
.field private final unlockTask Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private special Z
.field private rarity Ljava/lang/String;
.field private upgradeEffects Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;
.end fieldattributes
.field private upgradeDescription Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Ljava/lang/String;>;
.end fieldattributes
.field private tag Ljava/lang/String;
.field private symbol Ljava/lang/String;

.method public getTag : ()Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass tag Ljava/lang/String;
L4:     ifnull L17
L7:     aload_0
L8:     getfield Field com/season/abilities/clazz/PlayerClass tag Ljava/lang/String;
L11:    invokevirtual Method java/lang/String isBlank ()Z
L14:    ifeq L32

        .stack same
L17:    aload_0
L18:    getfield Field com/season/abilities/clazz/PlayerClass name Ljava/lang/String;
L21:    iconst_0
L22:    iconst_1
L23:    invokevirtual Method java/lang/String substring (II)Ljava/lang/String;
L26:    invokevirtual Method java/lang/String toUpperCase ()Ljava/lang/String;
L29:    goto L36

        .stack same
L32:    aload_0
L33:    getfield Field com/season/abilities/clazz/PlayerClass tag Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L36:    areturn
L37:    
        .linenumbertable
            L0 59
        .end linenumbertable
    .end code
.end method

.method public getSymbol : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass symbol Ljava/lang/String;
L4:     ifnonnull L12
L7:     ldc ""
L9:     goto L16

        .stack same
L12:    aload_0
L13:    getfield Field com/season/abilities/clazz/PlayerClass symbol Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L16:    areturn
L17:    
        .linenumbertable
            L0 66
        .end linenumbertable
    .end code
.end method

.method setSymbol : (Ljava/lang/String;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     ifnonnull L10
L5:     ldc ""
L7:     goto L14

        .stack stack_1 Object com/season/abilities/clazz/PlayerClass
L10:    aload_1
L11:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/clazz/PlayerClass Object java/lang/String
            stack Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L14:    putfield Field com/season/abilities/clazz/PlayerClass symbol Ljava/lang/String;
L17:    return
L18:    
        .linenumbertable
            L0 70
            L17 71
        .end linenumbertable
    .end code
.end method

.method setTag : (Ljava/lang/String;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     ifnonnull L10
L5:     ldc ""
L7:     goto L11

        .stack stack_1 Object com/season/abilities/clazz/PlayerClass
L10:    aload_1

        .stack full
            locals Object com/season/abilities/clazz/PlayerClass Object java/lang/String
            stack Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L11:    putfield Field com/season/abilities/clazz/PlayerClass tag Ljava/lang/String;
L14:    return
L15:    
        .linenumbertable
            L0 74
            L14 75
        .end linenumbertable
    .end code
.end method

.method public isUpgradable : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass upgradeEffects Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L9:     ifne L16
L12:    iconst_1
L13:    goto L17

        .stack same
L16:    iconst_0

        .stack stack_1 Integer
L17:    ireturn
L18:    
        .linenumbertable
            L0 79
        .end linenumbertable
    .end code
.end method

.method public maxLevel : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass isUpgradable ()Z
L4:     ifeq L11
L7:     iconst_2
L8:     goto L12

        .stack same
L11:    iconst_1

        .stack stack_1 Integer
L12:    ireturn
L13:    
        .linenumbertable
            L0 83
        .end linenumbertable
    .end code
.end method

.method setUpgrade : (Ljava/util/List;Ljava/util/List;)V
    .code stack 2 locals 3
L0:     aload_0
L1:     aload_1
L2:     invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L5:     putfield Field com/season/abilities/clazz/PlayerClass upgradeEffects Ljava/util/List;
L8:     aload_0
L9:     aload_2
L10:    invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L13:    putfield Field com/season/abilities/clazz/PlayerClass upgradeDescription Ljava/util/List;
L16:    return
L17:    
        .linenumbertable
            L0 87
            L8 88
            L16 89
        .end linenumbertable
    .end code
    .signature (Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;Ljava/util/List<Ljava/lang/String;>;)V
.end method

.method public getUpgradeDescription : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass upgradeDescription Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 93
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public getUpgradeEffects : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass upgradeEffects Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 97
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;
.end method

.method public effectsAt : (I)Ljava/util/List;
    .code stack 2 locals 2
L0:     iload_1
L1:     iconst_2
L2:     if_icmplt L19
L5:     aload_0
L6:     invokevirtual Method com/season/abilities/clazz/PlayerClass isUpgradable ()Z
L9:     ifeq L19
L12:    aload_0
L13:    getfield Field com/season/abilities/clazz/PlayerClass upgradeEffects Ljava/util/List;
L16:    goto L23

        .stack same
L19:    aload_0
L20:    getfield Field com/season/abilities/clazz/PlayerClass effects Ljava/util/List;

        .stack stack_1 Object java/util/List
L23:    areturn
L24:    
        .linenumbertable
            L0 102
        .end linenumbertable
    .end code
    .signature (I)Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;
.end method

.method public hasCustom : (Ljava/lang/String;I)Z
    .code stack 2 locals 3
L0:     aload_0
L1:     iload_2
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass effectsAt (I)Ljava/util/List;
L5:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L10:    aload_1
L11:    invokedynamic [_62]
L16:    invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L21:    ireturn
L22:    
        .linenumbertable
            L0 106
        .end linenumbertable
    .end code
.end method

.method public customValue : (Ljava/lang/String;I)D
    .code stack 2 locals 3
L0:     aload_0
L1:     iload_2
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass effectsAt (I)Ljava/util/List;
L5:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L10:    aload_1
L11:    invokedynamic [_72]
L16:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L21:    invokedynamic [_77]
L26:    invokeinterface InterfaceMethod java/util/stream/Stream mapToDouble (Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream; 2
L31:    invokeinterface InterfaceMethod java/util/stream/DoubleStream sum ()D 1
L36:    dreturn
L37:    
        .linenumbertable
            L0 110
        .end linenumbertable
    .end code
.end method

.method public getEffectLabel : (I)Ljava/lang/String;
    .code stack 2 locals 3
L0:     aload_0
L1:     iload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass effectsAt (I)Ljava/util/List;
L5:     astore_2
L6:     aload_2
L7:     invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L12:    ifeq L20
L15:    ldc "None"
L17:    goto L49

        .stack append Object java/util/List
L20:    aload_2
L21:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L26:    invokedynamic [_93]
L31:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L36:    ldc ", "
L38:    invokestatic Method java/util/stream/Collectors joining (Ljava/lang/CharSequence;)Ljava/util/stream/Collector;
L41:    invokeinterface InterfaceMethod java/util/stream/Stream collect (Ljava/util/stream/Collector;)Ljava/lang/Object; 2
L46:    checkcast java/lang/String

        .stack stack_1 Object java/lang/String
L49:    areturn
L50:    
        .linenumbertable
            L0 114
            L6 115
        .end linenumbertable
    .end code
.end method

.method public <init> : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;ILjava/util/List;Lorg/bukkit/Material;ILjava/util/List;)V
    .code stack 15 locals 12
L0:     aload_0
L1:     aload_1
L2:     aload_2
L3:     aload_3
L4:     aload 4
L6:     iload 5
L8:     aload 6
L10:    iload 7
L12:    aload 8
L14:    aload 9
L16:    iload 10
L18:    aload 11
L20:    iconst_0
L21:    ldc ""
L23:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L26:    invokespecial Method com/season/abilities/clazz/PlayerClass <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;ILjava/util/List;Lorg/bukkit/Material;ILjava/util/List;ZLjava/lang/String;Ljava/util/List;)V
L29:    return
L30:    
        .linenumbertable
            L0 121
            L23 122
            L26 121
            L29 123
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;ZLjava/lang/String;ILjava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;Lorg/bukkit/Material;ILjava/util/List<Ljava/lang/String;>;)V
.end method

.method public <init> : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;ILjava/util/List;Lorg/bukkit/Material;ILjava/util/List;ZLjava/lang/String;Ljava/util/List;)V
    .code stack 3 locals 15
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     ldc "common"
L7:     putfield Field com/season/abilities/clazz/PlayerClass rarity Ljava/lang/String;
L10:    aload_0
L11:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L14:    putfield Field com/season/abilities/clazz/PlayerClass upgradeEffects Ljava/util/List;
L17:    aload_0
L18:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L21:    putfield Field com/season/abilities/clazz/PlayerClass upgradeDescription Ljava/util/List;
L24:    aload_0
L25:    ldc ""
L27:    putfield Field com/season/abilities/clazz/PlayerClass tag Ljava/lang/String;
L30:    aload_0
L31:    ldc ""
L33:    putfield Field com/season/abilities/clazz/PlayerClass symbol Ljava/lang/String;
L36:    aload_0
L37:    aload_1
L38:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L41:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L44:    putfield Field com/season/abilities/clazz/PlayerClass id Ljava/lang/String;
L47:    aload_0
L48:    aload_2
L49:    putfield Field com/season/abilities/clazz/PlayerClass name Ljava/lang/String;
L52:    aload_0
L53:    aload_3
L54:    putfield Field com/season/abilities/clazz/PlayerClass color Ljava/lang/String;
L57:    aload_0
L58:    aload 4
L60:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L65:    invokedynamic [_147]
L70:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L75:    invokeinterface InterfaceMethod java/util/stream/Stream toList ()Ljava/util/List; 1
L80:    putfield Field com/season/abilities/clazz/PlayerClass aliases Ljava/util/List;
L83:    aload_0
L84:    iload 5
L86:    putfield Field com/season/abilities/clazz/PlayerClass enabled Z
L89:    aload_0
L90:    aload 6
L92:    ifnonnull L100
L95:    ldc ""
L97:    goto L102

        .stack full
            locals Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String Object java/lang/String Object java/util/List Integer Object java/lang/String Integer Object java/util/List Object org/bukkit/Material Integer Object java/util/List Integer Object java/lang/String Object java/util/List
            stack Object com/season/abilities/clazz/PlayerClass
        .end stack
L100:   aload 6

        .stack full
            locals Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String Object java/lang/String Object java/util/List Integer Object java/lang/String Integer Object java/util/List Object org/bukkit/Material Integer Object java/util/List Integer Object java/lang/String Object java/util/List
            stack Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L102:   putfield Field com/season/abilities/clazz/PlayerClass permission Ljava/lang/String;
L105:   aload_0
L106:   iload 7
L108:   putfield Field com/season/abilities/clazz/PlayerClass maxPlayers I
L111:   aload_0
L112:   aload 8
L114:   invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L117:   putfield Field com/season/abilities/clazz/PlayerClass effects Ljava/util/List;
L120:   aload_0
L121:   aload 9
L123:   putfield Field com/season/abilities/clazz/PlayerClass icon Lorg/bukkit/Material;
L126:   aload_0
L127:   iload 10
L129:   putfield Field com/season/abilities/clazz/PlayerClass slot I
L132:   aload_0
L133:   aload 11
L135:   invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L138:   putfield Field com/season/abilities/clazz/PlayerClass description Ljava/util/List;
L141:   aload_0
L142:   iload 12
L144:   putfield Field com/season/abilities/clazz/PlayerClass locked Z
L147:   aload_0
L148:   aload 13
L150:   ifnonnull L158
L153:   ldc ""
L155:   goto L160

        .stack stack_1 Object com/season/abilities/clazz/PlayerClass
L158:   aload 13

        .stack full
            locals Object com/season/abilities/clazz/PlayerClass Object java/lang/String Object java/lang/String Object java/lang/String Object java/util/List Integer Object java/lang/String Integer Object java/util/List Object org/bukkit/Material Integer Object java/util/List Integer Object java/lang/String Object java/util/List
            stack Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L160:   putfield Field com/season/abilities/clazz/PlayerClass unlockPermission Ljava/lang/String;
L163:   aload_0
L164:   aload 14
L166:   invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L169:   putfield Field com/season/abilities/clazz/PlayerClass unlockTask Ljava/util/List;
L172:   return
L173:   
        .linenumbertable
            L0 128
            L4 50
            L10 52
            L17 53
            L24 55
            L30 62
            L36 129
            L47 130
            L52 131
            L57 132
            L83 133
            L89 134
            L105 135
            L111 136
            L120 137
            L126 138
            L132 139
            L141 140
            L147 141
            L163 142
            L172 143
        .end linenumbertable
    .end code
    .signature (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;ZLjava/lang/String;ILjava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;Lorg/bukkit/Material;ILjava/util/List<Ljava/lang/String;>;ZLjava/lang/String;Ljava/util/List<Ljava/lang/String;>;)V
.end method

.method public isSpecial : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass special Z
L4:     ireturn
L5:     
        .linenumbertable
            L0 147
        .end linenumbertable
    .end code
.end method

.method setSpecial : (Z)V
    .code stack 2 locals 2
L0:     aload_0
L1:     iload_1
L2:     putfield Field com/season/abilities/clazz/PlayerClass special Z
L5:     return
L6:     
        .linenumbertable
            L0 151
            L5 152
        .end linenumbertable
    .end code
.end method

.method public getRarity : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass rarity Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 156
        .end linenumbertable
    .end code
.end method

.method setRarity : (Ljava/lang/String;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     aload_1
L2:     ifnull L12
L5:     aload_1
L6:     invokevirtual Method java/lang/String isBlank ()Z
L9:     ifeq L17

        .stack stack_1 Object com/season/abilities/clazz/PlayerClass
L12:    ldc "common"
L14:    goto L24

        .stack stack_1 Object com/season/abilities/clazz/PlayerClass
L17:    aload_1
L18:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L21:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;

        .stack full
            locals Object com/season/abilities/clazz/PlayerClass Object java/lang/String
            stack Object com/season/abilities/clazz/PlayerClass Object java/lang/String
        .end stack
L24:    putfield Field com/season/abilities/clazz/PlayerClass rarity Ljava/lang/String;
L27:    return
L28:    
        .linenumbertable
            L0 160
            L27 161
        .end linenumbertable
    .end code
.end method

.method public isLocked : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass locked Z
L4:     ifeq L21
L7:     aload_0
L8:     getfield Field com/season/abilities/clazz/PlayerClass unlockPermission Ljava/lang/String;
L11:    invokevirtual Method java/lang/String isEmpty ()Z
L14:    ifne L21
L17:    iconst_1
L18:    goto L22

        .stack same
L21:    iconst_0

        .stack stack_1 Integer
L22:    ireturn
L23:    
        .linenumbertable
            L0 165
        .end linenumbertable
    .end code
.end method

.method public getUnlockPermission : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass unlockPermission Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 169
        .end linenumbertable
    .end code
.end method

.method public getUnlockTask : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass unlockTask Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 174
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public hasCustom : (Ljava/lang/String;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass effects Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L9:     aload_1
L10:    invokedynamic [_188]
L15:    invokeinterface InterfaceMethod java/util/stream/Stream anyMatch (Ljava/util/function/Predicate;)Z 2
L20:    ireturn
L21:    
        .linenumbertable
            L0 179
        .end linenumbertable
    .end code
.end method

.method public customValue : (Ljava/lang/String;)D
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass effects Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L9:     aload_1
L10:    invokedynamic [_189]
L15:    invokeinterface InterfaceMethod java/util/stream/Stream filter (Ljava/util/function/Predicate;)Ljava/util/stream/Stream; 2
L20:    invokedynamic [_77]
L25:    invokeinterface InterfaceMethod java/util/stream/Stream mapToDouble (Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream; 2
L30:    invokeinterface InterfaceMethod java/util/stream/DoubleStream sum ()D 1
L35:    dreturn
L36:    
        .linenumbertable
            L0 184
        .end linenumbertable
    .end code
.end method

.method public getId : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass id Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 189
        .end linenumbertable
    .end code
.end method

.method public getDisplayName : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass name Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 194
        .end linenumbertable
    .end code
.end method

.method public getColor : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass color Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 198
        .end linenumbertable
    .end code
.end method

.method public getColoredName : ()Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass colorCode ()Ljava/lang/String;
L4:     aload_0
L5:     getfield Field com/season/abilities/clazz/PlayerClass name Ljava/lang/String;
L8:     invokedynamic [_193]
L13:    areturn
L14:    
        .linenumbertable
            L0 203
        .end linenumbertable
    .end code
.end method

.method public colorCode : ()Ljava/lang/String;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass color Ljava/lang/String;
L4:     ifnonnull L12
L7:     ldc ""
L9:     goto L19

        .stack same
L12:    aload_0
L13:    getfield Field com/season/abilities/clazz/PlayerClass color Ljava/lang/String;
L16:    invokevirtual Method java/lang/String trim ()Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L19:    astore_1
L20:    aload_1
L21:    invokevirtual Method java/lang/String isEmpty ()Z
L24:    ifeq L30
L27:    ldc "&f"
L29:    areturn

        .stack append Object java/lang/String
L30:    aload_1
L31:    ldc "&"
L33:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L36:    ifeq L41
L39:    aload_1
L40:    areturn

        .stack same
L41:    aload_1
L42:    ldc "#"
L44:    invokevirtual Method java/lang/String startsWith (Ljava/lang/String;)Z
L47:    ifeq L66
L50:    aload_1
L51:    invokevirtual Method java/lang/String length ()I
L54:    bipush 7
L56:    if_icmpne L66
L59:    aload_1
L60:    invokedynamic [_211]
L65:    areturn

        .stack same
L66:    aload_1
L67:    invokedynamic [_214]
L72:    areturn
L73:    
        .linenumbertable
            L0 208
            L20 209
            L27 210
            L30 212
            L39 213
            L41 215
            L59 216
            L66 218
        .end linenumbertable
    .end code
.end method

.method public getAliases : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass aliases Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 222
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public isEnabled : ()Z
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass enabled Z
L4:     ireturn
L5:     
        .linenumbertable
            L0 227
        .end linenumbertable
    .end code
.end method

.method public getPermission : ()Ljava/lang/String;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass permission Ljava/lang/String;
L4:     areturn
L5:     
        .linenumbertable
            L0 232
        .end linenumbertable
    .end code
.end method

.method public getMaxPlayers : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass maxPlayers I
L4:     ireturn
L5:     
        .linenumbertable
            L0 237
        .end linenumbertable
    .end code
.end method

.method public getEffects : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass effects Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 241
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass$EffectSpec;>;
.end method

.method public getEffectLabel : ()Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass effects Ljava/util/List;
L4:     invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L9:     ifeq L15
L12:    ldc "None"
L14:    areturn

        .stack same
L15:    aload_0
L16:    getfield Field com/season/abilities/clazz/PlayerClass effects Ljava/util/List;
L19:    invokeinterface InterfaceMethod java/util/List stream ()Ljava/util/stream/Stream; 1
L24:    invokedynamic [_215]
L29:    invokeinterface InterfaceMethod java/util/stream/Stream map (Ljava/util/function/Function;)Ljava/util/stream/Stream; 2
L34:    ldc ", "
L36:    invokestatic Method java/util/stream/Collectors joining (Ljava/lang/CharSequence;)Ljava/util/stream/Collector;
L39:    invokeinterface InterfaceMethod java/util/stream/Stream collect (Ljava/util/stream/Collector;)Ljava/lang/Object; 2
L44:    checkcast java/lang/String
L47:    areturn
L48:    
        .linenumbertable
            L0 246
            L12 247
            L15 249
        .end linenumbertable
    .end code
.end method

.method public getIcon : ()Lorg/bukkit/Material;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass icon Lorg/bukkit/Material;
L4:     areturn
L5:     
        .linenumbertable
            L0 253
        .end linenumbertable
    .end code
.end method

.method public getSlot : ()I
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass slot I
L4:     ireturn
L5:     
        .linenumbertable
            L0 258
        .end linenumbertable
    .end code
.end method

.method public getDescription : ()Ljava/util/List;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/clazz/PlayerClass description Ljava/util/List;
L4:     areturn
L5:     
        .linenumbertable
            L0 262
        .end linenumbertable
    .end code
    .signature ()Ljava/util/List<Ljava/lang/String;>;
.end method

.method public matches : (Ljava/lang/String;)Z
    .code stack 2 locals 3
L0:     aload_1
L1:     invokevirtual Method java/lang/String trim ()Ljava/lang/String;
L4:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L7:     invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L10:    astore_2
L11:    aload_0
L12:    getfield Field com/season/abilities/clazz/PlayerClass id Ljava/lang/String;
L15:    aload_2
L16:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L19:    ifne L46
L22:    aload_0
L23:    getfield Field com/season/abilities/clazz/PlayerClass aliases Ljava/util/List;
L26:    aload_2
L27:    invokeinterface InterfaceMethod java/util/List contains (Ljava/lang/Object;)Z 2
L32:    ifne L46
L35:    aload_0
L36:    getfield Field com/season/abilities/clazz/PlayerClass name Ljava/lang/String;
L39:    aload_2
L40:    invokevirtual Method java/lang/String equalsIgnoreCase (Ljava/lang/String;)Z
L43:    ifeq L50

        .stack append Object java/lang/String
L46:    iconst_1
L47:    goto L51

        .stack same
L50:    iconst_0

        .stack stack_1 Integer
L51:    ireturn
L52:    
        .linenumbertable
            L0 266
            L11 267
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$getEffectLabel$6 : (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec label ()Ljava/lang/String;
L4:     ldc "\u000A"
L6:     ldc ", "
L8:     invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L11:    areturn
L12:    
        .linenumbertable
            L0 249
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$customValue$5 : (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec custom ()Ljava/lang/String;
L5:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 184
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$hasCustom$4 : (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec custom ()Ljava/lang/String;
L5:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 179
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$new$3 : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L4:     invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L7:     areturn
L8:     
        .linenumbertable
            L0 132
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$getEffectLabel$2 : (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Ljava/lang/String;
    .code stack 3 locals 1
L0:     aload_0
L1:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec label ()Ljava/lang/String;
L4:     ldc "\u000A"
L6:     ldc ", "
L8:     invokevirtual Method java/lang/String replace (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
L11:    areturn
L12:    
        .linenumbertable
            L0 115
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$customValue$1 : (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec custom ()Ljava/lang/String;
L5:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 110
        .end linenumbertable
    .end code
.end method

.method private static synthetic lambda$hasCustom$0 : (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
    .code stack 2 locals 2
L0:     aload_0
L1:     aload_1
L2:     invokevirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec custom ()Ljava/lang/String;
L5:     invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L8:     ireturn
L9:     
        .linenumbertable
            L0 106
        .end linenumbertable
    .end code
.end method
.sourcefile "PlayerClass.java"
.nestmembers com/season/abilities/clazz/PlayerClass$EffectSpec
.bootstrapmethods
.innerclasses
    com/season/abilities/clazz/PlayerClass$EffectSpec com/season/abilities/clazz/PlayerClass EffectSpec public static final
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_62] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_308] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_72] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_313] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_77] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)D [_318] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)D : applyAsDouble ()Ljava/util/function/ToDoubleFunction;
.const [_93] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_326] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_147] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_330] MethodType (Ljava/lang/String;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_188] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_334] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_189] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Z [_337] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z : test (Ljava/lang/String;)Ljava/util/function/Predicate;
.const [_193] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.const [_211] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "&\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_214] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "<reset><\u0001>" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_215] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType (Ljava/lang/Object;)Ljava/lang/Object; [_346] MethodType (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Ljava/lang/String; : apply ()Ljava/util/function/Function;
.const [_308] = MethodHandle invokeStatic Method com/season/abilities/clazz/PlayerClass lambda$hasCustom$0 (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
.const [_313] = MethodHandle invokeStatic Method com/season/abilities/clazz/PlayerClass lambda$customValue$1 (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
.const [_318] = MethodHandle invokeVirtual Method com/season/abilities/clazz/PlayerClass$EffectSpec value ()D
.const [_326] = MethodHandle invokeStatic Method com/season/abilities/clazz/PlayerClass lambda$getEffectLabel$2 (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Ljava/lang/String;
.const [_330] = MethodHandle invokeStatic Method com/season/abilities/clazz/PlayerClass lambda$new$3 (Ljava/lang/String;)Ljava/lang/String;
.const [_334] = MethodHandle invokeStatic Method com/season/abilities/clazz/PlayerClass lambda$hasCustom$4 (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
.const [_337] = MethodHandle invokeStatic Method com/season/abilities/clazz/PlayerClass lambda$customValue$5 (Ljava/lang/String;Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Z
.const [_346] = MethodHandle invokeStatic Method com/season/abilities/clazz/PlayerClass lambda$getEffectLabel$6 (Lcom/season/abilities/clazz/PlayerClass$EffectSpec;)Ljava/lang/String;
.end class
