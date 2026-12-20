-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer.Components.Drawer
-- Decompile time: 31.59 ms

local Drawer = script:FindFirstAncestor("Drawer")
local UserInputService = game:GetService("UserInputService")
local Parent = Drawer.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Foundation = require(Parent.Foundation)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local GetDrawerVisibleStore = require(script.Parent.Parent.Stores.GetDrawerVisibleStore)
local useSetDrawerVisible = require(script.Parent.Parent.Hooks.useSetDrawerVisible)
local useSetDrawerShouldMount = require(script.Parent.Parent.Hooks.useSetDrawerShouldMount)
local useSetDrawerAnimating = require(script.Parent.Parent.Hooks.useSetDrawerAnimating)
local Scrim = require(script.Parent.Scrim)
local Constants = require(script.Parent.Parent.Constants)

require(script.Parent.Parent.Types)

local DrawerPanelStatus = (require(script.Parent.Parent.Enum)).DrawerPanelStatus
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableDrawerAnimatingHook = SharedFlags.FFlagEnableDrawerAnimatingHook
local FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local u93 = FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu
local FFlagFixOverlayTopInsetForDeviceSafeInsets = SharedFlags.FFlagFixOverlayTopInsetForDeviceSafeInsets

return React.memo(function(a1)
    -- Line: 34
    -- upvalues: useSetDrawerVisible (val), useSetDrawerShouldMount (val), FFlagEnableDrawerAnimatingHook (val)
    -- upvalues: useSetDrawerAnimating (val), React (val), DrawerPanelStatus (val), ReactIs (val)
    -- upvalues: FFlagFixOverlayTopInsetForDeviceSafeInsets (val), u93 (val), ReactOtter (val), Constants (val)
    -- upvalues: GetDrawerVisibleStore (val), Signals (val), UserInputService (val), Foundation (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), Scrim (val)
    -- upvalues: FocusNavigableSurfaceWrapper (val), FocusNavigableSurfaceIdentifierEnum (val)
    local v1
    local u2 = useSetDrawerVisible()
    local u4 = useSetDrawerShouldMount()
    local u8 = if not FFlagEnableDrawerAnimatingHook then
        function(a1) -- Line: 39; types: a1: boolean
        end
    else
        useSetDrawerAnimating()
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u21, u22 = React.useBinding(DrawerPanelStatus.Scrollable)
    local v2 = React.useMemo(
        function() -- Line: 43; upvalues: u21 (val), DrawerPanelStatus (upval)
            return u21:map(function(a1) -- Line: 44; upvalues: DrawerPanelStatus (upval)
                return a1 == DrawerPanelStatus.Scrollable
            end)
        end,
        {}
    )
    local v3 = React.useMemo(
        function() -- Line: 49; upvalues: u21 (val), DrawerPanelStatus (upval)
            return u21:map(function(a1) -- Line: 50; upvalues: DrawerPanelStatus (upval)
                if a1 == DrawerPanelStatus.Movable then
                    return 3
                end

                return 1
            end)
        end,
        {}
    )
    local useMemo_3 = React.useMemo
    local v4 = {a1.backgroundStyle}
    local v5 = useMemo_3(
        function() -- Line: 61; upvalues: a1 (val), ReactIs (upval)
            local backgroundStyle = a1.backgroundStyle

            if backgroundStyle == nil then
                return nil
            end

            if ReactIs.isBinding(backgroundStyle) then
                return backgroundStyle:map(function(a1) -- Line: 67
                    return a1.Color3
                end)
            end

            return backgroundStyle.Color3
        end,
        v4
    )
    local useMemo_4 = React.useMemo
    local v6 = {a1.backgroundStyle}
    local v7 = useMemo_4(
        function() -- Line: 74; upvalues: a1 (val), ReactIs (upval)
            local backgroundStyle = a1.backgroundStyle

            if backgroundStyle == nil then
                return nil
            end

            if ReactIs.isBinding(backgroundStyle) then
                return backgroundStyle:map(function(a1) -- Line: 80
                    return a1.Transparency
                end)
            end

            return backgroundStyle.Transparency
        end,
        v6
    )
    v4 = a1.topOffset or 0
    v6 = a1.bottomOffset or 0
    local v8 = a1.leftOffset or 0
    local deviceSafeInsets = if not FFlagFixOverlayTopInsetForDeviceSafeInsets then
        nil
    else
        a1.deviceSafeInsets
    local u59 = u93

    if u59 then
        u59 = a1.allowOutsideInteraction == true
    end

    local u64 = a1.menuWidth + v8
    local u68 = React.useRef(false)
    local v9 = React.useCallback(
        function(a1)
            -- Line: 98
            -- upvalues: FFlagEnableDrawerAnimatingHook (upval), u8 (val), u21 (val), DrawerPanelStatus (upval)
            -- upvalues: u22 (val), u64 (val), u4 (val)
            if FFlagEnableDrawerAnimatingHook then
                u8(false)
            end

            if (u21:getValue()) == DrawerPanelStatus.Closing then
                u22(DrawerPanelStatus.Scrollable)
            end

            if a1 == -u64 then
                u4(false)
            end
        end,
        if u93 then
            {u64, u8, u4}
        else
            if not FFlagEnableDrawerAnimatingHook then {} else {u64, u8, u4}
    )
    local u103, u104 = ReactOtter.useAnimatedBinding(-u64, v9)
    local u108 = React.useRef(u64)
    u108.current = u64
    local u112 = React.useRef(nil)
    local u116, u117 = ReactOtter.useAnimatedBinding(1)
    local u126 = if not u93 then
        nil
    else
        React.useCallback(
            function(a1) -- Line: 124; upvalues: u112 (val); types: a1: userdata
                local current = u112.current

                if current == nil then
                    return false
                end

                local Position = a1.Position
                local AbsolutePosition = current.AbsolutePosition
                local AbsoluteSize = current.AbsoluteSize
                local v1 = false

                if AbsolutePosition.X <= Position.X then
                    v1 = false

                    if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                        v1 = false

                        if AbsolutePosition.Y <= Position.Y then
                            v1 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                        end
                    end
                end

                return v1
            end,
            {}
        )
    local useCallback_3 = React.useCallback
    local v10 = if not u93 then {a1.onDrawerClosedAnalytics} else {a1.onDrawerClosedAnalytics, u2}
    local u151 = useCallback_3(
        function(a1_2) -- Line: 146; upvalues: u2 (val), u22 (val), DrawerPanelStatus (upval), a1 (val)
            u2(false)
            u22(DrawerPanelStatus.Closing)

            if a1.onDrawerClosedAnalytics then
                a1.onDrawerClosedAnalytics({source = a1_2})
            end
        end,
        v10
    )
    local v11 = if not u93 then {} else {u59, u126}
    local u191 = React.useCallback(
        function(a1)
            -- Line: 162
            -- upvalues: u68 (val), u21 (val), DrawerPanelStatus (upval), u59 (val), u126 (ref), u12 (val), u16 (val)
            -- upvalues: u22 (val)
            -- types: a1: userdata
            if not u68.current or (u21:getValue()) == DrawerPanelStatus.Closing then
                return
            end

            if u59 and not u126(a1) then
                return
            end

            u12.current = a1.Position
            u16.current = DateTime.now().UnixTimestampMillis

            u22(DrawerPanelStatus.Static)
        end,
        v11
    )
    local v12 = if not FFlagEnableDrawerAnimatingHook then {} else {u151, u8}
    local u219 = React.useCallback(
        function(a1)
            -- Line: 185
            -- upvalues: u68 (val), u12 (val), u16 (val), u21 (val), DrawerPanelStatus (upval), u108 (val)
            -- upvalues: Constants (upval), u151 (val), FFlagEnableDrawerAnimatingHook (upval), u8 (val), u104 (val)
            -- upvalues: ReactOtter (upval), u22 (val)
            -- types: a1: userdata
            if not u68.current then
                u12.current = nil
                u16.current = nil

                return
            end

            if u12.current ~= nil and u16.current ~= nil then
                local v1 = u21:getValue()

                if v1 == DrawerPanelStatus.Movable then
                    v1 = u12.current.X - a1.Position.X

                    if u108.current * Constants.DRAWER_SWIPE_THRESHOLD_PERCENT <= v1 then
                        u151("swipe")
                    elseif v1 > 0 then
                        local v2 = (DateTime.now().UnixTimestampMillis - u16.current) / 1000

                        if v2 > 0.01 then
                            local v3 = v1 / v2

                            if Constants.DRAWER_VELOCITY_THRESHOLD <= v3 then
                                u151("swipe")
                            end
                        end
                    end

                    if (u21:getValue()) ~= DrawerPanelStatus.Closing then
                        if FFlagEnableDrawerAnimatingHook then
                            u8(true)
                        end

                        u104(ReactOtter.ease(0, Constants.DRAWER_ANIM_SETTINGS))
                        u22(DrawerPanelStatus.Scrollable)
                    end

                    u12.current = nil
                    u16.current = nil

                    return
                end
            end

            u12.current = nil
            u16.current = nil
        end,
        v12
    )
    local u229 = React.useCallback(
        function(a1)
            -- Line: 228
            -- upvalues: u68 (val), u12 (val), u21 (val), DrawerPanelStatus (upval), u22 (val), u104 (val)
            -- upvalues: ReactOtter (upval)
            -- types: a1: userdata
            if not u68.current then
                return
            end

            if u12.current ~= nil then
                local v1 = u21:getValue()

                if v1 ~= DrawerPanelStatus.Closing then
                    v1 = a1.Position.X - u12.current.X
                    local v2 = u21:getValue()

                    if v2 == DrawerPanelStatus.Static then
                        v2 = a1.Position.Y - u12.current.Y
                        local v3 = math.abs(v1)

                        if not (math.abs(v2) < v3) then
                            u22(DrawerPanelStatus.Scrollable)
                        else
                            u22(DrawerPanelStatus.Movable)
                        end
                    end

                    if (u21:getValue()) == DrawerPanelStatus.Movable and v1 < 0 then
                        u104((ReactOtter.instant(v1)))
                    end

                    if u12.current.X < a1.Position.X then
                        u12.current = a1.Position
                    end
                end
            end
        end,
        {}
    )
    local v13 = if not FFlagEnableDrawerAnimatingHook then {} else {u8}

    React.useEffect(
        function()
            -- Line: 260
            -- upvalues: GetDrawerVisibleStore (upval), Signals (upval), u68 (val), u108 (val)
            -- upvalues: FFlagEnableDrawerAnimatingHook (upval), u8 (val), u104 (val), ReactOtter (upval)
            -- upvalues: Constants (upval), u93 (upval), u117 (val)
            local getDrawerVisible = (GetDrawerVisibleStore(false)).getDrawerVisible
            return Signals.createEffect(function(a1)
                -- Line: 262
                -- upvalues: getDrawerVisible (val), u68 (upval), u108 (upval), FFlagEnableDrawerAnimatingHook (upval)
                -- upvalues: u8 (upval), u104 (upval), ReactOtter (upval), Constants (upval), u93 (upval), u117 (upval)
                local v1 = getDrawerVisible(a1)
                u68.current = v1
                local v2 = if not v1 then -u108.current else 0

                if FFlagEnableDrawerAnimatingHook then
                    u8(true)
                end

                u104(ReactOtter.ease(v2, Constants.DRAWER_ANIM_SETTINGS))

                if not u93 then
                    local SCRIM_TRANSPARENCY = if not v1 then 1 else Constants.SCRIM_TRANSPARENCY
                    u117(ReactOtter.ease(SCRIM_TRANSPARENCY, Constants.DRAWER_ANIM_SETTINGS))
                end
            end)
        end,
        v13
    )

    if u93 then
        v13 = {u59}
        React.useEffect(
            function()
                -- Line: 281
                -- upvalues: GetDrawerVisibleStore (upval), Signals (upval), u59 (val), Constants (upval), u117 (val)
                -- upvalues: ReactOtter (upval)
                local getDrawerVisible = (GetDrawerVisibleStore(false)).getDrawerVisible
                return Signals.createEffect(function(a1)
                    -- Line: 283
                    -- upvalues: getDrawerVisible (val), u59 (upval), Constants (upval), u117 (upval)
                    -- upvalues: ReactOtter (upval)
                    local SCRIM_TRANSPARENCY = if not getDrawerVisible(a1) then
                        1
                    else
                        if u59 then 1 else Constants.SCRIM_TRANSPARENCY
                    u117(ReactOtter.ease(SCRIM_TRANSPARENCY, Constants.DRAWER_ANIM_SETTINGS))
                end)
            end,
            v13
        )
    end

    v13 = {u64}
    React.useEffect(
        function()
            -- Line: 295
            -- upvalues: u93 (upval), u68 (val), u103 (val), u64 (val), u104 (val), ReactOtter (upval)
            if u93 and not u68.current and (u103:getValue()) ~= -u64 then
                u104((ReactOtter.instant(-u64)))
            end
        end,
        v13
    )

    v13 = if not u93 then {} else {u219, u229, u191}
    React.useEffect(
        function() -- Line: 306; upvalues: UserInputService (upval), u191 (val), u219 (val), u229 (val)
            local u5 = UserInputService.TouchStarted:Connect(u191)
            local u11 = UserInputService.TouchEnded:Connect(u219)
            local u17 = UserInputService.TouchMoved:Connect(u229)

            return function() -- Line: 310; upvalues: u5 (val), u11 (val), u17 (val)
                u5:Disconnect()
                u11:Disconnect()
                u17:Disconnect()
            end
        end,
        v13
    )

    v13 = {u21, u151}
    v12 = React.useCallback(
        function() -- Line: 321; upvalues: u21 (val), DrawerPanelStatus (upval), u151 (val)
            if (u21:getValue()) == DrawerPanelStatus.Closing then
                return
            end

            if (u21:getValue()) ~= DrawerPanelStatus.Movable then
                u151("shield")
            end
        end,
        v13
    )

    if not u93 then
        v1 = u116:map(function(a1) -- Line: 346
            return a1 < 1
        end)
    else
        local v14 = {u64}
        v1 = React.useMemo(
            function() -- Line: 336; upvalues: React (upval), u103 (val), u116 (val), u64 (val)
                return (React.joinBindings({menuPosX = u103, scrimTransparency = u116})):map(function(a1)
                    -- Line: 340
                    -- upvalues: u64 (upval)
                    local v1 = true
                    local menuPosX = a1.menuPosX

                    if not (-u64 < menuPosX) then
                        v1 = a1.scrimTransparency < 1
                    end

                    return v1
                end)
            end,
            v14
        )
    end

    v13 = {
        DrawerContent = React.createElement(
            "ScrollingFrame",
            {
                BackgroundTransparency = 1,
                Selectable = false,
                BorderSizePixel = 0,
                ScrollBarThickness = 0,
                ClipsDescendants = true,
                ZIndex = 2,
                ref = u112,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(0, a1.menuWidth, 1, -v4 - v6),
                Position = UDim2.new(0, v8, 0, v4),
                CanvasSize = UDim2.new(0, a1.menuWidth, 0, 0),
                Active = v2,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ScrollingEnabled = v2,
            },
            a1.children
        ),
        DeviceSafeInsetsBackground = if not deviceSafeInsets then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    ZIndex = 0,
                    Position = UDim2.fromOffset(-deviceSafeInsets.left, -deviceSafeInsets.top),
                    Size = UDim2.new(1, deviceSafeInsets.left, 1, deviceSafeInsets.top + deviceSafeInsets.bottom),
                    backgroundStyle = a1.backgroundStyle,
                }
            ),
    }
    local createElement_3 = React.createElement
    local v15 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        AutoButtonColor = false,
        Position = if not deviceSafeInsets then
            nil
        else
            UDim2.fromOffset(-deviceSafeInsets.left, -deviceSafeInsets.top),
    }
    local v16 = if not deviceSafeInsets then
        UDim2.fromScale(1, 1)
    else
        UDim2.new(1, deviceSafeInsets.left, 1, deviceSafeInsets.top + deviceSafeInsets.bottom)
    v15.Size = v16
    v15.ZIndex = v3
    v13.SinkInput = createElement_3("ImageButton", v15)
    v15 = {u151}
    local v17 = React.useMemo(
        function()
            -- Line: 391
            -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u21 (val)
            -- upvalues: DrawerPanelStatus (upval), u151 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1)
                    -- Line: 394
                    -- upvalues: u21 (upval), DrawerPanelStatus (upval), u151 (upval)
                    if (u21:getValue()) ~= DrawerPanelStatus.Closing then
                        u151("focus-navigation-back")
                    end

                    a1:cancel()
                end),
            }

            return v1
        end,
        v15
    )
    local createElement_4 = React.createElement
    local View_2 = Foundation.View
    v16 = {testId = if not u93 then nil else "drawer-root"}
    local v18 = if not u59 then UDim2.fromScale(1, 1) else UDim2.new(0, u64, 1, 0)
    v16.Size = v18
    v16.ClipsDescendants = u59
    v16.backgroundStyle = {Transparency = 1}
    v16.Visible = v1

    return (createElement_4(
        View_2,
        v16,
        {
            Scrim = if u59 then
                nil
            else
                if not deviceSafeInsets then
                    React.createElement(
                        Scrim,
                        {
                            zIndex = 1,
                            onActivated = v12,
                            transparencyBinding = u116,
                            isModal = a1.scrimIsModal,
                        }
                    )
                else
                    React.createElement(
                        Foundation.View,
                        {
                            ZIndex = 1,
                            Position = UDim2.fromOffset(-deviceSafeInsets.left, -deviceSafeInsets.top),
                            Size = UDim2.new(1, deviceSafeInsets.left + deviceSafeInsets.right, 1, deviceSafeInsets.top + deviceSafeInsets.bottom),
                            backgroundStyle = {Transparency = 1},
                        },
                        {
                            Scrim = React.createElement(
                                Scrim,
                                {
                                    zIndex = 1,
                                    onActivated = v12,
                                    transparencyBinding = u116,
                                    isModal = a1.scrimIsModal,
                                }
                            ),
                        }
                    ),
            DrawerAnimatedFrame = React.createElement(
                FocusNavigableSurfaceWrapper,
                {
                    isIsolated = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.Drawer,
                    frameProps = {
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        Selectable = false,
                        Position = u103:map(function(a1) -- Line: 442
                            return UDim2.fromOffset(a1, 0)
                        end),
                        Size = UDim2.new(0, u64, 1, 0),
                        BackgroundColor3 = v5,
                        BackgroundTransparency = v7,
                        SelectionBehaviorRight = if not u59 then nil else Enum.SelectionBehavior.Escape,
                    },
                    customEventHandlers = v17,
                },
                v13
            ),
        }
    ))
end)