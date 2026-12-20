-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-0.1.4"].Otter.createSpy
-- Decompile time: 1.63 ms

return function(a1) -- Line: 1
    local u1 = {callCount = 0, valuesLength = 0, values = {}}

    function u1.value(...) -- Line: 8; upvalues: u1 (val), a1 (val)
        u1.callCount = u1.callCount + 1
        u1.values = {...}
        u1.valuesLength = select("#", ...)

        if a1 ~= nil then
            return a1(...)
        end
    end

    function u1.assertCalledWith(a1, ...) -- Line: 18; upvalues: u1 (val)
        local v1
        local v2 = select("#", ...)

        assert(u1.valuesLength, v2, "length of expected values differs from stored values")

        for i = 1, v2 do
            v1 = select(i, ...)
            assert(u1.values[i], v1, "value differs")
        end
    end

    local v1 = {
        __index = function(a1, a2) -- Line: 30
            error(("%q is not a valid member of spy"):format(a2))
        end,
    }

    setmetatable(u1, v1)

    return u1
end