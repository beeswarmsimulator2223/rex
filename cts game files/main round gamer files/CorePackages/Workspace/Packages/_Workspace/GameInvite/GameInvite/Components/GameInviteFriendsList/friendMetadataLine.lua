-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.friendMetadataLine
-- Decompile time: 2.84 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local DataHydration = require(Parent.DataHydration)

require(Parent.UserList)

local UserModel = require(Parent.UserLib).Models.UserModel
local escapeRichText = require(GameInvite.utils.escapeRichText)
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType

return {
    getContextText = function(a1, a2) -- Line: 25; upvalues: UserModel (val), escapeRichText (val); types: a1: table, a2: table
        local lastLocation = a1.lastLocation

        if a1.presence == UserModel.PresenceType.IN_STUDIO then
            return a2.inStudio
        end

        if a1.presence == UserModel.PresenceType.IN_GAME
            and lastLocation ~= nil
            and lastLocation ~= "" then
            return escapeRichText(lastLocation)
        end

        return nil
    end,
    getContextTextForPresence = function(a1, a2, a3)
        -- Line: 36
        -- upvalues: PresenceType (val), escapeRichText (val)
        -- types: a2: string?, a3: table
        if a1 == PresenceType.InStudio then
            return a3.inStudio
        end

        if a1 == PresenceType.InGame and a2 ~= nil and a2 ~= "" then
            return escapeRichText(a2)
        end

        if a1 == PresenceType.Online then
            return a3.online
        end

        return nil
    end,
    getLivePresenceType = function(a1) -- Line: 52; upvalues: PresenceType (val)
        if a1.userPresenceType == PresenceType.InGame and a1.universeId == "" then
            return PresenceType.Online
        end

        return a1.userPresenceType
    end,
}