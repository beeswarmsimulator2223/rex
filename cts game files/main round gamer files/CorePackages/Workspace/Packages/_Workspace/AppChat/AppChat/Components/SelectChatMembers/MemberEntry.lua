-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.MemberEntry
-- Decompile time: 3.68 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagAppChatUseProfileFrameThumbnail = require(AppChat.Flags.FFlagAppChatUseProfileFrameThumbnail)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local GetSelectedUsersStore = require(AppChat.Stores.GetSelectedUsersStore)
local useUserData = require(AppChat.Hooks.useUserData)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), GetSelectedUsersStore (val), useSignalState (val), useUserData (val), React (val)
    -- upvalues: Foundation (val), FFlagAppChatUseProfileFrameThumbnail (val)
    -- types: a1: table
    local v1 = useTokens()
    local u5 = GetSelectedUsersStore(false)
    local u10 = useSignalState(u5.getSelectedUserIdAtIndex(a1.index))
    local v2 = useUserData(u10 or "")
    local v3 = {u10}
    local v4 = React.useCallback(
        function() -- Line: 31; upvalues: u10 (val), u5 (val)
            if u10 then
                u5.removeUserId(u10)
            end
        end,
        v3
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {
        tag = "auto-xy",
        onActivated = if not u10 then nil else v4,
        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        LayoutOrder = a1.index,
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v7 = {}
    local v8 = if not u10 then
        React.createElement(
            Foundation.Image,
            {
                tag = "content-emphasis",
                Image = "rbxasset://textures/ui/LuaChatV2/ic-friend-empty-border.png",
                LayoutOrder = 1,
                aspectRatio = {
                    AspectRatio = 1,
                    AspectType = Enum.AspectType.FitWithinMaxSize,
                    DominantAxis = Enum.DominantAxis.Height,
                },
                Size = UDim2.fromOffset(v1.Size.Size_1200, v1.Size.Size_1200),
            }
        )
    else
        React.createElement(
            Foundation.Avatar,
            {
                LayoutOrder = 1,
                userId = v2.id,
                userPresence = v2.presence,
                size = Foundation.Enums.InputSize.Large,
                backgroundStyle = v1.Color.Shift.Shift_300,
                includeProfileFrame = FFlagAppChatUseProfileFrameThumbnail,
            }
        )
    v7.Avatar = v8
    v7.Label = React.createElement(
        Foundation.Text,
        {
            tag = "auto-y text-truncate-end text-caption-small",
            LayoutOrder = 2,
            Text = v2.combinedName,
            textStyle = v1.Color.Content.Default,
            fontStyle = v1.Typography.CaptionSmall,
        }
    )
    v6.UserContainer = createElement_2(
        View_2,
        {tag = "col size-0-full auto-x flex-x-fill align-x-center gap-xsmall"},
        v7
    )
    v6.RemoveIcon = if not u10 then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                tag = "auto-xy position-top-right anchor-top-right bg-over-media-0 radius-circle",
                ZIndex = 2,
            },
            {
                Icon = React.createElement(
                    Foundation.Icon,
                    {
                        ZIndex = 2,
                        style = v1.Color.Content.Emphasis,
                        name = Foundation.Enums.IconName.CircleX,
                        variant = Foundation.Enums.IconVariant.Filled,
                        size = Foundation.Enums.IconSize.Small,
                    }
                ),
            }
        )

    return createElement(View, v5, v6)
end)