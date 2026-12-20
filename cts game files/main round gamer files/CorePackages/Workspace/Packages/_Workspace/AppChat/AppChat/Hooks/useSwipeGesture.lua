-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useSwipeGesture
-- Decompile time: 18.03 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Cryo = require(Parent.Cryo)
local SwipeDirection = require(AppChat.Enums.SwipeDirection)
local FFlagAppChatSwipeGestureLatestConfig = require(AppChat.Flags.FFlagAppChatSwipeGestureLatestConfig)
local v1 = game:DefineFastInt("AppChatSwipeStartThreshold", 10)
local v2 = game:DefineFastInt("AppChatSwipeCompleteThreshold", 50)
local v3 = game:DefineFastInt("AppChatSwipeMaxVerticalDrift", 35)
local u46 = game:DefineFastFlag("AppChatGlobalSwipeTracking", false)
local u47 = nil
local u48 = {frequency = 4, dampingRatio = 0.8}
local u49 = {}

function u49.onSwipeComplete() -- Line: 35
end

u49.direction = SwipeDirection.Right
u49.swipeStartThreshold = v1
u49.swipeCompleteThreshold = v2
u49.swipeMaxVerticalDrift = v3

return function(a1)
    -- Line: 48
    -- upvalues: Cryo (val), u49 (val), React (val), FFlagAppChatSwipeGestureLatestConfig (val), ReactOtter (val)
    -- upvalues: u46 (val), u47 (ref), u48 (val), SwipeDirection (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u49, a1)
    local u10 = React.useRef(u6)

    if FFlagAppChatSwipeGestureLatestConfig then
        u10.current = u6
    end

    local u15, u16 = ReactOtter.useAnimatedBinding(0)
    local useMemo = React.useMemo
    local v1 = {u15, u6.swipeCompleteThreshold}
    local u24 = useMemo(
        function() -- Line: 56; upvalues: u15 (val), u6 (val)
            return u15:map(function(a1) -- Line: 57; upvalues: u6 (upval); types: a1: number
                return (math.clamp(a1 / u6.swipeCompleteThreshold, 0, 1))
            end)
        end,
        v1
    )
    local u28 = React.useRef(nil)
    local u32 = React.useRef(nil)
    local u36 = React.useRef(Vector2.zero)
    local u40 = React.useRef(false)
    local v2 = {u16}
    local u47_2 = React.useMemo(
        function()
            -- Line: 67
            -- upvalues: u28 (val), u46 (upval), u47 (upval), u36 (val), u32 (val), u40 (val), u16 (val)
            -- upvalues: ReactOtter (upval), u48 (upval), u10 (val)
            return {
                getActiveInput = function() -- Line: 68; upvalues: u28 (upval)
                    return u28.current
                end,
                setOffset = function(a1)
                    -- Line: 99
                    -- upvalues: u10 (upval), u16 (upval), ReactOtter (upval), u48 (upval), u40 (upval)
                    -- types: a1: number
                    local current = u10.current
                    u16(ReactOtter.spring(a1, u48))

                    if not u40.current and current.swipeCompleteThreshold < a1 then
                        u40.current = true

                        if not current.onSwipeThresholdReached then
                            return
                        end

                        current.onSwipeThresholdReached()

                        return
                    end

                    if u40.current and a1 <= current.swipeCompleteThreshold then
                        u40.current = false
                    end
                end,
                isPastCompleteThreshold = function() -- Line: 96; upvalues: u40 (upval)
                    return u40.current
                end,
                startSwipe = function(a1, a2)
                    -- Line: 71
                    -- upvalues: u46 (upval), u47 (upval), u28 (upval), u36 (upval), u32 (upval)
                    -- types: a1: userdata, a2: function
                    if u46 then
                        u47 = a1
                    end

                    u28.current = a1
                    u36.current = Vector2.new(a1.Position.X, a1.Position.Y)
                    u32.current = a1.Changed:Connect(function() -- Line: 77; upvalues: a2 (val)
                        a2()
                    end)
                end,
                resetSwipe = function()
                    -- Line: 87
                    -- upvalues: u46 (upval), u47 (upval), u28 (upval), u40 (upval), u32 (upval), u16 (upval)
                    -- upvalues: ReactOtter (upval), u48 (upval)
                    if u46 and u47 == u28.current then
                        u47 = nil
                    end

                    u28.current = nil
                    u40.current = false

                    if u32.current then
                        u32.current:Disconnect()

                        u32.current = nil
                    end

                    u16(ReactOtter.spring(0, u48))
                end,
                disconnectInputListener = function() -- Line: 81; upvalues: u32 (upval)
                    if u32.current then
                        u32.current:Disconnect()

                        u32.current = nil
                    end
                end,
            }
        end,
        v2
    )
    local v3 = {u47_2}
    local u53 = React.useCallback(
        function() -- Line: 121; upvalues: u10 (val), u47_2 (val), u36 (val), SwipeDirection (upval)
            local current = u10.current
            local v1 = u47_2.getActiveInput()

            if not v1 then
                return
            end

            if v1.UserInputState ~= Enum.UserInputState.End
                and v1.UserInputState ~= Enum.UserInputState.Cancel then
                local v2 = (Vector2.new(v1.Position.X, v1.Position.Y))
                    - u36.current
                local X = if current.direction ~= SwipeDirection.Right then
                    -v2.X
                else
                    v2.X
                local v3 = math.abs(v2.Y)

                if not (X < current.swipeStartThreshold)
                    and not (current.swipeMaxVerticalDrift < v3) then
                    u47_2.setOffset((math.max(0, X)))
                    return
                end

                u47_2.setOffset(0)

                return
            end

            if u47_2.isPastCompleteThreshold() then
                current.onSwipeComplete()
            end

            u47_2.resetSwipe()
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {u47_2.resetSwipe}

    useEffect(
        function() -- Line: 154; upvalues: u47_2 (val)
            return u47_2.resetSwipe
        end,
        v4
    )

    v4 = {u47_2, u53}
    local u66 = React.useCallback(
        function(a1, a2)
            -- Line: 158
            -- upvalues: u46 (upval), u47 (upval), u47_2 (val), u53 (val)
            -- types: a1: userdata, a2: userdata
            if u46 and u47 ~= nil then
                return
            end

            if u47_2.getActiveInput() ~= nil then
                return
            end

            if a2.UserInputType == Enum.UserInputType.Touch
                or a2.UserInputType == Enum.UserInputType.MouseButton1 then
                u47_2.startSwipe(a2, u53)
            end
        end,
        v4
    )

    return React.useMemo(
        function() -- Line: 176; upvalues: u15 (val), u24 (val), u66 (val)
            return {swipeOffset = u15, swipeProgress = u24, onInputBegan = u66}
        end,
        {u15, u24, u66}
    )
end