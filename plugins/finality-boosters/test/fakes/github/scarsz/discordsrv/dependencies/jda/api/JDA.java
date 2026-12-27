package github.scarsz.discordsrv.dependencies.jda.api;
public interface JDA { enum Status { CONNECTED, RECONNECT_QUEUED } Status getStatus(); default github.scarsz.discordsrv.dependencies.jda.api.entities.SelfUser getSelfUser(){return ()->"1473748586771775820";} }
