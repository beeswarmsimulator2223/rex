-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.ExperienceDetailsBottomSheetTopBar
-- Decompile time: 4.62 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local SharedFlags = require(Parent.SharedFlags)
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local FFlagFixOverlayTopInsetForDeviceSafeInsets = SharedFlags.FFlagFixOverlayTopInsetForDeviceSafeInsets

if FFlagFixOverlayTopInsetForDeviceSafeInsets then
    FFlagFixOverlayTopInsetForDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
end

return function(a1)
    -- Line: 32
    -- upvalues: React (val), RoactNavigation (val), FFlagFixOverlayTopInsetForDeviceSafeInsets (val), Foundation (val)
    -- upvalues: IconButton (val), IconName (val), ButtonVariant (val), ButtonSize (val)
    -- types: a1: table
    local tokens = a1.tokens
    local navigation = a1.navigation
    local v1, u7 = React.useBinding(0)
    local v2, u12 = React.useBinding(false)
    local u17 = tokens.Padding.Small + tokens.Size.Size_100
    local useEffect = React.useEffect
    local v3 = {
        a1.overlayFrame,
        a1.deviceInsets.top,
        a1.topBarHeight,
        u17,
        a1.fullH,
        a1.briefH,
    }

    useEffect(
        function() -- Line: 42; upvalues: a1 (val), u7 (val), u17 (val)
            local current = a1.sheetContentRef.current

            if not current then
                u7(0)
                return
            end

            local v1 = 1
                - math.clamp(((math.ceil(current.AbsolutePosition.Y)) + a1.deviceInsets.top - a1.topBarHeight - u17) / (math.max(a1.fullH - a1.briefH, 1)), 0, 1)
            u7(v1)

            local u44 = (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                -- Line: 49
                -- upvalues: current (val), a1 (upval), u17 (upval), u7 (upval)
                local v1 = 1
                    - math.clamp(((math.ceil(current.AbsolutePosition.Y)) + a1.deviceInsets.top - a1.topBarHeight - u17) / (math.max(a1.fullH - a1.briefH, 1)), 0, 1)
                u7(v1)
            end)

            return function() -- Line: 63; upvalues: u44 (val)
                u44:Disconnect()
            end
        end,
        v3
    )

    v3 = {navigation}
    React.useEffect(
        function() -- Line: 70; upvalues: u12 (val), navigation (val), RoactNavigation (upval)
            u12(navigation.isFocused())

            local u11 = navigation.addListener(
                RoactNavigation.Events.WillFocus,
                function() -- Line: 73; upvalues: u12 (upval)
                    u12(true)
                end
            )
            local u18 = navigation.addListener(
                RoactNavigation.Events.WillBlur,
                function() -- Line: 77; upvalues: u12 (upval)
                    u12(false)
                end
            )

            return function() -- Line: 81; upvalues: u11 (val), u18 (val)
                u11.remove()
                u18.remove()
            end
        end,
        v3
    )

    local createElement = React.createElement
    v3 = {
        DisplayOrder = 1,
        IgnoreGuiInset = true,
        ClipToDeviceSafeArea = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ScreenInsets = if not FFlagFixOverlayTopInsetForDeviceSafeInsets then
            Enum.ScreenInsets.None
        else
            Enum.ScreenInsets.DeviceSafeInsets,
        Enabled = v2,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {
        Active = false,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 2,
        Position = UDim2.new(0, 0, 0, if not FFlagFixOverlayTopInsetForDeviceSafeInsets then 0 else -a1.deviceInsets.top),
        Size = UDim2.new(1, 0, 0, a1.topBarHeight),
        BackgroundColor3 = tokens.Color.Surface.Surface_0.Color3,
        GroupTransparency = if not a1.shouldMountAsFullView then
            v1:map(function(a1) -- Line: 103
                return 1 - a1
            end)
        else
            0,
        BorderColor3 = tokens.Color.Common.Shimmer.Color3,
    }
    local v6 = {}
    local createElement_3 = React.createElement
    local View = Foundation.View
    local v7 = {
        tag = "row align-y-center size-full",
        padding = {
            top = UDim.new(0, a1.deviceInsets.top),
            left = UDim.new(0, tokens.Padding.Large),
        },
    }
    local v8 = {}
    local createElement_4 = React.createElement
    local v9 = {isCircular = true, testId = "--discovery-edp-iconbutton-bottomsheet-nav"}
    local ChevronLargeLeft = if not a1.shouldMountAsFullView then
        IconName.X
    else
        IconName.ChevronLargeLeft
    v9.icon = ChevronLargeLeft
    v9.variant = ButtonVariant.Utility
    v9.size = ButtonSize.Medium
    local onBack = if not a1.shouldMountAsFullView then a1.onClose else a1.onBack
    v9.onActivated = onBack
    v8.TopBarButton = createElement_4(IconButton, v9)
    v6.TopBarOverlay = createElement_3(View, v7, v8)
    v4.TopBarCanvasGroup = createElement_2("CanvasGroup", v5, v6)

    return createElement("ScreenGui", v3, v4)
end