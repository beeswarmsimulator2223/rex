-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameInfosRodux.GameInfosRodux.GameInfosReducer
-- Decompile time: 1.15 ms

local Parent = script:FindFirstAncestor("GameInfosRodux").Parent
local AddGames = require(script.Parent.AddGames)
local Cryo = require(Parent.Cryo)

require(Parent.DiscoveryTypes)

local function getMergedState(a1, a2) -- Line: 12; upvalues: Cryo (val)
    local v1 = {}

    for k, v in pairs(a2) do
        if not a1[k] then
            v1[k] = a2[k]
        else
            v1[k] = (Cryo.Dictionary.join(a1[k], a2[k]))
        end
    end

    return (Cryo.Dictionary.join(a1, v1))
end

return {
    key = "GameInfosKey",
    reducer = function(a1, a2) -- Line: 26; upvalues: AddGames (val), getMergedState (val); types: a1: table?
        local v1 = a1 or {}
        assert(v1, "")

        if a2.type == AddGames.name then
            v1 = getMergedState(v1, a2.games)
        end

        return v1
    end,
}