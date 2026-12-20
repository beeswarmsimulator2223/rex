-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.max
-- Decompile time: 1.41 ms

local reduce = require(script.Parent.reduce)

local function u5(a1, a2) -- Line: 8
    return a2 < a1
end

return function(a1, a2, a3)
    -- Line: 46
    -- upvalues: u5 (val), reduce (val)
    -- types: a1: table, a2: function?, a3: function?
    local u4 = a3

    if not u4 then
        u4 = u5
    end

    if a2 then
        return reduce(
            a1,
            function(a1, a2_2, a3) -- Line: 50; upvalues: a2 (val), u4 (val)
                local v1 = a2(a2_2, a3)

                if not a1 or u4(v1, a1.value) then
                    return {value = v1, original = a2_2}
                end

                return a1
            end,
            nil
        ).original
    end

    return reduce(
        a1,
        function(a1, a2) -- Line: 60; upvalues: u4 (val)
            if not a1 or u4(a2, a1) then
                return a2
            end

            return a1
        end,
        nil
    )
end