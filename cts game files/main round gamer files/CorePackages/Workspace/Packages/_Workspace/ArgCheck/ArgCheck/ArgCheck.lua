-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ArgCheck.ArgCheck.ArgCheck
-- Decompile time: 15.40 ms

local u5 = game:DefineFastFlag("DebugLuaArgCheck", false)
local u13 = game:GetService("RunService"):IsStudio()
local u14 = {}

function u14.isEnabled() -- Line: 7; upvalues: u5 (val), u13 (val)
    return u5 or _G.__TESTEZ_RUNNING_TEST__ or u13
end

local function assert_(a1, a2) -- Line: 11; upvalues: u14 (val)
    if u14.isEnabled() then
        assert(a1, a2)
    end
end

local function stubArgCheckFunction() -- Line: 17
    return true
end

function u14.wrap(a1) -- Line: 43; upvalues: u14 (val), stubArgCheckFunction (val)
    if u14.isEnabled() then
        return a1
    end

    return stubArgCheckFunction
end

function u14.isNonNegativeNumber(a1, a2) -- Line: 47; upvalues: u14 (val)
    local v1 = false

    if typeof(a1) == "number" then
        v1 = a1 >= 0
    end

    local v2 = string.format("expects %s to be a non-negative number!", a2)

    if u14.isEnabled() then
        assert(v1, v2)
    end

    return a1
end

function u14.isType(a1, a2, a3) -- Line: 54; upvalues: u14 (val)
    local v1 = typeof(a1) == a2
    local v2 = string.format("expects %s to be a %s! it was: %s", a3, a2, (typeof(a1)))

    if u14.isEnabled() then
        assert(v1, v2)
    end

    return a1
end

function u14.isInTypes(a1, a2, a3) -- Line: 63; upvalues: u14 (val)
    for i, v in ipairs(a2) do
        if typeof(a1) == v then
            return a1
        end
    end

    local v1 = string.format("expects %s to be one of expectedTypes! it was: %s", a3, (typeof(a1)))

    if u14.isEnabled() then
        assert(false, v1)
    end

    return a1
end

function u14.isTypeOrNil(a1, a2, a3) -- Line: 75; upvalues: u14 (val)
    local v1 = true

    if a1 ~= nil then
        v1 = typeof(a1) == a2
    end

    local v2 = string.format("expects %s to be a %s! it was: %s", a3, a2, (typeof(a1)))

    if u14.isEnabled() then
        assert(v1, v2)
    end

    return a1
end

function u14.isNotNil(a1, a2) -- Line: 84; upvalues: u14 (val)
    local v1 = a1 ~= nil
    local v2 = string.format("expects %s to be not nil!", a2)

    if u14.isEnabled() then
        assert(v1, v2)
    end

    return a1
end

function u14.isNonEmptyString(a1, a2) -- Line: 90; upvalues: u14 (val)
    local v1 = false

    if typeof(a1) == "string" then
        v1 = a1 ~= ""
    end

    local v2 = string.format("expects %s to be a non-empty string!", a2)

    if u14.isEnabled() then
        assert(v1, v2)
    end

    return a1
end

function u14.isEqual(a1, a2, a3) -- Line: 96; upvalues: u14 (val)
    local v1 = a1 == a2
    local v2 = string.format("expects %s to equal %s! it was: %s", a3, tostring(a2), (tostring(a1)))

    if u14.isEnabled() then
        assert(v1, v2)
    end

    return a1
end

function u14.representsInteger(a1, a2) -- Line: 106; upvalues: u14 (val)
    local v1 = tonumber(a1)
    local v2 = v1 ~= nil
    local v3 = string.format("expects %s to represent a number!", a2)

    if u14.isEnabled() then
        assert(v2, v3)
    end

    v2 = v1 % 1 == 0
    v3 = string.format("expects %s to represent an integer!", a2)

    if u14.isEnabled() then
        assert(v2, v3)
    end

    return a1
end

function u14.matchesInterface(a1, a2, a3, a4) -- Line: 137; upvalues: u14 (val)
    if u14.isEnabled() then
        local _required, v1, v2
        local v3 = {integer = u14.representsInteger, nonEmptyString = u14.isNonEmptyString}

        if type(a2) == "string" then
            if a4 and a4[a2] then
                u14.matchesInterface(a1, a4[a2], a3, a4)
                return a1
            end

            local v4 = v3[a2]

            if type(v4) == "function" then
                v4(a1, a3)
                return a1
            end

            u14.isType(a1, a2, a3)

            return a1
        end

        u14.isType(a1, "table", a3)

        if a2[1] ~= nil then
            local matchesInterface, v5, v6

            for i, i2 in ipairs(a1) do
                matchesInterface = u14.matchesInterface
                v5 = a2[1]
                v6 = a3 .. "[" .. i .. "]"

                matchesInterface(i2, v5, v6, a4)
            end

            return a1
        end

        local v7, v8, v9 = a3, a2, a4

        for k, v in pairs(a2) do
            if string.sub(k, 1, 1) ~= "_" then
                v1 = v7 .. "." .. k
                v2 = a1[k]
                _required = v8._required and v8._required[k]

                if _required or v2 ~= nil then
                    u14.matchesInterface(v2, v, v1, v9)
                end
            end
        end
    end

    return a1
end

function u14.assert(...) -- Line: 179; upvalues: u14 (val)
    local v1, v2 = ...

    if u14.isEnabled() then
        assert(v1, v2)
    end
end

return u14