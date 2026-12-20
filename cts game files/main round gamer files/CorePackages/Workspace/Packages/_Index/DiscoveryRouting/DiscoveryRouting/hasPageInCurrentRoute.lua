-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryRouting.DiscoveryRouting.hasPageInCurrentRoute
-- Decompile time: 0.55 ms

return function(a1, a2, a3) -- Line: 1; types: a3: boolean?
    if not a1 then
        return false
    end

    local v1 = #a1

    if a3 then
        v1 = v1 - 1
    end

    for i = 1, v1 do
        if a1[i].name == a2 then
            return true
        end
    end

    return false
end