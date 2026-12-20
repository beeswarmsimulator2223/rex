-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.GameInviteFriendRow
-- Decompile time: 7.24 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)

require(Parent.UserList)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local UserModel = require(Parent.UserLib).Models.UserModel
local GameInviteInviteButton = require(script.Parent.GameInviteInviteButton)
local friendMetadataLine = require(script.Parent.friendMetadataLine)
local FFlagGameInviteHidePresenceInOtherExperience = require(GameInvite.Flags.FFlagGameInviteHidePresenceInOtherExperience)
local FFlagGameInviteInExpLivePresence = require(GameInvite.Flags.FFlagGameInviteInExpLivePresence)
local NotificationsCommon = require(Parent.NotificationsCommon)
local isInCurrentExperience = require(GameInvite.utils.isInCurrentExperience)
local u55 = {skipFetch = true}
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local u59 = {
    [UserModel.PresenceType.ONLINE] = "Online",
    [UserModel.PresenceType.IN_GAME] = "InGame",
    [UserModel.PresenceType.IN_STUDIO] = "InStudio",
    [UserModel.PresenceType.OFFLINE] = "Offline",
}

return function(a1)
    -- Line: 47
    -- upvalues: NotificationsCommon (val), useLocalization (val), FFlagGameInviteInExpLivePresence (val)
    -- upvalues: friendMetadataLine (val), u59 (val), useGetPresenceByUserId (val), u55 (val)
    -- upvalues: FFlagGameInviteHidePresenceInOtherExperience (val), isInCurrentExperience (val), PresenceType (val)
    -- upvalues: React (val), GameInviteInviteButton (val)
    -- types: a1: table
    local v1
    local isGameInviteJoinForPioneerEnabled = NotificationsCommon.isGameInviteJoinForPioneerEnabled
    local friend = a1.friend
    local id = friend.id
    local rowNumber = a1.rowNumber
    local v2 = useLocalization({
        inStudio = "Common.Presence.Label.RobloxStudio",
        online = if FFlagGameInviteInExpLivePresence then
            "Common.Presence.Label.Online"
        else
            if not isGameInviteJoinForPioneerEnabled then nil else "Common.Presence.Label.Online",
    })
    local u69 = friendMetadataLine.getContextText(friend, v2)
    local Offline = nil

    if FFlagGameInviteInExpLivePresence or isGameInviteJoinForPioneerEnabled then
        Offline = u59[friend.presence]
        local lastLocation = friend.lastLocation
        v1 = useGetPresenceByUserId(id, u55)

        if v1 ~= nil then
            Offline = friendMetadataLine.getLivePresenceType(v1)
            lastLocation = v1.lastLocation
        end

        if FFlagGameInviteHidePresenceInOtherExperience
            and isGameInviteJoinForPioneerEnabled
            and not isInCurrentExperience(v1) then
            Offline = PresenceType.Offline
            lastLocation = nil
        end

        u69 = friendMetadataLine.getContextTextForPresence(Offline, lastLocation, v2)
    end

    local v3 = {u69}
    local v4 = React.useMemo(
        function() -- Line: 82; upvalues: u69 (ref)
            if u69 ~= nil then
                return {text = u69}
            end

            return nil
        end,
        v3
    )
    local v5 = {id, rowNumber}
    v1 = React.useMemo(
        function() -- Line: 85; upvalues: React (upval), GameInviteInviteButton (upval), id (val), rowNumber (val)
            return React.createElement(
                GameInviteInviteButton,
                {userId = id, rowNumber = rowNumber}
            )
        end,
        v5
    )
    local createRow = a1.createRow
    v5 = {contextualInfo = v4}
    v5.presence = if FFlagGameInviteInExpLivePresence then
        Offline
    else
        if not isGameInviteJoinForPioneerEnabled then u59[friend.presence] else Offline
    v5.trailingContent = v1

    return (createRow(v5))
end