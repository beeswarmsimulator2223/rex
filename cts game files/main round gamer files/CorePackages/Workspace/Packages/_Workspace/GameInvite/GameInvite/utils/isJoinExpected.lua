-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.isJoinExpected
-- Decompile time: 1.09 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local DataHydration = require(Parent.DataHydration)
local UserModel = require(Parent.UserLib).Models.UserModel
local isInThisServer = require(script.Parent.isInThisServer)
local InGame = DataHydration.Presence.PresenceEnums.PresenceType.InGame

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: InGame (val), isInThisServer (val), UserModel (val)
    -- types: a2: table?, a3: string
    local v1

    if a1 ~= nil then
        v1 = false

        if a1.userPresenceType == InGame then
            v1 = not isInThisServer(a1, a3)
        end

        return v1
    end

    v1 = true

    if a2 ~= nil then
        v1 = a2.presence == UserModel.PresenceType.IN_GAME
    end

    return v1
end