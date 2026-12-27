package github.scarsz.discordsrv.dependencies.jda.api.entities;
public interface Guild { boolean isLoaded(); String getName(); int getBoostCount(); default TextChannel getSystemChannel(){return null;} default Member getSelfMember(){return ()->null;} default Member getMemberById(String s){return null;} }
