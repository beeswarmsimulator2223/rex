-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Utils.resolveGameJoinCardUniverse
-- Decompile time: 1.31 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local PresenceTypes = require(Parent.SocialCommon).Enums.PresenceTypes
local UniverseSource = require(GameJoinCard.Enums.UniverseSource)

return function(a1, a2, a3, a4)
    -- Line: 20
    -- upvalues: PresenceTypes (val), UniverseSource (val)
    -- types: a1: boolean?, a2: string?, a3: string?, a4: string?
    local v1 = if a4 == nil then "" else tostring(a4)

    if a3 == PresenceTypes.InGame and v1 ~= "" then
        return {universeId = v1, source = UniverseSource.Presence}
    end

    if a1 == true and a2 ~= nil and a2 ~= "" then
        return {universeId = a2, source = UniverseSource.Coplay}
    end

    return {universeId = v1, source = UniverseSource.Presence}
end