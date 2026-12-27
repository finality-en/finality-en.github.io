import jdk.internal.org.objectweb.asm.*; import java.nio.file.*;
public class Patch { static int hits;
 public static void main(String[] a) throws Exception {
  Path d=Path.of(a[0]);
  go(d.resolve("com/finality/bosses/boss/BossScheduler.class"),"refreshDiscord","()V",false);
  go(d.resolve("com/finality/bosses/util/DiscordHook.class"),"send","(Lorg/bukkit/plugin/Plugin;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V",true);
  if(hits!=2) throw new Error("hits "+hits);
 }
 static void go(Path f,String n,String ds,boolean send) throws Exception {
  ClassReader r=new ClassReader(Files.readAllBytes(f)); ClassWriter w=new ClassWriter(r,ClassWriter.COMPUTE_MAXS);
  r.accept(new ClassVisitor(Opcodes.ASM8,w){ public MethodVisitor visitMethod(int ac,String m,String de,String s,String[] e){
   MethodVisitor v=super.visitMethod(ac,m,de,s,e); if(!m.equals(n)||!de.equals(ds)) return v; hits++;
   if(send) return new MethodVisitor(Opcodes.ASM8,v){ public void visitCode(){ super.visitCode(); Label go=new Label();
     visitVarInsn(25,0); visitVarInsn(25,1); visitMethodInsn(184,"com/finality/bosses/util/BossBoard","blocks","(Lorg/bukkit/plugin/Plugin;Ljava/lang/String;)Z",false);
     visitJumpInsn(153,go); visitInsn(177); visitLabel(go); visitFrame(Opcodes.F_SAME,0,null,0,null); visitInsn(0);} };
   v.visitCode(); v.visitVarInsn(25,0); v.visitFieldInsn(180,"com/finality/bosses/boss/BossScheduler","plugin","Lcom/finality/bosses/FinalityBosses;");
   v.visitMethodInsn(184,"com/finality/bosses/util/BossBoard","touch","(Lcom/finality/bosses/FinalityBosses;)V",false); v.visitInsn(177); v.visitMaxs(1,1); v.visitEnd(); return null; }},0);
  Files.write(f,w.toByteArray()); } }
