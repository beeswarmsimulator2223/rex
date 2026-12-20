-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useTimeHysteresis
-- Decompile time: 4.90 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

return function(a1, a2, a3, a4, a5)
    -- Line: 32
    -- upvalues: React (val)
    -- types: a1: number, a2: number, a3: number?, a4: boolean?, a5: number?
    if not a3 then
        a3 = a2
    end

    local u10, u11 = React.useState(a4 or false)
    local u15, u16 = React.useState(false)
    local u20 = React.useRef(a4 or 0)
    local u24 = React.useRef(false)
    local v1 = {u10, u15, a1, a2, a3}

    React.useEffect(
        function()
            -- Line: 48
            -- upvalues: u20 (val), u16 (val), u15 (val), u10 (val), a2 (val), a1 (val), u24 (val), a3 (ref)
            local v1
            local u1 = tick()
            local u34 = nil
            local u36 = false

            local function v2(a1, a2, a3)
                -- Line: 53
                -- upvalues: u34 (ref), u36 (ref), u20 (upval), u16 (upval), u15 (upval)
                if a1 > 0 then
                    u34 = task.delay(
                        a1,
                        function()
                            -- Line: 55
                            -- upvalues: u36 (upval), u34 (upval), u20 (upval), a3 (val), u16 (upval), a2 (val)
                            u36 = true
                            u34 = nil
                            u20.current = a3

                            u16(a2)
                        end
                    )
                    return
                end

                if u15 ~= a2 then
                    u36 = true
                    u16(a2)
                end
            end

            if not u10 then
                v1 = u20.current - a1
                local u27 = a1

                if v1 > 0 then
                    local delay_2 = task.delay
                    local u31 = false
                    u34 = delay_2(
                        v1,
                        function()
                            -- Line: 55
                            -- upvalues: u36 (ref), u34 (ref), u20 (upval), u27 (val), u16 (upval), u31 (val)
                            u36 = true
                            u34 = nil
                            u20.current = u27

                            u16(u31)
                        end
                    )
                elseif u15 ~= false then
                    u36 = true
                    u16(false)
                end
            else
                v1 = a2 - u20.current
                local u10_2 = a2

                if v1 > 0 then
                    local delay = task.delay
                    local u14 = true
                    u34 = delay(
                        v1,
                        function()
                            -- Line: 55
                            -- upvalues: u36 (ref), u34 (ref), u20 (upval), u10_2 (val), u16 (upval), u14 (val)
                            u36 = true
                            u34 = nil
                            u20.current = u10_2

                            u16(u14)
                        end
                    )
                elseif u15 ~= true then
                    u36 = true
                    u16(true)
                end
            end

            local u40 = u10

            return function()
                -- Line: 74
                -- upvalues: u36 (ref), u34 (ref), u24 (upval), u1 (val), u40 (val), u20 (upval), a3 (upval)
                if not u36 then
                    if u34 then
                        task.cancel(u34)
                    end

                    if not u24.current then
                        local v1 = tick() - u1

                        if not u40 then
                            v1 = v1 * -1
                        end

                        u20.current = math.clamp(u20.current + v1, 0, a3)
                    end
                end

                u24.current = false
            end
        end,
        v1
    )

    v1 = {u11}

    return u15,
        (React.useCallback(
            function(a1, a2)
                -- Line: 91
                -- upvalues: u24 (val), u20 (val), a3 (ref), u11 (val)
                -- types: a1: boolean, a2: boolean?
                u24.current = a2

                if a2 then
                    if not a1 then
                        u20.current = 0
                    else
                        u20.current = a3
                    end
                end

                u11(a1)
            end,
            v1
        ))
end