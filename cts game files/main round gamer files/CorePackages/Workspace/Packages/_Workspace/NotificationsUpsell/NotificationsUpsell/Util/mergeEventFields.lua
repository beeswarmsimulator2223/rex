-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.Util.mergeEventFields
-- Decompile time: 0.68 ms

return function(a1, a2) -- Line: 3; types: a1: table, a2: table?
    if a2 == nil then
        return a1
    end

    local v1 = table.clone(a1)

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end