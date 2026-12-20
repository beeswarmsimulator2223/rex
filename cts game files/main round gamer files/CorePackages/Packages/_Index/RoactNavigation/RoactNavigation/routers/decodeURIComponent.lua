-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.decodeURIComponent
-- Decompile time: 6.17 ms

local decodeComponents
local Parent = script.Parent.Parent.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local RegExp = require(Parent.RegExp)

local function stringMatch(a1, a2) -- Line: 11
    local v1
    local v2 = a2:exec(a1)
    local v3 = {}

    while v2 do
        v1 = v2[1]
        table.insert(v3, v1)

        v2 = a2:exec((v2.input:sub(v2.index + (v1:len()))))
    end

    return v3
end

local function TypeError(a1) -- Line: 25
    return a1
end

local u16 = RegExp("(%[a-fA-F0-9]{2})+", "i")

local function decodeURIComponent(a1) -- Line: 33; upvalues: u16 (val)
    local v1 = u16:exec(a1)
    local v2 = a1

    if v1 then
        local v3
        local v4 = {}

        for i in v1[1]:gmatch("%%(%x%x)") do
            v3 = tonumber(i, 16)

            if v3 >= 128 then
                error("malformed URI sequence")
            end

            table.insert(v4, v3)
        end

        v2 = utf8.char(unpack(v4))
    end

    return v2
end

local u21 = RegExp("%[a-fA-F0-9]{2}", "i")
local u25 = RegExp("(%[a-fA-F0-9]{2})+", "i")

function decodeComponents(a1, a2) -- Line: 61; upvalues: decodeURIComponent (val), Array (val), decodeComponents (val)
    local success, err = pcall(decodeURIComponent, (table.concat(a1, "")))

    if success then
        return err
    end

    if #a1 == 1 then
        return a1
    end

    local v1 = a2 or 1

    return Array.concat(decodeComponents((Array.slice(a1, 1, v1 + 1))), decodeComponents((Array.slice(a1, v1 + 1))))
end

local function decode(a1)
    -- Line: 83
    -- upvalues: decodeURIComponent (val), stringMatch (val), u21 (val), decodeComponents (val)
    local success, err = pcall(decodeURIComponent, a1)

    if success then
        return err
    end

    local v1 = stringMatch(a1, u21)
    local v2 = 2

    while v1[v2] do
        v1 = stringMatch(table.concat(decodeComponents(v1, v2), ""), u21)
        v2 = v2 + 1
    end

    return a1
end

local function escapePercent(a1) -- Line: 107
    return (a1:gsub("%%", "%%%%"))
end

local function customDecodeURIComponent(a1) -- Line: 112; upvalues: u25 (val), decodeURIComponent (val), decode (val)
    local result, success
    local v1 = utf8.char(65533)
    local u55 = {}
    u55["%FE%FF"] = v1 .. v1
    u55["%FF%FE"] = v1 .. v1
    local u57 = {"%FE%FF", "%FF%FE"}
    local v2 = u25:exec(a1)
    local v3 = a1

    while v2 do
        local u20 = v2[1]
        success, result = xpcall(
            decodeURIComponent,
            function(a1) -- Line: 130; upvalues: decode (upval), u20 (val), u55 (val), u57 (val)
                local v1 = decode(u20)

                if v1 ~= u20 then
                    if u55[u20] == nil then
                        table.insert(u57, u20)
                    end

                    u55[u20] = v1
                end
            end,
            u20
        )

        if success then
            if u55[u20] == nil then
                table.insert(u57, u20)
            end

            u55[u20] = result
        end

        v2 = u25:exec((v2.input:sub(v2.index + (u20:len()))))
    end

    u55["%C2"] = v1
    table.insert(u57, "%C2")

    for i, j in u57 do
        v3 = string.gsub(v3, j:gsub("%%", "%%%%"), (u55[j]:gsub("%%", "%%%%")))
    end

    return v3
end

return function(a1) -- Line: 172; upvalues: customDecodeURIComponent (val)
    if type(a1) ~= "string" then
        error("Expected `encodedURI` to be of type `string`, got `" .. (typeof(a1)) .. "`")
    end

    return (customDecodeURIComponent((a1:gsub("%+", " "))))
end