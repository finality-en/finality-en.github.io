package net.luckperms.api.model;
public interface PermissionHolder { net.luckperms.api.model.data.NodeMap transientData(); net.luckperms.api.query.QueryOptions getQueryOptions(); java.util.Collection<net.luckperms.api.model.group.Group> getInheritedGroups(net.luckperms.api.query.QueryOptions q); net.luckperms.api.cacheddata.CachedDataManager getCachedData(); }
