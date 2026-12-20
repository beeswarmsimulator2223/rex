-- Script path: game:GetService("CorePackages").Packages._Index["lua-result"]["lua-result"]
-- Decompile time: 2.57 ms

local u0 = {}
u0.__index = u0
local u3 = newproxy(true)

function u0.new(a1, a2) -- Line: 6; upvalues: u3 (val), u0 (val)
    assert(typeof(a1) == "boolean")

    local v1 = {_source = debug.traceback(), [u3] = true, ["_status"] = a1, ["_value"] = a2}
    setmetatable(v1, u0)

    return v1
end

function u0.success(a1) -- Line: 27; upvalues: u0 (val)
    return u0.new(true, a1)
end

function u0.error(a1) -- Line: 31; upvalues: u0 (val)
    return u0.new(false, a1)
end

function u0.is(a1) -- Line: 38; upvalues: u3 (val)
    if typeof(a1) ~= "table" then
        return false
    end

    return a1[u3]
end

function u0:match(a2, a3) -- Line: 51; upvalues: u0 (val)
    local v1
    local v2 = true

    if typeof(a2) ~= "function" then
        v2 = typeof(a2) == "nil"
    end

    assert(v2, (string.format("Result:match expects successHandler to be a function or nil, got %s", (typeof(a2)))))

    v2 = true

    if typeof(a3) ~= "function" then
        v2 = typeof(a3) == "nil"
    end

    assert(v2, (string.format("Result:match expects errorHandler to be a function or nil, got %s", (typeof(a3)))))

    if self._status then
        if a2 == nil then
            return self
        end

        v1 = a2(self._value)

        if u0.is(v1) then
            return v1
        end

        return u0.success(v1)
    end

    if a3 == nil then
        return self
    end

    v1 = a3(self._value)

    if u0.is(v1) then
        return v1
    end

    return u0.success(v1)
end

function u0.matchSuccess(a1, a2) -- Line: 83
    return a1:match(a2, nil)
end

function u0.matchError(a1, a2) -- Line: 92
    return a1:match(nil, a2)
end

function u0.unwrap(a1) -- Line: 96
    return a1._status, a1._value
end

return u0