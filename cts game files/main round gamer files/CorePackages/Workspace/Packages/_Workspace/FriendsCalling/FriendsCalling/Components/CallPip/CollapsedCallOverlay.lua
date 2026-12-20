-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallPip.CollapsedCallOverlay
-- Decompile time: 5.58 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(FriendsCalling.Components.CallParticipant.CallParticipantCard)

local ParticipantAvatar = require(FriendsCalling.Components.CallParticipant.ParticipantAvatar)
local RingingIndicator = require(FriendsCalling.Components.CallParticipant.RingingIndicator)

require(FriendsCalling.Stores.GetFriendsCallingStore)

local passInputThrough = require(FriendsCalling.Utils.passInputThrough)
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local AvatarSize = Foundation.Enums.AvatarSize
local IconName = Foundation.Enums.IconName
local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 35
    -- upvalues: FriendsCallingParticipantStatus (val), React (val), View (val), passInputThrough (val), Text (val)
    -- upvalues: RingingIndicator (val), ParticipantAvatar (val), AvatarSize (val), IconButton (val), IconName (val)
    -- upvalues: InputSize (val)
    -- types: a1: table
    local v1
    local participant = a1.participant
    local showStatusAnimation = if participant == nil then
        a1.isRinging
    else
        participant.showStatusAnimation
    local selfParticipant = a1.selfParticipant
    local u11 = false

    if selfParticipant ~= nil then
        u11 = selfParticipant.status == FriendsCallingParticipantStatus.Muted
    end

    local u15 = a1.callVolume == 0
    local createElement = React.createElement
    local v2 = {
        tag = "col align-x-center align-y-center gap-small size-full padding-medium stroke-standard stroke-default radius-large clip bg-surface-200",
        testId = "friends-calling-pip-drag-target",
        ref = a1.onDragInputTarget,
    }
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {LayoutOrder = 1, ref = passInputThrough, Size = UDim2.fromOffset(70, 70)}
    local v5 = {
        Content = if showStatusAnimation then
            React.createElement(
                View,
                {
                    tag = "row align-y-center gap-xsmall auto-xy position-center-center anchor-center-center",
                },
                {
                    Status = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-body-medium text-align-x-center content-default",
                            testId = "friends-calling-pip-ringing",
                            Text = if participant == nil then "Ringing" else participant.statusText or "",
                        }
                    ),
                    Animation = React.createElement(
                        RingingIndicator,
                        {LayoutOrder = 2, testId = "friends-calling-participant-activity"}
                    ),
                }
            )
        else
            if participant == nil then
                nil
            else
                React.createElement(
                    ParticipantAvatar,
                    {
                        ringSize = 70,
                        avatarSize = AvatarSize.XLarge,
                        isDimmed = participant.isDimmed,
                        isSpeaking = participant.isSpeaking,
                        userId = participant.userId,
                    }
                ),
    }
    v3.Avatar = createElement_2(View, v4, v5)

    if not showStatusAnimation then
        local createElement_6 = React.createElement
        v5 = {}
        local createElement_7 = React.createElement
        local v6 = {LayoutOrder = 1, isCircular = true, testId = "friends-calling-pip-speaker"}
        local HeadphonesSlash = if not u15 then IconName.Headphones else IconName.HeadphonesSlash
        v6.icon = HeadphonesSlash

        function v6.onActivated() -- Line: 86; upvalues: a1 (val), u15 (val)
            a1.onToggleConversationAudio(not u15)
        end

        v6.size = InputSize.Medium
        v5.Speaker = createElement_7(IconButton, v6)
        local createElement_8 = React.createElement
        v6 = {LayoutOrder = 2, isCircular = true, testId = "friends-calling-pip-microphone"}
        local MicrophoneSlash = if not u11 then IconName.Microphone else IconName.MicrophoneSlash
        v6.icon = MicrophoneSlash

        function v6.onActivated() -- Line: 96; upvalues: a1 (val), u11 (val)
            a1.onToggleMicrophone(not u11)
        end

        v6.size = InputSize.Medium
        v5.Microphone = createElement_8(IconButton, v6)
        v1 = createElement_6(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-x-center align-y-center gap-xsmall auto-xy padding-xsmall radius-circle bg-over-media-300",
            },
            v5
        )
    else
        v1 = nil
    end

    v3.Actions = v1

    return createElement(View, v2, v3)
end