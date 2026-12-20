-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getUserIdsFromString
-- Decompile time: 0.48 ms

return function(a1) -- Line: 1; types: a1: string
    local v1 = {}

    for i, j in (string.split(a1, ",")) do
        if tonumber(j) then
            v1[j] = true
        end
    end

    return v1
end