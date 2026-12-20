-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallParticipant.CallParticipantCard
-- Decompile time: 7.82 ms

local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ParticipantAvatar = require(script.Parent.ParticipantAvatar)
local RingingIndicator = require(script.Parent.RingingIndicator)
local AvatarSize = Foundation.Enums.AvatarSize
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function useAbsoluteSize() -- Line: 33; upvalues: React (val)
    local u3 = React.useRef(nil)
    local v1, u8 = React.useState(Vector2.zero)

    React.useEffect(
        function() -- Line: 37; upvalues: u3 (val), u8 (val)
            local current = u3.current

            if current == nil then
                return
            end

            u8(current.AbsoluteSize)

            local u13 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 42
                -- upvalues: u8 (upval), current (val)
                u8(current.AbsoluteSize)
            end)

            return function() -- Line: 47; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        {}
    )

    return u3, v1
end

return function(a1)
    -- Line: 55
    -- upvalues: useTokens (val), useAbsoluteSize (val), React (val), View (val), ParticipantAvatar (val)
    -- upvalues: AvatarSize (val), Icon (val), IconName (val), IconSize (val), Text (val), RingingIndicator (val)
    local v1
    local v2 = useTokens()
    local v3, v4 = useAbsoluteSize()
    local v5, v6 = useAbsoluteSize()
    local Size_2600 = v2.Size.Size_2600
    local Medium = v2.Padding.Medium
    local v7 = UDim2.fromScale(0.5, 0.5)
    local v8 = 1

    if 0 < v4.X and 0 < v4.Y then
        local v9 = v4.Y - v6.Y
        local v10 = math.min(Size_2600, v4.X - 2 * Medium, v9 - Medium)
        v8 = math.max(v10, 0) / Size_2600
        v7 = UDim2.new(0.5, 0, 0, (math.min(v4.Y / 2, v9 - v10 / 2)))
    end

    local createElement = React.createElement
    local v11 = {
        tag = "size-full stroke-standard stroke-default radius-large clip bg-surface-200",
        ref = v3,
        testId = a1.testId,
    }
    local v12 = {
        Avatar = React.createElement(
            View,
            {
                tag = "anchor-center-center",
                Position = v7,
                Size = UDim2.fromOffset(Size_2600, Size_2600),
                scale = v8,
            },
            {
                Avatar = React.createElement(
                    ParticipantAvatar,
                    {
                        avatarSize = AvatarSize.Pictogram,
                        isDimmed = a1.isDimmed,
                        isSpeaking = a1.isSpeaking,
                        ringSize = Size_2600,
                        userId = a1.userId,
                    }
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v13 = {
        NameRow = React.createElement(
            View,
            {LayoutOrder = 1, tag = "row align-y-center gap-xsmall size-full-0 auto-y"},
            {
                Muted = if not a1.isMuted then
                    nil
                else
                    React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            testId = "friends-calling-participant-muted",
                            name = IconName.MicrophoneSlash,
                            size = IconSize.Small,
                        }
                    ),
                Name = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "shrink auto-xy text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
                        testId = "friends-calling-participant-name",
                        Text = a1.name,
                    }
                ),
            }
        ),
    }

    if a1.statusText == nil then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {LayoutOrder = 2, tag = "row align-y-center gap-xsmall size-full-0 auto-y"},
            {
                Status = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "shrink auto-xy text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default",
                        testId = "friends-calling-participant-status",
                        Text = a1.statusText,
                    }
                ),
                Animation = if not a1.showStatusAnimation then
                    nil
                else
                    React.createElement(
                        RingingIndicator,
                        {LayoutOrder = 2, testId = "friends-calling-participant-activity"}
                    ),
            }
        )
    end

    v13.StatusRow = v1
    v12.Footer = createElement_4(
        View,
        {
            tag = "col gap-xsmall position-bottom-left anchor-bottom-left size-full-0 auto-y padding-medium",
            ref = v5,
        },
        v13
    )

    return createElement(View, v11, v12)
end