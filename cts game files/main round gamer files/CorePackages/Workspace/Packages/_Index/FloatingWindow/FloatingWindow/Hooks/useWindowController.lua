-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FloatingWindow.FloatingWindow.Hooks.useWindowController
-- Decompile time: 14.43 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Behaviors = require(Parent_2.Behaviors)

require(Parent_2.Corner)

local Edge = require(Parent_2.Edge)
local Geometry = require(Parent_2.Geometry)
local PlacementKind = require(Parent_2.PlacementKind)
local Snap = require(Parent_2.Snap)
local Stash = require(Parent_2.Stash)

require(Parent_2.Types)

local u38 = UDim2.fromScale(0.5, 0.5)
local u39 = {minimumHiddenFraction = 0.25, visiblePixels = 28}
u39.edges = {Edge.Left, Edge.Right}
local u43 = {dampingRatio = 1, frequency = 4}

local function toVector2(a1) -- Line: 44; types: a1: table
    return Vector2.new(a1.x, a1.y)
end

local function screenInsetOn(a1, a2) -- Line: 49; upvalues: Edge (val); types: a1: userdata
    local Parent = a1.Parent
    local v1 = a1.AbsolutePosition.X - Parent.AbsolutePosition.X

    if a2 == Edge.Left then
        return v1
    end

    return Parent.AbsoluteSize.X - a1.AbsoluteSize.X - v1
end

local function toPlacement(a1, a2) -- Line: 55; upvalues: PlacementKind (val)
    if a2 ~= nil then
        return {kind = PlacementKind.Stashed, edge = a2}
    end

    if a1 ~= nil then
        return {kind = PlacementKind.CornerDocked, corner = a1}
    end

    return {kind = PlacementKind.Free}
end

return function(a1)
    -- Line: 65
    -- upvalues: Behaviors (val), u39 (val), React (val), toPlacement (val), toVector2 (val), ReactOtter (val)
    -- upvalues: u43 (val), Edge (val), Geometry (val), u38 (val), Snap (val), Stash (val)
    local stashOptions
    local behavior = a1.behavior

    if not behavior then
        behavior = Behaviors.Contained
    end

    if not a1.enableStash or a1.draggable == false then
        stashOptions = nil
    else
        stashOptions = a1.stashOptions

        if not stashOptions then
            stashOptions = u39
        end
    end

    local u13 = a1.dragThreshold or 25
    local u17 = React.useRef(nil)
    local u21 = React.useRef(nil)
    local v1, u26 = React.useState(false)
    local u30 = React.useRef({})
    local Idle = React.useRef("Idle")
    local u38_2 = React.useRef(Vector2.zero)
    local u42 = React.useRef(Vector2.zero)
    local u46 = React.useRef(nil)
    local u50 = React.useRef(false)
    local u54 = React.useRef(a1.onPlacementChanged)
    u54.current = a1.onPlacementChanged
    local u59 = React.useRef(false)

    local function setDock(a1, a2) -- Line: 87; upvalues: u30 (val), u59 (val), u54 (val), toPlacement (upval)
        local current = u30.current

        if u59.current and current.corner == a1 and current.edge == a2 then
            return
        end

        u59.current = true
        u30.current = {corner = a1, edge = a2}
        local current_2 = u54.current

        if current_2 ~= nil then
            current_2((toPlacement(a1, a2)))
        end
    end

    local v2 = React.useCallback(
        function() -- Line: 100; upvalues: u50 (val)
            u50.current = false
        end,
        {}
    )
    local u69, u70 = React.useBinding(Vector2.zero)
    local v3 = React.useCallback(
        function(a1) -- Line: 105; upvalues: u70 (val), toVector2 (upval); types: a1: table
            u70(toVector2(a1))
        end,
        {}
    )
    local u81 = ReactOtter.useMotor(
        {x = 0, y = 0},
        v3,
        v2
    )
    local v4 = {u69}
    local v5 = React.useMemo(
        function() -- Line: 109; upvalues: u69 (val)
            return u69:map(function(a1) -- Line: 110; types: a1: userdata
                return UDim2.fromOffset(a1.X, a1.Y)
            end)
        end,
        v4
    )
    local u92 = React.useCallback(
        function(a1) -- Line: 116; upvalues: u70 (val), u81 (val), ReactOtter (upval); types: a1: userdata
            u70(a1)
            u81({x = ReactOtter.instant(a1.X), y = ReactOtter.instant(a1.Y)})
        end,
        {}
    )

    local function moveTo(a1, a2)
        -- Line: 124
        -- upvalues: setDock (val), u50 (val), u81 (val), ReactOtter (upval), u43 (upval), u92 (val)
        -- types: a2: boolean
        setDock(a1.corner, a1.edge)

        if not a2 then
            u92(a1.center)
            return
        end

        u50.current = true
        u81({
            x = ReactOtter.spring(a1.center.X, u43),
            y = ReactOtter.spring(a1.center.Y, u43),
        })
    end

    local function jumpTo(a1) -- Line: 138; upvalues: setDock (val), u92 (val)
        setDock(a1.corner, a1.edge)
        u92(a1.center)
    end

    local function animateTo(a1) -- Line: 142; upvalues: moveTo (val)
        moveTo(a1, true)
    end

    local function isMounted() -- Line: 147; upvalues: u17 (val), u21 (val)
        local v1 = false

        if u17.current ~= nil then
            v1 = u21.current ~= nil
        end

        return v1
    end

    local function placeFor(a1)
        -- Line: 151
        -- upvalues: u17 (val), u46 (val), u21 (val), u30 (val), Edge (upval)
        -- types: a1: userdata
        local current = u17.current
        return {
            center = a1,
            desiredCenter = u46.current,
            boundsSize = current.AbsoluteSize,
            windowSize = u21.current.AbsoluteSize,
            dock = u30.current,
            screenInset = function(a1) -- Line: 159; upvalues: current (val), Edge (upval)
                local Parent = current.Parent
                local v1 = current.AbsolutePosition.X - Parent.AbsolutePosition.X

                if a1 == Edge.Left then
                    return v1
                end

                return Parent.AbsoluteSize.X - current.AbsoluteSize.X - v1
            end,
        }
    end

    local useCallback_4 = React.useCallback
    local v6 = {behavior, a1.initialCenter, stashOptions}
    local u109 = useCallback_4(
        function()
            -- Line: 166
            -- upvalues: u17 (val), u21 (val), Geometry (upval), u46 (val), a1 (val), u38 (upval), Idle (val), u69 (val)
            -- upvalues: placeFor (val), Snap (upval), behavior (val), stashOptions (val), Stash (upval), u50 (val)
            -- upvalues: moveTo (val), setDock (val), u92 (val), u26 (val)
            local v1 = false

            if u17.current ~= nil then
                v1 = u21.current ~= nil
            end

            if not v1 then
                return
            end

            local AbsoluteSize = u17.current.AbsoluteSize
            local AbsoluteSize_2 = u21.current.AbsoluteSize

            if Geometry.hasPositiveSize(AbsoluteSize) and Geometry.hasPositiveSize(AbsoluteSize_2) then
                local v2, v3
                local v4 = u46.current == nil

                if v4 then
                    u46.current = Geometry.resolveCenter(a1.initialCenter or u38, AbsoluteSize)
                    v2 = placeFor(if not v4 then u69:getValue() else u46.current)
                    v3 = Snap[behavior].rest(v2)

                    if stashOptions ~= nil then
                        v3 = Stash.rest(v3, v2, stashOptions)
                    end

                    if not u50.current then
                        setDock(v3.corner, v3.edge)
                        u92(v3.center)
                    else
                        moveTo(v3, true)
                    end

                    if v4 then
                        u26(true)
                    end

                    return
                end

                if Idle.current ~= "Idle" then
                    return
                end

                v2 = placeFor(if not v4 then u69:getValue() else u46.current)
                v3 = Snap[behavior].rest(v2)

                if stashOptions ~= nil then
                    v3 = Stash.rest(v3, v2, stashOptions)
                end

                if not u50.current then
                    setDock(v3.corner, v3.edge)
                    u92(v3.center)
                else
                    moveTo(v3, true)
                end

                if v4 then
                    u26(true)
                end
            end
        end,
        v6
    )
    local u113 = React.useRef(u109)
    u113.current = u109
    local v7 = {u109}

    React.useLayoutEffect(
        function() -- Line: 203; upvalues: u109 (val)
            u109()
        end,
        v7
    )

    local useLayoutEffect_2 = React.useLayoutEffect
    v7 = {a1.draggable, a1.dragInputTarget}

    useLayoutEffect_2(
        function() -- Line: 208; upvalues: Idle (val), u113 (val)
            if Idle.current == "Idle" then
                return
            end

            Idle.current = "Idle"
            u113.current()
        end,
        v7
    )

    v7 = {u13, stashOptions}
    local u133 = React.useCallback(
        function(a1, a2)
            -- Line: 217
            -- upvalues: u17 (val), u21 (val), u38_2 (val), Idle (val), u13 (val), u42 (val), u46 (val), placeFor (val)
            -- upvalues: stashOptions (val), Stash (upval), Geometry (upval), u92 (val)
            -- types: a1: userdata?, a2: userdata
            local v1
            local v2 = false

            if u17.current ~= nil then
                v2 = u21.current ~= nil
            end

            if not v2 then
                return nil
            end

            v2 = a2 - u38_2.current
            local Magnitude = v2.Magnitude

            if Idle.current == "Pressed" and Magnitude <= u13 then
                return nil
            end

            Idle.current = "Dragging"
            local v3 = math.max(Magnitude - u13, 0)
            local v4 = u42.current
                + (if not (Magnitude > 0) then Vector2.zero else v2.Unit * v3)
            u46.current = v4
            local v5 = placeFor(v4)

            u92(if stashOptions == nil then Geometry.clampCenter(v5.center, v5.boundsSize, v5.windowSize) else Stash.follow(v5, stashOptions))

            return v1
        end,
        v7
    )
    local v8 = React.useCallback(
        function(a1, a2)
            -- Line: 240
            -- upvalues: u50 (val), u69 (val), u92 (val), u38_2 (val), u42 (val), Idle (val)
            -- types: a1: userdata, a2: userdata
            u50.current = false
            local v1 = u69:getValue()

            u92(v1)

            u38_2.current = a2
            u42.current = v1
            Idle.current = "Pressed"
        end,
        {}
    )
    local useCallback_7 = React.useCallback
    local v9 = {behavior, u133, a1.onActivated, stashOptions}

    return {
        boundsRef = u17,
        initialized = v1,
        onDragContinue = u133,
        onDragEnd = useCallback_7(
            function(a1_2, a2)
                -- Line: 250
                -- upvalues: u17 (val), u21 (val), Idle (val), u133 (val), Snap (upval), behavior (val), u30 (val)
                -- upvalues: placeFor (val), u42 (val), moveTo (val), a1 (val), stashOptions (val), Stash (upval)
                -- upvalues: setDock (val), u92 (val)
                -- types: a1_2: userdata, a2: userdata
                local v1
                local v2 = false

                if u17.current ~= nil then
                    v2 = u21.current ~= nil
                end

                if not v2 then
                    Idle.current = "Idle"
                    return
                end

                v2 = u133(nil, a2)
                Idle.current = "Idle"
                local v3 = Snap[behavior]

                if v2 == nil then
                    v1 = u30.current.edge ~= nil
                    moveTo(v3.rest((placeFor(u42.current))), true)

                    if not v1 and a1.onActivated ~= nil then
                        a1.onActivated()
                    end

                    return
                end

                v1 = placeFor(v2)
                local v4 = v3.release(v1)

                if stashOptions ~= nil then
                    v4 = Stash.release(v4, v1, stashOptions)
                end

                if v4.edge == nil and not v3.animateRelease then
                    setDock(v4.corner, v4.edge)
                    u92(v4.center)

                    return
                end

                moveTo(v4, true)
            end,
            v9
        ),
        onDragStart = v8,
        position = v5,
        refit = u109,
        windowRef = u21,
    }
end