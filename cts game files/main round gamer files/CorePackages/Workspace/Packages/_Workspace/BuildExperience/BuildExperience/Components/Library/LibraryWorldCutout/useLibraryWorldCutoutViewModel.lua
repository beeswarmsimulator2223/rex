-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryWorldCutout.useLibraryWorldCutoutViewModel
-- Decompile time: 45.26 ms

local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FFlagBuildExperienceWorldJoystick = require(Parent.SharedFlags).FFlagBuildExperienceWorldJoystick
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local WorldCutoutTransition = require(script.Parent.WorldCutoutTransition)
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function toRect(a1) -- Line: 46; types: a1: userdata?
    if a1 ~= nil and not (a1.AbsoluteSize.X <= 1) and not (a1.AbsoluteSize.Y <= 1) then
        return Rect.new(a1.AbsolutePosition, a1.AbsolutePosition + a1.AbsoluteSize)
    end

    return nil
end

local function toUnscrolledRect(a1, a2) -- Line: 55; types: a1: userdata, a2: userdata
    local v1 = a1:FindFirstAncestorWhichIsA("ScrollingFrame")

    if v1 == nil then
        return a2
    end

    return Rect.new(a2.Min + v1.CanvasPosition, a2.Max + v1.CanvasPosition)
end

return function(a1)
    -- Line: 63
    -- upvalues: Foundation (val), UserGameSettings (val), React (val), WorldCutoutTransition (val), Motion (val)
    -- upvalues: RunService (val), FFlagBuildExperienceWorldJoystick (val)
    -- types: a1: table
    local v1
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion

    if not reducedMotion then
        reducedMotion = UserGameSettings.ReducedMotion
    end

    local u12 = React.useRef(WorldCutoutTransition.initialState)
    local u17, u18 = React.useState(u12.current.phase)
    local v2, u23 = React.useState(false)
    local u27, u28 = React.useBinding(nil)
    local u32, u33 = React.useBinding(nil)
    local v3, v4 = Motion.useMotion({progress = 0})
    local progress = v3.progress
    local u43 = React.useRef(v4)
    u43.current = v4
    local u48 = React.useRef(a1)
    u48.current = a1
    local isAvailable = a1.isAvailable

    if isAvailable then
        isAvailable = a1.isHome

        if isAvailable then
            isAvailable = a1.isOpen

            if isAvailable then
                isAvailable = u17 == "Home"
            end
        end
    end

    local u58 = React.useRef(isAvailable)
    u58.current = isAvailable
    local u65 = React.useCallback(
        function(a1) -- Line: 80; upvalues: u12 (val), WorldCutoutTransition (upval), u18 (val)
            local current = u12.current
            u12.current = WorldCutoutTransition.reduce(current, a1)

            if u12.current.phase ~= current.phase then
                u18(u12.current.phase)
            end

            return u12.current
        end,
        {}
    )
    local u69 = React.useRef(nil)
    local u73 = React.useRef(nil)
    local u77 = React.useRef(nil)
    local u81 = React.useRef(nil)
    local v5 = {u28, u33}
    local u92 = React.useCallback(
        function()
            -- Line: 95
            -- upvalues: u77 (val), u33 (val), u69 (val), u28 (val), u23 (val), u73 (val), u58 (val), u48 (val)
            local current = u77.current
            local v1 = if current == nil then
                nil
            else
                if current.AbsoluteSize.X <= 1 then
                    nil
                else
                    if not (current.AbsoluteSize.Y <= 1) then
                        Rect.new(current.AbsolutePosition, current.AbsolutePosition + current.AbsoluteSize)
                    else
                        nil

            if v1 ~= nil then
                u33(v1)
            end

            local current_2 = u69.current
            local v2 = if current_2 == nil then
                nil
            else
                if current_2.AbsoluteSize.X <= 1 then
                    nil
                else
                    if not (current_2.AbsoluteSize.Y <= 1) then
                        Rect.new(current_2.AbsolutePosition, current_2.AbsolutePosition + current_2.AbsoluteSize)
                    else
                        nil

            if current_2 ~= nil and v2 ~= nil then
                u28(v2)
                u23(true)

                local v3 = current_2:FindFirstAncestorWhichIsA("ScrollingFrame")
                u73.current = if v3 ~= nil then
                    Rect.new(v2.Min + v3.CanvasPosition, v2.Max + v3.CanvasPosition)
                else
                    v2

                if u58.current then
                    u48.current.onViewportRectChanged(u73.current)
                end
            end
        end,
        v5
    )
    local v6 = {u92}
    local u98 = React.useCallback(
        function() -- Line: 112; upvalues: u92 (val), u81 (val)
            u92()

            if u81.current == nil then
                u81.current = task.defer(function() -- Line: 115; upvalues: u81 (upval), u92 (upval)
                    u81.current = nil
                    u92()
                end)
            end
        end,
        v6
    )

    React.useEffect(
        function() -- Line: 121; upvalues: u81 (val)
            return function() -- Line: 122; upvalues: u81 (upval)
                if u81.current ~= nil then
                    task.cancel(u81.current)

                    u81.current = nil
                end
            end
        end,
        {}
    )

    local v7 = {u98}
    v5 = React.useCallback(
        function(a1) -- Line: 130; upvalues: u69 (val), u98 (val); types: a1: userdata?
            u69.current = a1
            u98()
        end,
        v7
    )
    local v8 = {u98}
    v6 = React.useCallback(
        function(a1) -- Line: 135; upvalues: u77 (val), u98 (val); types: a1: userdata?
            u77.current = a1
            u98()
        end,
        v8
    )
    local v9 = {u65}
    v7 = React.useCallback(
        function() -- Line: 140; upvalues: u48 (val), u12 (val), u65 (val)
            local current = u48.current
            local phase = u12.current.phase

            if current.isAvailable and current.isHome and current.isOpen then
                if phase ~= "Home" and phase ~= "Collapsing" then
                    return false
                end

                u65({type = "Expand"})

                return true
            end

            return false
        end,
        v9
    )
    local v10 = {u65}
    v8 = React.useCallback(
        function() -- Line: 153; upvalues: u12 (val), u65 (val)
            local phase = u12.current.phase

            if phase ~= "World" and phase ~= "Expanding" then
                return false
            end

            u65({type = "Collapse"})

            return true
        end,
        v10
    )
    local useEffect_2 = React.useEffect
    local v11 = {
        isAvailable,
        u17,
        a1.isAvailable,
        a1.isOpen,
        a1.onViewportRectChanged,
        u27,
    }

    useEffect_2(
        function() -- Line: 163; upvalues: isAvailable (val), u73 (val), a1 (val), u17 (val)
            if isAvailable then
                local current = u73.current

                if current == nil then
                    return
                end

                a1.onViewportRectChanged(current)

                return
            end

            if a1.isAvailable and a1.isOpen and u17 == "Home" then
                a1.onViewportRectChanged(nil)
            end
        end,
        v11
    )

    local useEffect_3 = React.useEffect
    v11 = {u17, a1.isAvailable, a1.isHome, a1.isOpen, u65}

    useEffect_3(
        function() -- Line: 183; upvalues: u17 (val), a1 (val), u65 (val)
            if u17 ~= "Home" then
                if not a1.isAvailable or not a1.isHome or u17 == "World" and a1.isOpen then
                    u65({type = "Reset"})
                end
            end
        end,
        v11
    )

    v11 = {u17, reducedMotion, progress, u27, u32, u65}
    React.useEffect(
        function()
            -- Line: 189
            -- upvalues: WorldCutoutTransition (upval), u17 (val), RunService (upval), u65 (val), progress (val)
            -- upvalues: u27 (val), u32 (val), u48 (val), u43 (val), Motion (upval), reducedMotion (val), u12 (val)
            local v1 = WorldCutoutTransition.isTransitioning(u17)
            local u4 = false
            local u12_2 = nil

            if v1 then
                u12_2 = RunService.Heartbeat:Connect(function()
                    -- Line: 194
                    -- upvalues: u65 (upval), progress (upval), u27 (upval), u32 (upval), WorldCutoutTransition (upval)
                    -- upvalues: u48 (upval)
                    local v1 = u65({type = "Progress", progress = progress:getValue()})
                    local v2 = u27:getValue()
                    local v3 = u32:getValue()

                    if WorldCutoutTransition.isTransitioning(v1.phase)
                        and v2 ~= nil
                        and v3 ~= nil then
                        u48.current.onViewportRectChanged(WorldCutoutTransition.interpolateRect(v2, v3, v1.progress))
                    end
                end)
            end

            u43.current(
                Motion.createState(
                    {progress = WorldCutoutTransition.getTarget(u17)},
                    {
                        default = Motion.transition({
                            duration = if reducedMotion then 0 else if v1 then 0.3 else 0,
                            easingStyle = Enum.EasingStyle.Quad,
                        }),
                    }
                ),
                {
                    onAnimationComplete = function(a1) -- Line: 212; upvalues: u4 (ref), u12 (upval), u17 (upval), u65 (upval)
                        if a1 == true and not u4 and u12.current.phase == u17 then
                            u65({type = "Settle"})
                        end
                    end,
                }
            )

            return function() -- Line: 219; upvalues: u4 (ref), u12_2 (ref)
                u4 = true

                if u12_2 ~= nil then
                    u12_2:Disconnect()
                end
            end
        end,
        v11
    )

    v11 = {progress, u27, u32}
    v9 = React.useMemo(
        function()
            -- Line: 227
            -- upvalues: React (upval), progress (val), u27 (val), u32 (val), WorldCutoutTransition (upval)
            return (React.joinBindings({progress = progress, cell = u27, content = u32})):map(function(a1)
                -- Line: 229
                -- upvalues: WorldCutoutTransition (upval)
                -- types: a1: table
                if a1.cell ~= nil and a1.content ~= nil then
                    local v1 = WorldCutoutTransition.interpolateRect(a1.cell, a1.content, a1.progress)
                    local Min = a1.content.Min

                    return Rect.new(v1.Min - Min, v1.Max - Min)
                end

                return nil
            end)
        end,
        v11
    )
    local u179 = WorldCutoutTransition.isTransitioning(u17)
    local onTransitioningChanged = a1.onTransitioningChanged
    local v12 = {u179, onTransitioningChanged}

    React.useEffect(
        function()
            -- Line: 241
            -- upvalues: FFlagBuildExperienceWorldJoystick (upval), onTransitioningChanged (val), u179 (val)
            if FFlagBuildExperienceWorldJoystick and onTransitioningChanged ~= nil then
                onTransitioningChanged(u179)
            end
        end,
        v12
    )

    local v13 = {
        phase = u17,
        isMeasured = v2,
        enter = v7,
        exit = v8,
        onCellRectChanged = v5,
    }

    if not a1.isAvailable then
        v1 = nil
    else
        v1 = {isTransitioning = u179}
        local isHome = u179 or a1.isHome and u17 == "Home"
        v1.showHole = isHome
        v1.progress = progress
        v1.hole = v9
        v1.onContentRectChanged = v6
    end

    v13.view = v1

    return v13
end