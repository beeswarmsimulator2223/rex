-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.debounce
-- Decompile time: 1.25 ms

local assign = require(script.Parent.assign)
return function(a1, a2, a3) -- Line: 30; upvalues: assign (val); types: a2: number, a3: table?
    local u7 = assign(
        {leading = false, trailing = true},
        a3
    )
    local u8 = 0
    local u9 = nil
    local u10 = false

    local function u15() -- Line: 41
    end

    if u7.trailing then
        function u15(a1_2, a2, ...)
            -- Line: 44
            -- upvalues: u8 (ref), u10 (ref), a1 (val)
            -- types: a1_2: number, a2: boolean
            if u8 == a1_2 then
                u10 = false

                if not a2 then
                    a1(...)
                end
            end
        end
    elseif u7.leading then
        function u15(a1) -- Line: 56; upvalues: u8 (ref), u10 (ref); types: a1: number
            if u8 == a1 then
                u10 = false
            end
        end
    end

    return function(...) -- Line: 63; upvalues: u8 (ref), u7 (val), u10 (ref), u9 (ref), a1 (val), a2 (val), u15 (ref)
        u8 = u8 + 1
        local leading = u7.leading and not u10

        if u9 then
            task.cancel(u9)

            u9 = nil
        end

        if leading then
            u10 = true
            a1(...)
        end

        u9 = task.delay(a2, u15, u8, leading, ...)
    end
end