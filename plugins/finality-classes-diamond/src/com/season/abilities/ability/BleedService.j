.version 65 0
.class public final super com/season/abilities/ability/BleedService
.super java/lang/Object
.implements org/bukkit/event/Listener
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final bleeding Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Lcom/season/abilities/ability/BleedService$Bleed;>;
.end fieldattributes
.field private task Lorg/bukkit/scheduler/BukkitTask;
.field private static applying Z

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 3 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/concurrent/ConcurrentHashMap
L8:     dup
L9:     invokespecial Method java/util/concurrent/ConcurrentHashMap <init> ()V
L12:    putfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L15:    aload_0
L16:    aload_1
L17:    putfield Field com/season/abilities/ability/BleedService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    return
L21:    
        .linenumbertable
            L0 46
            L4 41
            L15 47
            L20 48
        .end linenumbertable
    .end code
.end method

.method public static isApplying : ()Z
    .code stack 1 locals 0
L0:     getstatic Field com/season/abilities/ability/BleedService applying Z
L3:     ireturn
L4:     
        .linenumbertable
            L0 51
        .end linenumbertable
    .end code
.end method

.method private cfg : ()Lorg/bukkit/configuration/ConfigurationSection;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc "abilities.bleed"
L9:     invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L12:    astore_1
L13:    aload_1
L14:    ifnull L21
L17:    aload_1
L18:    goto L33

        .stack append Object org/bukkit/configuration/ConfigurationSection
L21:    aload_0
L22:    getfield Field com/season/abilities/ability/BleedService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L25:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L28:    ldc "abilities.bleed"
L30:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration createSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;

        .stack stack_1 Object org/bukkit/configuration/ConfigurationSection
L33:    areturn
L34:    
        .linenumbertable
            L0 55
            L13 56
        .end linenumbertable
    .end code
.end method

.method public start : ()V
    .code stack 8 locals 1
L0:     aload_0
L1:     invokestatic Method org/bukkit/Bukkit getScheduler ()Lorg/bukkit/scheduler/BukkitScheduler;
L4:     aload_0
L5:     getfield Field com/season/abilities/ability/BleedService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L8:     aload_0
L9:     invokedynamic [_47]
L14:    ldc2_w 5L
L17:    ldc2_w 5L
L20:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitScheduler runTaskTimer (Lorg/bukkit/plugin/Plugin;Ljava/lang/Runnable;JJ)Lorg/bukkit/scheduler/BukkitTask; 7
L25:    putfield Field com/season/abilities/ability/BleedService task Lorg/bukkit/scheduler/BukkitTask;
L28:    return
L29:    
        .linenumbertable
            L0 60
            L28 61
        .end linenumbertable
    .end code
.end method

.method public stop : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService task Lorg/bukkit/scheduler/BukkitTask;
L4:     ifnull L16
L7:     aload_0
L8:     getfield Field com/season/abilities/ability/BleedService task Lorg/bukkit/scheduler/BukkitTask;
L11:    invokeinterface InterfaceMethod org/bukkit/scheduler/BukkitTask cancel ()V 1

        .stack same
L16:    aload_0
L17:    getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L20:    invokeinterface InterfaceMethod java/util/Map clear ()V 1
L25:    return
L26:    
        .linenumbertable
            L0 64
            L7 65
            L16 67
            L25 68
        .end linenumbertable
    .end code
.end method

.method public isBleeding : (Ljava/util/UUID;)Z
    .code stack 4 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L10:    checkcast com/season/abilities/ability/BleedService$Bleed
L13:    astore_2
L14:    aload_2
L15:    ifnull L33
L18:    aload_2
L19:    invokevirtual Method com/season/abilities/ability/BleedService$Bleed endsAt ()J
L22:    invokestatic Method java/lang/System currentTimeMillis ()J
L25:    lcmp
L26:    ifle L33
L29:    iconst_1
L30:    goto L34

        .stack append Object com/season/abilities/ability/BleedService$Bleed
L33:    iconst_0

        .stack stack_1 Integer
L34:    ireturn
L35:    
        .linenumbertable
            L0 71
            L14 72
        .end linenumbertable
    .end code
.end method

.method public secondsLeft : (Ljava/util/UUID;)I
    .code stack 6 locals 3
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L10:    checkcast com/season/abilities/ability/BleedService$Bleed
L13:    astore_2
L14:    aload_2
L15:    ifnonnull L20
L18:    iconst_0
L19:    ireturn

        .stack append Object com/season/abilities/ability/BleedService$Bleed
L20:    lconst_0
L21:    aload_2
L22:    invokevirtual Method com/season/abilities/ability/BleedService$Bleed endsAt ()J
L25:    invokestatic Method java/lang/System currentTimeMillis ()J
L28:    lsub
L29:    ldc2_w 999L
L32:    ladd
L33:    ldc2_w 1000L
L36:    ldiv
L37:    invokestatic Method java/lang/Math max (JJ)J
L40:    l2i
L41:    ireturn
L42:    
        .linenumbertable
            L0 77
            L14 78
            L18 79
            L20 81
        .end linenumbertable
    .end code
.end method

.method public addBleed : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)I
    .code stack 9 locals 16
L0:     invokestatic Method java/lang/System currentTimeMillis ()J
L3:     lstore 5
L5:     dconst_1
L6:     aload_0
L7:     invokevirtual Method com/season/abilities/ability/BleedService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L10:    ldc "max-seconds"
L12:    ldc2_w 3e1
L15:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L20:    invokestatic Method java/lang/Math max (DD)D
L23:    ldc2_w 1e3
L26:    dmul
L27:    d2l
L28:    lstore 7
L30:    aload_0
L31:    getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L34:    aload_1
L35:    invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L40:    invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L45:    checkcast com/season/abilities/ability/BleedService$Bleed
L48:    astore 9
L50:    aload 9
L52:    ifnull L74
L55:    aload 9
L57:    invokevirtual Method com/season/abilities/ability/BleedService$Bleed endsAt ()J
L60:    lload 5
L62:    lcmp
L63:    ifle L74
L66:    aload 9
L68:    invokevirtual Method com/season/abilities/ability/BleedService$Bleed endsAt ()J
L71:    goto L76

        .stack append Long Long Object com/season/abilities/ability/BleedService$Bleed
L74:    lload 5

        .stack stack_1 Long
L76:    lstore 10
L78:    lload 5
L80:    lload 7
L82:    ladd
L83:    lload 10
L85:    dload_3
L86:    ldc2_w 1e3
L89:    dmul
L90:    d2l
L91:    ladd
L92:    invokestatic Method java/lang/Math min (JJ)J
L95:    lstore 12
L97:    aload 9
L99:    ifnull L121
L102:   aload 9
L104:   invokevirtual Method com/season/abilities/ability/BleedService$Bleed endsAt ()J
L107:   lload 5
L109:   lcmp
L110:   ifle L121
L113:   aload 9
L115:   invokevirtual Method com/season/abilities/ability/BleedService$Bleed nextTick ()J
L118:   goto L127

        .stack append Long Long
L121:   lload 5
L123:   ldc2_w 500L
L126:   ladd

        .stack stack_1 Long
L127:   lstore 14
L129:   aload_0
L130:   getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L133:   aload_1
L134:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L139:   new com/season/abilities/ability/BleedService$Bleed
L142:   dup
L143:   aload_2
L144:   invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L149:   lload 12
L151:   lload 14
L153:   invokespecial Method com/season/abilities/ability/BleedService$Bleed <init> (Ljava/util/UUID;JJ)V
L156:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L161:   pop
L162:   aload_0
L163:   aload_1
L164:   iconst_1
L165:   invokevirtual Method com/season/abilities/ability/BleedService effect (Lorg/bukkit/entity/LivingEntity;I)V
L168:   lload 12
L170:   lload 5
L172:   lsub
L173:   l2d
L174:   ldc2_w 1e3
L177:   ddiv
L178:   invokestatic Method java/lang/Math ceil (D)D
L181:   d2i
L182:   ireturn
L183:   
        .linenumbertable
            L0 86
            L5 87
            L30 88
            L50 89
            L78 90
            L97 92
            L129 93
            L162 94
            L168 95
        .end linenumbertable
    .end code
.end method

.method public clear : (Ljava/util/UUID;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L10:    pop
L11:    return
L12:    
        .linenumbertable
            L0 99
            L11 100
        .end linenumbertable
    .end code
.end method

.method private intervalMs : ()J
    .code stack 6 locals 3
L0:     dconst_1
L1:     aload_0
L2:     invokevirtual Method com/season/abilities/ability/BleedService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L5:     ldc "damage-every-seconds"
L7:     ldc2_w 5e0
L10:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L15:    invokestatic Method java/lang/Math max (DD)D
L18:    dstore_1
L19:    dload_1
L20:    ldc2_w 1e3
L23:    dmul
L24:    d2l
L25:    lreturn
L26:    
        .linenumbertable
            L0 104
            L19 105
        .end linenumbertable
    .end code
.end method

.method private tick : ()V
    .code stack 11 locals 13
L0:     invokestatic Method java/lang/System currentTimeMillis ()J
L3:     lstore_1
L4:     aload_0
L5:     getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L8:     invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L13:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L18:    astore_3

        .stack append Long Object java/util/Iterator
L19:    aload_3
L20:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L25:    ifeq L338
L28:    aload_3
L29:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L34:    checkcast java/util/Map$Entry
L37:    astore 4
L39:    aload 4
L41:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L46:    checkcast com/season/abilities/ability/BleedService$Bleed
L49:    astore 5
L51:    aload 4
L53:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L58:    checkcast java/util/UUID
L61:    invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L64:    astore 6
L66:    aload 6
L68:    ifnull L91
L71:    aload 6
L73:    invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L78:    ifne L91
L81:    aload 5
L83:    invokevirtual Method com/season/abilities/ability/BleedService$Bleed endsAt ()J
L86:    lload_1
L87:    lcmp
L88:    ifgt L111

        .stack append Object java/util/Map$Entry Object com/season/abilities/ability/BleedService$Bleed Object org/bukkit/entity/Player
L91:    aload_0
L92:    getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L95:    aload 4
L97:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L102:   invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L107:   pop
L108:   goto L19

        .stack same
L111:   lload_1
L112:   aload 5
L114:   invokevirtual Method com/season/abilities/ability/BleedService$Bleed nextTick ()J
L117:   lcmp
L118:   ifge L124
L121:   goto L19

        .stack same
L124:   aload_0
L125:   getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L128:   aload 4
L130:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L135:   checkcast java/util/UUID
L138:   new com/season/abilities/ability/BleedService$Bleed
L141:   dup
L142:   aload 5
L144:   invokevirtual Method com/season/abilities/ability/BleedService$Bleed source ()Ljava/util/UUID;
L147:   aload 5
L149:   invokevirtual Method com/season/abilities/ability/BleedService$Bleed endsAt ()J
L152:   lload_1
L153:   aload_0
L154:   invokevirtual Method com/season/abilities/ability/BleedService intervalMs ()J
L157:   ladd
L158:   invokespecial Method com/season/abilities/ability/BleedService$Bleed <init> (Ljava/util/UUID;JJ)V
L161:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L166:   pop
L167:   ldc2_w 1e-1
L170:   aload_0
L171:   invokevirtual Method com/season/abilities/ability/BleedService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L174:   ldc "damage"
L176:   ldc2_w 2e0
L179:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4
L184:   invokestatic Method java/lang/Math max (DD)D
L187:   dstore 7
L189:   aload 5
L191:   invokevirtual Method com/season/abilities/ability/BleedService$Bleed source ()Ljava/util/UUID;
L194:   invokestatic Method org/bukkit/Bukkit getPlayer (Ljava/util/UUID;)Lorg/bukkit/entity/Player;
L197:   astore 9
L199:   aload_0
L200:   aload 6
L202:   aload 9
L204:   dload 7
L206:   invokevirtual Method com/season/abilities/ability/BleedService dealDamage (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)V
L209:   aload_0
L210:   invokevirtual Method com/season/abilities/ability/BleedService cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L213:   ldc "slowness"
L215:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L220:   astore 10
L222:   aload 10
L224:   ifnull L240
L227:   aload 10
L229:   ldc "enabled"
L231:   iconst_1
L232:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L237:   ifeq L328

        .stack append Double Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection
L240:   iconst_0
L241:   aload 10
L243:   ifnonnull L250
L246:   iconst_1
L247:   goto L260

        .stack stack_1 Integer
L250:   aload 10
L252:   ldc "level"
L254:   iconst_1
L255:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack full
            locals Object com/season/abilities/ability/BleedService Long Object java/util/Iterator Object java/util/Map$Entry Object com/season/abilities/ability/BleedService$Bleed Object org/bukkit/entity/Player Double Object org/bukkit/entity/Player Object org/bukkit/configuration/ConfigurationSection
            stack Integer Integer
        .end stack
L260:   iconst_1
L261:   isub
L262:   invokestatic Method java/lang/Math max (II)I
L265:   istore 11
L267:   aload 10
L269:   ifnonnull L276
L272:   dconst_1
L273:   goto L286

        .stack append Integer
L276:   aload 10
L278:   ldc "seconds"
L280:   dconst_1
L281:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack stack_1 Double
L286:   ldc2_w 2e1
L289:   dmul
L290:   d2i
L291:   istore 12
L293:   aload 6
L295:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L300:   ifne L328
L303:   aload 6
L305:   new org/bukkit/potion/PotionEffect
L308:   dup
L309:   getstatic Field org/bukkit/potion/PotionEffectType SLOWNESS Lorg/bukkit/potion/PotionEffectType;
L312:   iload 12
L314:   iload 11
L316:   iconst_1
L317:   iconst_1
L318:   iconst_1
L319:   invokespecial Method org/bukkit/potion/PotionEffect <init> (Lorg/bukkit/potion/PotionEffectType;IIZZZ)V
L322:   invokeinterface InterfaceMethod org/bukkit/entity/Player addPotionEffect (Lorg/bukkit/potion/PotionEffect;)Z 2
L327:   pop

        .stack chop 1
L328:   aload_0
L329:   aload 6
L331:   iconst_1
L332:   invokevirtual Method com/season/abilities/ability/BleedService effect (Lorg/bukkit/entity/LivingEntity;I)V
L335:   goto L19

        .stack full
            locals Object com/season/abilities/ability/BleedService Long
            stack
        .end stack
L338:   return
L339:   
        .linenumbertable
            L0 109
            L4 110
            L39 111
            L51 112
            L66 113
            L91 114
            L108 115
            L111 117
            L121 118
            L124 120
            L167 121
            L189 122
            L199 123
            L209 125
            L222 126
            L240 127
            L267 128
            L293 129
            L303 130
            L328 133
            L335 134
            L338 135
        .end linenumbertable
    .end code
.end method

.method public trueDamage : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)V
    .code stack 5 locals 5
L0:     aload_0
L1:     aload_1
L2:     aload_2
L3:     dload_3
L4:     invokevirtual Method com/season/abilities/ability/BleedService dealDamage (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)V
L7:     return
L8:     
        .linenumbertable
            L0 144
            L7 145
        .end linenumbertable
    .end code
.end method

.method private dealDamage : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;D)V
    .code stack 5 locals 10
L0:     aload_2
L1:     ifnull L28
L4:     aload_2
L5:     invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L10:    ifeq L28
L13:    aload_2
L14:    aload_1
L15:    invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L20:    ifne L28
L23:    aload_2
L24:    aload_1
L25:    invokestatic Method com/season/abilities/ability/CombatTag tag (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V

        .stack same
L28:    aload_1
L29:    invokeinterface InterfaceMethod org/bukkit/entity/Player getAbsorptionAmount ()D 1
L34:    dstore 5
L36:    dload 5
L38:    dconst_0
L39:    dcmpl
L40:    ifle L67
L43:    dload 5
L45:    dload_3
L46:    invokestatic Method java/lang/Math min (DD)D
L49:    dstore 7
L51:    aload_1
L52:    dload 5
L54:    dload 7
L56:    dsub
L57:    invokeinterface InterfaceMethod org/bukkit/entity/Player setAbsorptionAmount (D)V 3
L62:    dload_3
L63:    dload 7
L65:    dsub
L66:    dstore_3

        .stack append Double
L67:    dload_3
L68:    dconst_0
L69:    dcmpg
L70:    ifgt L81
L73:    aload_1
L74:    fconst_0
L75:    invokeinterface InterfaceMethod org/bukkit/entity/Player playHurtAnimation (F)V 2
L80:    return

        .stack same
L81:    aload_1
L82:    invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L87:    dload_3
L88:    dsub
L89:    dconst_0
L90:    dcmpl
L91:    ifle L116
L94:    aload_1
L95:    aload_1
L96:    invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L101:   dload_3
L102:   dsub
L103:   invokeinterface InterfaceMethod org/bukkit/entity/Player setHealth (D)V 3
L108:   aload_1
L109:   fconst_0
L110:   invokeinterface InterfaceMethod org/bukkit/entity/Player playHurtAnimation (F)V 2
L115:   return

        .stack same
L116:   aload_1
L117:   invokeinterface InterfaceMethod org/bukkit/entity/Player getNoDamageTicks ()I 1
L122:   istore 7
L124:   iconst_1
L125:   putstatic Field com/season/abilities/ability/BleedService applying Z
        .catch java/lang/Throwable from L128 to L204 using L228
        .catch [0] from L128 to L204 using L261
L128:   aload_1
L129:   iconst_0
L130:   invokeinterface InterfaceMethod org/bukkit/entity/Player setNoDamageTicks (I)V 2
L135:   getstatic Field org/bukkit/damage/DamageType MAGIC Lorg/bukkit/damage/DamageType;
L138:   invokestatic InterfaceMethod org/bukkit/damage/DamageSource builder (Lorg/bukkit/damage/DamageType;)Lorg/bukkit/damage/DamageSource$Builder;
L141:   astore 8
L143:   aload_2
L144:   ifnull L181
L147:   aload_2
L148:   invokeinterface InterfaceMethod org/bukkit/entity/Player isOnline ()Z 1
L153:   ifeq L181
L156:   aload_2
L157:   aload_1
L158:   invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L163:   ifne L181
L166:   aload 8
L168:   aload_2
L169:   invokeinterface InterfaceMethod org/bukkit/damage/DamageSource$Builder withCausingEntity (Lorg/bukkit/entity/Entity;)Lorg/bukkit/damage/DamageSource$Builder; 2
L174:   aload_2
L175:   invokeinterface InterfaceMethod org/bukkit/damage/DamageSource$Builder withDirectEntity (Lorg/bukkit/entity/Entity;)Lorg/bukkit/damage/DamageSource$Builder; 2
L180:   pop

        .stack append Integer Object org/bukkit/damage/DamageSource$Builder
L181:   aload_1
L182:   aload_1
L183:   invokeinterface InterfaceMethod org/bukkit/entity/Player getHealth ()D 1
L188:   ldc2_w 1e3
L191:   dadd
L192:   aload 8
L194:   invokeinterface InterfaceMethod org/bukkit/damage/DamageSource$Builder build ()Lorg/bukkit/damage/DamageSource; 1
L199:   invokeinterface InterfaceMethod org/bukkit/entity/Player damage (DLorg/bukkit/damage/DamageSource;)V 4
L204:   iconst_0
L205:   putstatic Field com/season/abilities/ability/BleedService applying Z
L208:   aload_1
L209:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L214:   ifne L287
L217:   aload_1
L218:   iload 7
L220:   invokeinterface InterfaceMethod org/bukkit/entity/Player setNoDamageTicks (I)V 2
L225:   goto L287
        .catch [0] from L228 to L237 using L261

        .stack full
            locals Object com/season/abilities/ability/BleedService Object org/bukkit/entity/Player Object org/bukkit/entity/Player Double Double Integer
            stack Object java/lang/Throwable
        .end stack
L228:   astore 8
L230:   aload_1
L231:   dconst_0
L232:   invokeinterface InterfaceMethod org/bukkit/entity/Player setHealth (D)V 3
L237:   iconst_0
L238:   putstatic Field com/season/abilities/ability/BleedService applying Z
L241:   aload_1
L242:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L247:   ifne L287
L250:   aload_1
L251:   iload 7
L253:   invokeinterface InterfaceMethod org/bukkit/entity/Player setNoDamageTicks (I)V 2
L258:   goto L287
        .catch [0] from L261 to L263 using L261

        .stack stack_1 Object java/lang/Throwable
L261:   astore 9
L263:   iconst_0
L264:   putstatic Field com/season/abilities/ability/BleedService applying Z
L267:   aload_1
L268:   invokeinterface InterfaceMethod org/bukkit/entity/Player isDead ()Z 1
L273:   ifne L284
L276:   aload_1
L277:   iload 7
L279:   invokeinterface InterfaceMethod org/bukkit/entity/Player setNoDamageTicks (I)V 2

        .stack append Top Object java/lang/Throwable
L284:   aload 9
L286:   athrow

        .stack chop 2
L287:   return
L288:   
        .linenumbertable
            L0 148
            L28 149
            L36 150
            L43 151
            L51 152
            L62 153
            L67 155
            L73 156
            L80 157
            L81 159
            L94 160
            L108 161
            L115 162
            L116 164
            L124 165
            L128 167
            L135 168
            L143 169
            L166 170
            L181 172
            L204 176
            L208 177
            L217 178
            L228 173
            L230 174
            L237 176
            L241 177
            L250 178
            L261 176
            L267 177
            L276 178
            L284 180
            L287 181
        .end linenumbertable
    .end code
.end method

.method public effect : (Lorg/bukkit/entity/LivingEntity;I)V
    .code stack 17 locals 9
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getConfig ()Lorg/bukkit/configuration/file/FileConfiguration;
L7:     ldc_w "abilities.bleed-effect"
L10:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L13:    astore_3
L14:    aload_3
L15:    ifnull L31
L18:    aload_3
L19:    ldc "enabled"
L21:    iconst_1
L22:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getBoolean (Ljava/lang/String;Z)Z 3
L27:    ifne L31
L30:    return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L31:    iconst_1
L32:    iconst_5
L33:    iload_2
L34:    invokestatic Method java/lang/Math min (II)I
L37:    invokestatic Method java/lang/Math max (II)I
L40:    istore 4
L42:    aload_3
L43:    ifnonnull L51
L46:    bipush 10
L48:    goto L62

        .stack append Integer
L51:    aload_3
L52:    ldc_w "particles"
L55:    bipush 10
L57:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3

        .stack stack_1 Integer
L62:    iload 4
L64:    imul
L65:    istore 5
L67:    aload_1
L68:    invokeinterface InterfaceMethod org/bukkit/entity/LivingEntity getLocation ()Lorg/bukkit/Location; 1
L73:    dconst_0
L74:    aload_1
L75:    invokeinterface InterfaceMethod org/bukkit/entity/LivingEntity getHeight ()D 1
L80:    ldc2_w 6e-1
L83:    dmul
L84:    dconst_0
L85:    invokevirtual Method org/bukkit/Location add (DDD)Lorg/bukkit/Location;
L88:    astore 6
        .catch java/lang/Exception from L90 to L176 using L179
L90:    aload_1
L91:    invokeinterface InterfaceMethod org/bukkit/entity/LivingEntity getWorld ()Lorg/bukkit/World; 1
L96:    getstatic Field org/bukkit/Particle BLOCK Lorg/bukkit/Particle;
L99:    aload 6
L101:   iload 5
L103:   ldc2_w 2.5e-1
L106:   ldc2_w 3e-1
L109:   ldc2_w 2.5e-1
L112:   ldc2_w 1e-1
L115:   getstatic Field org/bukkit/Material REDSTONE_BLOCK Lorg/bukkit/Material;
L118:   invokevirtual Method org/bukkit/Material createBlockData ()Lorg/bukkit/block/data/BlockData;
L121:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDDLjava/lang/Object;)V 13
L126:   aload_1
L127:   invokeinterface InterfaceMethod org/bukkit/entity/LivingEntity getWorld ()Lorg/bukkit/World; 1
L132:   getstatic Field org/bukkit/Particle DUST Lorg/bukkit/Particle;
L135:   aload 6
L137:   iload 5
L139:   iconst_2
L140:   idiv
L141:   iconst_2
L142:   iadd
L143:   ldc2_w 2.5e-1
L146:   ldc2_w 3.5e-1
L149:   ldc2_w 2.5e-1
L152:   dconst_0
L153:   new org/bukkit/Particle$DustOptions
L156:   dup
L157:   sipush 140
L160:   iconst_0
L161:   iconst_0
L162:   invokestatic Method org/bukkit/Color fromRGB (III)Lorg/bukkit/Color;
L165:   ldc_w 1.2e0f
L168:   invokespecial Method org/bukkit/Particle$DustOptions <init> (Lorg/bukkit/Color;F)V
L171:   invokeinterface InterfaceMethod org/bukkit/World spawnParticle (Lorg/bukkit/Particle;Lorg/bukkit/Location;IDDDDLjava/lang/Object;)V 13
L176:   goto L181

        .stack full
            locals Object com/season/abilities/ability/BleedService Object org/bukkit/entity/LivingEntity Integer Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/Location
            stack Object java/lang/Exception
        .end stack
L179:   astore 7

        .stack same
L181:   aload_3
L182:   ifnonnull L191
L185:   ldc_w "entity.player.hurt_sweet_berry_bush"
L188:   goto L203

        .stack same
L191:   aload_3
L192:   ldc_w "sound"
L195:   ldc_w "entity.player.hurt_sweet_berry_bush"
L198:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String; 3

        .stack stack_1 Object java/lang/String
L203:   astore 7
L205:   aload 7
L207:   ifnull L294
L210:   aload 7
L212:   invokevirtual Method java/lang/String isBlank ()Z
L215:   ifne L294
        .catch java/lang/Exception from L218 to L289 using L292
L218:   aload_1
L219:   invokeinterface InterfaceMethod org/bukkit/entity/LivingEntity getWorld ()Lorg/bukkit/World; 1
L224:   aload_1
L225:   invokeinterface InterfaceMethod org/bukkit/entity/LivingEntity getLocation ()Lorg/bukkit/Location; 1
L230:   aload 7
L232:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L235:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L238:   aload_3
L239:   ifnonnull L248
L242:   ldc2_w 8e-1
L245:   goto L260

        .stack full
            locals Object com/season/abilities/ability/BleedService Object org/bukkit/entity/LivingEntity Integer Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/Location Object java/lang/String
            stack Object org/bukkit/World Object org/bukkit/Location Object java/lang/String
        .end stack
L248:   aload_3
L249:   ldc_w "volume"
L252:   ldc2_w 8e-1
L255:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack full
            locals Object com/season/abilities/ability/BleedService Object org/bukkit/entity/LivingEntity Integer Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/Location Object java/lang/String
            stack Object org/bukkit/World Object org/bukkit/Location Object java/lang/String Double
        .end stack
L260:   d2f
L261:   aload_3
L262:   ifnonnull L271
L265:   ldc2_w 8e-1
L268:   goto L283

        .stack full
            locals Object com/season/abilities/ability/BleedService Object org/bukkit/entity/LivingEntity Integer Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/Location Object java/lang/String
            stack Object org/bukkit/World Object org/bukkit/Location Object java/lang/String Float
        .end stack
L271:   aload_3
L272:   ldc_w "pitch"
L275:   ldc2_w 8e-1
L278:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getDouble (Ljava/lang/String;D)D 4

        .stack full
            locals Object com/season/abilities/ability/BleedService Object org/bukkit/entity/LivingEntity Integer Object org/bukkit/configuration/ConfigurationSection Integer Integer Object org/bukkit/Location Object java/lang/String
            stack Object org/bukkit/World Object org/bukkit/Location Object java/lang/String Float Double
        .end stack
L283:   d2f
L284:   invokeinterface InterfaceMethod org/bukkit/World playSound (Lorg/bukkit/Location;Ljava/lang/String;FF)V 5
L289:   goto L294

        .stack stack_1 Object java/lang/Exception
L292:   astore 8

        .stack same
L294:   return
L295:   
        .linenumbertable
            L0 188
            L14 189
            L30 190
            L31 192
            L42 193
            L67 194
            L90 196
            L118 197
            L121 196
            L126 198
            L162 199
            L171 198
            L176 202
            L179 200
            L181 203
            L205 204
            L218 206
            L238 207
            L261 208
            L284 206
            L289 211
            L292 209
            L294 213
        .end linenumbertable
    .end code
.end method

.method public onDeath : (Lorg/bukkit/event/entity/PlayerDeathEvent;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L4:     aload_1
L5:     invokevirtual Method org/bukkit/event/entity/PlayerDeathEvent getEntity ()Lorg/bukkit/entity/Player;
L8:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L13:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L18:    pop
L19:    return
L20:    
        .linenumbertable
            L0 217
            L19 218
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
            priority = enum Lorg/bukkit/event/EventPriority; MONITOR
        .end annotation
    .end runtime
.end method

.method public onQuit : (Lorg/bukkit/event/player/PlayerQuitEvent;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/ability/BleedService bleeding Ljava/util/Map;
L4:     aload_1
L5:     invokevirtual Method org/bukkit/event/player/PlayerQuitEvent getPlayer ()Lorg/bukkit/entity/Player;
L8:     invokeinterface InterfaceMethod org/bukkit/entity/Player getUniqueId ()Ljava/util/UUID; 1
L13:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L18:    pop
L19:    return
L20:    
        .linenumbertable
            L0 222
            L19 223
        .end linenumbertable
    .end code
    .runtime visible annotations
        .annotation Lorg/bukkit/event/EventHandler;
        .end annotation
    .end runtime
.end method
.sourcefile "BleedService.java"
.nestmembers com/season/abilities/ability/BleedService$Bleed
.bootstrapmethods
.innerclasses
    com/season/abilities/ability/BleedService$Bleed com/season/abilities/ability/BleedService Bleed private static final
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    org/bukkit/damage/DamageSource$Builder org/bukkit/damage/DamageSource Builder public static interface abstract
    org/bukkit/Particle$DustOptions org/bukkit/Particle DustOptions public static
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_47] = InvokeDynamic invokeStatic Method java/lang/invoke/LambdaMetafactory metafactory (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite; MethodType ()V [_464] MethodType ()V : run (Lcom/season/abilities/ability/BleedService;)Ljava/lang/Runnable;
.const [_464] = MethodHandle invokeVirtual Method com/season/abilities/ability/BleedService tick ()V
.end class
