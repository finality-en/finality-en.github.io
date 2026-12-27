package net.luckperms.api.node;
public interface Node { String getKey(); static NodeBuilder builder(String k){ return () -> () -> k; } }
