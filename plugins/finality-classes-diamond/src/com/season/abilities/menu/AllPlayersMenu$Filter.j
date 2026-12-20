.version 65 0
.class public final super enum com/season/abilities/menu/AllPlayersMenu$Filter
.super java/lang/Enum
.field public static final enum ALL Lcom/season/abilities/menu/AllPlayersMenu$Filter;
.field public static final enum SPECIAL Lcom/season/abilities/menu/AllPlayersMenu$Filter;
.field public static final enum DEFAULT Lcom/season/abilities/menu/AllPlayersMenu$Filter;
.field private static final synthetic $VALUES [Lcom/season/abilities/menu/AllPlayersMenu$Filter;

.method public static values : ()[Lcom/season/abilities/menu/AllPlayersMenu$Filter;
    .code stack 1 locals 0
L0:     getstatic Field com/season/abilities/menu/AllPlayersMenu$Filter $VALUES [Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L3:     invokevirtual Method [Lcom/season/abilities/menu/AllPlayersMenu$Filter; clone ()Ljava/lang/Object;
L6:     checkcast [Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L9:     areturn
L10:    
        .linenumbertable
            L0 31
        .end linenumbertable
    .end code
.end method

.method public static valueOf : (Ljava/lang/String;)Lcom/season/abilities/menu/AllPlayersMenu$Filter;
    .code stack 2 locals 1
L0:     ldc Class com/season/abilities/menu/AllPlayersMenu$Filter
L2:     aload_0
L3:     invokestatic Method java/lang/Enum valueOf (Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
L6:     checkcast com/season/abilities/menu/AllPlayersMenu$Filter
L9:     areturn
L10:    
        .linenumbertable
            L0 31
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
            L0 31
        .end linenumbertable
    .end code
    .methodparameters
        [0] synthetic
        [0] synthetic
    .end methodparameters
    .signature ()V
.end method

.method private static synthetic $values : ()[Lcom/season/abilities/menu/AllPlayersMenu$Filter;
    .code stack 4 locals 0
L0:     iconst_3
L1:     anewarray com/season/abilities/menu/AllPlayersMenu$Filter
L4:     dup
L5:     iconst_0
L6:     getstatic Field com/season/abilities/menu/AllPlayersMenu$Filter ALL Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L9:     aastore
L10:    dup
L11:    iconst_1
L12:    getstatic Field com/season/abilities/menu/AllPlayersMenu$Filter SPECIAL Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L15:    aastore
L16:    dup
L17:    iconst_2
L18:    getstatic Field com/season/abilities/menu/AllPlayersMenu$Filter DEFAULT Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L21:    aastore
L22:    areturn
L23:    
        .linenumbertable
            L0 31
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 4 locals 0
L0:     new com/season/abilities/menu/AllPlayersMenu$Filter
L3:     dup
L4:     ldc "ALL"
L6:     iconst_0
L7:     invokespecial Method com/season/abilities/menu/AllPlayersMenu$Filter <init> (Ljava/lang/String;I)V
L10:    putstatic Field com/season/abilities/menu/AllPlayersMenu$Filter ALL Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L13:    new com/season/abilities/menu/AllPlayersMenu$Filter
L16:    dup
L17:    ldc "SPECIAL"
L19:    iconst_1
L20:    invokespecial Method com/season/abilities/menu/AllPlayersMenu$Filter <init> (Ljava/lang/String;I)V
L23:    putstatic Field com/season/abilities/menu/AllPlayersMenu$Filter SPECIAL Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L26:    new com/season/abilities/menu/AllPlayersMenu$Filter
L29:    dup
L30:    ldc "DEFAULT"
L32:    iconst_2
L33:    invokespecial Method com/season/abilities/menu/AllPlayersMenu$Filter <init> (Ljava/lang/String;I)V
L36:    putstatic Field com/season/abilities/menu/AllPlayersMenu$Filter DEFAULT Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L39:    invokestatic Method com/season/abilities/menu/AllPlayersMenu$Filter $values ()[Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L42:    putstatic Field com/season/abilities/menu/AllPlayersMenu$Filter $VALUES [Lcom/season/abilities/menu/AllPlayersMenu$Filter;
L45:    return
L46:    
        .linenumbertable
            L0 31
        .end linenumbertable
    .end code
.end method
.signature Ljava/lang/Enum<Lcom/season/abilities/menu/AllPlayersMenu$Filter;>;
.sourcefile "AllPlayersMenu.java"
.nesthost com/season/abilities/menu/AllPlayersMenu
.innerclasses
    com/season/abilities/menu/AllPlayersMenu$Filter com/season/abilities/menu/AllPlayersMenu Filter public static final enum
.end innerclasses
.end class
