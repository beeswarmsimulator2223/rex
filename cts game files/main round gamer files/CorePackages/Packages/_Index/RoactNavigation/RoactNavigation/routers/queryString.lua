-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.queryString
-- Decompile time: 15.18 ms

local keysSorter
local HttpService = game:GetService("HttpService")
local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local String = LuauPolyfill.String
local Number = LuauPolyfill.Number
local RegExp = require(Parent.RegExp)

local function TypeError(a1) -- Line: 28
    return a1
end

local function encodeURIComponent(a1) -- Line: 32; upvalues: HttpService (val)
    return HttpService:UrlEncode(a1)
end

local function strictUriEncode(a1) -- Line: 36; upvalues: HttpService (val); types: a1: string
    return (HttpService:UrlEncode(a1)):gsub(
        "[!'%(%)%*]",
        function(a1) -- Line: 37
            return ("%%%x"):format((a1:byte())):upper()
        end
    )
end

local decodeURIComponent = require(Parent_2.decodeURIComponent)
local splitOnFirst = require(Parent_2.splitOnFirst)
local encode = nil
local decode = nil
local u31 = {}

local function newNumber(a1) -- Line: 51
    return tonumber(a1) or (0 / 0)
end

local function encoderForArrayFormat(a1) -- Line: 55; upvalues: Array (val), encode (ref)
    local arrayFormat = a1.arrayFormat

    if arrayFormat == "index" then
        return function(a1_2) -- Line: 58; upvalues: a1 (val), Array (upval), encode (upval)
            return function(a1_3, a2) -- Line: 59; upvalues: a1 (upval), Array (upval), encode (upval), a1_2 (val)
                local v1 = #a1_3

                if a1.skipNull and a2 == nil then
                    return a1_3
                end

                if a2 == nil then
                    return Array.concat(
                        a1_3,
                        {
                            table.concat(
                                {encode(a1_2, a1), "[", v1, "]"},
                                ""
                            ),
                        }
                    )
                end

                return Array.concat(
                    a1_3,
                    {
                        table.concat(
                            {
                                encode(a1_2, a1),
                                "[",
                                encode(v1, a1),
                                "]=",
                                (encode(a2, a1)),
                            },
                            ""
                        ),
                    }
                )
            end
        end
    end

    if arrayFormat == "bracket" then
        return function(a1_2) -- Line: 88; upvalues: a1 (val), Array (upval), encode (upval)
            return function(a1_3, a2) -- Line: 89; upvalues: a1 (upval), Array (upval), encode (upval), a1_2 (val)
                if a1.skipNull and a2 == nil then
                    return a1_3
                end

                if a2 == nil then
                    return Array.concat(
                        a1_3,
                        {
                            table.concat(
                                {encode(a1_2, a1), "[]"},
                                ""
                            ),
                        }
                    )
                end

                return Array.concat(
                    a1_3,
                    {
                        table.concat(
                            {encode(a1_2, a1), "[]=", (encode(a2, a1))},
                            ""
                        ),
                    }
                )
            end
        end
    end

    if arrayFormat ~= "comma" and arrayFormat ~= "separator" then
        return function(a1_2) -- Line: 124; upvalues: a1 (val), Array (upval), encode (upval)
            return function(a1_3, a2) -- Line: 125; upvalues: a1 (upval), Array (upval), encode (upval), a1_2 (val)
                if a1.skipNull and a2 == nil then
                    return a1_3
                end

                if a2 == nil then
                    return Array.concat(
                        a1_3,
                        {encode(a1_2, a1)}
                    )
                end

                return Array.concat(
                    a1_3,
                    {
                        table.concat(
                            {encode(a1_2, a1), "=", (encode(a2, a1))},
                            ""
                        ),
                    }
                )
            end
        end
    end

    return function(a1_2) -- Line: 106; upvalues: encode (upval), a1 (val)
        return function(a1_3, a2) -- Line: 107; upvalues: encode (upval), a1_2 (val), a1 (upval)
            if a2 ~= nil and #a2 ~= 0 then
                if #a1_3 == 0 then
                    return {
                        table.concat(
                            {encode(a1_2, a1), "=", (encode(a1_2, a1))},
                            ""
                        ),
                    }
                end

                return {
                    table.concat(
                        {a1_3, encode(a1_2, a1)},
                        a1.arrayFormatSeparator
                    ),
                }
            end

            return a1_3
        end
    end
end

local function parserForArrayFormat(a1) -- Line: 142; upvalues: RegExp (val), Array (val), decode (ref)
    local u1 = nil
    local arrayFormat = a1.arrayFormat

    if arrayFormat == "index" then
        return function(a1, a2, a3) -- Line: 146; upvalues: u1 (ref), RegExp (upval)
            u1 = RegExp("\\[(\\d*)\\]$"):exec(a1)
            local v1 = a1:gsub("%[%d*%]$", "")

            if not u1 then
                a3[v1] = a2
                return
            end

            if a3[v1] == nil then
                a3[v1] = {}
            end

            a3[v1][u1[2]] = a2
        end
    end

    if arrayFormat == "bracket" then
        return function(a1, a2, a3) -- Line: 163; upvalues: u1 (ref), RegExp (upval), Array (upval)
            u1 = RegExp("(\\[\\])$"):exec(a1)
            local v1 = a1:gsub("%[%]$", "")

            if not u1 then
                a3[v1] = a2
                return
            end

            if a3[v1] == nil then
                a3[v1] = {a2}
                return
            end

            a3[v1] = (Array.concat(
                {},
                a3[v1],
                a2
            ))
        end
    end

    if arrayFormat ~= "comma" and arrayFormat ~= "separator" then
        return function(a1, a2, a3) -- Line: 196; upvalues: Array (upval)
            if a3[a1] == nil then
                a3[a1] = a2
                return
            end

            a3[a1] = (Array.concat(
                {},
                a3[a1],
                a2
            ))
        end
    end

    return function(a1_2, a2, a3) -- Line: 180; upvalues: a1 (val), Array (upval), decode (upval)
        local v1 = false

        if type(a2) == "string" then
            v1 = string.find(a2, a1.arrayFormatSeparator, 1, true) ~= nil
        end

        local v2 = nil

        if v1 then
            v2 = Array.map(
                a2:split(a1.arrayFormatSeparator),
                function(a1_2) -- Line: 185; upvalues: decode (upval), a1 (upval)
                    return decode(a1_2, a1)
                end
            )
        elseif a2 ~= nil then
            v2 = decode(a2, a1)
        end

        a3[a1_2] = v2
    end
end

local function validateArrayFormatSeparator(a1) -- Line: 207
    if type(a1) ~= "string" or #a1 ~= 1 then
        error("arrayFormatSeparator must be single character string")
    end
end

function encode(a1, a2) -- Line: 213; upvalues: strictUriEncode (val), encodeURIComponent (val)
    if not a2.encode then
        return a1
    end

    if a2.strict then
        return strictUriEncode(a1)
    end

    return encodeURIComponent(a1)
end

function decode(a1, a2) -- Line: 225; upvalues: decodeURIComponent (val)
    if a2.decode then
        return decodeURIComponent(a1)
    end

    return a1
end

function keysSorter(a1) -- Line: 233; upvalues: Array (val), keysSorter (val), Object (val)
    if Array.isArray(a1) then
        return Array.sort(a1)
    end

    if type(a1) == "table" then
        return Array.map(
            Array.sort(
                keysSorter(Object.keys(a1)),
                function(a1, a2) -- Line: 239
                    return (tonumber(a1) or (0 / 0)) - (tonumber(a2) or (0 / 0))
                end
            ),
            function(a1_2) -- Line: 242; upvalues: a1 (val)
                return a1[a1_2]
            end
        )
    end

    return a1
end

local function removeHash(a1) -- Line: 251
    local v1 = a1:find("#")

    if v1 ~= nil then
        a1 = a1:sub(1, v1 - 1)
    end

    return a1
end

local function getHash(a1) -- Line: 260
    local v1 = ""
    local v2 = a1:find("#")

    if v2 ~= nil then
        v1 = a1:sub(v2)
    end

    return v1
end

local function parseValue(a1, a2) -- Line: 280; upvalues: Number (val), String (val)
    if a2.parseNumbers
        and not Number.isNaN(tonumber(a1) or (0 / 0))
        and type(a1) == "string"
        and String.trim(a1) ~= "" then
        return tonumber(a1) or (0 / 0)
    end

    return if not a2.parseBooleans then
        a1
    else
        if a1 == nil then
            a1
        else
            if string.lower(a1) == "true" then
                string.lower(a1) == "true"
            else
                if string.lower(a1) ~= "false" then a1 else string.lower(a1) == "true"
end

local function parse(a1, a2)
    -- Line: 299
    -- upvalues: Object (val), parserForArrayFormat (val), String (val), splitOnFirst (val), decode (ref)
    -- upvalues: parseValue (val), Array (val), Boolean (val), keysSorter (val)
    local v1, v2, v3
    local v4 = Object.assign(
        {
            decode = true,
            sort = true,
            arrayFormat = "none",
            arrayFormatSeparator = ",",
            parseNumbers = false,
            parseBooleans = false,
        },
        a2
    )
    local arrayFormatSeparator = v4.arrayFormatSeparator

    if type(arrayFormatSeparator) ~= "string" or #arrayFormatSeparator ~= 1 then
        error("arrayFormatSeparator must be single character string")
    end

    local v5 = parserForArrayFormat(v4)
    local u151 = {}

    if type(a1) ~= "string" then
        return u151
    end

    local v6 = string.gsub(String.trim(a1), "^[%?#&]", "")

    if v6 == "" then
        return u151
    end

    for i, j in v6:split("&") do
        v3 = splitOnFirst(if not v4.decode then j else string.gsub(j, "%+", " "), "=")
        v1 = v3[1]
        v2 = v3[2]

        if v2 ~= nil and v4.arrayFormat ~= "comma" then
            v2 = decode(v2, v4)
        end

        v5(decode(v1, v4), v2, u151)
    end

    local v7 = nil
    local v8 = nil

    for k in u151, v7, v8 do
        v3 = u151[k]

        if type(v3) ~= "table" then
            u151[k] = (parseValue(v3, v4))
        else
            for n in v3 do
                v3[n] = (parseValue(v3[n], v4))
            end
        end
    end

    if v4.sort == false then
        return u151
    end

    return Array.reduce(
        if v4.sort ~= true then Array.sort(Object.keys(u151), v4.sort) else Array.sort(Object.keys(u151)),
        function(a1, a2) -- Line: 363; upvalues: u151 (val), Boolean (upval), Array (upval), keysSorter (upval)
            local v1 = u151[a2]

            if Boolean.toJSBoolean(v1)
                and type(v1) == "table"
                and not Array.isArray(v1) then
                a1[a2] = (keysSorter(v1))
                return a1
            end

            a1[a2] = v1

            return a1
        end,
        {}
    )
end

function u31.extract(a1) -- Line: 270
    local v1 = a1:find("#")

    if v1 ~= nil then
        a1 = a1:sub(1, v1 - 1)
    end

    v1 = a1:find("?", 1, true)

    if v1 == nil then
        return ""
    end

    return a1:sub(v1 + 1)
end

u31.parse = parse

function u31.stringify(a1, a2)
    -- Line: 380
    -- upvalues: Object (val), encoderForArrayFormat (val), Array (val), encode (ref)
    if not a1 then
        return ""
    end

    local u8 = Object.assign(
        {encode = true, strict = true, arrayFormat = "none", arrayFormatSeparator = ","},
        a2
    )
    local arrayFormatSeparator = u8.arrayFormatSeparator

    if type(arrayFormatSeparator) ~= "string" or #arrayFormatSeparator ~= 1 then
        error("arrayFormatSeparator must be single character string")
    end

    local u21 = encoderForArrayFormat(u8)
    local v1 = Object.keys((table.clone(a1)))

    if u8.sort ~= false then
        Array.sort(v1, u8.sort)
    end

    return (table.concat(
        Array.filter(
            Array.map(
                v1,
                function(a1_2) -- Line: 414; upvalues: a1 (val), encode (upval), u8 (ref), Array (upval), u21 (val)
                    local v1 = a1[a1_2]

                    if v1 == nil then
                        return encode(a1_2, u8)
                    end

                    if Array.isArray(v1) then
                        return table.concat(
                            Array.reduce(
                                v1,
                                u21(a1_2),
                                {}
                            ),
                            "&"
                        )
                    end

                    return (encode(a1_2, u8)) + "=" + encode(v1, u8)
                end
            ),
            function(a1) -- Line: 430
                return 0 < a1.length
            end
        ),
        "&"
    ))
end

function u31.parseUrl(a1, a2) -- Line: 438; upvalues: parse (val)
    local v1 = {}
    local v2 = a1
    local v3 = v2:find("#")

    if v3 ~= nil then
        v2 = v2:sub(1, v3 - 1)
    end

    v1.url = v2:split("?")[1] or ""
    v2 = a1
    v3 = v2:find("#")

    if v3 ~= nil then
        v2 = v2:sub(1, v3 - 1)
    end

    v3 = v2:find("?", 1, true)
    v1.query = parse(if v3 ~= nil then v2:sub(v3 + 1) else "", a2)

    return v1
end

function u31.stringifyUrl(a1, a2) -- Line: 445; upvalues: u31 (val), Object (val)
    local url = a1.url
    local v1 = url:find("#")

    if v1 ~= nil then
        url = url:sub(1, v1 - 1)
    end

    local v2 = url:split("?")[1] or ""
    local v3 = u31.parse((u31.extract(a1.url)))
    local url_2 = a1.url
    v1 = ""
    local v4 = url_2:find("#")

    if v4 ~= nil then
        v1 = url_2:sub(v4)
    end

    v4 = u31.stringify(Object.assign(v3, a1.query), a2)

    if v4 then
        v4 = ("?%s"):format(v4)
    end

    return ("%s%s%s"):format(v2, v4, v1)
end

return u31