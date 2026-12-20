-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useCaptureControlsController
-- Decompile time: 36.61 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local CapturesCommon = require(Parent.CapturesCommon)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local useCallback = React.useCallback
local useDeviceInsets = require(Parent.Responsive).useDeviceInsets
local useEffect = React.useEffect
local useGuiInset = CapturesCommon.Hooks.useGuiInset
local useRef = React.useRef
local useState = React.useState
local CaptureControlsConfiguration = require(Parent_2.Utils.CaptureControlsConfiguration)
local SnapDirection = require(Parent_2.Enums.SnapDirection)
local FFlagCapturesDragAreaExpandHorizontal = require(Parent_2.Flags.FFlagCapturesDragAreaExpandHorizontal)
local FFlagCapturesDragAreaExpandVertical = require(Parent_2.Flags.FFlagCapturesDragAreaExpandVertical)
local FFlagCapturesEntrypointDraggedEvent = require(Parent_2.Flags.FFlagCapturesEntrypointDraggedEvent)
local EngineFeature = game:GetEngineFeature("UIDragDetectorFixEventPositionEnabled")
local u49 = {x = 0.5, y = 0.5}
local u50 = {xOffset = -100, yOffset = -100}
local u54 = Vector2.new(1, 0.5)
local Right = SnapDirection.Right
local u56 = {duration = 0.4, easingStyle = {0.19, 1, 0.22, 1}}

local function validateRefs(a1) -- Line: 42; types: a1: table
    for i, j in a1 do
        if j.current == nil then
            return false
        end

        if not (j.current.AbsoluteSize.X <= 0)
            and not (j.current.AbsoluteSize.Y <= 0) then
            continue
        end

        return false
    end

    return true
end

local function clampItemPosition(a1, a2, a3, a4, a5, a6)
    -- Line: 56
    -- upvalues: FFlagCapturesDragAreaExpandHorizontal (val), FFlagCapturesDragAreaExpandVertical (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: userdata, a5: userdata, a6: number?
    local v1, v2, v3, v4
    local v5 = a1 - a3
    local v6 = if not FFlagCapturesDragAreaExpandHorizontal then 50 else 8
    local Y_3 = if not FFlagCapturesDragAreaExpandVertical then a5.Y else 0
    local v7 = nil

    if FFlagCapturesDragAreaExpandVertical and v5.Y < a5.Y then
        v1 = math.min(a6 or (1 / 0), a4.X - v4)
        v2 = a2.X <= v1 - a5.X
        v3 = false

        if a6 ~= nil then
            v3 = a6 < v5.X + a2.X
        end

        if not v2 or v3 then
            Y_3 = a5.Y
        elseif not (v5.X + a2.X < a5.X) then
            v6 = math.max(v6, a5.X)
            v7 = v1 - a2.X
        else
            Y_3 = a5.Y
        end
    end

    v1 = v7 or a4.X - a2.X - v4

    if FFlagCapturesDragAreaExpandHorizontal or FFlagCapturesDragAreaExpandVertical then
        v1 = math.max(v1, v6)
    end

    v2 = v6
    v3 = Y_3

    if a2.X < a4.X - v6 then
        v2 = math.clamp(v5.X, v6, v1)
    end

    if a2.Y < a4.Y - Y_3 then
        v3 = math.clamp(v5.Y, Y_3, a4.Y - a2.Y)
    end

    return Vector2.new(v2, v3)
end

local function getSnapPosition(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 101
    -- upvalues: clampItemPosition (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: userdata, a5: userdata, a6: userdata, a7: number?
    return (clampItemPosition((Vector2.new(a4.X * a5.X, a4.Y * a5.Y)) - Vector2.new(a1.X * a2.X, a1.Y * a2.Y) + a3, a1, a3, a4, a6, a7))
end

local function getSnapAnchorPoint(a1, a2, a3, a4)
    -- Line: 130
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: userdata
    local u4 = a1 - a2
    local v1 = {
        Vector2.new(0, (math.max(u4.Y, a4.Y))),
        Vector2.new(a3.X, u4.Y),
        Vector2.new(math.max(u4.X, a4.X), 0),
        (Vector2.new(u4.X, a3.Y)),
    }

    table.sort(
        v1,
        function(a1, a2) -- Line: 145; upvalues: u4 (val)
            return (a1 - u4).Magnitude < (a2 - u4).Magnitude
        end
    )

    local v2 = v1[1]
    local Magnitude = (v2 - u4).Magnitude

    return v2 / a3, Magnitude
end

local function getSnapDirectionFromAnchorPoint(a1) -- Line: 154; upvalues: SnapDirection (val); types: a1: userdata
    if a1.X == 0 then
        return SnapDirection.Left
    end

    if a1.X == 1 then
        return SnapDirection.Right
    end

    if a1.Y == 0 then
        return SnapDirection.Top
    end

    return SnapDirection.Bottom
end

local function getShouldRotate(a1, a2) -- Line: 166; types: a1: boolean, a2: userdata
    local v1 = true

    if a2.X ~= 0 then
        v1 = a2.X == 1
    end

    local v2 = true

    if a2.Y ~= 0 then
        v2 = a2.Y == 1
    end

    local v3 = false

    if v1 and v2 then
        return false
    end

    if v2 and not a1 then
        return true
    end

    if v1 and a1 then
        v3 = true
    end

    return v3
end

return function(a1, a2, a3, a4)
    -- Line: 184
    -- upvalues: useRef (val), FFlagCapturesDragAreaExpandVertical (val), FFlagCapturesEntrypointDraggedEvent (val)
    -- upvalues: CaptureControlsConfiguration (val), useState (val), u54 (val), Right (val), useGuiInset (val)
    -- upvalues: useDeviceInsets (val), useCallback (val), useAnimatedBinding (val), u49 (val), u50 (val)
    -- upvalues: useEffect (val), validateRefs (val), SnapDirection (val), ReactOtter (val), u56 (val)
    -- upvalues: getSnapPosition (val), clampItemPosition (val), EngineFeature (val), getSnapAnchorPoint (val)
    -- types: a1: boolean, a2: userdata, a3: number?, a4: function?
    local u6 = useRef(a2)
    local u11 = if not FFlagCapturesDragAreaExpandVertical then
        nil
    else
        useRef({refreshPending = false, rightX = a3, lastRightX = a3})

    if u11 then
        u11.current.rightX = a3
    end

    local u19 = if not FFlagCapturesEntrypointDraggedEvent then nil else useRef(false)
    local u22 = useRef(nil)
    local u25 = useRef(nil)
    local u28 = useRef(nil)
    local u31 = useRef(false)
    local v1 = useRef(nil)
    local u39 = useRef(CaptureControlsConfiguration.getStoredSnapAnchorPoint())
    local u42, u43 = useState(u54)
    local u46, u47 = useState(false)
    local u50_2, u51 = useState(false)
    local v2, u55 = useState(Right)
    local u57 = useGuiInset()
    local u59 = useDeviceInsets()
    local v3 = useCallback(
        function() -- Line: 218; upvalues: u31 (val), u11 (val)
            u31.current = false

            if u11 and u11.current.refreshPending and u11.current.refreshPosition then
                u11.current.refreshPending = false
                u11.current.refreshPosition()
            end
        end,
        {}
    )
    local v4, u69 = useAnimatedBinding(u49)
    local v5, u74 = useAnimatedBinding(u50, v3)
    local v6 = {a1, a2, u69, u74}

    useEffect(
        function()
            -- Line: 236
            -- upvalues: a1 (val), validateRefs (upval), u28 (val), u22 (val), u6 (val), a2 (val), u11 (val), u39 (val)
            -- upvalues: u43 (val), u55 (val), SnapDirection (upval), u50_2 (val), u69 (val), ReactOtter (upval)
            -- upvalues: u56 (upval), u51 (val), getSnapPosition (upval), u74 (val)
            if a1 and validateRefs({u28, u22}) then
                assert(u28.current ~= nil, "dragItemRef is nil")
                assert(u22.current ~= nil, "dragContainerRef is nil")

                u6.current = a2

                if u11 then
                    u11.current.lastRightX = u11.current.rightX
                end

                local current = u39.current
                u43(current)
                u55(if current.X ~= 0 then if current.X ~= 1 then if current.Y ~= 0 then SnapDirection.Bottom else SnapDirection.Top else SnapDirection.Right else SnapDirection.Left)

                local AbsoluteSize = u28.current.AbsoluteSize
                local AnchorPoint = u28.current.AnchorPoint
                local v1 = u50_2
                local v2 = true

                if current.X ~= 0 then
                    v2 = current.X == 1
                end

                local v3 = true

                if current.Y ~= 0 then
                    v3 = current.Y == 1
                end

                local v4 = false

                if not v2 then
                    if not v3 then
                        if v2 and v1 then
                            v4 = true
                        end
                    elseif not v1 or v2 and v1 then
                        v4 = true
                    end
                elseif v3 then
                    v4 = false
                elseif not v3 then
                    if v2 and v1 then
                        v4 = true
                    end
                elseif not v1 or v2 and v1 then
                    v4 = true
                end

                if v4 then
                    AbsoluteSize = Vector2.new(AbsoluteSize.Y, AbsoluteSize.X)
                    AnchorPoint = Vector2.new(AnchorPoint.Y, AnchorPoint.X)

                    u69({
                        x = ReactOtter.ease(AnchorPoint.X, u56),
                        y = ReactOtter.ease(AnchorPoint.Y, u56),
                    })

                    u51(not u50_2)
                end

                v1 = getSnapPosition(AbsoluteSize, AnchorPoint, u22.current.AbsolutePosition, u22.current.AbsoluteSize, current, a2, if not u11 then nil else u11.current.rightX)
                v2 = Vector2.new(AbsoluteSize.X * AnchorPoint.X, AbsoluteSize.Y * AnchorPoint.Y)

                u74({
                    xOffset = ReactOtter.instant(v1.X + v2.X),
                    yOffset = ReactOtter.instant(v1.Y + v2.Y),
                })
            end
        end,
        v6
    )

    v6 = {a1, a2, a3, u42, u46, u74}
    local u103 = useCallback(
        function()
            -- Line: 297
            -- upvalues: u11 (val), a1 (val), u31 (val), u46 (val), validateRefs (upval), u28 (val), u22 (val)
            -- upvalues: getSnapPosition (upval), u42 (val), a2 (val), a3 (val), u74 (val), ReactOtter (upval)
            if u11 and a1 and u31.current then
                u11.current.refreshPending = true
                return
            end

            if u11 and u46 then
                return
            end

            if a1 and not u31.current and validateRefs({u28, u22}) then
                assert(u28.current ~= nil, "dragItemRef is nil")
                assert(u22.current ~= nil, "dragContainerRef is nil")

                local AbsoluteSize = u28.current.AbsoluteSize
                local AnchorPoint = u28.current.AnchorPoint
                local v1 = getSnapPosition(AbsoluteSize, AnchorPoint, u22.current.AbsolutePosition, u22.current.AbsoluteSize, u42, a2, a3)
                local v2 = Vector2.new(AbsoluteSize.X * AnchorPoint.X, AbsoluteSize.Y * AnchorPoint.Y)

                u74({
                    xOffset = ReactOtter.instant(v1.X + v2.X),
                    yOffset = ReactOtter.instant(v1.Y + v2.Y),
                })
            end
        end,
        v6
    )

    if u11 then
        u11.current.refreshPosition = u103
    end

    local v7 = {}
    local v8 = clampItemPosition
    v7[1] = a1
    v7[2] = a2
    v7[3] = a3
    v7[4] = v8
    v7[5] = if not EngineFeature then u59 else nil
    v7[6] = if not EngineFeature then u57 else nil
    v7[7] = u46
    v7[8] = u50_2
    v7[9] = u74
    v7[10] = u69
    local u162 = useCallback(
        function(a1_2)
            -- Line: 351
            -- upvalues: a1 (val), u46 (val), validateRefs (upval), u22 (val), u28 (val), u57 (val), u59 (val)
            -- upvalues: u47 (val), u19 (val), clampItemPosition (upval), a2 (val), a3 (val), u50_2 (val)
            -- upvalues: EngineFeature (upval), u69 (val), ReactOtter (upval), u74 (val)
            -- types: a1_2: userdata
            if a1 and not u46 then
                local v1 = validateRefs

                if v1({u22, u28}) then
                    assert(u28.current ~= nil, "dragItemRef is nil")
                    assert(u22.current ~= nil, "dragContainerRef is nil")

                    v1 = a1_2
                        - Vector2.new(u57.left + u59.left, u57.top + u59.top)
                    u47(true)

                    if u19 then
                        u19.current = false
                    end

                    local AbsoluteSize = u28.current.AbsoluteSize
                    local AbsolutePosition = u28.current.AbsolutePosition
                    local AnchorPoint = u28.current.AnchorPoint
                    local v2 = clampItemPosition(AbsolutePosition, AbsoluteSize, u22.current.AbsolutePosition, u22.current.AbsoluteSize, a2, a3)
                    local v3 = Vector2.new(if not u50_2 then 0.5 else ((if not EngineFeature then v1 else a1_2).X - AbsolutePosition.X) / AbsoluteSize.X, if not u50_2 then ((if not EngineFeature then v1 else a1_2).Y - AbsolutePosition.Y) / AbsoluteSize.Y else 0.5)

                    u69({
                        x = ReactOtter.instant(v3.X),
                        y = ReactOtter.instant(v3.Y),
                    })

                    local v4 = Vector2.new(AbsoluteSize.X * v3.X, AbsoluteSize.Y * v3.Y)
                    u74({
                        xOffset = ReactOtter.instant(v2.X + v4.X),
                        yOffset = ReactOtter.instant(v2.Y + v4.Y),
                    })
                end
            end
        end,
        v7
    )
    local v9 = {
        a2,
        a3,
        if not EngineFeature then u59 else nil,
        if not EngineFeature then u57 else nil,
        u50_2,
        u74,
        u69,
    }
    local u223 = useCallback(
        function(a1, a2_2)
            -- Line: 422
            -- upvalues: validateRefs (upval), u28 (val), u22 (val), u57 (val), u59 (val), getSnapAnchorPoint (upval)
            -- upvalues: EngineFeature (upval), a2 (val), u50_2 (val), u69 (val), ReactOtter (upval), u51 (val)
            -- upvalues: getSnapPosition (upval), a3 (val), clampItemPosition (upval), u74 (val), u31 (val), u56 (upval)
            -- upvalues: u43 (val), u55 (val), SnapDirection (upval), CaptureControlsConfiguration (upval), u39 (val)
            -- types: a1: userdata, a2_2: boolean
            if not validateRefs({u28, u22}) then
                return
            end

            assert(u28.current ~= nil, "dragItemRef is nil")
            assert(u22.current ~= nil, "dragContainerRef is nil")

            local v1 = a1
                - Vector2.new(u57.left + u59.left, u57.top + u59.top)
            local AbsolutePosition = u22.current.AbsolutePosition
            local AbsoluteSize = u22.current.AbsoluteSize
            local v2, v3 = getSnapAnchorPoint(if not EngineFeature then v1 else a1, AbsolutePosition, AbsoluteSize, a2)
            local v4 = true

            if not (v3 < 70) then
                v4 = not a2_2
            end

            local AbsoluteSize_2 = u28.current.AbsoluteSize
            local AnchorPoint = u28.current.AnchorPoint
            local v5 = u50_2
            local v6 = true

            if v2.X ~= 0 then
                v6 = v2.X == 1
            end

            local v7 = true

            if v2.Y ~= 0 then
                v7 = v2.Y == 1
            end

            local v8 = false

            if not v6 then
                if not v7 then
                    if v6 and v5 then
                        v8 = true
                    end
                elseif not v5 or v6 and v5 then
                    v8 = true
                end
            elseif v7 then
                v8 = false
            elseif not v7 then
                if v6 and v5 then
                    v8 = true
                end
            elseif not v5 or v6 and v5 then
                v8 = true
            end

            if v4 and v8 then
                AbsoluteSize_2 = Vector2.new(AbsoluteSize_2.Y, AbsoluteSize_2.X)
                AnchorPoint = Vector2.new(AnchorPoint.Y, AnchorPoint.X)

                u69({
                    x = ReactOtter.instant(AnchorPoint.X),
                    y = ReactOtter.instant(AnchorPoint.Y),
                })

                u51(not u50_2)
            end

            v5 = Vector2.new(AbsoluteSize_2.X * AnchorPoint.X, AbsoluteSize_2.Y * AnchorPoint.Y)
            v6 = if not v4 then
                clampItemPosition((if not EngineFeature then v1 else a1) - v5, AbsoluteSize_2, AbsolutePosition, AbsoluteSize, a2, a3)
            else
                getSnapPosition(AbsoluteSize_2, AnchorPoint, AbsolutePosition, AbsoluteSize, v2, a2, a3)

            if a2_2 then
                u74({
                    xOffset = ReactOtter.instant(v6.X + v5.X),
                    yOffset = ReactOtter.instant(v6.Y + v5.Y),
                })
                return
            end

            u31.current = true
            u74({
                xOffset = ReactOtter.ease(v6.X + v5.X, u56),
                yOffset = ReactOtter.ease(v6.Y + v5.Y, u56),
            })

            u43(v2)
            u55(if v2.X ~= 0 then if v2.X ~= 1 then if v2.Y ~= 0 then SnapDirection.Bottom else SnapDirection.Top else SnapDirection.Right else SnapDirection.Left)
            CaptureControlsConfiguration.setStoredSnapAnchorPoint(v2)

            u39.current = v2
        end,
        v9
    )
    local v10 = {a1, u223, u46}
    local u240 = useCallback(
        function(a1_2) -- Line: 516; upvalues: a1 (val), u46 (val), u19 (val), u223 (val); types: a1_2: userdata
            if a1 and u46 then
                if u19 then
                    u19.current = true
                end

                u223(a1_2, true)
            end
        end,
        v10
    )
    local v11 = {a1, u223, u46, if not u19 then nil else a4}
    local u268 = useCallback(
        function(a1_2)
            -- Line: 527
            -- upvalues: a1 (val), u46 (val), u223 (val), u47 (val), u19 (val), a4 (val)
            -- types: a1_2: userdata
            if a1 and u46 then
                u223(a1_2, false)
                u47(false)

                if u19 and u19.current and a4 then
                    u19.current = false
                    a4()
                end
            end
        end,
        v11
    )
    v8 = {a1, a2, u103}

    useEffect(
        function() -- Line: 541; upvalues: a1 (val), u6 (val), a2 (val), u103 (val)
            if not a1 then
                return
            end

            if u6.current ~= a2 then
                u6.current = a2
                u103()
            end
        end,
        v8
    )

    if FFlagCapturesDragAreaExpandVertical then
        v8 = {a1, a3, u103}
        useEffect(
            function() -- Line: 553; upvalues: u11 (val), a1 (val), a3 (val), u103 (val)
                local current = assert(u11, "rowStateRef is set when vertical expansion is enabled").current

                if a1 and current.lastRightX ~= a3 then
                    current.lastRightX = a3
                    u103()
                end
            end,
            v8
        )
    end

    v8 = {a1, u162, u240, u268, u103}
    useEffect(
        function()
            -- Line: 564
            -- upvalues: a1 (val), u25 (val), u162 (val), u240 (val), u268 (val), u22 (val), u103 (val), u28 (val)
            if not a1 then
                return
            end

            local u1 = {}

            if u25.current ~= nil then
                table.insert(u1, (u25.current.DragStart:Connect(u162)))
                table.insert(u1, (u25.current.DragContinue:Connect(u240)))
                table.insert(u1, (u25.current.DragEnd:Connect(u268)))
            end

            if u22.current ~= nil then
                table.insert(u1, ((u22.current:GetPropertyChangedSignal("AbsoluteSize")):Connect(u103)))
            end

            if u28.current ~= nil then
                table.insert(u1, ((u28.current:GetPropertyChangedSignal("AbsoluteSize")):Connect(u103)))
            end

            return function() -- Line: 590; upvalues: u1 (val)
                for i, j in u1 do
                    j:Disconnect()
                end
            end
        end,
        v8
    )

    return {
        dragContainerRef = u22,
        dragDetectorRef = u25,
        dragItemAnchorPointBinding = v4,
        dragItemPositionBinding = v5,
        dragItemRef = u28,
        isItemHorizontal = u50_2,
        screenshotButtonRef = v1,
        snapDirection = v2,
    }
end