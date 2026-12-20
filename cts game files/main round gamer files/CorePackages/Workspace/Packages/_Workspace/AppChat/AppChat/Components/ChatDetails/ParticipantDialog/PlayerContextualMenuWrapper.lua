-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantDialog.PlayerContextualMenuWrapper
-- Decompile time: 5.70 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Component = require(Parent.PlayerContextualMenu).Component
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local UIBlox = require(Parent.UIBlox)
local Responsive = require(Parent.Responsive)
local memo = React.memo
local Images = UIBlox.App.ImageSet.Images
local Interactable = UIBlox.Core.Control.Interactable
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local u40 = (require(AppChat.Logger)):new(script.Name)

require(AppChat.types)

local useGetFriendshipStatus = require(Parent.FriendsHydrationReact).useGetFriendshipStatus
local FFlagSkipBlockModal = SharedFlags.FFlagSkipBlockModal
local useGetPresenceByUserId = (require(Parent.FriendsCommon)).Hooks.useGetPresenceByUserId

function PlayerContextualMenuWrapper(a1)
    -- Line: 36
    -- upvalues: Responsive (val), useGetPresenceByUserId (val), useGetFriendshipStatus (val), useIsInExperience (val)
    -- upvalues: React (val), Interactable (val), Component (val), u40 (val), FFlagSkipBlockModal (val), Images (val)
    -- types: a1: table
    local v1 = Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)
    local v2 = useGetPresenceByUserId(a1.participantId)
    local v3 = if not v2 then
        nil
    else
        {
            locationString = v2.lastLocation,
            locationPlaceId = if v2.placeId == "" then nil else v2.placeId,
            locationRootPlaceId = if v2.rootPlaceId == "" then nil else v2.rootPlaceId,
            locationUniverseId = if v2.universeId == "" then nil else v2.universeId,
            status = v2.userPresenceType,
        }
    local v4 = useGetFriendshipStatus(a1.participantId)
    local v5 = not useIsInExperience()
    local createElement = React.createElement
    local v6 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        onStateChanged = function() -- Line: 60
        end,
        Selectable = false,
    }
    v6[React.Event.Activated] = a1.onDismiss
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        enableExperienceCTAs = v5,
        subjectPresence = v3,
        subjectUserId = a1.participantId,
        robloxFriendshipStatus = v4,
        closeCentralOverlayThunk = function() -- Line: 72
        end,
    }
    local openReportUser = a1.openReportUser
        and function() -- Line: 73; upvalues: u40 (upval), a1 (val)
            u40:info("User activated reportUser | userId: {}, conversationId: {}", a1.participantId, a1.conversationId)
            a1.openReportUser(a1.participantId, a1.conversationId)
        end
    v8.onReportActivated = openReportUser
    local openBlockingModal = a1.openBlockingModal
        and function() -- Line: 82; upvalues: a1 (val)
            a1.openBlockingModal(a1.participantId, a1.conversationId)
        end
    v8.onBlockActivated = openBlockingModal
    v8.skipBlockModal = FFlagSkipBlockModal
    v8.additionalButtons = if not a1.showRemoveUserButton then
        nil
    else
        {
            {
                icon = Images["icons/actions/leave"],
                text = a1.removeFromGroupText,
                onActivated = function() -- Line: 93; upvalues: a1 (val)
                    a1.openRemoveUserDialog(a1.participantId, a1.conversationId)
                end,
            },
        }
    v8.width = UDim.new(0, if not v1 then 400 else 300)
    v7.PCM = createElement_2(Component, v8)

    return createElement(Interactable, v6, v7)
end

return memo(PlayerContextualMenuWrapper)