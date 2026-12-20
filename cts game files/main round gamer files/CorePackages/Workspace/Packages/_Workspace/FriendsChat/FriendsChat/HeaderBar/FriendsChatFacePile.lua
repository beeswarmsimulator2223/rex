-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.HeaderBar.FriendsChatFacePile
-- Decompile time: 1.68 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local escapeRichText = require(Parent.ChatUIPrimitives).Utils.escapeRichText
local getFacePileParticipantIds = require(script.Parent.getFacePileParticipantIds)
local useFacePilePresence = require(script.Parent.useFacePilePresence)

return function(a1)
    -- Line: 33
    -- upvalues: getFacePileParticipantIds (val), useFacePilePresence (val), React (val), UserTile (val)
    -- upvalues: LayoutMode (val), escapeRichText (val)
    -- types: a1: table
    local v1 = false

    if a1.participantUserIds ~= nil then
        v1 = #a1.participantUserIds > 0
    end

    local v2 = getFacePileParticipantIds(
        a1.participantUserIds or {},
        a1.localUserId
    )
    local v3 = useFacePilePresence(v2)

    if not v1 then
        return nil
    end

    local createElement = React.createElement
    local v4 = {
        userId = tostring(v2[1]),
        facePileSecondUserId = if not v2[2] then nil else tostring(v2[2]),
        layoutMode = LayoutMode.wide,
    }
    local titleText = if not a1.titleText then
        a1.titleText
    else
        escapeRichText(a1.titleText)
    v4.title = titleText
    v4.titleStyle = a1.titleStyle
    v4.userPresenceType = v3
    v4.onActivated = a1.onActivated
    v4.selectable = a1.selectable
    v4.customTextTruncation = Enum.TextTruncate.SplitWord

    return createElement(UserTile, v4)
end