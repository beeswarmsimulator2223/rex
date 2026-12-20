-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Hooks.usePressGestures
-- Decompile time: 9.13 ms

local Parent = script:FindFirstAncestor("Reactions").Parent
local UserInputService = game:GetService("UserInputService")

require(Parent.Foundation)

local React = require(Parent.React)

local function isPressInput(a1) -- Line: 53; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.Touch then
        v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
    end

    return v1
end

local function toVector2(a1) -- Line: 57; types: a1: vector
    return Vector2.new(a1.X, a1.Y)
end

return function(a1, a2)
    -- Line: 61
    -- upvalues: React (val), toVector2 (val), UserInputService (val)
    -- types: a1: table, a2: table
    local u5 = React.useRef(a2)
    u5.current = a2
    local u9 = React.useRef(nil)
    local u13 = React.useRef(nil)
    local u17 = React.useRef(Vector2.zero)
    local u21 = React.useRef(nil)
    local u25 = React.useRef(false)
    local u29 = React.useRef(false)
    local u33 = React.useRef(nil)
    local u37 = React.useRef(Vector2.zero)
    local u41 = React.useRef(nil)
    local u45 = React.useRef(nil)
    local u50 = React.useCallback(
        function() -- Line: 77; upvalues: u9 (val), u25 (val), u29 (val), u13 (val), u21 (val)
            u9.current = nil
            u25.current = false
            u29.current = false

            if u13.current ~= nil then
                u13.current:Disconnect()

                u13.current = nil
            end

            if u21.current ~= nil then
                task.cancel(u21.current)

                u21.current = nil
            end
        end,
        {}
    )
    local v1 = {u50}
    local u56 = React.useCallback(
        function(a1) -- Line: 91; upvalues: u25 (val), u5 (val), u17 (val), u50 (val); types: a1: userdata
            if not u25.current then
                if 10 < (a1 - u17.current).Magnitude then
                    u50()
                end

                return
            end

            local onHoldMoved = u5.current.onHoldMoved

            if not onHoldMoved then
                return
            end

            onHoldMoved(a1)
        end,
        v1
    )
    local v2 = {u50}
    local u62 = React.useCallback(
        function(a1)
            -- Line: 102
            -- upvalues: u25 (val), u29 (val), u50 (val), u5 (val), u37 (val), u33 (val)
            -- types: a1: userdata
            local current = u25.current
            local current_2 = u29.current
            local v1 = a1.UserInputState == Enum.UserInputState.Cancel

            u50()

            local current_3 = u5.current

            if current then
                if current_3.onHoldEnded then
                    local v2
                    local onHoldEnded = current_3.onHoldEnded

                    if not v1 then
                        local Position = a1.Position
                        v2 = Vector2.new(Position.X, Position.Y)
                    else
                        v2 = nil
                    end

                    onHoldEnded(v2)
                end

                return
            end

            if v1 then
                return
            end

            local Position_2 = a1.Position
            local v3 = Vector2.new(Position_2.X, Position_2.Y)

            if current_3.onDoubleTap == nil then
                if not current_3.onTap then
                    return
                end

                current_3.onTap()

                return
            end

            if current_2 then
                current_3.onDoubleTap(v3)
                return
            end

            u37.current = v3
            u33.current = task.delay(
                0.25,
                function() -- Line: 128; upvalues: u33 (upval), u5 (upval)
                    u33.current = nil
                    local onTap = u5.current.onTap

                    if onTap then
                        onTap()
                    end
                end
            )
        end,
        v2
    )
    local v3 = {u56, u62}
    local u69 = React.useCallback(
        function(a1)
            -- Line: 138
            -- upvalues: u9 (val), u33 (val), u37 (val), u29 (val), u5 (val), u17 (val), u13 (val), u56 (val)
            -- upvalues: toVector2 (upval), u62 (val), u21 (val), u25 (val)
            -- types: a1: userdata
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.Touch then
                v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
            end

            if v1 and u9.current == nil then
                local Position = a1.Position
                v1 = Vector2.new(Position.X, Position.Y)
                local current = u33.current

                if current ~= nil then
                    task.cancel(current)

                    u33.current = nil

                    if not ((v1 - u37.current).Magnitude <= 50) then
                        local onTap = u5.current.onTap

                        if onTap then
                            onTap()
                        end
                    else
                        u29.current = true
                    end
                end

                u9.current = a1
                u17.current = v1
                u13.current = a1.Changed:Connect(function(a1_2)
                    -- Line: 161
                    -- upvalues: u56 (upval), toVector2 (upval), a1 (val), u62 (upval)
                    -- types: a1_2: string
                    if a1_2 == "Position" then
                        u56(toVector2(a1.Position))
                        return
                    end

                    if a1_2 == "UserInputState" then
                        local UserInputState = a1.UserInputState

                        if UserInputState == Enum.UserInputState.End
                            or UserInputState == Enum.UserInputState.Cancel then
                            u62(a1)
                        end
                    end
                end)

                if u5.current.onHold == nil then
                    return
                end

                u21.current = task.delay(
                    u5.current.holdDuration or 0.4,
                    function() -- Line: 176; upvalues: u21 (upval), u9 (upval), a1 (val), u25 (upval), u5 (upval)
                        u21.current = nil

                        if u9.current ~= a1 then
                            return
                        end

                        u25.current = true
                        local onHold = u5.current.onHold

                        if onHold then
                            onHold()
                        end
                    end
                )
            end
        end,
        v3
    )
    local v4 = {u56}
    local u75 = React.useCallback(
        function(a1) -- Line: 189; upvalues: u9 (val), u56 (val), toVector2 (upval); types: a1: userdata
            local current = u9.current

            if current ~= nil
                and current.UserInputType == Enum.UserInputType.MouseButton1
                and a1.UserInputType == Enum.UserInputType.MouseMovement then
                u56(toVector2(a1.Position))
            end
        end,
        v4
    )

    React.useEffect(function() -- Line: 203; upvalues: a1 (val), u41 (val), u45 (val), u69 (val)
        local current = a1.current

        if current == u41.current then
            return
        end

        if u45.current ~= nil then
            u45.current:Disconnect()

            u45.current = nil
        end

        u41.current = current
        local v1 = false

        if current ~= nil then
            v1 = if typeof(current) ~= "Instance" then
                current.InputBegan ~= nil
            else
                current:IsA("GuiObject")
        end

        if v1 then
            u45.current = current.InputBegan:Connect(u69)
        end
    end)

    local v5 = {u75}
    React.useEffect(
        function() -- Line: 221; upvalues: UserInputService (upval), u75 (val)
            local u5 = UserInputService.InputChanged:Connect(u75)
            return function() -- Line: 223; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v5
    )

    v5 = {u50}
    React.useEffect(
        function() -- Line: 228; upvalues: u50 (val), u45 (val), u33 (val)
            return function() -- Line: 229; upvalues: u50 (upval), u45 (upval), u33 (upval)
                u50()

                if u45.current ~= nil then
                    u45.current:Disconnect()

                    u45.current = nil
                end

                if u33.current ~= nil then
                    task.cancel(u33.current)

                    u33.current = nil
                end
            end
        end,
        v5
    )

    return {onInputBegan = u69, onInputChanged = u75}
end