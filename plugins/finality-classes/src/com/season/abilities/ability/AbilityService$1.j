.version 65 0
.class super synthetic com/season/abilities/ability/AbilityService$1
.super java/lang/Object
.field static final synthetic $SwitchMap$org$bukkit$Material [I

.method static <clinit> : ()V
    .code stack 3 locals 1
L0:     invokestatic Method org/bukkit/Material values ()[Lorg/bukkit/Material;
L3:     arraylength
L4:     newarray int
L6:     putstatic Field com/season/abilities/ability/AbilityService$1 $SwitchMap$org$bukkit$Material [I
        .catch java/lang/NoSuchFieldError from L9 to L20 using L23
L9:     getstatic Field com/season/abilities/ability/AbilityService$1 $SwitchMap$org$bukkit$Material [I
L12:    getstatic Field org/bukkit/Material MACE Lorg/bukkit/Material;
L15:    invokevirtual Method org/bukkit/Material ordinal ()I
L18:    iconst_1
L19:    iastore
L20:    goto L24

        .stack stack_1 Object java/lang/NoSuchFieldError
L23:    astore_0
        .catch java/lang/NoSuchFieldError from L24 to L35 using L38

        .stack same
L24:    getstatic Field com/season/abilities/ability/AbilityService$1 $SwitchMap$org$bukkit$Material [I
L27:    getstatic Field org/bukkit/Material TRIDENT Lorg/bukkit/Material;
L30:    invokevirtual Method org/bukkit/Material ordinal ()I
L33:    iconst_2
L34:    iastore
L35:    goto L39

        .stack stack_1 Object java/lang/NoSuchFieldError
L38:    astore_0
        .catch java/lang/NoSuchFieldError from L39 to L50 using L53

        .stack same
L39:    getstatic Field com/season/abilities/ability/AbilityService$1 $SwitchMap$org$bukkit$Material [I
L42:    getstatic Field org/bukkit/Material BOW Lorg/bukkit/Material;
L45:    invokevirtual Method org/bukkit/Material ordinal ()I
L48:    iconst_3
L49:    iastore
L50:    goto L54

        .stack stack_1 Object java/lang/NoSuchFieldError
L53:    astore_0
        .catch java/lang/NoSuchFieldError from L54 to L65 using L68

        .stack same
L54:    getstatic Field com/season/abilities/ability/AbilityService$1 $SwitchMap$org$bukkit$Material [I
L57:    getstatic Field org/bukkit/Material CROSSBOW Lorg/bukkit/Material;
L60:    invokevirtual Method org/bukkit/Material ordinal ()I
L63:    iconst_4
L64:    iastore
L65:    goto L69

        .stack stack_1 Object java/lang/NoSuchFieldError
L68:    astore_0

        .stack same
L69:    return
L70:    
        .linenumbertable
            L0 405
        .end linenumbertable
    .end code
.end method
.sourcefile "AbilityService.java"
.enclosing method com/season/abilities/ability/AbilityService [0]
.nesthost com/season/abilities/ability/AbilityService
.innerclasses
    com/season/abilities/ability/AbilityService$1 [0] [0] static synthetic
.end innerclasses
.end class
