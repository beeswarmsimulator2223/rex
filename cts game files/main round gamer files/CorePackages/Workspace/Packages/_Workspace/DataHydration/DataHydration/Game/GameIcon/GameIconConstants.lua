-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameIcon.GameIconConstants
-- Decompile time: 0.50 ms

return {
    FIntGameIconSmallSizePx = game:DefineFastInt("LuaAppGameIconSmallSizePx", 150),
    FIntGameIconLargeSizePx = game:DefineFastInt("LuaAppGameIconLargeSizePx", 512),
    sizeString = function(a1) -- Line: 4; types: a1: number
        return string.format("%dx%d", a1, a1)
    end,
}