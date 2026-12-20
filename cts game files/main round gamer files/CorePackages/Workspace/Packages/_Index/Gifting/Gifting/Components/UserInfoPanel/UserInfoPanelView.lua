-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.UserInfoPanel.UserInfoPanelView
-- Decompile time: 3.00 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Avatar = Foundation.Avatar
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local AvatarSize = Foundation.Enums.AvatarSize
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local useTokens = Foundation.Hooks.useTokens

local function renderDetail(a1, a2, a3, a4, a5)
    -- Line: 32
    -- upvalues: React (val), View (val), Icon (val), IconVariant (val), IconSize (val), Text (val)
    -- types: a1: string, a2: string, a4: string, a5: number
    return React.createElement(
        View,
        {tag = "row align-y-center gap-xsmall auto-xy", testId = a4, LayoutOrder = a5},
        {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = a2,
                    variant = IconVariant.Filled,
                    size = IconSize.XSmall,
                    style = a3,
                    testId = ("%*-icon"):format(a4),
                }
            ),
            Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium content-default text-no-wrap",
                    LayoutOrder = 2,
                    Text = a1,
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 60
    -- upvalues: useTokens (val), React (val), View (val), Avatar (val), AvatarSize (val), Text (val)
    -- upvalues: renderDetail (val), IconName (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = tonumber(a1.userId)
    local v3 = true

    if a1.friendDurationText == nil then
        v3 = true

        if a1.mutualFriendsText == nil then
            v3 = a1.joinedText ~= nil
        end
    end

    local createElement = React.createElement
    local v4 = {
        tag = "col align-x-center gap-large size-full-0 auto-y padding-large radius-large bg-shift-100",
        testId = "UserInfoPanelView",
        LayoutOrder = a1.LayoutOrder,
    }
    local v5 = {
        Identity = React.createElement(
            View,
            {tag = "col align-x-center gap-small size-full-0 auto-y", LayoutOrder = 1},
            {
                Avatar = if not v2 then
                    nil
                else
                    React.createElement(
                        Avatar,
                        {
                            LayoutOrder = 1,
                            userId = v2,
                            size = AvatarSize.Large,
                            backgroundStyle = v1.Color.Shift.Shift_300,
                        }
                    ),
                Names = React.createElement(
                    View,
                    {tag = "col align-x-center size-full-0 auto-y", LayoutOrder = 2},
                    {
                        DisplayName = React.createElement(
                            Text,
                            {
                                tag = "size-full-0 auto-y text-title-medium text-align-x-center content-emphasis",
                                testId = "user-info-panel-display-name",
                                LayoutOrder = 1,
                                Text = a1.displayName,
                            }
                        ),
                        Username = if not a1.username then
                            nil
                        else
                            React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-body-small text-align-x-center content-default",
                                    testId = "user-info-panel-username",
                                    LayoutOrder = 2,
                                    Text = ("@%*"):format(a1.username),
                                }
                            ),
                    }
                ),
            }
        ),
    }
    v5.Details = if not v3 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "row wrap align-x-center align-y-center gap-medium size-full-0 auto-y",
                testId = "user-info-panel-details",
                LayoutOrder = 2,
            },
            {
                FriendDuration = if not a1.friendDurationText then
                    nil
                else
                    renderDetail(a1.friendDurationText, IconName.Calendar, v1.Color.Content.Default, "user-info-panel-friend-duration", 1),
                MutualFriends = if not a1.mutualFriendsText then
                    nil
                else
                    renderDetail(a1.mutualFriendsText, IconName.TwoPeople, v1.Color.Content.Default, "user-info-panel-mutual-friends", 2),
                Joined = if not a1.joinedText then
                    nil
                else
                    renderDetail(a1.joinedText, IconName.CircleI, v1.Color.Content.Default, "user-info-panel-joined", 3),
            }
        )

    return createElement(View, v4, v5)
end)