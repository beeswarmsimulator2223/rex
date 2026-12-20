-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutHamburgerButton
-- Decompile time: 8.51 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FlyoutAlternateEntryPoint = require(script.Parent.FlyoutAlternateEntryPoint)
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local UIBlox = require(Parent.UIBlox)
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local FlyoutTooltipManager = require(script.Parent.Parent.FlyoutTooltipManager)
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local useOpenFlyoutSidePanel = require(script.Parent.Parent.Hooks.useOpenFlyoutSidePanel)
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local getTestId = RoactUtils.getTestId
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useTokens = Foundation.Hooks.useTokens
local FFlagLuaAppFixNotificationBadgeCountsSync = require(Parent.SharedFlags).FFlagLuaAppFixNotificationBadgeCountsSync
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = require(Parent.SharedFlags).FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore
local useFriendRequestsBadgeCount = if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
    nil
else
    require(script.Parent.Parent.Hooks.useFriendRequestsBadgeCount)

local function getTotalNotificationCount(a1, a2, a3, a4)
    -- Line: 41
    -- upvalues: FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore (val)
    -- upvalues: FFlagLuaAppFixNotificationBadgeCountsSync (val)
    -- types: a2: number, a3: number, a4: number?
    local v1 = 0

    if a1.MorePageSettings and 0 < a1.MorePageSettings then
        v1 = v1 + a1.MorePageSettings
    end

    if FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore and a4 and a4 > 0 then
        v1 = v1 + a4
    end

    if FFlagLuaAppFixNotificationBadgeCountsSync then
        if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore and a2 > 0 then
            v1 = v1 + a2
        end

        if a3 > 0 then
            return v1 + a3
        end

        return v1
    end

    if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore
        and a1.MorePageFriends
        and 0 < a1.MorePageFriends then
        v1 = v1 + a1.MorePageFriends
    end

    if a1.MorePageMessages and 0 < a1.MorePageMessages then
        v1 = v1 + a1.MorePageMessages
    end

    return v1
end

return function(a1)
    -- Line: 80
    -- upvalues: useSelector (val), FFlagLuaAppFixNotificationBadgeCountsSync (val)
    -- upvalues: FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore (val), useFriendRequestsBadgeCount (val)
    -- upvalues: getTotalNotificationCount (val), useTokens (val), useOpenFlyoutSidePanel (val), React (val)
    -- upvalues: FlyoutTooltipManager (val), useLocalization (val), CoreGui (val), TooltipOrientation (val)
    -- upvalues: FlyoutAnalytics (val), UserInputService (val), FFlagLuaAppAddTestIdsForArrow (val), getTestId (val)
    -- upvalues: Foundation (val), StatusIndicator (val), StatusIndicatorVariant (val), FlyoutAlternateEntryPoint (val)
    -- upvalues: Icon (val), BuilderIcons (val), IconSize (val), withTooltip (val)
    -- types: a1: table
    local v1 = useSelector(function(a1) -- Line: 81
        return a1.NotificationBadgeCounts or {}
    end)
    local v2 = useSelector(function(a1) -- Line: 84; upvalues: FFlagLuaAppFixNotificationBadgeCountsSync (upval)
        if not FFlagLuaAppFixNotificationBadgeCountsSync then
            return 0
        end

        local FriendsCarousel = a1.FriendsCarousel
        local Friends = FriendsCarousel
            and FriendsCarousel.Friends and FriendsCarousel.Friends.requests

        return Friends and Friends.receivedCount or 0
    end)
    local v3 = getTotalNotificationCount(
        v1,
        v2,
        useSelector(function(a1) -- Line: 92; upvalues: FFlagLuaAppFixNotificationBadgeCountsSync (upval)
            if not FFlagLuaAppFixNotificationBadgeCountsSync then
                return 0
            end

            return a1.SocialTab and a1.SocialTab.UnreadConversationCount or 0
        end),
        if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then nil else useFriendRequestsBadgeCount(if not FFlagLuaAppFixNotificationBadgeCountsSync then v1.MorePageFriends or 0 else v2)
    )
    local v4 = useTokens()
    local v5 = useOpenFlyoutSidePanel(a1.titleText)
    local u46, u47 = React.useState(FlyoutTooltipManager:isTooltipActive())
    local v6 = useLocalization({
        body = "Feature.FlyoutSidePanel.Label.TooltipBody",
        title = {
            "Feature.FlyoutSidePanel.Label.TooltipTitle",
            itemName = (useLocalization({itemName = "CommonUI.Features.Label.More"})).itemName,
        },
    })
    local v7 = nil
    local v8 = nil

    if u46 then
        v7 = {
            active = true,
            DisplayOrder = 10,
            guiTarget = CoreGui,
            preferredOrientation = TooltipOrientation.Top,
        }
        v8 = {
            useLargeDropShadow = false,
            headerRichText = true,
            headerText = v6.title,
            bodyText = v6.body,
            textAlignment = Enum.TextXAlignment.Left,
        }
    end

    local v9 = {u46}
    local u76 = React.useCallback(
        function(a1) -- Line: 140; upvalues: u46 (val), u47 (val), FlyoutAnalytics (upval)
            if u46 then
                u47(false)
                FlyoutAnalytics.onFlyoutTooltipDismissed({source = "click"})
            end
        end,
        v9
    )
    local v10 = {u46, u76}

    React.useEffect(
        function()
            -- Line: 148
            -- upvalues: u46 (val), FlyoutTooltipManager (upval), FlyoutAnalytics (upval), UserInputService (upval)
            -- upvalues: u76 (val)
            local u16 = nil

            if u46 then
                local v1 = FlyoutTooltipManager:getTooltipCount()
                FlyoutAnalytics.onFlyoutTooltipShown({count = v1})

                u16 = UserInputService.InputBegan:Connect(u76)
            end

            return function() -- Line: 155; upvalues: u16 (ref)
                if u16 then
                    u16:Disconnect()

                    u16 = nil
                end
            end
        end,
        v10
    )

    local v11 = if a1.isAlternateEntryPointEnabled then
        UDim2.new(1, 0, 0, v4.Size.Size_100)
    else
        if not a1.isIconCentered then
            UDim2.new(1, -v4.Size.Size_200, 0, v4.Size.Size_150)
        else
            UDim2.new(1, -v4.Size.Size_100, 0, v4.Size.Size_150)
    v9 = if not a1.isIconCentered then
        UDim2.new(0, 0, 0.5, 0)
    else
        UDim2.new(0.5, 0, 0.5, 0)
    v10 = if not a1.isIconCentered then Vector2.new(0, 0.5) else Vector2.new(0.5, 0.5)
    local createElement = React.createElement
    local v12 = {
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        Size = UDim2.fromOffset(v4.Size.Size_900, v4.Size.Size_1000),
        Selectable = a1.selectable,
        [React.Event.Activated] = v5,
    }
    local Tag = React.Tag
    v12[Tag] = if not FFlagLuaAppAddTestIdsForArrow then nil else getTestId("core-ui-flyout-hamburger")
    v12.ref = a1.buttonRef
    local v13 = {
        StatusIndicatorContainer = if not (v3 > 0) then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "auto-xy padding-xxsmall radius-circle bg-surface-0",
                    ZIndex = 2,
                    Position = v11,
                    AnchorPoint = Vector2.new(1, 0),
                },
                {
                    StatusIndicator = React.createElement(
                        StatusIndicator,
                        {variant = StatusIndicatorVariant.Emphasis}
                    ),
                }
            ),
    }
    local createElement_4 = React.createElement
    local View_2 = Foundation.View
    local v14 = {}
    local v15 = if not a1.isAlternateEntryPointEnabled then
        React.createElement(
            Icon,
            {name = BuilderIcons.Icon.ThreeBarsHorizontal, size = IconSize.Large}
        )
    else
        React.createElement(FlyoutAlternateEntryPoint)
    v14.Hamburger = v15
    v14.Tooltip = if not u46 then
        nil
    else
        withTooltip(
            v8,
            v7,
            function(a1) -- Line: 207; upvalues: React (upval)
                return React.createElement(
                    "Frame",
                    {
                        Visible = false,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        [React.Change.AbsolutePosition] = a1,
                        [React.Change.AbsoluteSize] = a1,
                    }
                )
            end
        )
    v13.HamburgerButton = createElement_4(
        View_2,
        {tag = "auto-xy", Position = v9, AnchorPoint = v10},
        v14
    )

    return createElement("TextButton", v12, v13)
end