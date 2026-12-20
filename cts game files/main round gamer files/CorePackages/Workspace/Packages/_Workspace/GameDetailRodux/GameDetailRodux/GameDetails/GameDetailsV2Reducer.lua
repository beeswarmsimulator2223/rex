-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GameDetails.GameDetailsV2Reducer
-- Decompile time: 1.07 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Parent = GameDetailRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local AddGameDetailsV2 = require(GameDetailRodux.GameDetails.AddGameDetailsV2)

return function(a1, a2) -- Line: 9; upvalues: AddGameDetailsV2 (val), Immutable (val)
    local v1 = a1 or {}

    if a2.type == AddGameDetailsV2.name then
        v1 = Immutable.JoinDictionaries(v1, a2.gameDetails)
    end

    return v1
end