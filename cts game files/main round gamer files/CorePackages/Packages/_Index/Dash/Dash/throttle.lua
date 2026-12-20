-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.throttle
-- Decompile time: 2.89 ms

local assign = require(script.Parent.assign)
return function(a1, a2, a3) -- Line: 43; upvalues: assign (val); types: a2: number, a3: table?
    local v1 = assign(
        {leading = true, trailing = true},
        a3
    )
    local u11 = math.max(0, a2)
    local leading = v1.leading
    local trailing = v1.trailing
    local u14 = (-1 / 0)
    local u15 = nil
    local u16 = {}

    local function clearScheduled() -- Line: 59; upvalues: u15 (ref)
        if u15 then
            task.cancel(u15)

            u15 = nil
        end
    end

    local function invoke() -- Line: 66; upvalues: u14 (ref), u15 (ref), a1 (val), u16 (ref)
        u14 = os.clock()
        u15 = nil

        a1(table.unpack(u16))
    end

    return function(...)
        -- Line: 73
        -- upvalues: u16 (ref), u14 (ref), leading (val), u11 (val), u15 (ref), a1 (val), trailing (val), invoke (val)
        local v1 = os.clock()
        u16 = {...}
        local v2 = v1 - u14

        if leading and u11 <= v2 then
            if u15 then
                task.cancel(u15)

                u15 = nil
            end

            u14 = os.clock()
            u15 = nil

            a1(table.unpack(u16))

            return
        end

        if trailing and not u15 then
            local v3 = u11 - (v1 - (not (u14 ~= (-1 / 0)) and v1 or u14))

            if v3 < 0 then
                v3 = 0
            end

            u15 = task.delay(v3, invoke)
        end
    end
end