-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.BottomSheet
-- Decompile time: 81.57 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactRoblox = require(Parent.ReactRoblox)
local ReactUtils = require(Parent.ReactUtils)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local Constants = require(Foundation.Constants)
local useScreen = require(Foundation.Providers.Overlay.useScreen)
local SheetContext = require(script.Parent.SheetContext)
local Types = require(script.Parent.Types)
local SheetType = require(script.Parent.SheetType)
local childrenHasFullBleed = require(script.Parent.childrenHasFullBleed)
local getHardwareSafeAreaInsets = require(script.Parent.getHardwareSafeAreaInsets)
local useHardwareInsets = require(script.Parent.useHardwareInsets)
local useScreenHeight = require(script.Parent.useScreenHeight)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local u123 = game:DefineFastInt("FoundationBottomSheetIOSInsetWorkaroundDelayMs", 100)
local u129 = game:DefineFastFlag("FoundationBottomSheetIOSInsetWorkaround", false)
local u130 = {defaultSnapPointIndex = 1, testId = "--foundation-sheet"}
local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

local function advanceCriticalDampedSpring(a1, a2, a3, a4)
    -- Line: 62
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1 = a1 - a3
    local v2 = 25.132741228718345 * a4
    local v3 = math.exp(-v2)
    local v4 = a2 + 25.132741228718345 * v1
    local v5 = (v1 + v4 * a4) * v3
    local v6 = (a2 - v4 * v2) * v3

    return a3 + v5, v6
end

local function useStableGuiHeight(a1) -- Line: 79; upvalues: React (val), u123 (val); types: a1: userdata?
    local Y
    local v1, u9 = React.useState(if not a1 then 0 else a1.AbsoluteSize.Y)
    local u13 = React.useRef(Y)
    local u17 = React.useRef(0)
    local u22 = React.useCallback(
        function(a1) -- Line: 85; upvalues: u13 (val), u9 (val); types: a1: number
            if u13.current == a1 then
                return
            end

            u13.current = a1
            u9(a1)
        end,
        {}
    )
    local v2 = {a1, u22}

    React.useLayoutEffect(
        function() -- Line: 94; upvalues: u17 (val), a1 (val), u22 (val), u13 (val), u123 (upval)
            local v1 = u17
            v1.current = v1.current + 1

            if not a1 then
                u22(0)
                return function() -- Line: 99; upvalues: u17 (upval)
                    local v1 = u17
                    v1.current = v1.current + 1
                end
            end

            local function updateHeight()
                -- Line: 104
                -- upvalues: a1 (upval), u13 (upval), u17 (upval), u22 (upval), u123 (upval)
                local v1
                local Y = a1.AbsoluteSize.Y

                if not (u13.current <= 0) and not (Y <= u13.current) then
                    v1 = u17
                    v1.current = v1.current + 1
                    local current = u17.current

                    task.delay(
                        u123 / 1000,
                        function()
                            -- Line: 116
                            -- upvalues: u17 (upval), current (val), a1 (upval), Y (val), u22 (upval)
                            if u17.current == current and a1.AbsoluteSize.Y == Y then
                                u22(Y)
                            end
                        end
                    )

                    return
                end

                v1 = u17
                v1.current = v1.current + 1

                u22(Y)
            end

            updateHeight()

            local u19 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateHeight)

            return function() -- Line: 128; upvalues: u17 (upval), u19 (val)
                local v1 = u17
                v1.current = v1.current + 1

                u19:Disconnect()
            end
        end,
        v2
    )

    return v1
end

local function useStableScreenHeight() -- Line: 137; upvalues: useScreen (val), useStableGuiHeight (val)
    return (useStableGuiHeight((useScreen())))
end

local function useStableBottomSafeAreaPadding(a1)
    -- Line: 142
    -- upvalues: getHardwareSafeAreaInsets (val), React (val), u123 (val)
    -- types: a1: userdata?
    local bottom = getHardwareSafeAreaInsets().bottom
    local v1, u8 = React.useState(bottom)
    local u12 = React.useRef(bottom)
    local u16 = React.useRef(0)
    local u21 = React.useCallback(
        function(a1) -- Line: 148; upvalues: u12 (val), u8 (val); types: a1: number
            if u12.current == a1 then
                return
            end

            u12.current = a1
            u8(a1)
        end,
        {}
    )
    local v2 = {a1, u21}

    React.useEffect(
        function()
            -- Line: 157
            -- upvalues: u16 (val), a1 (val), getHardwareSafeAreaInsets (upval), u12 (val), u21 (val), u123 (upval)
            local v1 = u16
            v1.current = v1.current + 1

            if not a1 then
                return function() -- Line: 161; upvalues: u16 (upval)
                    local v1 = u16
                    v1.current = v1.current + 1
                end
            end

            local function updateBottomInset()
                -- Line: 166
                -- upvalues: getHardwareSafeAreaInsets (upval), u12 (upval), u16 (upval), u21 (upval), u123 (upval)
                local v1
                local bottom = getHardwareSafeAreaInsets().bottom

                if u12.current <= bottom then
                    v1 = u16
                    v1.current = v1.current + 1

                    u21(bottom)

                    return
                end

                v1 = u16
                v1.current = v1.current + 1
                local current = u16.current

                task.delay(
                    u123 / 1000,
                    function()
                        -- Line: 178
                        -- upvalues: getHardwareSafeAreaInsets (upval), u16 (upval), current (val), bottom (val)
                        -- upvalues: u21 (upval)
                        local bottom_2 = (getHardwareSafeAreaInsets()).bottom

                        if u16.current == current and bottom_2 == bottom then
                            u21(bottom)
                        end
                    end
                )
            end

            updateBottomInset()

            local u16_2 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateBottomInset)

            return function() -- Line: 191; upvalues: u16 (upval), u16_2 (val)
                local v1 = u16
                v1.current = v1.current + 1

                u16_2:Disconnect()
            end
        end,
        v2
    )

    return v1
end

local function getIOSInsetWorkaroundValues(a1)
    -- Line: 200
    -- upvalues: useScreen (val), useStableGuiHeight (val), useStableBottomSafeAreaPadding (val)
    -- types: a1: userdata?
    return (useStableGuiHeight((useScreen()))), (useStableGuiHeight(a1)), (useStableBottomSafeAreaPadding(a1))
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 204
        -- upvalues: withDefaults (val), u130 (val), useOverlay (val), useTokens (val), useElevation (val)
        -- upvalues: ElevationLayer (val), usePreferences (val), u129 (val), useScreen (val), useStableGuiHeight (val)
        -- upvalues: useStableBottomSafeAreaPadding (val), useScreenHeight (val), React (val), useHardwareInsets (val)
        -- upvalues: useAnimatedBinding (val), childrenHasFullBleed (val), Otter (val), ReactUtils (val)
        -- upvalues: SheetType (val), View (val), StateLayerAffordance (val), ReactRoblox (val), Types (val), Dash (val)
        -- upvalues: SheetContext (val), ElevationOwnerScope (val), Image (val), SHADOW_IMAGE (val), SHADOW_SIZE (val)
        local u131, u41, u51, v1, v2, v3, v4
        local u5 = withDefaults(a1, u130)
        local u7 = useOverlay()
        local u9 = useTokens()
        local v5 = useElevation(
            ElevationLayer.Sheet,
            {stackAboveOwner = false}
        )
        local reducedMotion = usePreferences().reducedMotion
        local u52 = nil
        local bottom = nil

        if not u129 then
            u41 = useScreenHeight()
            v1, v2 = React.useState(if not u7 then 0 else u7.AbsoluteSize.Y)
            u51 = v1
            u52 = v2
        else
            v1 = useStableGuiHeight((useScreen()))
            v2 = useStableGuiHeight(u7)
            u41 = v1
            u51 = v2
            bottom = useStableBottomSafeAreaPadding(u7)
        end

        local u56, u57 = React.useState(0)
        local v6 = {u56}
        local v7 = React.useMemo(
            function() -- Line: 225; upvalues: u56 (val)
                return {u56}
            end,
            v6
        )
        local u67 = u5.snapPoints or v7
        local v8 = {u41}
        local u75 = React.useCallback(
            function(a1) -- Line: 232; upvalues: u41 (ref); types: a1: number
                if a1 > 1 then
                    return a1
                end

                return a1 * u41
            end,
            v8
        )
        local v9 = 0

        for i, j in u67 do
            v4 = u75(j)

            if v9 < v4 then
                v9 = v4
            end
        end

        local u100 = math.min(v9, u41)

        if u51 > 0 then
            u100 = math.min(u100, u51)
        end

        if not u129 then
            bottom = useHardwareInsets(u7).bottom
            v3 = {u7}

            React.useLayoutEffect(
                function() -- Line: 254; upvalues: u7 (val), u52 (ref)
                    if not u7 then
                        u52(0)
                        return
                    end

                    u52(u7.AbsoluteSize.Y)

                    local u18 = (u7:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                        -- Line: 260
                        -- upvalues: u52 (upval), u7 (upval)
                        u52(u7.AbsoluteSize.Y)
                    end)

                    return function() -- Line: 267; upvalues: u18 (val)
                        u18:Disconnect()
                    end
                end,
                v3
            )
        end

        local u119 = React.useRef(0)
        local u123 = React.useRef(false)
        v3, u131 = useAnimatedBinding(
            1,
            function() -- Line: 276; upvalues: u123 (val), u5 (val)
                if u123.current then
                    u5.onClose()
                end
            end
        )
        local u138, u139 = React.useBinding(-bottom)
        local u143, u144 = React.useBinding(0)
        local u148, u149 = React.useBinding(false)
        local u153, u154 = React.useBinding(false)
        local u157 = childrenHasFullBleed(u5.children)
        local u161, u162 = React.useBinding(0)
        local u166 = React.useRef(0)
        local u170 = React.useRef(nil)
        local u174, u175 = React.useBinding(0)
        local u179, u180 = React.useBinding(false)
        local u184 = React.useRef(false)
        local u188 = React.useRef(0)
        local u192 = React.useRef(nil)
        local u196 = React.useRef(false)
        local u200 = React.useRef(0)
        local u205 = React.useCallback(
            function() -- Line: 299; upvalues: u192 (val), u188 (val), u196 (val)
                if u192.current then
                    u192.current:Disconnect()

                    u192.current = nil
                end

                u188.current = 0
                u196.current = false
            end,
            {}
        )
        local v10 = {u205}
        local u211 = React.useCallback(
            function(a1)
                -- Line: 308
                -- upvalues: u205 (val), u196 (val), u170 (val), u192 (val), u200 (val)
                -- types: a1: number
                u205()

                u196.current = true

                if u170.current then
                    u170.current:ResetScrollVelocity()
                end

                u192.current = (game:GetService("RunService")).Heartbeat:Connect(function(a1_2)
                    -- Line: 317
                    -- upvalues: u170 (upval), u196 (upval), u205 (upval), u200 (upval), a1 (val)
                    if u170.current and u196.current then
                        local Y = u170.current.CanvasPosition.Y
                        local current_2 = u200.current
                        local v1 = Y - a1
                        local v2 = 25.132741228718345 * a1_2
                        local v3 = math.exp(-v2)
                        local v4 = current_2 + 25.132741228718345 * v1
                        local v5 = (v1 + v4 * a1_2) * v3
                        local v6 = (current_2 - v4 * v2) * v3
                        local v7 = a1 + v5
                        u200.current = v6
                        u170.current.CanvasPosition = Vector2.new(0, v7)
                        local v8 = false

                        if (math.abs(a1 - u170.current.CanvasPosition.Y)) < 0.5 then
                            v8 = (math.abs(u200.current)) < 1
                        end

                        if v8 then
                            u170.current.CanvasPosition = Vector2.new(0, a1)
                            u205()
                        end

                        return
                    end

                    u205()
                end)
            end,
            v10
        )
        local v11 = {bottom, u75, u100}
        local u224 = React.useCallback(
            function(a1) -- Line: 341; upvalues: u75 (val), u100 (ref), bottom (ref); types: a1: number
                return (math.min(u75(a1), u100)) + bottom
            end,
            v11
        )
        local v12 = {u224, u67}
        local u234 = React.useCallback(
            function(a1) -- Line: 345; upvalues: u119 (val), u211 (val), u224 (val), u67 (val); types: a1: number
                u119.current = a1
                u211(u224(u67[a1]))
            end,
            v12
        )
        local v13 = {u205, u224, u67}
        local u242 = React.useCallback(
            function(a1)
                -- Line: 350
                -- upvalues: u205 (val), u119 (val), u170 (val), u224 (val), u67 (val)
                -- types: a1: number
                u205()

                u119.current = a1

                if u170.current then
                    u170.current.CanvasPosition = Vector2.new(0, u224(u67[a1]))
                end
            end,
            v13
        )
        local u246 = React.useRef(0)
        local useEffect = React.useEffect
        local v14 = {u7, u51, u234, u242, reducedMotion, u5.defaultSnapPointIndex, u67}

        useEffect(
            function()
                -- Line: 360
                -- upvalues: u7 (val), u246 (val), u51 (ref), u119 (val), u67 (val), u5 (val), reducedMotion (val)
                -- upvalues: u242 (val), u234 (val)
                if not u7 then
                    return
                end

                local current = u246.current
                u246.current = u51

                if not (current <= 0) and current ~= u51 then
                    local current_2 = u119.current

                    if current_2 <= 0 or #u67 < current_2 then
                        current_2 = u5.defaultSnapPointIndex
                    end

                    if reducedMotion then
                        u242(current_2)
                        return
                    end

                    u234(current_2)
                end
            end,
            v14
        )

        v14 = {u211, u205, reducedMotion}
        local u275 = React.useCallback(
            function(a1)
                -- Line: 393
                -- upvalues: u123 (val), reducedMotion (val), u205 (val), u170 (val), u131 (val), Otter (upval)
                -- upvalues: u200 (val), u188 (val), u211 (val), u9 (val)
                -- types: a1: boolean?
                if u123.current then
                    return
                end

                if reducedMotion and not a1 then
                    u123.current = true
                    u205()

                    if u170.current then
                        u170.current.CanvasPosition = Vector2.new(0, 0)
                    end

                    u131((Otter.instant(1)))

                    return
                end

                u200.current = -u188.current
                u211(0)

                u131(
                    Otter.ease(
                        1,
                        {duration = u9.Time.Time_100}
                    )
                )

                u123.current = true
            end,
            v14
        )
        local v15 = {u100, bottom}
        local u282 = React.useCallback(
            function()
                -- Line: 414
                -- upvalues: u174 (val), u166 (val), u100 (ref), bottom (ref), u188 (val), u184 (val), u180 (val)
                local v1 = (u174:getValue()) <= 0
                local current = u166.current
                local v2 = math.floor(u100 + bottom) <= current

                if 0 < u188.current and v1 and u184.current then
                    u180(false)
                    return
                end

                if u188.current <= 0 and v2 then
                    u180(true)
                end
            end,
            v15
        )
        local v16 = {u67, u234, u224, u275}
        local u291 = React.useCallback(
            function()
                -- Line: 425
                -- upvalues: u188 (val), u166 (val), u67 (val), u224 (val), u184 (val), u200 (val), u275 (val)
                -- upvalues: u234 (val)
                local current = u188.current
                local u5 = u166.current - current / 2.35
                local v1 = {{index = 0, position = 0}}

                for i, j in u67 do
                    table.insert(
                        v1,
                        {index = i, position = u224(j)}
                    )
                end

                table.sort(
                    v1,
                    function(a1, a2) -- Line: 443; upvalues: u5 (val)
                        return (math.abs(a1.position - u5))
                            < math.abs(a2.position - u5)
                    end
                )

                local v2 = v1[1]

                if not u184.current then
                    u200.current = -current

                    if v2.index == 0 then
                        u275(true)
                        return
                    end

                    u234(v2.index)
                end
            end,
            v16
        )
        local useEffect_2 = React.useEffect
        local v17 = {u7, u67, u5.defaultSnapPointIndex, u234, u75, u242, reducedMotion}

        useEffect_2(
            function()
                -- Line: 459
                -- upvalues: u7 (val), reducedMotion (val), u242 (val), u5 (val), u131 (val), Otter (upval), u234 (val)
                -- upvalues: u9 (val), u75 (val), u67 (val), u100 (ref), u180 (val), u205 (val)
                if u7 then
                    if not reducedMotion then
                        u234(u5.defaultSnapPointIndex)

                        u131(
                            Otter.ease(
                                0,
                                {duration = u9.Time.Time_100}
                            )
                        )
                    else
                        u242(u5.defaultSnapPointIndex)
                        u131(Otter.instant(0))
                    end

                    if (math.min(u75(u67[u5.defaultSnapPointIndex]), u100)) == u100 then
                        u180(true)
                    end
                end

                return function() -- Line: 480; upvalues: u205 (upval)
                    u205()
                end
            end,
            v17
        )

        v17 = {u7, u291, u282, u205}
        React.useEffect(
            function()
                -- Line: 498
                -- upvalues: u188 (val), u282 (val), u184 (val), u205 (val), u170 (val), u166 (val), u100 (ref)
                -- upvalues: bottom (ref), u123 (val), u180 (val), u291 (val)
                local u9 = (game:GetService("UserInputService")).TouchPan:Connect(function(a1, a2, a3, a4)
                    -- Line: 499
                    -- upvalues: u188 (upval), u282 (upval)
                    u188.current = a3.Y
                    u282()
                end)
                local u19 = (game:GetService("UserInputService")).InputBegan:Connect(function()
                    -- Line: 503
                    -- upvalues: u184 (upval), u188 (upval), u205 (upval)
                    u184.current = true
                    u188.current = 0

                    u205()
                end)
                local u29 = (game:GetService("UserInputService")).InputEnded:Connect(function()
                    -- Line: 508
                    -- upvalues: u184 (upval), u188 (upval), u170 (upval), u166 (upval), u100 (upval), bottom (upval)
                    -- upvalues: u123 (upval), u180 (upval), u291 (upval)
                    if u184.current == false then
                        return
                    end

                    u184.current = false
                    u188.current = if not u170.current then
                        0
                    else
                        u170.current:GetScrollVelocity().Y
                    local current_2 = true
                    local current = u166.current

                    if not (math.floor(u100 + bottom) <= current) then
                        current_2 = u123.current
                    end

                    if current_2 then
                        u180(true)
                        return
                    end

                    u291()
                end)

                return function() -- Line: 531; upvalues: u9 (val), u19 (val), u29 (val)
                    u9:Disconnect()
                    u19:Disconnect()
                    u29:Disconnect()
                end
            end,
            v17
        )

        local u316 = React.useRef(nil)
        local u320, u321 = React.useState(nil)
        local u325, v18 = React.useState(nil)
        local v19 = ReactUtils.useComposedRef(a2, v18)

        React.useImperativeHandle(
            u5.sheetRef,
            function() -- Line: 544; upvalues: u275 (val)
                return {close = u275}
            end,
            {}
        )

        local useMemo_2 = React.useMemo
        local v20 = {u5.testId, u275, bottom, u282, u325, u316, u320, u157}
        local v21 = useMemo_2(
            function()
                -- Line: 551
                -- upvalues: u143 (val), u144 (val), u148 (val), u149 (val), u138 (val), u139 (val), bottom (ref)
                -- upvalues: u179 (val), u174 (val), u175 (val), u282 (val), u153 (val), u154 (val), u157 (val)
                -- upvalues: u161 (val), u162 (val), u275 (val), SheetType (upval), u325 (val), u5 (val), u316 (val)
                -- upvalues: u320 (val), u321 (val)
                return {
                    bottomPadding = 200,
                    hasRadius = true,
                    actionsHeight = u143,
                    setActionsHeight = u144,
                    hasActionsDivider = u148,
                    setHasActionsDivider = u149,
                    sheetHeightAvailable = u138,
                    setSheetHeightAvailable = u139,
                    safeAreaPadding = bottom,
                    innerScrollingEnabled = u179,
                    innerScrollY = u174,
                    setInnerScrollY = function(a1) -- Line: 563; upvalues: u175 (upval), u282 (upval); types: a1: number
                        u175(a1)
                        u282()
                    end,
                    hasHeader = u153,
                    setHasHeader = u154,
                    hasFullBleed = u157,
                    fullBleedHeight = u161,
                    setFullBleedHeight = u162,
                    closeSheet = u275,
                    sheetType = SheetType.Bottom,
                    innerSurface = u325,
                    testId = u5.testId,
                    closeAffordanceRef = u316,
                    contentStartRef = u320,
                    setContentStartRef = u321,
                }
            end,
            v20
        )
        local createElement = React.createElement
        local v22 = {
            ZIndex = 3,
            tag = "align-y-center size-1000-100 padding-y-small radius-small",
            backgroundStyle = u9.Color.Content.Muted,
            Position = UDim2.new(0.5, 0, 0, if not u157 then -u9.Padding.XSmall else u9.Padding.Small),
            AnchorPoint = Vector2.new(0.5, 0),
            testId = ("%*--gripper"):format(u5.testId),
        }
        local v23 = {}
        local createElement_2 = React.createElement
        local v24 = {tag = "size-1000-600"}
        local v25 = {affordance = StateLayerAffordance.None}
        v24.stateLayer = v25

        function v24.onActivated()
            -- Line: 607
            -- upvalues: u184 (val), u67 (val), u119 (val), reducedMotion (val), u242 (val), u234 (val), u75 (val)
            -- upvalues: u100 (ref), u180 (val), u275 (val)
            u184.current = false

            if not (#u67 > 1) then
                u275()
                return
            end

            local v1 = u119.current % #u67 + 1

            if not reducedMotion then
                u234(v1)
            else
                u242(v1)
            end

            if not ((math.min(u75(u67[v1]), u100)) == u100) then
                return
            end

            u180(true)
        end

        v23.TouchTarget = createElement_2(View, v24)
        local v26 = createElement(View, v22, v23)
        v20 = u7

        if v20 then
            local createPortal = ReactRoblox.createPortal
            local createElement_3 = React.createElement
            local v27 = {
                ZIndex = v5.zIndex,
                ref = v19,
                selection = Types.nonSelectable,
                selectionGroup = Types.isolatedSelectionGroup,
                Size = if not u129 then nil else UDim2.new(1, 0, 0, u51),
                tag = if not u129 then "size-full" else nil,
                testId = ("%*--surface"):format(u5.testId),
            }
            local createElement_4 = React.createElement
            v25 = {}
            local v28 = if not u129 then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0, u51)
            v25.Size = v28
            v25.CanvasSize = UDim2.new(1, 0, 1, u100 + bottom)
            v25.ClipsDescendants = false
            v25.BackgroundTransparency = 1
            v25.ScrollingDirection = Enum.ScrollingDirection.Y
            v25.ScrollBarThickness = 0
            v25.ref = u170

            v25[React.Change.CanvasPosition] = function(a1)
                -- Line: 654
                -- upvalues: u166 (val), u139 (val), bottom (ref), u9 (val), u282 (val), u275 (val)
                -- types: a1: userdata
                u166.current = a1.CanvasPosition.Y
                u139(u166.current - bottom - u9.Margin.Small)
                u282()

                if u166.current <= 0 then
                    u275()
                end
            end

            v28 = {}
            local createElement_5 = React.createElement
            local v29 = {
                ZIndex = 3,
                Size = UDim2.new(1, 0, 1, 200 - u100 - bottom),
                Position = UDim2.new(0, 0, 1, -u100),
            }
            local v30 = {}
            local createElement_6 = React.createElement
            local v31 = {}
            local v32 = if u5.snapPoints ~= nil then
                UDim2.new(1, 0, 0, u100 + 200)
            else
                UDim2.fromScale(1, 0)
            v31.Size = v32
            v31.AutomaticSize = if u5.snapPoints ~= nil then nil else Enum.AutomaticSize.Y
            v31.onAbsoluteSizeChanged = if u5.snapPoints ~= nil then
                nil
            else
                function(a1) -- Line: 674; upvalues: u57 (val); types: a1: userdata
                    u57(a1.AbsoluteSize.Y - 200)
                end
            v31.stateLayer = {affordance = StateLayerAffordance.None}
            v31.onActivated = Dash.noop
            v31.testId = u5.testId
            v31.tag = {
                ["col items-center radius-large clip bg-surface-100"] = true,
                ["padding-top-medium"] = not u157,
            }
            v30.Sheet = createElement_6(
                View,
                v31,
                {
                    GripperContainer = React.createElement(
                        "Folder",
                        nil,
                        {Gripper = v26}
                    ),
                    Content = React.createElement(
                        SheetContext.Provider,
                        {value = v21},
                        React.createElement(
                            ElevationOwnerScope,
                            {owner = v5},
                            u5.children
                        )
                    ),
                }
            )
            v28.SheetContainer = createElement_5(View, v29, v30)
            v28.Shadow = React.createElement(
                Image,
                {
                    ZIndex = 2,
                    Image = SHADOW_IMAGE,
                    Size = UDim2.new(1, SHADOW_SIZE * 2, 0, u100 + 200 + SHADOW_SIZE * 2),
                    Position = UDim2.new(-SHADOW_SIZE, 0, 1, -u100 - SHADOW_SIZE),
                    slice = {
                        scale = 2,
                        center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE + 1, SHADOW_SIZE + 1),
                    },
                    imageStyle = u9.Color.Extended.Black.Black_10,
                }
            )
            v28.Backdrop = React.createElement(
                View,
                {
                    ZIndex = 1,
                    Size = UDim2.fromScale(1, 2),
                    Position = UDim2.fromScale(0, -0.5),
                    stateLayer = {affordance = StateLayerAffordance.None},
                    backgroundStyle = v3:map(function(a1) -- Line: 717; upvalues: u9 (val); types: a1: number
                        return {
                            Color3 = u9.Color.Common.Backdrop.Color3,
                            Transparency = math.lerp(u9.Color.Common.Backdrop.Transparency, 1, a1),
                        }
                    end),
                    onActivated = function() -- Line: 723; upvalues: u275 (val)
                        u275()
                    end,
                    testId = ("%*--backdrop"):format(u5.testId),
                }
            )
            v20 = createPortal(createElement_3(View, v27, createElement_4("ScrollingFrame", v25, v28)), u7)
        end

        return v20
    end)
)