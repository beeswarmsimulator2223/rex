-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.useMomentGestures
-- Decompile time: 29.62 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection

local function isActivationInput(a1) -- Line: 72; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = a1.UserInputType == Enum.UserInputType.Touch
    end

    return v1
end

local function withinDistance(a1, a2, a3) -- Line: 77; types: a1: userdata, a2: userdata, a3: number
    return (a1 - a2).Magnitude <= a3
end

local function containsPoint(a1, a2) -- Line: 81; types: a1: userdata, a2: userdata
    local AbsolutePosition = a1.AbsolutePosition
    local v1 = AbsolutePosition + a1.AbsoluteSize
    local v2 = false

    if AbsolutePosition.X <= a2.X then
        v2 = false

        if a2.X <= v1.X then
            v2 = false

            if AbsolutePosition.Y <= a2.Y then
                v2 = a2.Y <= v1.Y
            end
        end
    end

    return v2
end

return function(a1, a2, a3, a4)
    -- Line: 87
    -- upvalues: React (val), UserInputService (val), useEventConnection (val)
    -- types: a1: boolean, a2: table, a3: function?, a4: table?
    local u7 = React.useRef(nil)
    local u11 = React.useRef(a2)
    u11.current = a2
    local clock = a3

    if not clock then
        clock = os.clock
    end

    local u17 = React.useRef(0)
    local u21 = React.useRef(Vector2.zero)
    local u25 = React.useRef(0)
    local u29 = React.useRef(nil)
    local u33 = React.useRef(nil)
    local u37 = React.useRef(nil)
    local u41 = React.useRef(false)
    local u45 = React.useRef(false)
    local u49 = React.useRef(nil)
    local u53 = React.useRef(false)
    local u57 = React.useRef(false)
    local movementThreshold = if a4 == nil then
        50
    else
        if a4.movementThreshold == nil then 50 else a4.movementThreshold
    local longPressThreshold = if a4 == nil then
        0.5
    else
        if a4.longPressThreshold == nil then 0.5 else a4.longPressThreshold
    local scrollingFrameRef = if a4 == nil then nil else a4.scrollingFrameRef
    local cancellationSignal = if a4 == nil then nil else a4.cancellationSignal
    local u78 = false

    if a4 ~= nil then
        u78 = a4.cancelWhenInactive == true
    end

    local u83 = false

    if a4 ~= nil then
        u83 = a4.cancelOnUserScroll == true
    end

    local u105 = React.useCallback(
        function() -- Line: 126; upvalues: u45 (val), u11 (val)
            if not u45.current then
                return
            end

            u45.current = false
            local onLongPressCancel = u11.current.onLongPressCancel

            if onLongPressCancel then
                onLongPressCancel()
            end
        end,
        {}
    )
    local u174 = React.useCallback(
        function()
            -- Line: 137
            -- upvalues: u105 (val), u37 (val), u49 (val), u53 (val), u57 (val), u41 (val), u25 (val), u29 (val)
            -- upvalues: u33 (val)
            u105()

            u37.current = nil
            u49.current = nil
            u53.current = false
            u57.current = false
            u41.current = false
            u25.current = 0

            if u29.current then
                task.cancel(u29.current)

                u29.current = nil
            end

            if u33.current then
                task.cancel(u33.current)

                u33.current = nil
            end
        end,
        {}
    )
    local v1 = {a1, clock, longPressThreshold, u105}
    local u222 = React.useCallback(
        function(a1_2)
            -- Line: 155
            -- upvalues: a1 (val), u37 (val), u41 (val), u53 (val), u57 (val), clock (val), u49 (val), u17 (val)
            -- upvalues: u21 (val), u25 (val), u33 (val), u29 (val), u105 (val), u45 (val), u11 (val)
            -- upvalues: longPressThreshold (val)
            -- types: a1_2: userdata
            if a1 then
                local v1 = true

                if a1_2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = a1_2.UserInputType == Enum.UserInputType.Touch
                end

                if v1 then
                    u37.current = a1_2
                    u41.current = false
                    u53.current = false
                    u57.current = false
                    v1 = clock()
                    local v2 = Vector2.new(a1_2.Position.X, a1_2.Position.Y)
                    u49.current = v2
                    local v3 = v1 - u17.current <= 0.25
                    local v4 = (v2 - u21.current).Magnitude <= 50

                    if not v3 or not v4 then
                        u25.current = 1
                    else
                        u25.current = u25.current + 1
                    end

                    u17.current = v1
                    u21.current = v2

                    if 2 <= u25.current and u33.current then
                        task.cancel(u33.current)

                        u33.current = nil
                    end

                    if u29.current then
                        task.cancel(u29.current)
                    end

                    u105()

                    u45.current = true
                    local onLongPressStart = u11.current.onLongPressStart

                    if onLongPressStart then
                        onLongPressStart()
                    end

                    u29.current = task.delay(
                        longPressThreshold,
                        function()
                            -- Line: 196
                            -- upvalues: a1 (upval), u37 (upval), a1_2 (val), u41 (upval), u45 (upval), u11 (upval)
                            if not a1 then
                                return
                            end

                            if u37.current == a1_2 and not u41.current then
                                u41.current = true
                                u45.current = false
                                local onLongPress = u11.current.onLongPress

                                if onLongPress then
                                    onLongPress()
                                end
                            end
                        end
                    )
                end
            end
        end,
        v1
    )
    local v2 = {a1, movementThreshold, scrollingFrameRef, u83, u174, u105}
    local v3 = React.useCallback(
        function(a1_2)
            -- Line: 214
            -- upvalues: u37 (val), u49 (val), scrollingFrameRef (val), u83 (val), UserInputService (upval), u29 (val)
            -- upvalues: u11 (val), u57 (val), u25 (val), u33 (val), u174 (val), a1 (val), u53 (val)
            -- upvalues: movementThreshold (val), u105 (val)
            -- types: a1_2: userdata
            local current = u37.current
            local current_2 = u49.current
            local current_3 = if scrollingFrameRef == nil then nil else scrollingFrameRef.current

            if u83 and current_3 ~= nil then
                local UserInputType = a1_2.UserInputType
                local v1 = Vector2.new(a1_2.Position.X, a1_2.Position.Y)
                local v2 = false

                if UserInputType == Enum.UserInputType.Touch then
                    v2 = a1_2 == current
                end

                local v3 = false

                if UserInputType == Enum.UserInputType.MouseMovement then
                    v3 = false

                    if current ~= nil then
                        v3 = current.UserInputType == Enum.UserInputType.MouseButton1
                    end
                end

                local v4 = false

                if current ~= nil then
                    v4 = false

                    if current_2 ~= nil then
                        v4 = if v2 then
                            not ((v1 - current_2).Magnitude <= 2)
                        else
                            v3 and not ((v1 - current_2).Magnitude <= 2)
                    end
                end

                local v5 = false

                if UserInputType == Enum.UserInputType.MouseWheel then
                    local MouseLocation = UserInputService:GetMouseLocation()
                    local AbsolutePosition = current_3.AbsolutePosition
                    local v6 = AbsolutePosition + current_3.AbsoluteSize
                    v5 = false

                    if AbsolutePosition.X <= MouseLocation.X then
                        v5 = false

                        if MouseLocation.X <= v6.X then
                            v5 = false

                            if AbsolutePosition.Y <= MouseLocation.Y then
                                v5 = MouseLocation.Y <= v6.Y
                            end
                        end
                    end
                end

                local v7 = false

                if u29.current ~= nil then
                    v7 = u11.current.onLongPress ~= nil
                end

                if v4 and v7 and (v1 - current_2).Magnitude <= 10 then
                    u57.current = true
                    u25.current = 0

                    if u33.current then
                        task.cancel(u33.current)

                        u33.current = nil
                    end

                    if a1 and current ~= nil then
                        if a1_2.UserInputType == Enum.UserInputType.Touch and a1_2 ~= current then
                            return
                        end

                        if current_2 ~= nil
                            and not u53.current
                            and not (((Vector2.new(a1_2.Position.X, a1_2.Position.Y)) - current_2).Magnitude
                                <= movementThreshold) then
                            u53.current = true

                            if u29.current then
                                task.cancel(u29.current)

                                u29.current = nil
                            end

                            u105()
                        end

                        return
                    end

                    return
                end

                if not v4 and not v5 then
                    if a1 and current ~= nil then
                        if a1_2.UserInputType == Enum.UserInputType.Touch and a1_2 ~= current then
                            return
                        end

                        if current_2 ~= nil
                            and not u53.current
                            and not (((Vector2.new(a1_2.Position.X, a1_2.Position.Y)) - current_2).Magnitude
                                <= movementThreshold) then
                            u53.current = true

                            if u29.current then
                                task.cancel(u29.current)

                                u29.current = nil
                            end

                            u105()
                        end

                        return
                    end

                    return
                end

                u174()

                return
            end

            if a1 and current ~= nil then
                if a1_2.UserInputType == Enum.UserInputType.Touch and a1_2 ~= current then
                    return
                end

                if current_2 ~= nil
                    and not u53.current
                    and not (((Vector2.new(a1_2.Position.X, a1_2.Position.Y)) - current_2).Magnitude
                        <= movementThreshold) then
                    u53.current = true

                    if u29.current then
                        task.cancel(u29.current)

                        u29.current = nil
                    end

                    u105()
                end
            end
        end,
        v2
    )

    useEventConnection(
        UserInputService.InputChanged,
        v3,
        {v3}
    )

    local v4 = {u105}
    v1 = React.useCallback(
        function(a1)
            -- Line: 282
            -- upvalues: u37 (val), u29 (val), u105 (val), u41 (val), u53 (val), u57 (val), u11 (val), u21 (val)
            -- upvalues: u25 (val), u33 (val)
            -- types: a1: userdata
            if u37.current ~= a1 then
                return
            end

            u37.current = nil

            if u29.current then
                task.cancel(u29.current)

                u29.current = nil
            end

            u105()

            if not u41.current and not u53.current and not u57.current then
                local v1 = true

                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = a1.UserInputType == Enum.UserInputType.Touch
                end

                if v1 then
                    local onTap = u11.current.onTap

                    if onTap then
                        onTap(u21.current, u25.current)
                    end

                    if not (2 <= u25.current) then
                        if u33.current then
                            task.cancel(u33.current)
                        end

                        local current = u21.current
                        u33.current = task.delay(
                            0.25,
                            function() -- Line: 329; upvalues: u33 (upval), u25 (upval), u11 (upval), current (val)
                                u33.current = nil

                                if u25.current == 1 then
                                    local onSingleTapConfirmed = u11.current.onSingleTapConfirmed

                                    if onSingleTapConfirmed then
                                        onSingleTapConfirmed(current)
                                    end
                                end

                                u25.current = 0
                            end
                        )

                        return
                    end

                    if u33.current then
                        task.cancel(u33.current)

                        u33.current = nil
                    end

                    u25.current = 0
                    local onDoubleTap = u11.current.onDoubleTap

                    if not onDoubleTap then
                        return
                    end

                    onDoubleTap(u21.current)
                end
            end
        end,
        v4
    )

    useEventConnection(
        UserInputService.InputEnded,
        v1,
        {v1}
    )

    local v5 = {cancellationSignal, u174}
    React.useEffect(
        function() -- Line: 344; upvalues: cancellationSignal (val), u174 (val)
            if cancellationSignal == nil then
                return
            end

            local u5 = cancellationSignal:Connect(u174)

            return function() -- Line: 349; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v5
    )

    v5 = {a1, u78, u174}
    React.useEffect(
        function() -- Line: 354; upvalues: u78 (val), a1 (val), u174 (val)
            if u78 and not a1 then
                u174()
            end
        end,
        v5
    )

    v5 = {u222}
    React.useEffect(
        function() -- Line: 360; upvalues: u7 (val), u222 (val)
            local current = u7.current

            if current == nil then
                return
            end

            local u6 = current.InputBegan:Connect(u222)

            return function() -- Line: 366; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v5
    )

    v5 = {u174}
    React.useEffect(
        function() -- Line: 371; upvalues: u45 (val), u174 (val)
            return function() -- Line: 372; upvalues: u45 (upval), u174 (upval)
                u45.current = false
                u174()
            end
        end,
        v5
    )

    return {ref = u7, onInputBegan = u222, onInputChanged = v3, onInputEnded = v1}
end