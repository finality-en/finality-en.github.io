.version 65 0
.class public final super enum com/season/abilities/clazz/ClassManager$Availability
.super java/lang/Enum
.field public static final enum AVAILABLE Lcom/season/abilities/clazz/ClassManager$Availability;
.field public static final enum FULL Lcom/season/abilities/clazz/ClassManager$Availability;
.field public static final enum NO_PERMISSION Lcom/season/abilities/clazz/ClassManager$Availability;
.field public static final enum DISABLED Lcom/season/abilities/clazz/ClassManager$Availability;
.field public static final enum LOCKED Lcom/season/abilities/clazz/ClassManager$Availability;
.field private static final synthetic $VALUES [Lcom/season/abilities/clazz/ClassManager$Availability;

.method public static values : ()[Lcom/season/abilities/clazz/ClassManager$Availability;
    .code stack 1 locals 0
L0:     getstatic Field com/season/abilities/clazz/ClassManager$Availability $VALUES [Lcom/season/abilities/clazz/ClassManager$Availability;
L3:     invokevirtual Method [Lcom/season/abilities/clazz/ClassManager$Availability; clone ()Ljava/lang/Object;
L6:     checkcast [Lcom/season/abilities/clazz/ClassManager$Availability;
L9:     areturn
L10:    
        .linenumbertable
            L0 27
        .end linenumbertable
    .end code
.end method

.method public static valueOf : (Ljava/lang/String;)Lcom/season/abilities/clazz/ClassManager$Availability;
    .code stack 2 locals 1
L0:     ldc Class com/season/abilities/clazz/ClassManager$Availability
L2:     aload_0
L3:     invokestatic Method java/lang/Enum valueOf (Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
L6:     checkcast com/season/abilities/clazz/ClassManager$Availability
L9:     areturn
L10:    
        .linenumbertable
            L0 27
        .end linenumbertable
    .end code
    .methodparameters
        [0] mandated
    .end methodparameters
.end method

.method private <init> : (Ljava/lang/String;I)V
    .code stack 3 locals 3
L0:     aload_0
L1:     aload_1
L2:     iload_2
L3:     invokespecial Method java/lang/Enum <init> (Ljava/lang/String;I)V
L6:     return
L7:     
        .linenumbertable
            L0 27
        .end linenumbertable
    .end code
    .methodparameters
        [0] synthetic
        [0] synthetic
    .end methodparameters
    .signature ()V
.end method

.method private static synthetic $values : ()[Lcom/season/abilities/clazz/ClassManager$Availability;
    .code stack 4 locals 0
L0:     iconst_5
L1:     anewarray com/season/abilities/clazz/ClassManager$Availability
L4:     dup
L5:     iconst_0
L6:     getstatic Field com/season/abilities/clazz/ClassManager$Availability AVAILABLE Lcom/season/abilities/clazz/ClassManager$Availability;
L9:     aastore
L10:    dup
L11:    iconst_1
L12:    getstatic Field com/season/abilities/clazz/ClassManager$Availability FULL Lcom/season/abilities/clazz/ClassManager$Availability;
L15:    aastore
L16:    dup
L17:    iconst_2
L18:    getstatic Field com/season/abilities/clazz/ClassManager$Availability NO_PERMISSION Lcom/season/abilities/clazz/ClassManager$Availability;
L21:    aastore
L22:    dup
L23:    iconst_3
L24:    getstatic Field com/season/abilities/clazz/ClassManager$Availability DISABLED Lcom/season/abilities/clazz/ClassManager$Availability;
L27:    aastore
L28:    dup
L29:    iconst_4
L30:    getstatic Field com/season/abilities/clazz/ClassManager$Availability LOCKED Lcom/season/abilities/clazz/ClassManager$Availability;
L33:    aastore
L34:    areturn
L35:    
        .linenumbertable
            L0 27
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 4 locals 0
L0:     new [_1]
L3:     dup
L4:     ldc "AVAILABLE"
L6:     iconst_0
L7:     invokespecial Method [_1] <init> (Ljava/lang/String;I)V
L10:    putstatic Field [_1] AVAILABLE [_6]
L13:    new [_1]
L16:    dup
L17:    ldc "FULL"
L19:    iconst_1
L20:    invokespecial Method [_1] <init> (Ljava/lang/String;I)V
L23:    putstatic Field [_1] FULL [_6]
L26:    new [_1]
L29:    dup
L30:    ldc "NO_PERMISSION"
L32:    iconst_2
L33:    invokespecial Method [_1] <init> (Ljava/lang/String;I)V
L36:    putstatic Field [_1] NO_PERMISSION [_6]
L39:    new [_1]
L42:    dup
L43:    ldc "DISABLED"
L45:    iconst_3
L46:    invokespecial Method [_1] <init> (Ljava/lang/String;I)V
L49:    putstatic Field [_1] DISABLED [_6]
L52:    new [_1]
L55:    dup
L56:    ldc "LOCKED"
L58:    iconst_4
L59:    invokespecial Method [_1] <init> (Ljava/lang/String;I)V
L62:    putstatic Field [_1] LOCKED [_6]
L65:    invokestatic Method [_1] $values ()[Lcom/season/abilities/clazz/ClassManager$Availability;
L68:    putstatic Field [_1] $VALUES [Lcom/season/abilities/clazz/ClassManager$Availability;
L71:    return
L72:    
        .linenumbertable
            L0 27
        .end linenumbertable
    .end code
.end method
.signature Ljava/lang/Enum<Lcom/season/abilities/clazz/ClassManager$Availability;>;
.sourcefile "ClassManager.java"
.nesthost com/season/abilities/clazz/ClassManager
.innerclasses
    [_1] com/season/abilities/clazz/ClassManager Availability public static final enum
.end innerclasses
.const [_1] = Class [_2]
.const [_2] = Utf8 com/season/abilities/clazz/ClassManager$Availability
.const [_6] = Utf8 Lcom/season/abilities/clazz/ClassManager$Availability;
.end class
