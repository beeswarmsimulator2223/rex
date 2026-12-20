-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.class
-- Decompile time: 4.65 ms

local class
local Parent = script.Parent

require(Parent.Types)

local function throwNotImplemented(a1) -- Line: 4; upvalues: Parent (val)
    require(Parent.Error).new("NotImplemented", "The method \"{methodName}\" is not implemented on the class \"{className}\""):throw(a1)
end

local function u6() -- Line: 13
    return {}
end

function class(a1, a2) -- Line: 49; upvalues: u6 (val), class (val), Parent (val); types: a1: string, a2: function?
    local u3 = a2

    if not u3 then
        u3 = u6
    end

    local u4 = {name = a1}

    function u4.new(...) -- Line: 65; upvalues: u3 (val), u4 (val)
        local v1 = u3(...)
        local v2 = {
            __index = u4,
            __tostring = u4.toString,
            __eq = u4.equals,
            __lt = u4.__lt,
            __le = u4.__le,
            __add = u4.__add,
            __sub = u4.__sub,
            __mul = u4.__mul,
            __div = u4.__div,
            __mod = u4.__mod,
        }

        setmetatable(v1, v2)

        v1.Class = u4
        v1:_init(...)

        return v1
    end

    function u4._init(a1) -- Line: 114
    end

    function u4.isInstance(a1) -- Line: 133; upvalues: u4 (val)
        local success, err = pcall(function() -- Line: 134; upvalues: a1 (val), u4 (upval)
            local __index
            local v1 = getmetatable(a1)

            while v1 do
                if v1.__index == u4 then
                    return true
                end

                __index = v1.__index
                v1 = getmetatable(__index)
            end

            return false
        end)
        return success and err
    end

    function u4.extend(a1, a2, a3) -- Line: 184; upvalues: class (upval), u4 (val); types: a1: table, a2: string
        local v1 = class(a2, a3 or u4.new)
        local v2 = {__index = a1}

        setmetatable(v1, v2)

        return v1
    end

    function u4.toString(a1) -- Line: 222
        return a1.name
    end

    function u4.equals(a1, a2) -- Line: 230
        return (rawequal(a1, a2))
    end

    function u4.__lt(a1_2, a2) -- Line: 238; upvalues: a1 (val), Parent (upval)
        local v1 = {methodName = "__lt", className = a1}
        require(Parent.Error).new("NotImplemented", "The method \"{methodName}\" is not implemented on the class \"{className}\""):throw(v1)
    end

    function u4.__le(a1_2, a2) -- Line: 250; upvalues: a1 (val), Parent (upval)
        local v1 = {methodName = "__le", className = a1}
        require(Parent.Error).new("NotImplemented", "The method \"{methodName}\" is not implemented on the class \"{className}\""):throw(v1)
    end

    function u4.__add(a1_2) -- Line: 257; upvalues: a1 (val), Parent (upval)
        local v1 = {methodName = "__add", className = a1}
        require(Parent.Error).new("NotImplemented", "The method \"{methodName}\" is not implemented on the class \"{className}\""):throw(v1)
    end

    function u4.__sub(a1_2) -- Line: 263; upvalues: a1 (val), Parent (upval)
        local v1 = {methodName = "__sub", className = a1}
        require(Parent.Error).new("NotImplemented", "The method \"{methodName}\" is not implemented on the class \"{className}\""):throw(v1)
    end

    function u4.__mul(a1_2) -- Line: 269; upvalues: a1 (val), Parent (upval)
        local v1 = {methodName = "__mul", className = a1}
        require(Parent.Error).new("NotImplemented", "The method \"{methodName}\" is not implemented on the class \"{className}\""):throw(v1)
    end

    function u4.__div(a1_2) -- Line: 275; upvalues: a1 (val), Parent (upval)
        local v1 = {methodName = "__div", className = a1}
        require(Parent.Error).new("NotImplemented", "The method \"{methodName}\" is not implemented on the class \"{className}\""):throw(v1)
    end

    function u4.__mod(a1_2) -- Line: 281; upvalues: a1 (val), Parent (upval)
        local v1 = {methodName = "__mod", className = a1}
        require(Parent.Error).new("NotImplemented", "The method \"{methodName}\" is not implemented on the class \"{className}\""):throw(v1)
    end

    return u4
end

return class