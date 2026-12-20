-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.wasDeveloperProductTextModerated
-- Decompile time: 0.45 ms

return function(a1, a2) -- Line: 1; types: a1: string?, a2: string?
    local v1 = false

    if a1 ~= nil then
        v1 = (a2 or "") ~= a1
    end

    return v1
end