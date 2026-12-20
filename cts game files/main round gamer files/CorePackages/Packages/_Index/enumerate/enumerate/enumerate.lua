-- Script path: game:GetService("CorePackages").Packages._Index.enumerate.enumerate.enumerate
-- Decompile time: 3.20 ms

local function strict(a1, a2) -- Line: 2; types: a1: table, a2: string?
    local u5 = a2

    if not u5 then
        u5 = tostring(a1)
    end

    return (setmetatable(
        a1,
        {
            __index = function(a1, a2) -- Line: 6; upvalues: u5 (val)
                error(("%q (%s) is not a valid member of %s"):format(tostring(a2), typeof(a2), u5), 2)
            end,
            __newindex = function(a1, a2, a3) -- Line: 12; upvalues: u5 (val)
                error(("%q (%s) is not a valid member of %s"):format(tostring(a2), typeof(a2), u5), 2)
            end,
        }
    ))
end

local function addEnumValue(a1, a2, a3, a4, a5) -- Line: 20; upvalues: strict (val)
    local v1
    assert(typeof(a4) == "string", "Only string names are supported for enums!")

    if v1 then
        assert(a4 ~= "fromRawValue", "fromRawValue is reserved")
        assert(a4 ~= "isEnumValue", "isEnumValue is reserved")
        assert(a4 ~= "allValues", "allValues is reserved")
    end

    assert(a1[a4] == nil, "Enum value names can only be used once!")
    assert(a2[a4] == nil, "Enum values can only be used once!")

    local v2 = newproxy(true)
    local v3 = getmetatable(v2)

    function v3.__tostring() -- Line: 34; upvalues: a3 (val), a4 (val)
        return ("%s.%s"):format(a3, a4)
    end

    v3.__index = strict({
        rawValue = function() -- Line: 39; upvalues: a5 (val)
            return a5
        end,
    })
    a1[a4] = v2
    a2[a5] = v2
end

return function(a1, a2) -- Line: 51; upvalues: addEnumValue (val), strict (val); types: a2: table
    assert(typeof(a1) == "string", "Bad argument #1 - enums must be created using a string name!")
    assert(typeof(a2) == "table", "Bad argument #2 - enums must be created using a table!")

    local u21 = {}
    local u22 = {}

    if a2[1] == nil then
        for k, v in pairs(a2) do
            addEnumValue(u21, u22, a1, k, v)
        end
    else
        for i, i2 in ipairs(a2) do
            addEnumValue(u21, u22, a1, i2, i2)
        end
    end

    function u21.fromRawValue(a1) -- Line: 69; upvalues: u22 (val)
        return u22[a1]
    end

    function u21.isEnumValue(a1) -- Line: 73; upvalues: u21 (val)
        if typeof(a1) ~= "userdata" then
            return false
        end

        for k, v in pairs(u21) do
            if v == a1 then
                return true
            end
        end

        return false
    end

    function u21.allValues() -- Line: 87; upvalues: u22 (val)
        local v1 = {}

        for k, v in pairs(u22) do
            table.insert(v1, v)
        end

        return v1
    end

    local v1 = newproxy(true)
    local v2 = getmetatable(v1)
    v2.__index = strict(u21, a1)

    function v2.__tostring() -- Line: 100; upvalues: a1 (val)
        return a1
    end

    return v1
end