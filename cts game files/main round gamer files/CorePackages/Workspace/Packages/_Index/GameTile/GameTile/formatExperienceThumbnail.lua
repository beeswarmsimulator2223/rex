-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.formatExperienceThumbnail
-- Decompile time: 0.48 ms

return function(a1, a2, a3) -- Line: 1; types: a1: string?, a2: string, a3: boolean?
    local v1 = 384
    local v2 = 216

    if a3 then
        v1 = 768
        v2 = 432
    end

    if a1 and a1 ~= "0" then
        return (("rbxthumb://type=Asset&id=%*&w=%*&h=%*"):format(a1, v1, v2))
    end

    return (("rbxthumb://type=GameThumbnail&id=%*&w=%*&h=%*"):format(a2, v1, v2))
end