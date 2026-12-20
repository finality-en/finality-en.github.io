.version 65 0
.class final super com/season/abilities/ability/CombatTag
.super java/lang/Object

.method private <init> : ()V
    .code stack 1 locals 1
L0:     aload_0
L1:     invokespecial Method java/lang/Object <init> ()V
L4:     return
L5:     
        .linenumbertable
            L0 5
        .end linenumbertable
    .end code
.end method

.method static tag : (Lorg/bukkit/entity/Player;Lorg/bukkit/entity/Player;)V
    .code stack 6 locals 11
L0:     aload_0
L1:     ifnull L18
L4:     aload_1
L5:     ifnull L18
L8:     aload_0
L9:     aload_1
L10:    invokeinterface InterfaceMethod org/bukkit/entity/Player equals (Ljava/lang/Object;)Z 2
L15:    ifeq L19

        .stack same
L18:    return
        .catch java/lang/Throwable from L19 to L205 using L215

        .stack same
L19:    ldc "me.chancesd.pvpmanager.player.CombatPlayer"
L21:    invokestatic Method java/lang/Class forName (Ljava/lang/String;)Ljava/lang/Class;
L24:    astore_2
L25:    aload_2
L26:    ldc "get"
L28:    iconst_1
L29:    anewarray java/lang/Class
L32:    dup
L33:    iconst_0
L34:    ldc Class org/bukkit/entity/Player
L36:    aastore
L37:    invokevirtual Method java/lang/Class getMethod (Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
L40:    astore_3
L41:    aload_3
L42:    aconst_null
L43:    iconst_1
L44:    anewarray java/lang/Object
L47:    dup
L48:    iconst_0
L49:    aload_0
L50:    aastore
L51:    invokevirtual Method java/lang/reflect/Method invoke (Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
L54:    astore 4
L56:    aload_3
L57:    aconst_null
L58:    iconst_1
L59:    anewarray java/lang/Object
L62:    dup
L63:    iconst_0
L64:    aload_1
L65:    aastore
L66:    invokevirtual Method java/lang/reflect/Method invoke (Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
L69:    astore 5
L71:    aload 4
L73:    ifnull L212
L76:    aload 5
L78:    ifnull L212
L81:    aload_2
L82:    invokevirtual Method java/lang/Class getMethods ()[Ljava/lang/reflect/Method;
L85:    astore 6
L87:    aload 6
L89:    arraylength
L90:    istore 7
L92:    iconst_0
L93:    istore 8

        .stack full
            locals Object org/bukkit/entity/Player Object org/bukkit/entity/Player Object java/lang/Class Object java/lang/reflect/Method Object java/lang/Object Object java/lang/Object Object [Ljava/lang/reflect/Method; Integer Integer
            stack
        .end stack
L95:    iload 8
L97:    iload 7
L99:    if_icmpge L212
L102:   aload 6
L104:   iload 8
L106:   aaload
L107:   astore 9
L109:   aload 9
L111:   invokevirtual Method java/lang/reflect/Method getParameterTypes ()[Ljava/lang/Class;
L114:   astore 10
L116:   aload 9
L118:   invokevirtual Method java/lang/reflect/Method getName ()Ljava/lang/String;
L121:   ldc "tag"
L123:   invokevirtual Method java/lang/String equals (Ljava/lang/Object;)Z
L126:   ifeq L206
L129:   aload 10
L131:   arraylength
L132:   iconst_2
L133:   if_icmpne L206
L136:   aload 10
L138:   iconst_0
L139:   aaload
L140:   getstatic Field java/lang/Boolean TYPE Ljava/lang/Class;
L143:   if_acmpne L206
L146:   aload 10
L148:   iconst_1
L149:   aaload
L150:   aload_2
L151:   invokevirtual Method java/lang/Class isAssignableFrom (Ljava/lang/Class;)Z
L154:   ifeq L206
L157:   aload 9
L159:   aload 4
L161:   iconst_2
L162:   anewarray java/lang/Object
L165:   dup
L166:   iconst_0
L167:   iconst_1
L168:   invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L171:   aastore
L172:   dup
L173:   iconst_1
L174:   aload 5
L176:   aastore
L177:   invokevirtual Method java/lang/reflect/Method invoke (Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
L180:   pop
L181:   aload 9
L183:   aload 5
L185:   iconst_2
L186:   anewarray java/lang/Object
L189:   dup
L190:   iconst_0
L191:   iconst_0
L192:   invokestatic Method java/lang/Boolean valueOf (Z)Ljava/lang/Boolean;
L195:   aastore
L196:   dup
L197:   iconst_1
L198:   aload 4
L200:   aastore
L201:   invokevirtual Method java/lang/reflect/Method invoke (Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
L204:   pop
L205:   return
        .catch java/lang/Throwable from L206 to L212 using L215

        .stack same_extended
L206:   iinc 8 1
L209:   goto L95

        .stack full
            locals Object org/bukkit/entity/Player Object org/bukkit/entity/Player
            stack
        .end stack
L212:   goto L216

        .stack stack_1 Object java/lang/Throwable
L215:   astore_2
        .catch java/lang/Throwable from L216 to L252 using L255

        .stack same
L216:   invokestatic Method org/bukkit/Bukkit getConsoleSender ()Lorg/bukkit/command/ConsoleCommandSender;
L219:   aload_0
L220:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L225:   invokedynamic [_73]
L230:   invokestatic Method org/bukkit/Bukkit dispatchCommand (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L233:   pop
L234:   invokestatic Method org/bukkit/Bukkit getConsoleSender ()Lorg/bukkit/command/ConsoleCommandSender;
L237:   aload_1
L238:   invokeinterface InterfaceMethod org/bukkit/entity/Player getName ()Ljava/lang/String; 1
L243:   invokedynamic [_73]
L248:   invokestatic Method org/bukkit/Bukkit dispatchCommand (Lorg/bukkit/command/CommandSender;Ljava/lang/String;)Z
L251:   pop
L252:   goto L256

        .stack stack_1 Object java/lang/Throwable
L255:   astore_2

        .stack same
L256:   return
L257:   
        .linenumbertable
            L0 9
            L19 11
            L25 12
            L41 13
            L71 14
            L109 15
            L116 16
            L157 17
            L181 18
            L205 19
            L206 14
            L212 22
            L216 25
            L234 26
            L252 27
            L256 28
        .end linenumbertable
    .end code
.end method
.sourcefile "CombatTag.java"
.bootstrapmethods
.innerclasses
    java/lang/invoke/MethodHandles$Lookup java/lang/invoke/MethodHandles Lookup public static final
.end innerclasses
.const [_73] = InvokeDynamic invokeStatic Method java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; String "pvptag \u0001" : makeConcatWithConstants (Ljava/lang/String;)Ljava/lang/String;
.end class
