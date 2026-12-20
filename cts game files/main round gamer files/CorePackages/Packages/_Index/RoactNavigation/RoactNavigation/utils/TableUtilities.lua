-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.TableUtilities
-- Decompile time: 7.86 ms

local u0 = {}
local u1 = {}

local function makeKeyString(a1) -- Line: 8
    if type(a1) == "string" then
        return string.format("%s", a1)
    end

    return string.format("[%s]", (tostring(a1)))
end

local function makeValueString(a1) -- Line: 16
    local v1 = type(a1)

    if v1 == "string" then
        return string.format("%q", a1)
    end

    if v1 ~= "function" and v1 ~= "table" then
        return string.format("%s", (tostring(a1)))
    end

    return string.format("<%s>", (tostring(a1)))
end

local function printKeypair(a1, a2, a3, a4) -- Line: 27; upvalues: makeValueString (val)
    local v1 = if type(a1) ~= "string" then
        string.format("[%s]", (tostring(a1)))
    else
        string.format("%s", a1)
    local v2 = makeValueString(a2)
    local v3 = if not a4 then "" else string.format(" -- %s", a4)

    print(string.format("%s%s = %s,%s", a3, v1, v2, v3))
end

function u0.ShallowEqual(a1, a2, a3) -- Line: 39; upvalues: u1 (val)
    if a1 and a2 then
        if a1 == a2 then
            return true
        end

        if not a3 then
            a3 = u1
        end

        for i, j in a1 do
            if a2[i] ~= j and not a3[i] then
                return false
            end
        end

        for k, n in a2 do
            if a1[k] ~= n and not a3[k] then
                return false
            end
        end

        return true
    end

    return false
end

local function formatDeepEqualMessage(a1, a2) -- Line: 64
    if a2 ~= 0 then
        return a1
    end

    return (a1:gsub("{1}", "first")):gsub("{2}", "second")
end

function u0.DeepEqual(a1, a2, a3) -- Line: 75; upvalues: formatDeepEqualMessage (val), u0 (val)
    local v1, v2
    local v3 = a3 or 0

    if a1 == a2 then
        return true
    end

    if (typeof(a1)) ~= typeof(a2) then
        return false,
            formatDeepEqualMessage(("{1} is of type %s, but {2} is of type %s"):format(typeof(a1), (typeof(a2))), v3)
    end

    if typeof(a1) ~= "table" then
        return false, formatDeepEqualMessage("{1} ~= {2}", v3)
    end

    local v4 = {}

    for i, j in a1 do
        v4[i] = true
        v2, v1 = u0.DeepEqual(j, a2[i], v3 + 1)

        if not v2 then
            return false,
                formatDeepEqualMessage((v1:gsub("{1}", (("{1}[%s]"):format((tostring(i)))))):gsub("{2}", (("{2}[%s]"):format((tostring(i))))), v3)
        end
    end

    for k, n in a2 do
        if not v4[k] then
            v2, v1 = u0.DeepEqual(a1[k], n, v3 + 1)

            if not v2 then
                return false,
                    formatDeepEqualMessage((v1:gsub("{1}", (("{1}[%s]"):format((tostring(k)))))):gsub("{2}", (("{2}[%s]"):format((tostring(k))))), v3)
            end
        end
    end

    return true
end

function u0.EqualKey(a1, a2, a3) -- Line: 127
    if a1
        and a2
        and a3
        and a3 ~= ""
        and a1[a3]
        and a2[a3]
        and a1[a3] == a2[a3] then
        return true
    end

    return false
end

function u0.TableDifference(a1, a2) -- Line: 138
    local v1 = {}

    for i, j in a1 do
        if a2[i] ~= a1[i] then
            v1[i] = j
        end
    end

    return v1
end

local function membershipTable(a1) -- Line: 155
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[a1[i]] = true
    end

    return v1
end

local function listOfKeys(a1) -- Line: 166
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, i)
    end

    return v1
end

function u0.ListDifference(a1, a2) -- Line: 178; upvalues: u0 (val)
    local TableDifference = u0.TableDifference
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[a1[i]] = true
    end

    v2 = {}
    local v3 = #a2

    for j = 1, v3 do
        v2[a2[j]] = true
    end

    local v4 = {}
    v1 = TableDifference(v1, v2)

    for k, n in v1 do
        table.insert(v4, k)
    end

    return v4
end

function u0.CheckListConsistency(a1) -- Line: 188
    local v1 = false
    local v2 = false
    local v3 = true
    local v4 = 1
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        if type(i) == "string" then
            if v1 then
                return false
            end

            v4 = v4 + 1
        elseif type(i) ~= "number" then
            return false
        else
            if v4 ~= i then
                v3 = false
            end

            if v2 and true then
                return false
            end

            v4 = v4 + 1
        end
    end

    if v1 then
        return v3
    end

    return true
end

function u0.RecursiveToString(a1, a2) -- Line: 223; upvalues: u0 (val)
    local v1 = a2 or ""

    if type(a1) ~= "table" then
        return (tostring(a1))
    end

    local v2 = ""

    if not u0.CheckListConsistency(a1) then
        v2 = v2 .. "-- WARNING: this table fails the list consistency test\n"
    end

    v2 = v2 .. "{\n"
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if type(i) == "string" then
            v2 = v2
                .. "  "
                    .. v1
                        .. (tostring(i))
                            .. " = " .. (u0.RecursiveToString(j, "  " .. v1)) .. ";\n"
        end

        if type(i) == "number" then
            v2 = v2 .. "  " .. v1 .. (u0.RecursiveToString(j, "  " .. v1)) .. ",\n"
        end
    end

    return v2 .. v1 .. "}"
end

function u0.Print(a1, a2) -- Line: 257; upvalues: makeValueString (val), printKeypair (val)
    local recurse
    local u2 = a2 or "  "

    if type(a1) ~= "table" then
        error("TableUtilities.Print must be passed a table", 2)
    end

    local u10 = {}

    function recurse(a1, a2, a3)
        -- Line: 267
        -- upvalues: u10 (val), u2 (ref), makeValueString (upval), printKeypair (upval), recurse (val)
        local v1, v2
        u10[a1] = true
        local v3 = string.rep(u2, a3)
        local v4 = string.rep(u2, a3 + 1)

        if not a2 then
            print(string.format("%s%s {", v3, makeValueString(a1)))
        else
            print(string.format("%s%s = %s {", v3, if type(a2) ~= "string" then string.format("[%s]", (tostring(a2))) else string.format("%s", a2), makeValueString(a1)))
        end

        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            if type(j) ~= "table" then
                v1 = if type(i) ~= "string" then
                    string.format("[%s]", (tostring(i)))
                else
                    string.format("%s", i)
                v2 = makeValueString(j)

                print(string.format("%s%s = %s,%s", v4, v1, v2, ""))
            elseif not u10[j] then
                recurse(j, i, a3 + 1)
            else
                printKeypair(i, j, v4, "Possible cycle")
            end
        end

        print(string.format("%s}%s", v3, if not (a3 > 0) then "" else ","))
    end

    recurse(a1, nil, 0)
end

function u0.FieldCount(a1) -- Line: 301
    local v1 = 0

    for i in a1 do
        v1 = v1 + 1
    end

    return v1
end

return u0