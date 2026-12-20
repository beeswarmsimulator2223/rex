-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ScrollTelemetry.ScrollTelemetry.ScrollDetector
-- Decompile time: 18.04 ms

local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("ScrollTelemetry").Parent
local React = require(Parent.React)
local FFlagLuaAppScrollDetectorLifecycleHardening = require(Parent.SharedFlags).FFlagLuaAppScrollDetectorLifecycleHardening

game:DefineFastInt("ScrollDetectorTimeThresholdMillis", 300000)
game:DefineFastInt("ScrollDetectorDelayMillis", 250)

local function getDelaySeconds() -- Line: 12
    return game:GetFastInt("ScrollDetectorDelayMillis") / 1000
end

local function getThresholdSeconds() -- Line: 16
    return game:GetFastInt("ScrollDetectorTimeThresholdMillis") / 1000
end

return function(a1)
    -- Line: 27
    -- upvalues: React (val), FFlagLuaAppScrollDetectorLifecycleHardening (val), RunService (val)
    -- types: a1: table
    local u4 = React.useRef(0)
    local u8 = React.useRef(0)
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u20 = React.useRef(0)
    local u24 = React.useRef(0)
    local u28 = React.useRef(nil)
    local u32 = React.useRef(a1.onScrollStart)
    u32.current = a1.onScrollStart
    local u37 = React.useRef(a1.onScrollSettled)
    u37.current = a1.onScrollSettled

    if not FFlagLuaAppScrollDetectorLifecycleHardening then
        local function v1(a1_2) -- Line: 201; upvalues: u4 (val), u8 (val), a1 (val), u20 (val); types: a1_2: number
            local v1 = u4.current - u8.current

            if v1 == 0 then
                return
            end

            if a1.sendScrollEvent then
                a1.sendScrollEvent(v1, a1_2 - u20.current, u8.current)
            end
        end

        local function u52()
            -- Line: 212
            -- upvalues: a1 (val), u24 (val), u4 (val), u8 (val), u20 (val), u12 (val), u28 (val), u37 (val)
            local v1

            if a1.scrollingFrameRef and a1.scrollingFrameRef.current then
                local v2, v3
                local Y = nil
                v1 = time()
                local v4 = v1 - u20.current

                if a1.scrollingFrameRef and a1.scrollingFrameRef.current then
                    Y = if a1.scrollingFrameRef.current.ScrollingDirection
                        ~= Enum.ScrollingDirection.Y then
                        a1.scrollingFrameRef.current.CanvasPosition.X
                    else
                        a1.scrollingFrameRef.current.CanvasPosition.Y
                end

                local v5 = u4.current - u8.current
                local v6 = Y - u4.current

                if u28.current then
                    if u28.current and v6 ~= 0 then
                        u28.current = nil
                    end
                elseif v6 == 0 then
                    u28.current = u24.current
                elseif u28.current and v6 ~= 0 then
                    u28.current = nil
                end

                if u28.current
                    and u28.current + game:GetFastInt("ScrollDetectorDelayMillis") / 1000 < v1 then
                    u4.current = Y
                    local current = u28.current
                    v3 = u4.current - u8.current

                    if v3 ~= 0 and a1.sendScrollEvent then
                        a1.sendScrollEvent(v3, current - u20.current, u8.current)
                    end

                    if u37.current then
                        u37.current(u4.current - u8.current)
                    end

                    u8.current = Y
                    local current_2 = u12.current

                    if current_2 then
                        current_2:Disconnect()
                    end

                    u12.current = nil

                    return
                end

                if v5 == 0 then
                    if not u28.current
                        and game:GetFastInt("ScrollDetectorTimeThresholdMillis") / 1000 <= v4 then
                        u4.current = Y
                        v2 = u4.current - u8.current

                        if v2 ~= 0 and a1.sendScrollEvent then
                            a1.sendScrollEvent(v2, v1 - u20.current, u8.current)
                        end

                        u8.current = Y
                        u20.current = v1
                    end
                elseif v6 ~= 0 then
                    v2 = math.sign(v5)

                    if v2 ~= math.sign(v6) then
                        local current_3 = u24.current
                        v3 = u4.current - u8.current

                        if v3 ~= 0 and a1.sendScrollEvent then
                            a1.sendScrollEvent(v3, current_3 - u20.current, u8.current)
                        end

                        u8.current = u4.current
                        u20.current = u24.current
                    elseif not u28.current
                        and game:GetFastInt("ScrollDetectorTimeThresholdMillis") / 1000 <= v4 then
                        u4.current = Y
                        v2 = u4.current - u8.current

                        if v2 ~= 0 and a1.sendScrollEvent then
                            a1.sendScrollEvent(v2, v1 - u20.current, u8.current)
                        end

                        u8.current = Y
                        u20.current = v1
                    end
                elseif not u28.current
                    and game:GetFastInt("ScrollDetectorTimeThresholdMillis") / 1000 <= v4 then
                    u4.current = Y
                    v2 = u4.current - u8.current

                    if v2 ~= 0 and a1.sendScrollEvent then
                        a1.sendScrollEvent(v2, v1 - u20.current, u8.current)
                    end

                    u8.current = Y
                    u20.current = v1
                end

                u4.current = Y
                u24.current = v1

                return
            end

            local current_4 = u24.current
            v1 = u4.current - u8.current

            if v1 ~= 0 and a1.sendScrollEvent then
                a1.sendScrollEvent(v1, current_4 - u20.current, u8.current)
            end

            if u12.current then
                u12.current:Disconnect()
            end

            u12.current = nil
        end

        local function u53()
            -- Line: 284
            -- upvalues: u12 (val), u20 (val), u24 (val), u8 (val), u4 (val), u28 (val), u32 (val), RunService (upval)
            -- upvalues: u52 (val)
            if not u12.current then
                u20.current = time()
                u24.current = u20.current
                u8.current = u4.current
                u28.current = nil

                if u32.current then
                    u32.current()
                end

                u12.current = RunService.Stepped:Connect(function() -- Line: 297; upvalues: u52 (upval)
                    u52()
                end)
            end
        end

        local useEffect_2 = React.useEffect
        local v2 = {a1.scrollingFrameRef}

        useEffect_2(
            function()
                -- Line: 303
                -- upvalues: a1 (val), u16 (val), u4 (val), u53 (val), u12 (val), u24 (val), u8 (val), u20 (val)
                -- upvalues: u37 (val)
                local u40 = nil

                if a1.scrollingFrameRef
                    and a1.scrollingFrameRef.current
                    and u16.current ~= a1.scrollingFrameRef.current then
                    local v1 = u4
                    local Y = if a1.scrollingFrameRef.current.ScrollingDirection
                        ~= Enum.ScrollingDirection.Y then
                        a1.scrollingFrameRef.current.CanvasPosition.X
                    else
                        a1.scrollingFrameRef.current.CanvasPosition.Y
                    v1.current = Y
                    u40 = (a1.scrollingFrameRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                        -- Line: 316
                        -- upvalues: u53 (upval)
                        u53()
                    end)
                    u16.current = a1.scrollingFrameRef.current
                end

                return function()
                    -- Line: 323
                    -- upvalues: u12 (upval), u24 (upval), u4 (upval), u8 (upval), a1 (upval), u20 (upval), u37 (upval)
                    -- upvalues: u40 (ref), u16 (upval)
                    if u12.current then
                        local current = u24.current
                        local v1 = u4.current - u8.current

                        if v1 ~= 0 and a1.sendScrollEvent then
                            a1.sendScrollEvent(v1, current - u20.current, u8.current)
                        end

                        u12.current:Disconnect()

                        if u37.current then
                            local v2 = u4.current - u8.current
                            u37.current(v2)
                        end
                    end

                    u12.current = nil

                    if u40 then
                        u40:Disconnect()
                    end

                    u40 = nil

                    if not a1.scrollingFrameRef or not a1.scrollingFrameRef.current then
                        u16.current = nil
                    end
                end
            end,
            v2
        )
    else
        local u43 = React.useRef(a1.sendScrollEvent)
        u43.current = a1.sendScrollEvent
        local useEffect = React.useEffect
        local v3 = {a1.scrollingFrameRef}

        useEffect(
            function()
                -- Line: 51
                -- upvalues: u4 (val), u8 (val), u43 (val), u20 (val), a1 (val), u24 (val), u12 (val), u28 (val)
                -- upvalues: u37 (val), u32 (val), RunService (upval), u16 (val)
                local function v1(a1)
                    -- Line: 52
                    -- upvalues: u4 (upval), u8 (upval), u43 (upval), u20 (upval)
                    -- types: a1: number
                    local v1 = u4.current - u8.current

                    if v1 == 0 then
                        return
                    end

                    if u43.current then
                        u43.current(v1, a1 - u20.current, u8.current)
                    end
                end

                local function u1()
                    -- Line: 67
                    -- upvalues: a1 (upval), u24 (upval), u4 (upval), u8 (upval), u43 (upval), u20 (upval), u12 (upval)
                    -- upvalues: u28 (upval), u37 (upval)
                    local v1

                    if a1.scrollingFrameRef and a1.scrollingFrameRef.current then
                        local v2, v3
                        local Y = nil
                        v1 = time()
                        local v4 = v1 - u20.current

                        if a1.scrollingFrameRef and a1.scrollingFrameRef.current then
                            Y = if a1.scrollingFrameRef.current.ScrollingDirection
                                ~= Enum.ScrollingDirection.Y then
                                a1.scrollingFrameRef.current.CanvasPosition.X
                            else
                                a1.scrollingFrameRef.current.CanvasPosition.Y
                        end

                        local v5 = u4.current - u8.current
                        local v6 = Y - u4.current

                        if u28.current then
                            if u28.current and v6 ~= 0 then
                                u28.current = nil
                            end
                        elseif v6 == 0 then
                            u28.current = u24.current
                        elseif u28.current and v6 ~= 0 then
                            u28.current = nil
                        end

                        if u28.current
                            and u28.current + game:GetFastInt("ScrollDetectorDelayMillis") / 1000 < v1 then
                            u4.current = Y
                            local current = u28.current
                            v3 = u4.current - u8.current

                            if v3 ~= 0 and u43.current then
                                u43.current(v3, current - u20.current, u8.current)
                            end

                            if u37.current then
                                v2 = u4.current - u8.current
                                u37.current(v2)
                            end

                            u8.current = Y
                            local current_3 = u12.current

                            if current_3 then
                                current_3:Disconnect()
                            end

                            u12.current = nil

                            return
                        end

                        if v5 == 0 then
                            if not u28.current
                                and game:GetFastInt("ScrollDetectorTimeThresholdMillis") / 1000 <= v4 then
                                u4.current = Y
                                v2 = u4.current - u8.current

                                if v2 ~= 0 and u43.current then
                                    u43.current(v2, v1 - u20.current, u8.current)
                                end

                                u8.current = Y
                                u20.current = v1
                            end
                        elseif v6 ~= 0 then
                            v2 = math.sign(v5)

                            if v2 ~= math.sign(v6) then
                                local current_4 = u24.current
                                v3 = u4.current - u8.current

                                if v3 ~= 0 and u43.current then
                                    u43.current(v3, current_4 - u20.current, u8.current)
                                end

                                u8.current = u4.current
                                u20.current = u24.current
                            elseif not u28.current
                                and game:GetFastInt("ScrollDetectorTimeThresholdMillis") / 1000 <= v4 then
                                u4.current = Y
                                v2 = u4.current - u8.current

                                if v2 ~= 0 and u43.current then
                                    u43.current(v2, v1 - u20.current, u8.current)
                                end

                                u8.current = Y
                                u20.current = v1
                            end
                        elseif not u28.current
                            and game:GetFastInt("ScrollDetectorTimeThresholdMillis") / 1000 <= v4 then
                            u4.current = Y
                            v2 = u4.current - u8.current

                            if v2 ~= 0 and u43.current then
                                u43.current(v2, v1 - u20.current, u8.current)
                            end

                            u8.current = Y
                            u20.current = v1
                        end

                        u4.current = Y
                        u24.current = v1

                        return
                    end

                    local current_7 = u24.current
                    v1 = u4.current - u8.current

                    if v1 ~= 0 and u43.current then
                        u43.current(v1, current_7 - u20.current, u8.current)
                    end

                    if u12.current then
                        u12.current:Disconnect()
                    end

                    u12.current = nil
                end

                local function u2()
                    -- Line: 139
                    -- upvalues: u12 (upval), u20 (upval), u24 (upval), u8 (upval), u4 (upval), u28 (upval), u32 (upval)
                    -- upvalues: RunService (upval), u1 (val)
                    if not u12.current then
                        u20.current = time()
                        u24.current = u20.current
                        u8.current = u4.current
                        u28.current = nil

                        if u32.current then
                            u32.current()
                        end

                        u12.current = RunService.Stepped:Connect(function() -- Line: 152; upvalues: u1 (upval)
                            u1()
                        end)
                    end
                end

                local u44 = nil

                if a1.scrollingFrameRef
                    and a1.scrollingFrameRef.current
                    and u16.current ~= a1.scrollingFrameRef.current then
                    local v2 = u4
                    local Y = if a1.scrollingFrameRef.current.ScrollingDirection
                        ~= Enum.ScrollingDirection.Y then
                        a1.scrollingFrameRef.current.CanvasPosition.X
                    else
                        a1.scrollingFrameRef.current.CanvasPosition.Y
                    v2.current = Y
                    u44 = (a1.scrollingFrameRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                        -- Line: 170
                        -- upvalues: u2 (val)
                        u2()
                    end)
                    u16.current = a1.scrollingFrameRef.current
                end

                return function()
                    -- Line: 177
                    -- upvalues: u12 (upval), u24 (upval), u4 (upval), u8 (upval), u43 (upval), u20 (upval), u37 (upval)
                    -- upvalues: u44 (ref), a1 (upval), u16 (upval)
                    if u12.current then
                        local current = u24.current
                        local v1 = u4.current - u8.current

                        if v1 ~= 0 and u43.current then
                            u43.current(v1, current - u20.current, u8.current)
                        end

                        u12.current:Disconnect()

                        if u37.current then
                            local v2 = u4.current - u8.current
                            u37.current(v2)
                        end
                    end

                    u12.current = nil

                    if u44 then
                        u44:Disconnect()
                    end

                    u44 = nil

                    if not a1.scrollingFrameRef or not a1.scrollingFrameRef.current then
                        u16.current = nil
                    end
                end
            end,
            v3
        )
    end

    return nil
end