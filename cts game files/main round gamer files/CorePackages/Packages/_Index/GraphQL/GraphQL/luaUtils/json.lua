-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.json
-- Decompile time: 4.68 ms

local u0 = {}

local function kind_of(a1) -- Line: 5
    if type(a1) ~= "table" then
        return (type(a1))
    end

    local v1 = 1

    for k in pairs(a1) do
        if a1[v1] == nil then
            return "table"
        else
            v1 = v1 + 1
        end
    end

    if v1 == 1 then
        return "table"
    end

    return "array"
end

local function escape_str(a1) -- Line: 24; types: a1: string
    local v1
    local v2 = {"\\", "\"", "/", "b", "f", "n", "r", "t"}
    local v3 = a1

    for i, v in ipairs({"\\", "\"", "/", "\008", "\012", "\n", "\r", "\t"}) do
        v1 = "\\" .. v2[i]
        v3 = v3:gsub(v, v1)
    end

    return v3
end

function u0.stringify(a1, a2) -- Line: 33; upvalues: kind_of (val), u0 (val), escape_str (val); types: a2: boolean?
    local v1 = {}
    local v2 = kind_of(a1)

    if v2 == "array" then
        if a2 then
            error("Can't encode array as key.")
        end

        v1[#v1 + 1] = "["

        for i, i2 in ipairs(a1) do
            if i > 1 then
                v1[#v1 + 1] = ", "
            end

            v1[#v1 + 1] = (u0.stringify(i2))
        end

        v1[#v1 + 1] = "]"

        return table.concat(v1)
    end

    if v2 == "table" then
        if a2 then
            error("Can't encode table as key.")
        end

        v1[#v1 + 1] = "{"

        for k, v in pairs(a1) do
            if #v1 > 1 then
                v1[#v1 + 1] = ", "
            end

            v1[#v1 + 1] = (u0.stringify(k, true))
            v1[#v1 + 1] = ":"
            v1[#v1 + 1] = (u0.stringify(v))
        end

        v1[#v1 + 1] = "}"

        return table.concat(v1)
    end

    if v2 == "string" then
        return "\"" .. (escape_str(a1)) .. "\""
    end

    if v2 == "number" then
        if a2 then
            return "\"" .. (tostring(a1)) .. "\""
        end

        return (tostring(a1))
    end

    if v2 == "boolean" then
        return (tostring(a1))
    end

    if v2 == "nil" then
        return "null"
    end

    error("Unjsonifiable type: " .. v2 .. ".")

    return table.concat(v1)
end

return u0