-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GameDetails.GameDetailReducer
-- Decompile time: 0.81 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Parent = GameDetailRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local AddGameDetails = require(GameDetailRodux.GameDetails.AddGameDetails)

return function(a1, a2) -- Line: 8; upvalues: AddGameDetails (val), Immutable (val)
    local v1 = a1 or {}

    if a2.type == AddGameDetails.name then
        v1 = Immutable.JoinDictionaries(v1, a2.gameDetails)
    end

    return v1
end