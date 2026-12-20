-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.readSceneOutfitIdFromText
-- Decompile time: 0.65 ms

return function(a1) -- Line: 7; types: a1: string
    local v1 = tonumber((string.match(a1, "name=\"Name\">outfitId</string><int64 name=\"Value\">(%d+)</int64>")))

    if type(v1) == "number" and not (v1 <= 0) and v1 % 1 == 0 then
        return v1
    end

    return nil
end