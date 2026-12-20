-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.Test.createSpy
-- Decompile time: 2.23 ms

return function(a1) -- Line: 8
    local u1 = {callCount = 0, valuesLength = 0, values = {}}

    function u1.value(...) -- Line: 15; upvalues: u1 (val), a1 (val)
        u1.callCount = u1.callCount + 1
        u1.values = {...}
        u1.valuesLength = select("#", ...)

        if a1 ~= nil then
            return a1(...)
        end
    end

    function u1.assertCalledWith(a1, ...) -- Line: 27; upvalues: u1 (val)
        local v1
        local v2 = select("#", ...)

        if u1.valuesLength ~= v2 then
            error(("Expected %d arguments, but was called with %d arguments"):format(u1.valuesLength, v2), 2)
        end

        for i = 1, v2 do
            v1 = select(i, ...)
            assert(u1.values[i] == v1, "value differs; got " .. (tostring(u1.values[i])) .. ", expected " .. (tostring(v1)))
        end
    end

    function u1.captureValues(a1, ...) -- Line: 44; upvalues: u1 (val)
        local v1
        local v2 = select("#", ...)
        local v3 = {}

        assert(u1.valuesLength == v2, "length of expected values differs from stored values")

        for i = 1, v2 do
            v1 = select(i, ...)
            v3[v1] = u1.values[i]
        end

        return v3
    end

    local v1 = {
        __index = function(a1, a2) -- Line: 59
            error(("%q is not a valid member of spy"):format(a2))
        end,
    }

    setmetatable(u1, v1)

    return u1
end