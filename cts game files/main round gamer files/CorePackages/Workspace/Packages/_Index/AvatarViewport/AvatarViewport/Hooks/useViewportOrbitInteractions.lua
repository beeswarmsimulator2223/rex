-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Hooks.useViewportOrbitInteractions
-- Decompile time: 10.88 ms

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Parent = AvatarViewport.Parent
local React = require(Parent.React)
local CameraMath = require(AvatarViewport.CameraMath)
local GetFIntAvatarViewportDegreesPerPixel = require(AvatarViewport.Flags.GetFIntAvatarViewportDegreesPerPixel)

require(AvatarViewport.Types)

local ViewportInputTypes = require(AvatarViewport.ViewportInputTypes)
local ViewportUserInputSubscriptions = require(AvatarViewport.ViewportUserInputSubscriptions)

return function(a1)
    -- Line: 36
    -- upvalues: GetFIntAvatarViewportDegreesPerPixel (val), CameraMath (val), React (val)
    -- upvalues: ViewportUserInputSubscriptions (val), ViewportInputTypes (val)
    -- types: a1: table
    local enabled = if a1.enabled ~= nil then a1.enabled else true
    local degreesPerPixel = a1.degreesPerPixel

    if not degreesPerPixel then
        degreesPerPixel = GetFIntAvatarViewportDegreesPerPixel()
    end

    local pinchDeltaToZoomDelta = a1.pinchDeltaToZoomDelta

    if not pinchDeltaToZoomDelta then
        pinchDeltaToZoomDelta = CameraMath.PINCH_DELTA_TO_ZOOM_DELTA
    end

    local u17 = CameraMath.clampYRotDeg(a1.initialYRotDeg or 0)
    local v1, u22 = React.useState(u17)
    local u26 = React.useRef(u17)
    local u30 = React.useRef(false)
    local u34 = React.useRef(false)
    local u38 = React.useRef(nil)
    local u42 = React.useRef(0)
    local u46 = React.useRef({})
    local u50 = React.useRef(nil)
    local u54 = React.useRef(1)
    local u58 = React.useRef(a1.distanceScale)
    local u62 = React.useRef(a1.onYRotDegChanged)
    local u66 = React.useRef(a1.onDistanceScaleChanged)
    local u70 = React.useRef(a1.onCameraUpdateRequested)
    u62.current = a1.onYRotDegChanged
    u66.current = a1.onDistanceScaleChanged
    u70.current = a1.onCameraUpdateRequested
    local useEffect = React.useEffect
    local v2 = {a1.distanceScale}

    useEffect(
        function() -- Line: 63; upvalues: u58 (val), CameraMath (upval), a1 (val)
            u58.current = CameraMath.clampDistanceScale(a1.distanceScale)
        end,
        v2
    )

    local u84 = React.useCallback(
        function(a1, a2)
            -- Line: 68
            -- upvalues: u26 (val), u22 (val), u62 (val), u70 (val)
            -- types: a1: number, a2: table?
            u26.current = a1

            if a2 and a2.syncReactState then
                u22(a1)
            end

            if a2 and a2.notifyParent == true and u62.current then
                u62.current(a1)
            end

            if u70.current then
                u70.current()
            end
        end,
        {}
    )
    local u88 = React.useRef(u17)
    local u92 = React.useRef(nil)
    local v3 = React.useCallback(
        function() -- Line: 87; upvalues: u26 (val), u88 (val), u22 (val), u62 (val)
            local current = u26.current

            if current == u88.current then
                return
            end

            u88.current = current
            u22(current)

            if u62.current then
                u62.current(current)
            end
        end,
        {}
    )
    u92.current = v3
    local useCallback_3 = React.useCallback
    local v4 = {u84, a1.initialYRotDeg}
    local u104 = useCallback_3(
        function(a1_2)
            -- Line: 100
            -- upvalues: CameraMath (upval), a1 (val), u88 (val), u84 (val)
            -- types: a1_2: number?
            local v1 = CameraMath.clampYRotDeg(a1_2 or a1.initialYRotDeg or 0)
            u88.current = v1

            u84(
                v1,
                {syncReactState = true}
            )
        end,
        v4
    )
    local u109 = React.useCallback(
        function(a1) -- Line: 106; upvalues: CameraMath (upval), u58 (val), u66 (val), u70 (val); types: a1: number
            local v1 = CameraMath.adjustDistanceScaleByZoomGesture(u58.current, a1)

            if v1 == u58.current then
                return
            end

            u58.current = v1

            if u66.current then
                u66.current(v1)
            end

            if u70.current then
                u70.current()
            end
        end,
        {}
    )
    local v5 = {enabled, degreesPerPixel, u84}
    local u122 = React.useCallback(
        function(a1)
            -- Line: 121
            -- upvalues: u42 (val), u30 (val), enabled (val), u38 (val), CameraMath (upval), u26 (val)
            -- upvalues: degreesPerPixel (val), u84 (val)
            -- types: a1: userdata
            if not (1 < u42.current) and u30.current and enabled then
                local current = u38.current

                if not current then
                    u38.current = a1.Position
                    return
                end

                local v1 = a1.Position.X - current.X
                u38.current = a1.Position

                u84(
                    CameraMath.clampYRotDeg(u26.current - v1 * degreesPerPixel),
                    {syncReactState = false, notifyParent = false}
                )
            end
        end,
        v5
    )
    local v6 = {enabled, u84}
    local v7 = React.useCallback(
        function(a1)
            -- Line: 140
            -- upvalues: enabled (val), CameraMath (upval), u26 (val), u84 (val)
            -- types: a1: number
            if not enabled then
                return
            end

            u84(
                CameraMath.clampYRotDeg(u26.current + a1),
                {syncReactState = false, notifyParent = false}
            )
        end,
        v6
    )
    local v8 = {u17, u104}

    React.useEffect(
        function() -- Line: 148; upvalues: u30 (val), u104 (val), u17 (val)
            if u30.current then
                return
            end

            u104(u17)
        end,
        v8
    )

    v8 = {u122}
    React.useEffect(
        function()
            -- Line: 155
            -- upvalues: ViewportUserInputSubscriptions (upval), u34 (val), ViewportInputTypes (upval), u122 (val)
            -- upvalues: u30 (val), u42 (val), u50 (val), u38 (val), u92 (val), u46 (val)
            local u3 = ViewportUserInputSubscriptions.connectInputChanged(function(a1)
                -- Line: 156
                -- upvalues: u34 (upval), ViewportInputTypes (upval), u122 (upval), u30 (upval), u42 (upval)
                -- upvalues: u50 (upval)
                if u34.current then
                    if ViewportInputTypes.isMouseMovement(a1) then
                        u122(a1)
                    end

                    return
                end

                if u30.current
                    and u42.current == 1
                    and ViewportInputTypes.isTouch(a1)
                    and a1 == u50.current then
                    u122(a1)
                end
            end)
            local u7 = ViewportUserInputSubscriptions.connectInputEnded(function(a1)
                -- Line: 176
                -- upvalues: ViewportInputTypes (upval), u34 (upval), u30 (upval), u38 (upval), u92 (upval), u46 (upval)
                -- upvalues: u42 (upval), u50 (upval)
                if ViewportInputTypes.isPrimaryPointerEnded(a1) then
                    if not u34.current then
                        return
                    end

                    u34.current = false
                    u30.current = false
                    u38.current = nil

                    if u92.current then
                        u92.current()
                    end

                    return
                end

                if ViewportInputTypes.isTouch(a1) then
                    if not u46.current[a1] then
                        return
                    end

                    u46.current[a1] = nil
                    u42.current = math.max(0, u42.current - 1)

                    if u42.current == 0 then
                        u30.current = false
                        u50.current = nil
                        u38.current = nil

                        if u92.current then
                            u92.current()
                        end
                    elseif 1 < u42.current then
                        u30.current = false
                        u50.current = nil
                        u38.current = nil
                    end
                end
            end)

            return function()
                -- Line: 211
                -- upvalues: u3 (val), u7 (val), u34 (upval), u30 (upval), u38 (upval), u42 (upval), u46 (upval)
                -- upvalues: u50 (upval)
                u3:Disconnect()
                u7:Disconnect()

                u34.current = false
                u30.current = false
                u38.current = nil
                u42.current = 0

                table.clear(u46.current)

                u50.current = nil
            end
        end,
        v8
    )

    v8 = {enabled, u109, pinchDeltaToZoomDelta}
    v5 = React.useCallback(
        function(a1, a2, a3, a4, a5)
            -- Line: 224
            -- upvalues: enabled (val), u54 (val), u30 (val), u50 (val), u38 (val), u109 (val)
            -- upvalues: pinchDeltaToZoomDelta (val)
            -- types: a1: userdata, a2: table, a3: number, a4: userdata
            if enabled and not (#a2 < 2) then
                if a5 == Enum.UserInputState.Begin then
                    u54.current = (a2[1] - a2[2]).Magnitude
                    u30.current = false
                    u50.current = nil
                    u38.current = nil

                    return
                end

                local Magnitude = (a2[1] - a2[2]).Magnitude
                local v1 = Magnitude - u54.current
                u54.current = Magnitude

                u109(v1 * pinchDeltaToZoomDelta)
            end
        end,
        v8
    )
    local v9 = {enabled}
    local v10 = {u122, u109}

    return {
        yRotDeg = v1,
        yRotDegRef = u26,
        distanceScaleRef = u58,
        resetYaw = u104,
        commitYaw = v3,
        applyYawDelta = v7,
        applyZoomGesture = u109,
        inputHandlers = {
            onInputBegan = React.useCallback(
                function(a1, a2)
                    -- Line: 250
                    -- upvalues: enabled (val), ViewportInputTypes (upval), u34 (val), u30 (val), u38 (val), u46 (val)
                    -- upvalues: u42 (val), u50 (val)
                    -- types: a1: userdata, a2: userdata
                    if not enabled then
                        return
                    end

                    if ViewportInputTypes.isPrimaryPointerBegan(a2) then
                        u34.current = true
                        u30.current = true
                        u38.current = a2.Position

                        return
                    end

                    if not ViewportInputTypes.isTouch(a2) or u46.current[a2] then
                        return
                    end

                    u46.current[a2] = true
                    u42.current = u42.current + 1

                    if 1 < u42.current then
                        u30.current = false
                        u50.current = nil
                        u38.current = nil

                        return
                    end

                    u30.current = true
                    u50.current = a2
                    u38.current = a2.Position
                end,
                v9
            ),
            onInputChanged = React.useCallback(
                function(a1, a2)
                    -- Line: 288
                    -- upvalues: ViewportInputTypes (upval), u109 (val), u34 (val), u30 (val), u42 (val), u122 (val)
                    -- types: a1: userdata, a2: userdata
                    if ViewportInputTypes.isMouseWheel(a2) then
                        u109(a2.Position.Z)
                        return
                    end

                    if u34.current then
                        return
                    end

                    if u30.current and 1 <= u42.current and ViewportInputTypes.isTouch(a2) then
                        return
                    end

                    u122(a2)
                end,
                v10
            ),
            onInputEnded = React.useCallback(
                function(a1, a2)
                    -- Line: 308
                    -- upvalues: ViewportInputTypes (upval), u34 (val), u30 (val), u38 (val), u92 (val)
                    -- types: a1: userdata, a2: userdata
                    if ViewportInputTypes.isPrimaryPointerEnded(a2) then
                        u34.current = false
                        u30.current = false
                        u38.current = nil

                        if u92.current then
                            u92.current()
                        end
                    end
                end,
                {}
            ),
            onTouchPinch = v5,
        },
    }
end