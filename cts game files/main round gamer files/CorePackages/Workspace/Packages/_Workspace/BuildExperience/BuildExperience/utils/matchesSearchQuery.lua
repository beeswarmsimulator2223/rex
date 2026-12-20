-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.matchesSearchQuery
-- Decompile time: 0.45 ms

return function(a1, a2) -- Line: 11; types: a1: string?, a2: string
    if a2 == "" then
        return true
    end

    if a1 ~= nil and a1 ~= "" then
        local v1 = string.lower(a2)
        return string.find(string.lower(a1), v1, 1, true) ~= nil
    end

    return false
end