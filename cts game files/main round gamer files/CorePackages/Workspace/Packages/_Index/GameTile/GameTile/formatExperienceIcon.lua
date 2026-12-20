-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.formatExperienceIcon
-- Decompile time: 0.33 ms

return function(a1, a2) -- Line: 1; types: a1: string?, a2: string
    if a1 then
        return a1
    end

    return (("rbxthumb://type=GameIcon&id=%*&w=150&h=150"):format(a2))
end