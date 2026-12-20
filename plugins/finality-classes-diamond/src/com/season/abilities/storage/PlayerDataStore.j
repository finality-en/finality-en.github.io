.version 65 0
.class public final super com/season/abilities/storage/PlayerDataStore
.super java/lang/Object
.field private final plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
.field private final file Ljava/io/File;
.field private data Lorg/bukkit/configuration/file/FileConfiguration;
.field private final cache Ljava/util/Map; .fieldattributes
    .signature Ljava/util/Map<Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;>;
.end fieldattributes

.method public <init> : (Lcom/season/abilities/SeasonAbilitiesPlugin;)V
    .code stack 5 locals 2
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/HashMap
L8:     dup
L9:     invokespecial Method java/util/HashMap <init> ()V
L12:    putfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L15:    aload_0
L16:    aload_1
L17:    putfield Field com/season/abilities/storage/PlayerDataStore plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L20:    aload_0
L21:    new java/io/File
L24:    dup
L25:    aload_1
L26:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L29:    ldc "players.yml"
L31:    invokespecial Method java/io/File <init> (Ljava/io/File;Ljava/lang/String;)V
L34:    putfield Field com/season/abilities/storage/PlayerDataStore file Ljava/io/File;
L37:    return
L38:    
        .linenumbertable
            L0 36
            L4 34
            L15 37
            L20 38
            L37 39
        .end linenumbertable
    .end code
.end method

.method public load : ()V
    .code stack 12 locals 11
L0:     aload_0
L1:     getfield Field com/season/abilities/storage/PlayerDataStore plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L4:     invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L7:     invokevirtual Method java/io/File exists ()Z
L10:    ifne L38
L13:    aload_0
L14:    getfield Field com/season/abilities/storage/PlayerDataStore plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L17:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getDataFolder ()Ljava/io/File;
L20:    invokevirtual Method java/io/File mkdirs ()Z
L23:    ifne L38
L26:    aload_0
L27:    getfield Field com/season/abilities/storage/PlayerDataStore plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L30:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L33:    ldc "Could not create plugin data folder"
L35:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L38:    aload_0
L39:    getfield Field com/season/abilities/storage/PlayerDataStore file Ljava/io/File;
L42:    invokevirtual Method java/io/File exists ()Z
L45:    ifne L90
        .catch java/io/IOException from L48 to L70 using L73
L48:    aload_0
L49:    getfield Field com/season/abilities/storage/PlayerDataStore file Ljava/io/File;
L52:    invokevirtual Method java/io/File createNewFile ()Z
L55:    ifne L70
L58:    aload_0
L59:    getfield Field com/season/abilities/storage/PlayerDataStore plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L62:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L65:    ldc "Could not create players.yml"
L67:    invokevirtual Method java/util/logging/Logger warning (Ljava/lang/String;)V

        .stack same
L70:    goto L90

        .stack stack_1 Object java/io/IOException
L73:    astore_1
L74:    aload_0
L75:    getfield Field com/season/abilities/storage/PlayerDataStore plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L78:    invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L81:    getstatic Field java/util/logging/Level SEVERE Ljava/util/logging/Level;
L84:    ldc "Failed to create players.yml"
L86:    aload_1
L87:    invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack same
L90:    aload_0
L91:    aload_0
L92:    getfield Field com/season/abilities/storage/PlayerDataStore file Ljava/io/File;
L95:    invokestatic Method org/bukkit/configuration/file/YamlConfiguration loadConfiguration (Ljava/io/File;)Lorg/bukkit/configuration/file/YamlConfiguration;
L98:    putfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L101:   aload_0
L102:   getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L105:   invokeinterface InterfaceMethod java/util/Map clear ()V 1
L110:   aload_0
L111:   getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L114:   ldc "players"
L116:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection;
L119:   astore_1
L120:   aload_1
L121:   ifnonnull L125
L124:   return

        .stack append Object org/bukkit/configuration/ConfigurationSection
L125:   aload_1
L126:   iconst_0
L127:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L132:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L137:   astore_2

        .stack append Object java/util/Iterator
L138:   aload_2
L139:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L144:   ifeq L456
L147:   aload_2
L148:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L153:   checkcast java/lang/String
L156:   astore_3
        .catch java/lang/IllegalArgumentException from L157 to L182 using L451
L157:   aload_3
L158:   invokestatic Method java/util/UUID fromString (Ljava/lang/String;)Ljava/util/UUID;
L161:   astore 4
L163:   aload_1
L164:   aload_3
L165:   invokedynamic [_127]
L170:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L175:   astore 5
L177:   aload 5
L179:   ifnonnull L185
L182:   goto L138
        .catch java/lang/IllegalArgumentException from L185 to L448 using L451

        .stack append Object java/lang/String Object java/util/UUID Object java/lang/String
L185:   new java/util/ArrayList
L188:   dup
L189:   invokespecial Method java/util/ArrayList <init> ()V
L192:   astore 6
L194:   aload_1
L195:   aload_3
L196:   invokedynamic [_137]
L201:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getStringList (Ljava/lang/String;)Ljava/util/List; 2
L206:   invokeinterface InterfaceMethod java/util/List iterator ()Ljava/util/Iterator; 1
L211:   astore 7

        .stack append Object java/util/List Object java/util/Iterator
L213:   aload 7
L215:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L220:   ifeq L254
L223:   aload 7
L225:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L230:   checkcast java/lang/String
L233:   astore 8
L235:   aload 6
L237:   aload 8
L239:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L242:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L245:   invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L250:   pop
L251:   goto L213

        .stack chop 1
L254:   new java/util/HashMap
L257:   dup
L258:   invokespecial Method java/util/HashMap <init> ()V
L261:   astore 7
L263:   aload_1
L264:   aload_3
L265:   invokedynamic [_159]
L270:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getConfigurationSection (Ljava/lang/String;)Lorg/bukkit/configuration/ConfigurationSection; 2
L275:   astore 8
L277:   aload 8
L279:   ifnull L355
L282:   aload 8
L284:   iconst_0
L285:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getKeys (Z)Ljava/util/Set; 2
L290:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L295:   astore 9

        .stack append Object java/util/Map Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator
L297:   aload 9
L299:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L304:   ifeq L355
L307:   aload 9
L309:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L314:   checkcast java/lang/String
L317:   astore 10
L319:   aload 7
L321:   aload 10
L323:   getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L326:   invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;
L329:   iconst_1
L330:   aload 8
L332:   aload 10
L334:   iconst_1
L335:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L340:   invokestatic Method java/lang/Math max (II)I
L343:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L346:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L351:   pop
L352:   goto L297

        .stack chop 1
L355:   aload_0
L356:   getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L359:   aload 4
L361:   new com/season/abilities/storage/PlayerDataStore$StoredClass
L364:   dup
L365:   aload 5
L367:   aload_1
L368:   aload_3
L369:   invokedynamic [_183]
L374:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L379:   invokestatic Method com/season/abilities/storage/PlayerDataStore lower (Ljava/lang/String;)Ljava/lang/String;
L382:   aload_1
L383:   aload_3
L384:   invokedynamic [_187]
L389:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L394:   invokestatic Method com/season/abilities/storage/PlayerDataStore lower (Ljava/lang/String;)Ljava/lang/String;
L397:   aload_1
L398:   aload_3
L399:   invokedynamic [_188]
L404:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getString (Ljava/lang/String;)Ljava/lang/String; 2
L409:   invokestatic Method com/season/abilities/storage/PlayerDataStore lower (Ljava/lang/String;)Ljava/lang/String;
L412:   iconst_1
L413:   aload_1
L414:   aload_3
L415:   invokedynamic [_189]
L420:   iconst_1
L421:   invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L426:   invokestatic Method java/lang/Math max (II)I
L429:   aload 6
L431:   invokestatic InterfaceMethod java/util/List copyOf (Ljava/util/Collection;)Ljava/util/List;
L434:   aload 7
L436:   invokestatic InterfaceMethod java/util/Map copyOf (Ljava/util/Map;)Ljava/util/Map;
L439:   invokespecial Method com/season/abilities/storage/PlayerDataStore$StoredClass <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V
L442:   invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L447:   pop
L448:   goto L453

        .stack full
            locals Object com/season/abilities/storage/PlayerDataStore Object org/bukkit/configuration/ConfigurationSection Object java/util/Iterator Object java/lang/String
            stack Object java/lang/IllegalArgumentException
        .end stack
L451:   astore 4

        .stack chop 1
L453:   goto L138

        .stack chop 1
L456:   return
L457:   
        .linenumbertable
            L0 42
            L26 43
            L38 45
            L48 47
            L58 48
            L70 52
            L73 50
            L74 51
            L90 54
            L101 55
            L110 57
            L120 58
            L124 59
            L125 61
            L157 63
            L163 64
            L177 65
            L182 66
            L185 68
            L194 69
            L235 70
            L251 71
            L254 72
            L263 73
            L277 74
            L282 75
            L319 76
            L352 77
            L355 79
            L374 80
            L389 81
            L404 82
            L421 83
            L431 84
            L442 79
            L448 87
            L451 85
            L453 88
            L456 89
        .end linenumbertable
    .end code
.end method

.method private static lower : (Ljava/lang/String;)Ljava/lang/String;
    .code stack 2 locals 1
L0:     aload_0
L1:     ifnull L11
L4:     aload_0
L5:     invokevirtual Method java/lang/String isBlank ()Z
L8:     ifeq L15

        .stack same
L11:    aconst_null
L12:    goto L22

        .stack same
L15:    aload_0
L16:    getstatic Field java/util/Locale ROOT Ljava/util/Locale;
L19:    invokevirtual Method java/lang/String toLowerCase (Ljava/util/Locale;)Ljava/lang/String;

        .stack stack_1 Object java/lang/String
L22:    areturn
L23:    
        .linenumbertable
            L0 92
        .end linenumbertable
    .end code
.end method

.method public save : ()V
    .code stack 4 locals 7
L0:     aload_0
L1:     getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L4:     ifnonnull L18
L7:     aload_0
L8:     new org/bukkit/configuration/file/YamlConfiguration
L11:    dup
L12:    invokespecial Method org/bukkit/configuration/file/YamlConfiguration <init> ()V
L15:    putfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;

        .stack same
L18:    aload_0
L19:    getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L22:    ldc "players"
L24:    aconst_null
L25:    invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L28:    aload_0
L29:    getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L32:    invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L37:    invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L42:    astore_1

        .stack append Object java/util/Iterator
L43:    aload_1
L44:    invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L49:    ifeq L317
L52:    aload_1
L53:    invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L58:    checkcast java/util/Map$Entry
L61:    astore_2
L62:    aload_2
L63:    invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L68:    invokestatic Method java/lang/String valueOf (Ljava/lang/Object;)Ljava/lang/String;
L71:    invokedynamic [_222]
L76:    astore_3
L77:    aload_2
L78:    invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L83:    checkcast com/season/abilities/storage/PlayerDataStore$StoredClass
L86:    astore 4
L88:    aload_0
L89:    getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L92:    aload_3
L93:    invokedynamic [_127]
L98:    aload 4
L100:   invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass seasonId ()Ljava/lang/String;
L103:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L106:   aload_0
L107:   getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L110:   aload_3
L111:   invokedynamic [_183]
L116:   aload 4
L118:   invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass classId ()Ljava/lang/String;
L121:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L124:   aload_0
L125:   getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L128:   aload_3
L129:   invokedynamic [_187]
L134:   aload 4
L136:   invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass classId2 ()Ljava/lang/String;
L139:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L142:   aload_0
L143:   getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L146:   aload_3
L147:   invokedynamic [_188]
L152:   aload 4
L154:   invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass specialId ()Ljava/lang/String;
L157:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L160:   aload_0
L161:   getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L164:   aload_3
L165:   invokedynamic [_189]
L170:   aload 4
L172:   invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass slots ()I
L175:   iconst_1
L176:   if_icmple L190
L179:   aload 4
L181:   invokevirtual Method com/season/abilities/storage/PlayerDataStore$StoredClass slots ()I
L184:   invokestatic Method java/lang/Integer valueOf (I)Ljava/lang/Integer;
L187:   goto L191

        .stack full
            locals Object com/season/abilities/storage/PlayerDataStore Object java/util/Iterator Object java/util/Map$Entry Object java/lang/String Object com/season/abilities/storage/PlayerDataStore$StoredClass
            stack Object org/bukkit/configuration/file/FileConfiguration Object java/lang/String
        .end stack
L190:   aconst_null

        .stack full
            locals Object com/season/abilities/storage/PlayerDataStore Object java/util/Iterator Object java/util/Map$Entry Object java/lang/String Object [_181]
            stack Object org/bukkit/configuration/file/FileConfiguration Object java/lang/String Object java/lang/Integer
        .end stack
L191:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L194:   aload_0
L195:   getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L198:   aload_3
L199:   invokedynamic [_137]
L204:   aload 4
L206:   invokevirtual Method [_181] unlocked ()Ljava/util/List;
L209:   invokeinterface InterfaceMethod java/util/List isEmpty ()Z 1
L214:   ifeq L221
L217:   aconst_null
L218:   goto L226

        .stack full
            locals Object com/season/abilities/storage/PlayerDataStore Object java/util/Iterator Object java/util/Map$Entry Object java/lang/String Object [_181]
            stack Object org/bukkit/configuration/file/FileConfiguration Object java/lang/String
        .end stack
L221:   aload 4
L223:   invokevirtual Method [_181] unlocked ()Ljava/util/List;

        .stack full
            locals Object com/season/abilities/storage/PlayerDataStore Object java/util/Iterator Object java/util/Map$Entry Object java/lang/String Object [_181]
            stack Object org/bukkit/configuration/file/FileConfiguration Object java/lang/String Object java/lang/Object
        .end stack
L226:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L229:   aload 4
L231:   invokevirtual Method [_181] levels ()Ljava/util/Map;
L234:   invokeinterface InterfaceMethod java/util/Map isEmpty ()Z 1
L239:   ifne L314
L242:   aload 4
L244:   invokevirtual Method [_181] levels ()Ljava/util/Map;
L247:   invokeinterface InterfaceMethod java/util/Map entrySet ()Ljava/util/Set; 1
L252:   invokeinterface InterfaceMethod java/util/Set iterator ()Ljava/util/Iterator; 1
L257:   astore 5

        .stack append Object java/util/Iterator
L259:   aload 5
L261:   invokeinterface InterfaceMethod java/util/Iterator hasNext ()Z 1
L266:   ifeq L314
L269:   aload 5
L271:   invokeinterface InterfaceMethod java/util/Iterator next ()Ljava/lang/Object; 1
L276:   checkcast java/util/Map$Entry
L279:   astore 6
L281:   aload_0
L282:   getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L285:   aload_3
L286:   aload 6
L288:   invokeinterface InterfaceMethod java/util/Map$Entry getKey ()Ljava/lang/Object; 1
L293:   checkcast java/lang/String
L296:   invokedynamic [_255]
L301:   aload 6
L303:   invokeinterface InterfaceMethod java/util/Map$Entry getValue ()Ljava/lang/Object; 1
L308:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration set (Ljava/lang/String;Ljava/lang/Object;)V
L311:   goto L259

        .stack full
            locals Object com/season/abilities/storage/PlayerDataStore Object java/util/Iterator
            stack
        .end stack
L314:   goto L43
        .catch java/io/IOException from L317 to L328 using L331

        .stack chop 1
L317:   aload_0
L318:   getfield Field com/season/abilities/storage/PlayerDataStore data Lorg/bukkit/configuration/file/FileConfiguration;
L321:   aload_0
L322:   getfield Field com/season/abilities/storage/PlayerDataStore file Ljava/io/File;
L325:   invokevirtual Method org/bukkit/configuration/file/FileConfiguration save (Ljava/io/File;)V
L328:   goto L349

        .stack stack_1 Object java/io/IOException
L331:   astore_1
L332:   aload_0
L333:   getfield Field com/season/abilities/storage/PlayerDataStore plugin Lcom/season/abilities/SeasonAbilitiesPlugin;
L336:   invokevirtual Method com/season/abilities/SeasonAbilitiesPlugin getLogger ()Ljava/util/logging/Logger;
L339:   getstatic Field java/util/logging/Level SEVERE Ljava/util/logging/Level;
L342:   ldc_w "Failed to save players.yml"
L345:   aload_1
L346:   invokevirtual Method java/util/logging/Logger log (Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

        .stack same
L349:   return
L350:   
        .linenumbertable
            L0 96
            L7 97
            L18 99
            L28 100
            L62 101
            L77 102
            L88 103
            L106 104
            L124 105
            L142 106
            L160 107
            L194 108
            L229 109
            L242 110
            L281 111
            L311 112
            L314 114
            L317 116
            L328 119
            L331 117
            L332 118
            L349 120
        .end linenumbertable
    .end code
.end method

.method public get : (Ljava/util/UUID;)Ljava/util/Optional;
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L10:    checkcast [_181]
L13:    invokestatic Method java/util/Optional ofNullable (Ljava/lang/Object;)Ljava/util/Optional;
L16:    areturn
L17:    
        .linenumbertable
            L0 123
        .end linenumbertable
    .end code
    .signature (Ljava/util/UUID;)Ljava/util/Optional<Lcom/season/abilities/storage/PlayerDataStore$StoredClass;>;
.end method

.method public current : (Ljava/util/UUID;Ljava/lang/String;)Lcom/season/abilities/storage/PlayerDataStore$StoredClass;
    .code stack 9 locals 4
L0:     aload_0
L1:     getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Map get (Ljava/lang/Object;)Ljava/lang/Object; 2
L10:    checkcast [_181]
L13:    astore_3
L14:    aload_3
L15:    ifnull L33
L18:    aload_3
L19:    invokevirtual Method [_181] seasonId ()Ljava/lang/String;
L22:    aload_2
L23:    invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L26:    ifeq L33
L29:    aload_3
L30:    goto L51

        .stack append Object [_181]
L33:    new [_181]
L36:    dup
L37:    aload_2
L38:    aconst_null
L39:    aconst_null
L40:    aconst_null
L41:    iconst_1
L42:    invokestatic InterfaceMethod java/util/List of ()Ljava/util/List;
L45:    invokestatic InterfaceMethod java/util/Map of ()Ljava/util/Map;
L48:    invokespecial Method [_181] <init> (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/Map;)V

        .stack stack_1 Object [_181]
L51:    areturn
L52:    
        .linenumbertable
            L0 128
            L14 129
            L33 130
            L51 129
        .end linenumbertable
    .end code
.end method

.method public put : (Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;)V
    .code stack 3 locals 3
L0:     aload_2
L1:     invokevirtual Method [_181] isEmpty ()Z
L4:     ifeq L29
L7:     aload_2
L8:     invokevirtual Method [_181] slots ()I
L11:    iconst_1
L12:    if_icmpgt L29
L15:    aload_0
L16:    getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L19:    aload_1
L20:    invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L25:    pop
L26:    goto L41

        .stack same
L29:    aload_0
L30:    getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L33:    aload_1
L34:    aload_2
L35:    invokeinterface InterfaceMethod java/util/Map put (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object; 3
L40:    pop

        .stack same
L41:    aload_0
L42:    invokevirtual Method com/season/abilities/storage/PlayerDataStore save ()V
L45:    return
L46:    
        .linenumbertable
            L0 134
            L15 135
            L29 137
            L41 139
            L45 140
        .end linenumbertable
    .end code
.end method

.method public remove : (Ljava/util/UUID;)V
    .code stack 2 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L4:     aload_1
L5:     invokeinterface InterfaceMethod java/util/Map remove (Ljava/lang/Object;)Ljava/lang/Object; 2
L10:    pop
L11:    aload_0
L12:    invokevirtual Method com/season/abilities/storage/PlayerDataStore save ()V
L15:    return
L16:    
        .linenumbertable
            L0 143
            L11 144
            L15 145
        .end linenumbertable
    .end code
.end method

.method public clearAll : ()I
    .code stack 1 locals 2
L0:     aload_0
L1:     getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L4:     invokeinterface InterfaceMethod java/util/Map size ()I 1
L9:     istore_1
L10:    aload_0
L11:    getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L14:    invokeinterface InterfaceMethod java/util/Map clear ()V 1
L19:    aload_0
L20:    invokevirtual Method com/season/abilities/storage/PlayerDataStore save ()V
L23:    iload_1
L24:    ireturn
L25:    
        .linenumbertable
            L0 149
            L10 150
            L19 151
            L23 152
        .end linenumbertable
    .end code
.end method

.method public all : ()Ljava/util/Map;
    .code stack 1 locals 1
L0:     aload_0
L1:     getfield Field com/season/abilities/storage/PlayerDataStore cache Ljava/util/Map;
L4:     invokestatic Method java/util/Collections unmodifiableMap (Ljava/util/Map;)Ljava/util/Map;
L7:     areturn
L8:     
        .linenumbertable
            L0 156
        .end linenumbertable
    .end code
    .signature ()Ljava/util/Map<Ljava/util/UUID;Lcom/season/abilities/storage/PlayerDataStore$StoredClass;>;
.end method
.sourcefile "PlayerDataStore.java"
.nestmembers [_181]
.bootstrapmethods
.innerclasses
    [_181] com/season/abilities/storage/PlayerDataStore StoredClass public static final
    java/util/Map$Entry java/util/Map Entry public static interface abstract
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_127] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.season-id" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_137] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.unlocked" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_159] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.levels" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_181] = Class [_182]
.const [_182] = Utf8 com/season/abilities/storage/PlayerDataStore$StoredClass
.const [_183] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.class" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_187] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.class-2" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_188] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.special" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_189] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.slots" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_222] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "players.\u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.const [_255] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001.levels.\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end class
