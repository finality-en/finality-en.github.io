package com.finality.boosters;

import java.lang.reflect.Method;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;

/** LuckPerms API by reflection: temporary (never saved) group and permissions. */
final class LuckHook {
    private final Object users;
    private final Method getUser, transientData, inherited, queryOptions, groupName, toCollection, add, remove, key, builder, build, cached, permData, check, bool;

    LuckHook() throws ReflectiveOperationException {
        String a = "net.luckperms.api.";
        Object lp = Class.forName(a + "LuckPermsProvider").getMethod("get").invoke(null);
        users = Class.forName(a + "LuckPerms").getMethod("getUserManager").invoke(lp);
        Class<?> holder = Class.forName(a + "model.PermissionHolder"), map = Class.forName(a + "model.data.NodeMap"), node = Class.forName(a + "node.Node");
        getUser = Class.forName(a + "model.user.UserManager").getMethod("getUser", UUID.class);
        transientData = holder.getMethod("transientData");
        Method q;
        try { q = holder.getMethod("getQueryOptions"); } catch (NoSuchMethodException e) { q = null; }
        queryOptions = q != null ? q : Class.forName(a + "query.QueryOptions").getMethod("defaultContextualOptions");
        inherited = holder.getMethod("getInheritedGroups", Class.forName(a + "query.QueryOptions"));
        groupName = Class.forName(a + "model.group.Group").getMethod("getName");
        toCollection = map.getMethod("toCollection");
        add = map.getMethod("add", node);
        remove = map.getMethod("remove", node);
        key = node.getMethod("getKey");
        builder = node.getMethod("builder", String.class);
        build = Class.forName(a + "node.NodeBuilder").getMethod("build");
        cached = holder.getMethod("getCachedData");
        permData = Class.forName(a + "cacheddata.CachedDataManager").getMethod("getPermissionData");
        check = Class.forName(a + "cacheddata.CachedPermissionData").getMethod("checkPermission", String.class);
        bool = Class.forName(a + "util.Tristate").getMethod("asBoolean");
    }

    /** Makes the player's temporary nodes match. @return true if something changed */
    boolean apply(UUID u, boolean wantRank, boolean wantPerms, String rank, List<String> perms) throws ReflectiveOperationException {
        Object user = getUser.invoke(users, u);
        if (user == null) return false;
        Object data = transientData.invoke(user);
        Set<String> ours = new LinkedHashSet<>(perms);
        String group = rank == null || rank.isBlank() ? null : "group." + rank.toLowerCase();
        if (group != null) ours.add(group);
        Set<String> want = new LinkedHashSet<>();
        if (wantPerms) want.addAll(perms);
        if (wantRank && group != null) want.add(group);
        boolean changed = false;
        Set<String> have = new LinkedHashSet<>();
        for (Object n : List.copyOf((Collection<?>) toCollection.invoke(data))) {
            String k = (String) key.invoke(n);
            if (!ours.contains(k)) continue;
            if (want.contains(k)) have.add(k); else { remove.invoke(data, n); changed = true; }
        }
        for (String k : want) {
            if (have.contains(k) || (k.equals(group) && inherits(user, rank))) continue;
            add.invoke(data, build.invoke(builder.invoke(null, k)));
            changed = true;
        }
        return changed;
    }

    private boolean inherits(Object user, String rank) throws ReflectiveOperationException {
        for (Object g : (Collection<?>) inherited.invoke(user, queryOptions.invoke(java.lang.reflect.Modifier.isStatic(queryOptions.getModifiers()) ? null : user))) if (rank.equalsIgnoreCase((String) groupName.invoke(g))) return true;
        return false;
    }

    /** Works before the player has joined (LuckPerms loads them during pre-login). */
    boolean has(UUID u, String perm) throws ReflectiveOperationException {
        Object user = getUser.invoke(users, u);
        return user != null && (boolean) bool.invoke(check.invoke(permData.invoke(cached.invoke(user)), perm));
    }
}
