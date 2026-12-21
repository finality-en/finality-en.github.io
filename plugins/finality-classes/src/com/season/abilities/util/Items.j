.version 65 0
.class public final super com/season/abilities/util/Items
.super java/lang/Object
.field private static final HIDE_KEY Lorg/bukkit/NamespacedKey;

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 20
            L4 21
        .end linenumbertable
    .end code
.end method

.method public static build : (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List;Z)Lorg/bukkit/inventory/ItemStack;
    .code stack 9 locals 6
L0:     new org/bukkit/inventory/ItemStack
L3:     dup
L4:     aload_0
L5:     invokespecial Method org/bukkit/inventory/ItemStack <init> (Lorg/bukkit/Material;)V
L8:     astore 4
L10:    aload 4
L12:    invokevirtual Method org/bukkit/inventory/ItemStack getItemMeta ()Lorg/bukkit/inventory/meta/ItemMeta;
L15:    astore 5
L17:    aload 5
L19:    aload_1
L20:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta displayName (Lnet/kyori/adventure/text/Component;)V 2
L25:    aload 5
L27:    aload_2
L28:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta lore (Ljava/util/List;)V 2
L33:    aload 5
L35:    getstatic Field org/bukkit/attribute/Attribute LUCK Lorg/bukkit/attribute/Attribute;
L38:    new org/bukkit/attribute/AttributeModifier
L41:    dup
L42:    getstatic Field com/season/abilities/util/Items HIDE_KEY Lorg/bukkit/NamespacedKey;
L45:    dconst_0
L46:    getstatic Field org/bukkit/attribute/AttributeModifier$Operation ADD_NUMBER Lorg/bukkit/attribute/AttributeModifier$Operation;
L49:    getstatic Field org/bukkit/inventory/EquipmentSlotGroup ANY Lorg/bukkit/inventory/EquipmentSlotGroup;
L52:    invokespecial Method org/bukkit/attribute/AttributeModifier <init> (Lorg/bukkit/NamespacedKey;DLorg/bukkit/attribute/AttributeModifier$Operation;Lorg/bukkit/inventory/EquipmentSlotGroup;)V
L55:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta addAttributeModifier (Lorg/bukkit/attribute/Attribute;Lorg/bukkit/attribute/AttributeModifier;)Z 3
L60:    pop
L61:    aload 5
L63:    invokestatic Method org/bukkit/inventory/ItemFlag values ()[Lorg/bukkit/inventory/ItemFlag;
L66:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta addItemFlags ([Lorg/bukkit/inventory/ItemFlag;)V 2
L71:    iload_3
L72:    ifeq L86
L75:    aload 5
L77:    iconst_1
L78:    invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L81:    invokeinterface InterfaceMethod org/bukkit/inventory/meta/ItemMeta setEnchantmentGlintOverride (Ljava/lang/Boolean;)V 2

        .stack append Object org/bukkit/inventory/ItemStack Object org/bukkit/inventory/meta/ItemMeta
L86:    aload 4
L88:    aload 5
L90:    invokevirtual Method org/bukkit/inventory/ItemStack setItemMeta (Lorg/bukkit/inventory/meta/ItemMeta;)Z
L93:    pop
L94:    aload 4
L96:    areturn
L97:    
        .linenumbertable
            L0 24
            L10 25
            L17 26
            L25 27
            L33 30
            L61 32
            L71 33
            L75 34
            L86 36
            L94 37
        .end linenumbertable
    .end code
    .signature (Lorg/bukkit/Material;Lnet/kyori/adventure/text/Component;Ljava/util/List<Lnet/kyori/adventure/text/Component;>;Z)Lorg/bukkit/inventory/ItemStack;
.end method

.method public static material : (Ljava/lang/String;Lorg/bukkit/Material;)Lorg/bukkit/Material;
    .code stack 1 locals 3
L0:     aload_0
L1:     ifnull L11
L4:     aload_0
L5:     invokevirtual Method java/lang/String isBlank ()Z
L8:     ifeq L13

        .stack same
L11:    aload_1
L12:    areturn

        .stack same
L13:    aload_0
L14:    invokestatic Method org/bukkit/Material matchMaterial (Ljava/lang/String;)Lorg/bukkit/Material;
L17:    astore_2
L18:    aload_2
L19:    ifnull L33
L22:    aload_2
L23:    invokevirtual Method org/bukkit/Material isItem ()Z
L26:    ifeq L33
L29:    aload_2
L30:    goto L34

        .stack append Object org/bukkit/Material
L33:    aload_1

        .stack stack_1 Object org/bukkit/Material
L34:    areturn
L35:    
        .linenumbertable
            L0 41
            L11 42
            L13 44
            L18 45
        .end linenumbertable
    .end code
.end method

.method static <clinit> : ()V
    .code stack 4 locals 0
L0:     new org/bukkit/NamespacedKey
L3:     dup
L4:     ldc "seasonabilities"
L6:     ldc "menu_hide"
L8:     invokespecial Method org/bukkit/NamespacedKey <init> (Ljava/lang/String;Ljava/lang/String;)V
L11:    putstatic Field com/season/abilities/util/Items HIDE_KEY Lorg/bukkit/NamespacedKey;
L14:    return
L15:    
        .linenumbertable
            L0 18
        .end linenumbertable
    .end code
.end method
.sourcefile "Items.java"
.innerclasses
    org/bukkit/attribute/AttributeModifier$Operation org/bukkit/attribute/AttributeModifier Operation public static final enum
.end innerclasses
.end class
