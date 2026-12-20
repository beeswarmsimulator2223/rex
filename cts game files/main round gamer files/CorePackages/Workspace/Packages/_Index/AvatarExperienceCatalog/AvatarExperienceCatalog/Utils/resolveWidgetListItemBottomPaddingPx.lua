-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.resolveWidgetListItemBottomPaddingPx
-- Decompile time: 0.42 ms

local u5 = game:DefineFastInt("WidgetPaddingSizing", 32)
return function(a1) -- Line: 24; upvalues: u5 (val); types: a1: table
    local XXLarge = a1.Padding.XXLarge
    local v1 = {
        [32] = XXLarge,
        [24] = a1.Padding.XXLarge,
        [20] = a1.Padding.XLarge,
        [16] = a1.Padding.Large,
    }

    return v1[u5] or XXLarge
end