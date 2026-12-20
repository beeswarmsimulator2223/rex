-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GameDetails.GameDetailErrorReducer
-- Decompile time: 1.84 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Parent = GameDetailRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local AddGameDetails = require(GameDetailRodux.GameDetails.AddGameDetails)
local SetGameDetailError = require(GameDetailRodux.GameDetails.SetGameDetailError)

return function(a1, a2) -- Line: 8; upvalues: SetGameDetailError (val), Immutable (val), AddGameDetails (val)
    local v1 = a1 or {}

    if a2.type == SetGameDetailError.name then
        return (Immutable.Set(
            v1,
            a2.universeId,
            {errorType = a2.errorType}
        ))
    end

    if a2.type == AddGameDetails.name then
        if not next(v1) then
            return v1
        end

        for k, v in pairs(a2.gameDetails) do
            if v1[k] then
                v1 = Immutable.RemoveFromDictionary(v1, k)
            end
        end
    end

    return v1
end