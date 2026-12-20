-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameProductInfoRodux.GameProductInfoRodux.GamesProductInfoReducer
-- Decompile time: 0.79 ms

local GameProductInfoRodux = script:FindFirstAncestor("GameProductInfoRodux")
local Parent = GameProductInfoRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local SetGamesProductInfo = require(GameProductInfoRodux.SetGamesProductInfo)

require(GameProductInfoRodux.GameProductInfo)

return {
    key = "GamesProductInfoKey",
    reducer = function(a1, a2) -- Line: 13; upvalues: SetGamesProductInfo (val), Immutable (val); types: a1: table?
        local v1 = a1 or {}
        assert(v1, "")

        if a2.type == SetGamesProductInfo.name then
            v1 = Immutable.JoinDictionaries(v1, a2.gamesProductInfo)
        end

        return v1
    end,
}