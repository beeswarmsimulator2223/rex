-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.parseBooleanString
-- Decompile time: 0.50 ms

return function(a1) -- Line: 1; types: a1: string?
    if a1 == nil then
        return nil
    end

    local v1 = true

    if a1 ~= "true" then
        v1 = true

        if a1 ~= "True" then
            v1 = a1 == "1"
        end
    end

    return v1
end