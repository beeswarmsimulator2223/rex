-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallParticipant.ParticipantAvatar
-- Decompile time: 1.77 ms

local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Avatar = Foundation.Avatar
local AvatarSize = Foundation.Enums.AvatarSize
local View = Foundation.View

return function(a1) -- Line: 23; upvalues: React (val), View (val), Avatar (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "position-center-center anchor-center-center",
            Size = UDim2.fromOffset(a1.ringSize, a1.ringSize),
        },
        {
            SpeakingRing = if not a1.isSpeaking then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "position-center-center anchor-center-center stroke-thick stroke-system-success radius-circle",
                        testId = "friends-calling-participant-speaking",
                        Size = UDim2.fromOffset(a1.ringSize, a1.ringSize),
                    }
                ),
            Avatar = React.createElement(
                View,
                {
                    tag = "position-center-center anchor-center-center auto-xy",
                    testId = "friends-calling-participant-avatar",
                    GroupTransparency = if not a1.isDimmed then nil else 0.7,
                },
                {
                    Headshot = React.createElement(
                        Avatar,
                        {size = a1.avatarSize, userId = a1.userId}
                    ),
                }
            ),
        }
    )
end