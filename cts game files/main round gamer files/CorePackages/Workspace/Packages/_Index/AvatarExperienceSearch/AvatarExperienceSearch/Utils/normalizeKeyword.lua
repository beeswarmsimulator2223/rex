-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.normalizeKeyword
-- Decompile time: 0.37 ms

return function(a1, a2) -- Line: 5; types: a1: string, a2: boolean?
    local v1 = (((a1:gsub("￼", "")):gsub("%s+", " ")):gsub("^%s+", "")):gsub("%s+$", "")

    if a2 then
        v1 = v1:lower()
    end

    return v1
end