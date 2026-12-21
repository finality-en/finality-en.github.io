.version 65 0
.class public final super com/season/abilities/util/Xp
.super java/lang/Object

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 8
            L4 9
        .end linenumbertable
    .end code
.end method

.method public static toNext : (I)I
    .code stack 2 locals 1
L0:     iload_0
L1:     bipush 31
L3:     if_icmplt L15
L6:     bipush 9
L8:     iload_0
L9:     imul
L10:    sipush 158
L13:    isub
L14:    ireturn

        .stack same
L15:    iload_0
L16:    bipush 16
L18:    if_icmplt L28
L21:    iconst_5
L22:    iload_0
L23:    imul
L24:    bipush 38
L26:    isub
L27:    ireturn

        .stack same
L28:    iconst_2
L29:    iload_0
L30:    imul
L31:    bipush 7
L33:    iadd
L34:    ireturn
L35:    
        .linenumbertable
            L0 13
            L6 14
            L15 16
            L21 17
            L28 19
        .end linenumbertable
    .end code
.end method

.method public static forLevel : (I)J
    .code stack 6 locals 3
L0:     iload_0
L1:     i2l
L2:     lstore_1
L3:     iload_0
L4:     bipush 16
L6:     if_icmpgt L19
L9:     lload_1
L10:    lload_1
L11:    lmul
L12:    ldc2_w 6L
L15:    lload_1
L16:    lmul
L17:    ladd
L18:    lreturn

        .stack append Long
L19:    iload_0
L20:    bipush 31
L22:    if_icmpgt L49
L25:    ldc2_w 2.5e0
L28:    lload_1
L29:    l2d
L30:    dmul
L31:    lload_1
L32:    l2d
L33:    dmul
L34:    ldc2_w 4.05e1
L37:    lload_1
L38:    l2d
L39:    dmul
L40:    dsub
L41:    ldc2_w 3.6e2
L44:    dadd
L45:    invokestatic Method java/lang/Math round (D)J
L48:    lreturn

        .stack same
L49:    ldc2_w 4.5e0
L52:    lload_1
L53:    l2d
L54:    dmul
L55:    lload_1
L56:    l2d
L57:    dmul
L58:    ldc2_w 1.625e2
L61:    lload_1
L62:    l2d
L63:    dmul
L64:    dsub
L65:    ldc2_w 2.22e3
L68:    dadd
L69:    invokestatic Method java/lang/Math round (D)J
L72:    lreturn
L73:    
        .linenumbertable
            L0 24
            L3 25
            L9 26
            L19 28
            L25 29
            L49 31
        .end linenumbertable
    .end code
.end method

.method public static levelFor : (J)I
    .code stack 4 locals 3
L0:     iconst_0
L1:     istore_2

        .stack append Integer
L2:     iload_2
L3:     iconst_1
L4:     iadd
L5:     invokestatic Method com/season/abilities/util/Xp forLevel (I)J
L8:     lload_0
L9:     lcmp
L10:    ifgt L19
L13:    iinc 2 1
L16:    goto L2

        .stack same
L19:    iload_2
L20:    ireturn
L21:    
        .linenumbertable
            L0 36
            L2 37
            L13 38
            L19 40
        .end linenumbertable
    .end code
.end method

.method public static total : (Lorg/bukkit/entity/Player;)J
    .code stack 4 locals 1
L0:     aload_0
L1:     invokeinterface InterfaceMethod org/bukkit/entity/Player getLevel ()I 1
L6:     invokestatic Method com/season/abilities/util/Xp forLevel (I)J
L9:     aload_0
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player getExp ()F 1
L15:    aload_0
L16:    invokeinterface InterfaceMethod org/bukkit/entity/Player getLevel ()I 1
L21:    invokestatic Method com/season/abilities/util/Xp toNext (I)I
L24:    i2f
L25:    fmul
L26:    invokestatic Method java/lang/Math round (F)I
L29:    i2l
L30:    ladd
L31:    lreturn
L32:    
        .linenumbertable
            L0 45
        .end linenumbertable
    .end code
.end method

.method public static take : (Lorg/bukkit/entity/Player;J)V
    .code stack 6 locals 8
L0:     lconst_0
L1:     aload_0
L2:     invokestatic Method com/season/abilities/util/Xp total (Lorg/bukkit/entity/Player;)J
L5:     lload_1
L6:     lsub
L7:     invokestatic Method java/lang/Math max (JJ)J
L10:    lstore_3
L11:    lload_3
L12:    invokestatic Method com/season/abilities/util/Xp levelFor (J)I
L15:    istore 5
L17:    lload_3
L18:    iload 5
L20:    invokestatic Method com/season/abilities/util/Xp forLevel (I)J
L23:    lsub
L24:    lstore 6
L26:    aload_0
L27:    iload 5
L29:    invokeinterface InterfaceMethod org/bukkit/entity/Player setLevel (I)V 2
L34:    aload_0
L35:    fconst_0
L36:    ldc 9.999e-1f
L38:    lload 6
L40:    l2f
L41:    iload 5
L43:    invokestatic Method com/season/abilities/util/Xp toNext (I)I
L46:    i2f
L47:    fdiv
L48:    invokestatic Method java/lang/Math min (FF)F
L51:    invokestatic Method java/lang/Math max (FF)F
L54:    invokeinterface InterfaceMethod org/bukkit/entity/Player setExp (F)V 2
L59:    return
L60:    
        .linenumbertable
            L0 50
            L11 51
            L17 52
            L26 53
            L34 54
            L59 55
        .end linenumbertable
    .end code
.end method

.method public static bar : (DILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .code stack 6 locals 8
L0:     dconst_0
L1:     dconst_1
L2:     dload_0
L3:     invokestatic Method java/lang/Math min (DD)D
L6:     invokestatic Method java/lang/Math max (DD)D
L9:     iload_2
L10:    i2d
L11:    dmul
L12:    invokestatic Method java/lang/Math round (D)J
L15:    l2i
L16:    istore 7
L18:    aload 5
L20:    aload_3
L21:    iload 7
L23:    invokevirtual Method java/lang/String repeat (I)Ljava/lang/String;
L26:    aload 6
L28:    aload 4
L30:    iload_2
L31:    iload 7
L33:    isub
L34:    invokevirtual Method java/lang/String repeat (I)Ljava/lang/String;
L37:    invokedynamic [_88]
L42:    areturn
L43:    
        .linenumbertable
            L0 59
            L18 60
        .end linenumbertable
    .end code
.end method
.sourcefile "Xp.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_88] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "\u0001\u0001\u0001\u0001" : makeConcatWithConstants (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end class
