.version 65 0
.class final super com/season/abilities/roll/RollMenu$Spin
.super java/lang/Object
.field final player Lorg/bukkit/entity/Player;
.field final holder Lcom/season/abilities/roll/RollMenu$Holder;
.field final strip Ljava/util/List; .fieldattributes
    .signature Ljava/util/List<Lcom/season/abilities/roll/RollMenu$Tile;>;
.end fieldattributes
.field final result Lcom/season/abilities/roll/RollMenu$Tile;
.field final near Lcom/season/abilities/clazz/PlayerClass;
.field final steps I
.field pos I
.field task Lorg/bukkit/scheduler/BukkitTask;
.field done Z

.method <init> : (Lcom/season/abilities/roll/RollMenu;Lorg/bukkit/entity/Player;Lcom/season/abilities/roll/RollMenu$Holder;Ljava/util/List;)V
    .code stack 6 locals 7
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     aload_0
L5:     new java/util/ArrayList
L8:     dup
L9:     invokespecial Method java/util/ArrayList <init> ()V
L12:    putfield Field com/season/abilities/roll/RollMenu$Spin strip Ljava/util/List;
L15:    aload_0
L16:    aload_2
L17:    putfield Field com/season/abilities/roll/RollMenu$Spin player Lorg/bukkit/entity/Player;
L20:    aload_0
L21:    aload_3
L22:    putfield Field com/season/abilities/roll/RollMenu$Spin holder Lcom/season/abilities/roll/RollMenu$Holder;
L25:    aload_1
L26:    invokevirtual Method com/season/abilities/roll/RollMenu trashItems ()Ljava/util/List;
L29:    astore 5
L31:    aload_0
L32:    aload_1
L33:    aload 4
L35:    aload 5
L37:    invokevirtual Method com/season/abilities/roll/RollMenu pickTile (Ljava/util/List;Ljava/util/List;)Lcom/season/abilities/roll/RollMenu$Tile;
L40:    putfield Field com/season/abilities/roll/RollMenu$Spin result Lcom/season/abilities/roll/RollMenu$Tile;
L43:    aload_0
L44:    bipush 20
L46:    aload_1
L47:    invokevirtual Method com/season/abilities/roll/RollMenu cfg ()Lorg/bukkit/configuration/ConfigurationSection;
L50:    ldc "spin.steps"
L52:    bipush 38
L54:    invokeinterface InterfaceMethod org/bukkit/configuration/ConfigurationSection getInt (Ljava/lang/String;I)I 3
L59:    invokestatic Method java/lang/Math max (II)I
L62:    putfield Field com/season/abilities/roll/RollMenu$Spin steps I
L65:    iconst_0
L66:    istore 6

        .stack full
            locals Object com/season/abilities/roll/RollMenu$Spin Object com/season/abilities/roll/RollMenu Object org/bukkit/entity/Player Object com/season/abilities/roll/RollMenu$Holder Object java/util/List Object java/util/List Integer
            stack
        .end stack
L68:    iload 6
L70:    aload_0
L71:    getfield Field com/season/abilities/roll/RollMenu$Spin steps I
L74:    bipush 9
L76:    iadd
L77:    if_icmpge L104
L80:    aload_0
L81:    getfield Field com/season/abilities/roll/RollMenu$Spin strip Ljava/util/List;
L84:    aload_1
L85:    aload 4
L87:    aload 5
L89:    invokevirtual Method com/season/abilities/roll/RollMenu pickTile (Ljava/util/List;Ljava/util/List;)Lcom/season/abilities/roll/RollMenu$Tile;
L92:    invokeinterface InterfaceMethod java/util/List add (Ljava/lang/Object;)Z 2
L97:    pop
L98:    iinc 6 1
L101:   goto L68

        .stack chop 1
L104:   aload_0
L105:   getfield Field com/season/abilities/roll/RollMenu$Spin strip Ljava/util/List;
L108:   aload_0
L109:   getfield Field com/season/abilities/roll/RollMenu$Spin steps I
L112:   iconst_4
L113:   iadd
L114:   aload_0
L115:   getfield Field com/season/abilities/roll/RollMenu$Spin result Lcom/season/abilities/roll/RollMenu$Tile;
L118:   invokeinterface InterfaceMethod java/util/List set (ILjava/lang/Object;)Ljava/lang/Object; 3
L123:   pop
L124:   aload_0
L125:   aload_0
L126:   getfield Field com/season/abilities/roll/RollMenu$Spin result Lcom/season/abilities/roll/RollMenu$Tile;
L129:   invokevirtual Method com/season/abilities/roll/RollMenu$Tile isTrash ()Z
L132:   ifeq L144
L135:   aload_1
L136:   aload 4
L138:   invokevirtual Method com/season/abilities/roll/RollMenu nearMiss (Ljava/util/List;)Lcom/season/abilities/clazz/PlayerClass;
L141:   goto L145

        .stack stack_1 Object com/season/abilities/roll/RollMenu$Spin
L144:   aconst_null

        .stack full
            locals Object com/season/abilities/roll/RollMenu$Spin Object com/season/abilities/roll/RollMenu Object org/bukkit/entity/Player Object com/season/abilities/roll/RollMenu$Holder Object java/util/List Object java/util/List
            stack Object com/season/abilities/roll/RollMenu$Spin Object com/season/abilities/clazz/PlayerClass
        .end stack
L145:   putfield Field com/season/abilities/roll/RollMenu$Spin near Lcom/season/abilities/clazz/PlayerClass;
L148:   aload_0
L149:   getfield Field com/season/abilities/roll/RollMenu$Spin near Lcom/season/abilities/clazz/PlayerClass;
L152:   ifnull L183
L155:   aload_0
L156:   getfield Field com/season/abilities/roll/RollMenu$Spin strip Ljava/util/List;
L159:   aload_0
L160:   getfield Field com/season/abilities/roll/RollMenu$Spin steps I
L163:   iconst_5
L164:   iadd
L165:   new com/season/abilities/roll/RollMenu$Tile
L168:   dup
L169:   aload_0
L170:   getfield Field com/season/abilities/roll/RollMenu$Spin near Lcom/season/abilities/clazz/PlayerClass;
L173:   aconst_null
L174:   invokespecial Method com/season/abilities/roll/RollMenu$Tile <init> (Lcom/season/abilities/clazz/PlayerClass;Lcom/season/abilities/roll/RollMenu$Trash;)V
L177:   invokeinterface InterfaceMethod java/util/List set (ILjava/lang/Object;)Ljava/lang/Object; 3
L182:   pop

        .stack same
L183:   return
L184:   
        .linenumbertable
            L0 251
            L4 243
            L15 252
            L20 253
            L25 254
            L31 255
            L43 256
            L65 257
            L80 258
            L98 257
            L104 260
            L124 262
            L148 263
            L155 264
            L183 266
        .end linenumbertable
    .end code
    .methodparameters
        [0] final synthetic
        [0]
        [0]
        [0]
    .end methodparameters
    .signature (Lorg/bukkit/entity/Player;Lcom/season/abilities/roll/RollMenu$Holder;Ljava/util/List<Lcom/season/abilities/clazz/PlayerClass;>;)V
.end method
.sourcefile "RollMenu.java"
.nesthost com/season/abilities/roll/RollMenu
.innerclasses
    com/season/abilities/roll/RollMenu$Spin com/season/abilities/roll/RollMenu Spin private final
    com/season/abilities/roll/RollMenu$Holder com/season/abilities/roll/RollMenu Holder public static final
    com/season/abilities/roll/RollMenu$Tile com/season/abilities/roll/RollMenu Tile private static final
    com/season/abilities/roll/RollMenu$Trash com/season/abilities/roll/RollMenu Trash private static final
.end innerclasses
.end class
