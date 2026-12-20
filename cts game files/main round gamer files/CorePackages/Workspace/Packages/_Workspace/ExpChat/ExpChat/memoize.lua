-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.memoize
-- Decompile time: 2.00 ms

local function captureSize(...) -- Line: 30
    return {...}, select("#", ...)
end

return function(a1) -- Line: 34; upvalues: captureSize (val)
    assert(type(a1) == "function", "memoize requires a function to memoize")

    local u10 = nil
    local u11 = nil
    local u12 = nil
    local u13 = nil

    return function(...)
        -- Line: 42
        -- upvalues: u11 (ref), u10 (ref), u12 (ref), u13 (ref), captureSize (upval), a1 (val)
        local v1, v2, v3
        local v4 = select("#", ...)

        while v4 > 0 do
            if select(v4, ...) ~= nil then
                break
            end

            v4 = v4 - 1
        end

        if v4 ~= u11 then
            local v5
            u10 = {...}
            u11 = v4
            v1, v5 = captureSize(a1(...))

            return unpack(v1, 1, v5)
        end

        v1 = u11

        for i = 1, v1 do
            v2 = select(i, ...)

            if v2 ~= u10[i] then
                u10 = {...}
                v2, v3 = captureSize(a1(...))
                u12 = v2
                u13 = v3
                break
            end
        end

        return unpack(u12, 1, u13)
    end
end