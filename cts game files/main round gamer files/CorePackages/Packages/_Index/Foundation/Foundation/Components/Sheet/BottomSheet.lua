-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Sheet.BottomSheet
-- Decompile time: 39.37 ms

local v1
local Foundation = script:FindFirstAncestor("Foundation")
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
local Flags = require(Foundation.Utility.Flags)
local SheetContext = require(script.Parent.SheetContext)
local Types = require(script.Parent.Types)
local SheetType = require(script.Parent.SheetType)
local childrenHasFullBleed = require(script.Parent.childrenHasFullBleed)
local useHardwareInsets = require(script.Parent.useHardwareInsets)
local useScreenHeight = require(script.Parent.useScreenHeight)
local Backdrop = require(Foundation.Components.Backdrop)
local View = require(Foundation.Components.View)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local u105 = {defaultSnapPointIndex = 1, testId = "--foundation-sheet"}

local function advanceCriticalDampedSpring(a1, a2, a3, a4)
    -- Line: 56
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1 = a1 - a3
    local v2 = 25.132741228718345 * a4
    local v3 = math.exp(-v2)
    local v4 = a2 + 25.132741228718345 * v1
    local v5 = (v1 + v4 * a4) * v3
    local v6 = (a2 - v4 * v2) * v3

    return a3 + v5, v6
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 74
        -- upvalues: withDefaults (val), u105 (val), useOverlay (val), useTokens (val), useElevation (val)
        -- upvalues: ElevationLayer (val), usePreferences (val), useScreenHeight (val), React (val)
        -- upvalues: useHardwareInsets (val), useAnimatedBinding (val), childrenHasFullBleed (val), Otter (val)
        -- upvalues: Flags (val), ReactUtils (val), SheetType (val), View (val), StateLayerAffordance (val)
        -- upvalues: ReactRoblox (val), Types (val), Dash (val), SheetContext (val), ElevationOwnerScope (val)
        -- upvalues: Backdrop (val)
        local u329, v1
        local u832 = withDefaults(a1, u105)
        local u834 = useOverlay()
        local u836 = useTokens()
        local v2 = useElevation(
            ElevationLayer.Sheet,
            {stackAboveOwner = false}
        )
        local reducedMotion = usePreferences().reducedMotion
        local u841 = useScreenHeight()
        local v3, u843 = React.useState(if not u834 then 0 else u834.AbsoluteSize.Y)
        local u32, u844 = React.useState(0)
        local v4 = {u32}
        local v5 = React.useMemo(
            function() -- Line: 87; upvalues: u32 (val)
                return {u32}
            end,
            v4
        )
        local u845 = u832.snapPoints or v5
        local v6 = {u841}
        local u846 = React.useCallback(
            function(a1) -- Line: 94; upvalues: u841 (val); types: a1: number
                if a1 > 1 then
                    return a1
                end

                return a1 * u841
            end,
            v6
        )
        local v7 = 0
        v6 = (1 / 0)
        local v8 = nil
        local v9 = nil

        for i, j in u845, v8, v9 do
            v1 = u846(j)

            if v7 < v1 then
                v7 = v1
            end

            v6 = math.min(v6, v1)
        end

        local u75 = math.min(v7, u841)

        if v3 > 0 then
            u75 = math.min(u75, v3)
        end

        local u83 = math.min(v6, u75)
        local bottom = useHardwareInsets(u834).bottom
        local u93 = React.useRef(0)
        local u97 = React.useRef(false)
        local u103 = React.useRef(u832.onSnapPointChanged)
        u103.current = u832.onSnapPointChanged
        local v10, u109 = useAnimatedBinding(
            1,
            function() -- Line: 128; upvalues: u97 (val), u832 (val)
                if u97.current then
                    u832.onClose()
                end
            end
        )
        local u113, u114 = React.useBinding(-bottom)
        local u118, u119 = React.useBinding(0)
        local u123, u124 = React.useBinding(false)
        local u128, u129 = React.useBinding(false)
        local u132 = childrenHasFullBleed(u832.children)
        local u136, u137 = React.useBinding(0)
        local u141 = React.useRef(0)
        local u145 = React.useRef(nil)
        local u149, u150 = React.useBinding(0)
        local u154 = React.useRef(nil)
        local u158, u159 = React.useBinding(false)
        local u163 = React.useRef(false)
        local u168 = React.useCallback(
            function(a1) -- Line: 147; upvalues: u163 (val); types: a1: boolean
                u163.current = a1
            end,
            {}
        )
        local useMemo_2 = React.useMemo
        local v11 = {u832.snapPoints == nil, u113, u83, u75, u836.Margin.Small}
        local u191 = useMemo_2(
            function() -- Line: 156; upvalues: u832 (val), u113 (val), u836 (val), u75 (ref), u83 (ref)
                if u832.snapPoints == nil then
                    return nil
                end

                return u113:map(function(a1)
                    -- Line: 160
                    -- upvalues: u836 (upval), u75 (upval), u83 (upval)
                    -- types: a1: number
                    local v1 = a1 + u836.Margin.Small
                    return u75 - math.clamp(v1, u83, u75)
                end)
            end,
            v11
        )
        local u195 = React.useRef(false)
        local u199 = React.useRef(0)
        local u203 = React.useRef(nil)
        local u207 = React.useRef(false)
        local u211 = React.useRef(0)
        local u220 = React.useRef(false)
        local v12, v13 = React.useState(false)
        local u226 = v12
        local u227 = v13
        local u233 = React.useCallback(
            function(a1) -- Line: 180; upvalues: u220 (ref), u227 (ref); types: a1: boolean
                if u220.current == a1 then
                    return
                end

                u220.current = a1
                u227(a1)
            end,
            {}
        )
        local u238 = React.useCallback(
            function() -- Line: 188; upvalues: u203 (val), u199 (val), u207 (val)
                if u203.current then
                    u203.current:Disconnect()

                    u203.current = nil
                end

                u199.current = 0
                u207.current = false
            end,
            {}
        )
        local v14 = {u238}
        local u245 = React.useCallback(
            function(a1)
                -- Line: 197
                -- upvalues: u238 (val), u207 (val), u145 (val), u203 (val), u211 (val)
                -- types: a1: number
                u238()

                u207.current = true

                if u145.current then
                    u145.current:ResetScrollVelocity()
                end

                u203.current = (game:GetService("RunService")).Heartbeat:Connect(function(a1_2)
                    -- Line: 206
                    -- upvalues: u145 (upval), u207 (upval), u238 (upval), u211 (upval), a1 (val)
                    if u145.current and u207.current then
                        local Y = u145.current.CanvasPosition.Y
                        local current_2 = u211.current
                        local v1 = Y - a1
                        local v2 = 25.132741228718345 * a1_2
                        local v3 = math.exp(-v2)
                        local v4 = current_2 + 25.132741228718345 * v1
                        local v5 = (v1 + v4 * a1_2) * v3
                        local v6 = (current_2 - v4 * v2) * v3
                        local v7 = a1 + v5
                        u211.current = v6
                        u145.current.CanvasPosition = Vector2.new(0, v7)
                        local v8 = false

                        if (math.abs(a1 - u145.current.CanvasPosition.Y)) < 0.5 then
                            v8 = (math.abs(u211.current)) < 1
                        end

                        if v8 then
                            u145.current.CanvasPosition = Vector2.new(0, a1)
                            u238()
                        end

                        return
                    end

                    u238()
                end)
            end,
            v14
        )
        local v15 = {bottom, u846, u75}
        local u257 = React.useCallback(
            function(a1) -- Line: 231; upvalues: u846 (val), u75 (ref), bottom (val); types: a1: number
                return (math.min(u846(a1), u75)) + bottom
            end,
            v15
        )
        local v16 = {u257, u845}
        local u269 = React.useCallback(
            function(a1)
                -- Line: 242
                -- upvalues: u93 (val), u245 (val), u257 (val), u845 (val), u103 (val)
                -- types: a1: number
                u93.current = a1
                u245(u257(u845[a1]))

                if u103.current then
                    u103.current(u845[a1], a1)
                end
            end,
            v16
        )
        local v17 = {u238, u257, u845}
        local u277 = React.useCallback(
            function(a1)
                -- Line: 250
                -- upvalues: u238 (val), u93 (val), u145 (val), u257 (val), u845 (val), u103 (val)
                -- types: a1: number
                u238()

                u93.current = a1

                if u145.current then
                    u145.current.CanvasPosition = Vector2.new(0, u257(u845[a1]))
                end

                if u103.current then
                    u103.current(u845[a1], a1)
                end
            end,
            v17
        )
        local v18 = {u245, u238, reducedMotion}
        local u290 = React.useCallback(
            function(a1)
                -- Line: 262
                -- upvalues: u97 (val), reducedMotion (val), u238 (val), u145 (val), u109 (val), Otter (upval)
                -- upvalues: u211 (val), u199 (val), u245 (val), u836 (val)
                -- types: a1: boolean?
                if u97.current then
                    return
                end

                if reducedMotion and not a1 then
                    u97.current = true
                    u238()

                    if u145.current then
                        u145.current.CanvasPosition = Vector2.new(0, 0)
                    end

                    u109((Otter.instant(1)))

                    return
                end

                u211.current = -u199.current
                u245(0)

                u109(
                    Otter.ease(
                        1,
                        {duration = u836.Time.Time_100}
                    )
                )

                u97.current = true
            end,
            v18
        )
        local v19 = {u75, bottom}
        local u298 = React.useCallback(
            function() -- Line: 283; upvalues: u75 (ref), bottom (val), u141 (val)
                local v1 = math.floor(u75 + bottom)
                local current = u141.current

                return v1 - 0.01 <= current
            end,
            v19
        )
        local v20 = {u298}
        local u309 = React.useCallback(
            function()
                -- Line: 288
                -- upvalues: u149 (val), u298 (val), u163 (val), u195 (val), u158 (val), u154 (val), u199 (val)
                -- upvalues: u159 (val)
                local v1 = (u149:getValue()) <= 0
                local v2 = u298()

                if not u163.current then
                    if v2 or not (u199.current < 0) then
                        if 0 < u199.current and v1 and u195.current then
                            u159(false)
                            return
                        end

                        if u199.current < 0 then
                            if v2 then
                                u159(true)
                            end
                        elseif u199.current == 0 and v2 then
                            u159(true)
                        end

                        return
                    end

                    u159(false)

                    return
                end

                if u195.current and not u158:getValue() and not v2 then
                    return
                end

                local current = u154.current
                local v3 = true

                if current ~= nil then
                    local v4 = u149:getValue()
                    v3 = current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y - 1
                        <= v4
                end

                local current_2 = u199.current
                local current_3 = u195.current

                if current_3 then
                    if not (current_2 > 0) then
                        current_3 = false

                        if current_2 < 0 then
                            current_3 = v3 and not v2
                        end
                    else
                        current_3 = v1

                        if not current_3 then
                            current_3 = false

                            if current_2 < 0 then
                                current_3 = v3 and not v2
                            end
                        end
                    end
                end

                u159(not current_3)
            end,
            v20
        )
        local v21 = {u845, u269, u257, u290}
        local u318 = React.useCallback(
            function()
                -- Line: 320
                -- upvalues: u199 (val), u141 (val), u845 (val), u257 (val), u195 (val), u211 (val), u290 (val)
                -- upvalues: u269 (val)
                local current = u199.current
                local u5 = u141.current - current / 2.35
                local v1 = {{index = 0, position = 0}}

                for i, j in u845 do
                    table.insert(
                        v1,
                        {index = i, position = u257(j)}
                    )
                end

                table.sort(
                    v1,
                    function(a1, a2) -- Line: 338; upvalues: u5 (val)
                        return (math.abs(a1.position - u5))
                            < math.abs(a2.position - u5)
                    end
                )

                local v2 = v1[1]

                if not u195.current then
                    u211.current = -current

                    if v2.index == 0 then
                        u290(true)
                        return
                    end

                    u269(v2.index)
                end
            end,
            v21
        )

        if not Flags.FoundationBottomSheetKeepsSnapPoint then
            u329 = nil
        else
            local v22 = {u845, u846, u75}
            u329 = React.useCallback(
                function() -- Line: 357; upvalues: u845 (val), u93 (val), u846 (val), u75 (ref), u103 (val)
                    local v1 = u845[u93.current]

                    if v1 ~= nil then
                        local v2 = u846(v1)

                        if not (u75 <= v2) then
                            local v3
                            v2 = 1

                            for i, j in u845 do
                                v3 = u846(j)

                                if u846(u845[v2]) < v3 then
                                    v2 = i
                                end
                            end

                            u93.current = v2

                            if u103.current then
                                u103.current(u845[v2], v2)
                            end
                        end
                    end
                end,
                v22
            )
        end

        local useEffect = React.useEffect
        local v23 = {u834, u845, u832.defaultSnapPointIndex, u269, u846, u277, reducedMotion}

        useEffect(
            function()
                -- Line: 376
                -- upvalues: u834 (val), Flags (upval), u845 (val), u93 (val), u832 (val), reducedMotion (val)
                -- upvalues: u277 (val), u109 (val), Otter (upval), u269 (val), u836 (val), u846 (val), u75 (ref)
                -- upvalues: u159 (val), u163 (val), u238 (val)
                if u834 then
                    local current = if not Flags.FoundationBottomSheetKeepsSnapPoint then
                        u832.defaultSnapPointIndex
                    else
                        if u845[u93.current] == nil then
                            u832.defaultSnapPointIndex
                        else
                            u93.current

                    if not reducedMotion then
                        u269(current)

                        u109(
                            Otter.ease(
                                0,
                                {duration = u836.Time.Time_100}
                            )
                        )
                    else
                        u277(current)
                        u109(Otter.instant(0))
                    end

                    local v1 = u846(u845[current])
                    u159(u75 <= v1 or u163.current)
                end

                return function() -- Line: 398; upvalues: u238 (upval)
                    u238()
                end
            end,
            v23
        )

        v23 = {u834}
        React.useLayoutEffect(
            function() -- Line: 413; upvalues: u834 (val), u843 (val)
                if not u834 then
                    return
                end

                u843(u834.AbsoluteSize.Y)

                local u14 = (u834:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 418
                    -- upvalues: u843 (upval), u834 (upval)
                    u843(u834.AbsoluteSize.Y)
                end)

                return function() -- Line: 421; upvalues: u14 (val)
                    u14:Disconnect()
                end
            end,
            v23
        )

        v23 = {u834, u318, u309, u238, u298, u233, u329}
        React.useEffect(
            function()
                -- Line: 430
                -- upvalues: u199 (val), u195 (val), u233 (ref), u309 (val), u238 (val), u145 (val), u163 (val)
                -- upvalues: u159 (val), u298 (val), u97 (val), Flags (upval), u329 (val), u318 (val)
                local u9 = (game:GetService("UserInputService")).TouchPan:Connect(function(a1, a2, a3, a4)
                    -- Line: 432
                    -- upvalues: u199 (upval), u195 (upval), u233 (upval), u309 (upval)
                    u199.current = a3.Y

                    if u195.current and a2 then
                        local v1 = math.abs(a2.Y)

                        if math.abs(a2.X) < v1 then
                            u233(true)
                        end
                    end

                    u309()
                end)
                local u19 = (game:GetService("UserInputService")).InputBegan:Connect(function()
                    -- Line: 443
                    -- upvalues: u195 (upval), u199 (upval), u233 (upval), u238 (upval)
                    u195.current = true
                    u199.current = 0

                    u233(false)
                    u238()
                end)
                local u29 = (game:GetService("UserInputService")).InputEnded:Connect(function()
                    -- Line: 449
                    -- upvalues: u195 (upval), u233 (upval), u145 (upval), u199 (upval), u163 (upval), u159 (upval)
                    -- upvalues: u298 (upval), u97 (upval), Flags (upval), u329 (upval), u318 (upval)
                    if u195.current == false then
                        return
                    end

                    u195.current = false
                    u233(false)

                    local Y = if not u145.current then 0 else u145.current:GetScrollVelocity().Y
                    u199.current = Y

                    if u163.current then
                        u159(true)
                    end

                    local current = u298() or u97.current

                    if not current then
                        u318()
                        return
                    end

                    u159(true)

                    if Flags.FoundationBottomSheetKeepsSnapPoint and not u97.current then
                        u329()
                    end
                end)

                return function() -- Line: 480; upvalues: u233 (upval), u9 (val), u19 (val), u29 (val)
                    u233(false)
                    u9:Disconnect()
                    u19:Disconnect()
                    u29:Disconnect()
                end
            end,
            v23
        )

        local u392 = React.useRef(nil)
        local u396, u397 = React.useState(nil)
        local u401, v24 = React.useState(nil)
        local v25 = ReactUtils.useComposedRef(v26, v24)

        React.useImperativeHandle(
            u832.sheetRef,
            function() -- Line: 505; upvalues: u290 (val)
                return {close = u290}
            end,
            {}
        )

        local useMemo_3 = React.useMemo
        local v27 = {
            u832.testId,
            u290,
            bottom,
            u309,
            u401,
            u392,
            u396,
            u132,
            u226,
            u191,
            u168,
        }
        local v28 = useMemo_3(
            function()
                -- Line: 512
                -- upvalues: u118 (val), u119 (val), u123 (val), u124 (val), u113 (val), u114 (val), bottom (val)
                -- upvalues: u158 (val), u149 (val), u154 (val), u150 (val), u309 (val), u128 (val), u129 (val)
                -- upvalues: u132 (val), u136 (val), u137 (val), u290 (val), SheetType (upval), u401 (val), u832 (val)
                -- upvalues: u392 (val), u396 (val), u397 (val), u226 (ref), u191 (val), u168 (val)
                return {
                    bottomPadding = 200,
                    hasRadius = true,
                    actionsHeight = u118,
                    setActionsHeight = u119,
                    hasActionsDivider = u123,
                    setHasActionsDivider = u124,
                    sheetHeightAvailable = u113,
                    setSheetHeightAvailable = u114,
                    safeAreaPadding = bottom,
                    innerScrollingEnabled = u158,
                    innerScrollY = u149,
                    innerScrollingRef = u154,
                    setInnerScrollY = function(a1) -- Line: 525; upvalues: u150 (upval), u309 (upval); types: a1: number
                        u150(a1)
                        u309()
                    end,
                    hasHeader = u128,
                    setHasHeader = u129,
                    hasFullBleed = u132,
                    fullBleedHeight = u136,
                    setFullBleedHeight = u137,
                    closeSheet = u290,
                    sheetType = SheetType.Bottom,
                    innerSurface = u401,
                    testId = u832.testId,
                    closeAffordanceRef = u392,
                    contentStartRef = u396,
                    setContentStartRef = u397,
                    isVerticalSheetGesture = u226,
                    contentRevealOffset = u191,
                    setIsContentReversed = u168,
                }
            end,
            v27
        )
        local createElement = React.createElement
        local v29 = {
            ZIndex = 5,
            tag = "align-y-center size-1000-100 padding-y-small radius-small",
            backgroundStyle = u836.Color.Content.Muted,
            Position = UDim2.new(0.5, 0, 0, if not u132 then -u836.Padding.XSmall else u836.Padding.Small),
            AnchorPoint = Vector2.new(0.5, 0),
            testId = ("%*--gripper"):format(u832.testId),
        }
        local v30 = {}
        local createElement_2 = React.createElement
        local v31 = {tag = "size-1000-600"}
        local v32 = {affordance = StateLayerAffordance.None}
        v31.stateLayer = v32

        function v31.onActivated()
            -- Line: 575
            -- upvalues: u195 (val), u163 (val), u154 (val), u150 (val), u845 (val), u93 (val), reducedMotion (val)
            -- upvalues: u277 (val), u269 (val), u846 (val), u75 (ref), u159 (val), u290 (val)
            u195.current = false

            if not u163.current then
                if u154.current then
                    u150(0)

                    u154.current.CanvasPosition = Vector2.new(0, 0)
                    u154.current:ResetScrollVelocity()
                end
            elseif u154.current then
                local current = u154.current
                local v1 = math.max(0, current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y)

                u150(v1)

                current.CanvasPosition = Vector2.new(0, v1)
                current:ResetScrollVelocity()
            elseif u154.current then
                u150(0)

                u154.current.CanvasPosition = Vector2.new(0, 0)
                u154.current:ResetScrollVelocity()
            end

            if not (#u845 > 1) then
                u290()
                return
            end

            local v2 = u93.current % #u845 + 1

            if not reducedMotion then
                u269(v2)
            else
                u277(v2)
            end

            local v3 = u846(u845[v2])
            u159(u75 <= v3 or u163.current)
        end

        v30.TouchTarget = createElement_2(View, v31)
        local v33 = createElement(View, v29, v30)
        v27 = u834

        if v27 then
            local createPortal = ReactRoblox.createPortal
            local createElement_3 = React.createElement
            local v34 = {
                tag = "size-full",
                ZIndex = v2.zIndex,
                ref = v25,
                selection = Types.nonSelectable,
                selectionGroup = Types.isolatedSelectionGroup,
                testId = ("%*--surface"):format(u832.testId),
            }
            local createElement_4 = React.createElement
            v32 = {
                Size = UDim2.fromScale(1, 1),
                CanvasSize = UDim2.new(1, 0, 1, u75 + bottom),
                ClipsDescendants = false,
                BackgroundTransparency = 1,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ScrollBarThickness = 0,
                ref = u145,
            }

            v32[React.Change.CanvasPosition] = function(a1)
                -- Line: 626
                -- upvalues: u141 (val), u191 (val), u114 (val), bottom (val), u836 (val), u154 (val), u163 (val)
                -- upvalues: u309 (val), u290 (val)
                -- types: a1: userdata
                u141.current = a1.CanvasPosition.Y
                local v1 = if not u191 then nil else u191:getValue()

                u114(u141.current - bottom - u836.Margin.Small)

                if u191 and v1 then
                    local current = u154.current
                    local v2 = u191:getValue() - v1

                    if u163.current and current and v2 ~= 0 then
                        current.CanvasPosition = Vector2.new(0, current.CanvasPosition.Y + v2)
                    end
                end

                u309()

                if u141.current <= 0 then
                    u290()
                end
            end

            local v35 = {}
            local createElement_5 = React.createElement
            local v36 = {
                ZIndex = 3,
                Size = UDim2.new(1, 0, 1, 200 - u75 - bottom),
                Position = UDim2.new(0, 0, 1, -u75),
            }
            local v37 = {}
            local createElement_6 = React.createElement
            local v38 = {}
            local v39 = if u832.snapPoints ~= nil then
                UDim2.new(1, 0, 0, u75 + 200)
            else
                UDim2.fromScale(1, 0)
            v38.Size = v39
            v38.AutomaticSize = if u832.snapPoints ~= nil then nil else Enum.AutomaticSize.Y
            v38.onAbsoluteSizeChanged = if u832.snapPoints ~= nil then
                nil
            else
                function(a1) -- Line: 657; upvalues: u844 (val); types: a1: userdata
                    u844(a1.AbsoluteSize.Y - 200)
                end
            v38.stateLayer = {affordance = StateLayerAffordance.None}
            v38.onActivated = Dash.noop
            v38.testId = u832.testId
            v38.tag = {
                ["col items-center radius-large clip bg-surface-100"] = true,
                ["padding-top-medium"] = not u132,
            }
            v37.Sheet = createElement_6(
                View,
                v38,
                {
                    GripperContainer = React.createElement(
                        "Folder",
                        nil,
                        {Gripper = v33}
                    ),
                    Content = React.createElement(
                        SheetContext.Provider,
                        {value = v28},
                        React.createElement(
                            ElevationOwnerScope,
                            {owner = v2},
                            u832.children
                        )
                    ),
                }
            )
            v35.SheetContainer = createElement_5(View, v36, v37)
            v35.Shadow = React.createElement(
                View,
                {
                    tag = "shadow-overlay-300 radius-large",
                    ZIndex = 2,
                    Size = UDim2.new(1, 0, 0, u75 + 200),
                    Position = UDim2.new(0, 0, 1, -u75),
                    testId = ("%*--shadow"):format(u832.testId),
                }
            )
            local v40 = if not Flags.FoundationBottomSheetInternalBackdrop then
                React.createElement(
                    View,
                    {
                        ZIndex = 1,
                        Size = UDim2.fromScale(1, 2),
                        Position = UDim2.fromScale(0, -0.5),
                        stateLayer = {affordance = StateLayerAffordance.None},
                        backgroundStyle = v10:map(function(a1) -- Line: 705; upvalues: u836 (val); types: a1: number
                            return {
                                Color3 = u836.Color.Common.Backdrop.Color3,
                                Transparency = math.lerp(u836.Color.Common.Backdrop.Transparency, 1, a1),
                            }
                        end),
                        onActivated = function() -- Line: 711; upvalues: u290 (val)
                            u290()
                        end,
                        testId = ("%*--backdrop"):format(u832.testId),
                    }
                )
            else
                React.createElement(
                    Backdrop,
                    {
                        ZIndex = 1,
                        transparency = v10,
                        onActivated = function() -- Line: 691; upvalues: u290 (val)
                            u290()
                        end,
                        Size = UDim2.fromScale(1, 2),
                        testId = ("%*--backdrop"):format(u832.testId),
                    }
                )
            v35.Backdrop = v40
            v27 = createPortal(createElement_3(View, v34, createElement_4("ScrollingFrame", v32, v35)), u834)
        end

        return v27
    end)
)