-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantEntry
-- Decompile time: 9.20 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagAppChatUseProfileFrameThumbnail = require(AppChat.Flags.FFlagAppChatUseProfileFrameThumbnail)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local useUserData = require(AppChat.Hooks.useUserData)
local useTokens = Foundation.Hooks.useTokens
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local useIsRobloxSubscriber = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local u41 = string.rep("W", 20)
local u42 = {showDivider = true}

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: Cryo (val), u42 (val), useUserData (val), useTokens (val), useIsRobloxSubscriber (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), React (val), GetTextSize (val), u41 (val), Foundation (val)
    -- upvalues: FFlagAppChatUseProfileFrameThumbnail (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u42, a1)
    local v1 = useUserData(u6.userId)
    local u11 = useTokens()
    local v2 = useIsRobloxSubscriber(if not FFlagEnableBlackbirdCheck then nil else u6.userId)
    local useCallback = React.useCallback
    local v3 = {u6.onActivated}
    local v4 = useCallback(
        function() -- Line: 40; upvalues: u6 (val)
            if u6.onActivated then
                u6.onActivated()
            end
        end,
        v3
    )
    local useMemo = React.useMemo
    local v5 = {
        u11.Typography.TitleLarge.Font,
        u11.Typography.TitleLarge.FontSize,
    }
    local v6 = useMemo(
        function() -- Line: 46; upvalues: GetTextSize (upval), u41 (upval), u11 (val)
            local v1 = GetTextSize(u41, u11.Typography.TitleLarge.FontSize, u11.Typography.TitleLarge.Font, Vector2.zero)
            return UDim2.fromOffset(v1.X, v1.Y)
        end,
        v5
    )
    local useMemo_2 = React.useMemo
    local v7 = {
        u11.Typography.CaptionMedium.Font,
        u11.Typography.CaptionMedium.FontSize,
    }
    v3 = useMemo_2(
        function() -- Line: 56; upvalues: GetTextSize (upval), u11 (val)
            local v1 = GetTextSize("Roblox Studio", u11.Typography.CaptionMedium.FontSize, u11.Typography.CaptionMedium.Font, Vector2.zero)
            return UDim2.fromOffset(v1.X, v1.Y)
        end,
        v7
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v8 = {
        Name = "ParticipantEntryContainer",
        tag = {
            ["row align-y-center gap-medium size-full padding-x-medium"] = true,
            ["stroke-thin stroke-muted"] = u6.showDivider,
        },
    }
    v8.onActivated = if not u6.onActivated then nil else v4
    local v9 = {
        Avatar = React.createElement(
            Foundation.Avatar,
            {
                LayoutOrder = 1,
                userId = v1.id,
                userPresence = v1.presence,
                size = Foundation.Enums.InputSize.Medium,
                backgroundStyle = u11.Color.Shift.Shift_300,
                includeProfileFrame = FFlagAppChatUseProfileFrameThumbnail,
            }
        ),
    }
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v10 = {
        UserDataSkeleton = React.createElement(
            Foundation.Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.new(v6.X, v6.Y + v3.Y),
                Visible = v1.isLoading,
            }
        ),
    }
    local v11 = if not FFlagEnableBlackbirdCheck or not v2 then
        React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-title-large text-truncate-end content-emphasis",
                LayoutOrder = 1,
                Text = v1.combinedName,
                Visible = v1.isLoading:map(function(a1) -- Line: 116
                    return not a1
                end),
            }
        )
    else
        React.createElement(
            Foundation.View,
            {
                tag = "row align-y-center gap-xxsmall auto-xy",
                LayoutOrder = 1,
                Visible = v1.isLoading:map(function(a1) -- Line: 96
                    return not a1
                end),
            },
            {
                NameText = React.createElement(
                    Foundation.Text,
                    {
                        tag = "shrink auto-xy text-title-large text-truncate-end content-emphasis",
                        LayoutOrder = 1,
                        Text = v1.combinedName,
                    }
                ),
                SubscriptionBadge = React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 2,
                        name = Foundation.Enums.IconName.RobloxPlus,
                        size = Foundation.Enums.IconSize.Small,
                        style = u11.Color.Content.Emphasis,
                    }
                ),
            }
        )
    v10.DisplayName = v11
    local createElement_9 = React.createElement
    local Text_3 = Foundation.Text
    local v12 = {tag = "auto-xy text-caption-medium text-truncate-end content-muted", LayoutOrder = 3}
    local presenceText_2 = if not u6.statusText then
        v1.presenceText
    else
        v1.presenceText:map(function(a1) -- Line: 124; upvalues: u6 (val); types: a1: string
            return a1 .. " . " .. u6.statusText
        end)
    v12.Text = presenceText_2
    v12.Visible = v1.isLoading:map(function(a1) -- Line: 129
        return not a1
    end)
    v10.PresenceText = createElement_9(Text_3, v12)
    v9.UserInfo = createElement_3(
        View_2,
        {tag = "col fill auto-y clip", LayoutOrder = 2},
        v10
    )
    v9.ChildrenContainer = if not u6.children then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                tag = "row align-x-right align-y-center auto-y",
                LayoutOrder = 3,
                selection = {Selectable = false},
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            },
            u6.children
        )

    return createElement(View, v8, v9)
end)