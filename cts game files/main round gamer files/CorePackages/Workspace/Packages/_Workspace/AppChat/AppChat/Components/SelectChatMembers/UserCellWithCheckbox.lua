-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.UserCellWithCheckbox
-- Decompile time: 9.54 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagAppChatUseProfileFrameThumbnail = require(AppChat.Flags.FFlagAppChatUseProfileFrameThumbnail)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local GetTextSize = require(Parent.Style).GetTextSize
local useSignalState = SignalsReact.useSignalState
local GetSelectedUsersStore = require(AppChat.Stores.GetSelectedUsersStore)
local useUserData = require(AppChat.Hooks.useUserData)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local useIsRobloxSubscriber = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)

local function noOp() -- Line: 30
end

local u53 = string.rep("W", 20)

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: useUserData (val), Foundation (val), useIsRobloxSubscriber (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: GetSelectedUsersStore (val), useSignalState (val), React (val), GetTextSize (val), u53 (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), DomLocators (val), FFlagAppChatUseProfileFrameThumbnail (val)
    -- upvalues: noOp (val)
    -- types: a1: table
    local v1
    local v2 = useUserData(a1.userId)
    local u7 = Foundation.Hooks.useTokens()
    local v3 = useIsRobloxSubscriber(if not FFlagEnableBlackbirdCheck then nil else a1.userId)
    local u17 = GetSelectedUsersStore(false)
    local v4 = useSignalState(u17.getIsUserSelected(a1.userId))
    local useCallback = React.useCallback
    local v5 = {a1.userId}
    local v6 = useCallback(
        function() -- Line: 45; upvalues: u17 (val), a1 (val)
            u17.toggleUserId(a1.userId)
        end,
        v5
    )
    local useMemo = React.useMemo
    local v7 = {u7.Typography.TitleLarge.Font, u7.Typography.TitleLarge.FontSize}
    local v8 = useMemo(
        function() -- Line: 49; upvalues: GetTextSize (upval), u53 (upval), u7 (val)
            local v1 = GetTextSize(u53, u7.Typography.TitleLarge.FontSize, u7.Typography.TitleLarge.Font, Vector2.zero)
            return UDim2.fromOffset(v1.X, v1.Y)
        end,
        v7
    )
    local useMemo_2 = React.useMemo
    local v9 = {
        u7.Typography.CaptionMedium.Font,
        u7.Typography.CaptionMedium.FontSize,
    }
    v5 = useMemo_2(
        function() -- Line: 59; upvalues: GetTextSize (upval), u7 (val)
            local v1 = GetTextSize("Roblox Studio", u7.Typography.CaptionMedium.FontSize, u7.Typography.CaptionMedium.Font, Vector2.zero)
            return UDim2.fromOffset(v1.X, v1.Y)
        end,
        v9
    )
    v7 = nil

    if FFlagDebugAppChatEnableDomLocators then
        local v10, v11 = React.useState("")
        v7 = v10
        local u62 = v11

        React.__subscribeToBinding(
            v2.username,
            function(a1) -- Line: 72; upvalues: u62 (ref)
                u62(a1)
            end
        )
    end

    local createElement = React.createElement
    local View = Foundation.View
    local v12 = {
        tag = "row size-full-0 auto-y stroke-muted stroke-thin gap-medium padding-x-medium padding-y-small align-y-center",
        onActivated = v6,
    }
    v12.testId = if not FFlagDebugAppChatEnableDomLocators then
        nil
    else
        DomLocators.selectChatMembersUserCellWithCheckbox(v7, v4)
    local v13 = {
        Avatar = React.createElement(
            Foundation.Avatar,
            {
                LayoutOrder = 1,
                userId = v2.id,
                userPresence = v2.presence,
                size = Foundation.Enums.InputSize.Medium,
                backgroundStyle = u7.Color.Shift.Shift_300,
                includeProfileFrame = FFlagAppChatUseProfileFrameThumbnail,
            }
        ),
    }
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v14 = {
        UserDataSkeleton = React.createElement(
            Foundation.Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.new(v8.X, v8.Y + v5.Y),
                Visible = v2.isLoading,
            }
        ),
    }

    if not FFlagEnableBlackbirdCheck then
        v1 = nil
    else
        v1 = React.createElement(
            Foundation.View,
            {
                tag = "row auto-xy align-y-center gap-xsmall",
                LayoutOrder = 1,
                Visible = v2.isLoading:map(function(a1) -- Line: 106
                    return not a1
                end),
            },
            {
                DisplayName = React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-title-large text-truncate-end content-emphasis",
                        LayoutOrder = 1,
                        Text = v2.combinedName,
                    }
                ),
                SubscriptionBadge = if not v3 then
                    nil
                else
                    React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 2,
                            name = Foundation.Enums.IconName.RobloxPlus,
                            size = Foundation.Enums.IconSize.Small,
                            style = u7.Color.Content.Emphasis,
                        }
                    ),
            }
        )
    end

    v14.DisplayNameRow = v1
    v14.DisplayName = if FFlagEnableBlackbirdCheck then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-title-large text-truncate-end content-emphasis",
                LayoutOrder = 1,
                Text = v2.combinedName,
                Visible = v2.isLoading:map(function(a1) -- Line: 130
                    return not a1
                end),
            }
        )
    v14.PresenceText = React.createElement(
        Foundation.Text,
        {
            tag = "auto-xy text-caption-medium text-truncate-end content-muted",
            LayoutOrder = 3,
            Text = v2.presenceText,
            Visible = v2.isLoading:map(function(a1) -- Line: 139
                return not a1
            end),
        }
    )
    v13.UserInfo = createElement_3(
        View_2,
        {tag = "col fill auto-y clip", LayoutOrder = 2},
        v14
    )
    v13.CheckboxContainer = React.createElement(
        Foundation.View,
        {
            tag = "auto-xy padding-x-medium",
            isDisabled = true,
            LayoutOrder = 3,
            onActivated = noOp,
            selection = {Selectable = false},
        },
        {
            checkbox = React.createElement(
                Foundation.Checkbox,
                {
                    label = "",
                    Selectable = false,
                    isChecked = v4,
                    size = Foundation.Enums.InputSize.XSmall,
                    onActivated = noOp,
                }
            ),
        }
    )

    return (createElement(View, v12, v13))
end)