-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameProductInfoRodux.GameProductInfoRodux.useGameProductInfoSelector
-- Decompile time: 0.88 ms

local GameProductInfoRodux = script:FindFirstAncestor("GameProductInfoRodux")
local GamesProductInfoReducer = require(GameProductInfoRodux.GamesProductInfoReducer)
local Parent = GameProductInfoRodux.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(a1) -- Line: 8; upvalues: useSelector (val), GamesProductInfoReducer (val)
    return (useSelector(function(a1_2) -- Line: 9; upvalues: GamesProductInfoReducer (upval), a1 (val)
        return a1_2[GamesProductInfoReducer.key][a1]
    end))
end