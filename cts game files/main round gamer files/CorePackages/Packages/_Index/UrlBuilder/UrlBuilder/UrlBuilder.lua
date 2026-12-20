-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlBuilder
-- Decompile time: 16.03 ms

local Parent = script.Parent.Parent
local Cryo = require(Parent.Cryo)
local StringUtilities = require(Parent.StringUtilities)
local StringTrim = StringUtilities.StringTrim
local StringSplit = StringUtilities.StringSplit
local encodeURIComponent = require(script.Parent.encodeURIComponent)
local UrlBase = require(script.Parent.UrlBase)
local GameUrlPatterns = require(script.Parent.UrlPatterns.GameUrlPatterns)
local UserUrlPatterns = require(script.Parent.UrlPatterns.UserUrlPatterns)
local StaticUrlPatterns = require(script.Parent.UrlPatterns.StaticUrlPatterns)
local CatalogUrlPatterns = require(script.Parent.UrlPatterns.CatalogUrlPatterns)
local EconomyUrlPatterns = require(script.Parent.UrlPatterns.EconomyUrlPatterns)
local ShareLinksUrlPatterns = require(script.Parent.UrlPatterns.ShareLinksUrlPatterns)
local UserModerationPatterns = require(script.Parent.UrlPatterns.UserModerationPatterns)
local AccountInformationPatterns = require(script.Parent.UrlPatterns.AccountInformationPatterns)
local VirtualEventsUrlPatterns = require(script.Parent.UrlPatterns.VirtualEventsUrlPatterns)
local PlatformAuthPatterns = require(script.Parent.UrlPatterns.PlatformAuthPatterns)
local u81 = {}

local function splitAndTrim(a1, a2, a3) -- Line: 28; upvalues: StringSplit (val), Cryo (val), StringTrim (val)
    return (Cryo.List.filter(
        Cryo.List.map(
            StringSplit(a1, a2, a3),
            function(a1) -- Line: 30; upvalues: StringTrim (upval)
                return StringTrim(a1)
            end
        ),
        function(a1) -- Line: 33
            return #a1 > 0
        end
    ))
end

local function validateValueType(a1) -- Line: 44
    local v1
    local v2 = type(a1)

    if v2 == "string" or v2 == "number" then
        return true
    end

    if v2 ~= "table" then
        return false
    end

    for i, v in ipairs(a1) do
        v1 = type(v)

        if v1 ~= "string" and v1 ~= "number" then
            return false
        end
    end

    return true
end

local function assertPlaceholder(a1) -- Line: 64
    if string.sub(a1, 1, 1) == "{" then
        assert(string.sub(a1, -1, -1) == "}", "invalid pattern: placeholder items should end with `}`")
    end
end

local function assertElementIsValid(a1, a2) -- Line: 71; upvalues: validateValueType (val)
    assert(type(a1) == "table", "invalid pattern: elements should all be tables")

    if a2 then
        assert(type(a1.name) == "string", "invalid pattern: element name should be a string")
        assert(#a1.name > 0, "invalid pattern: element name should not be empty")
    end

    local v1 = true

    if type(a1.value) ~= "string" then
        v1 = type(a1.value) == "number"
    end

    assert(v1, "invalid pattern: element value should be a string or number")

    if type(a1.value) == "string" then
        local value_4 = a1.value

        if string.sub(value_4, 1, 1) == "{" then
            assert(string.sub(value_4, -1, -1) == "}", "invalid pattern: placeholder items should end with `}`")
        end
    end

    if a1.optional ~= nil then
        assert(type(a1.optional) == "boolean", "invalid pattern: element optional should be a boolean")
    end

    if a1.default ~= nil then
        assert(validateValueType(a1.default), "invalid pattern: element default should be a string, number, or a table of strings and numbers only")
    end

    if a1.collect ~= nil then
        v1 = true

        if a1.collect ~= "multi" then
            v1 = a1.collect == "csv"
        end

        assert(v1, "invalid pattern: element optional should be one of `multi`, `csv`")
    end
end

local function assertPatternIsValid(a1) -- Line: 102; upvalues: assertElementIsValid (val)
    assert(type(a1.base) == "string", "invalid pattern: base should be a string")
    assert(#a1.base > 0, "invalid pattern: base should not be empty")
    assert(type(a1.path) == "table", "invalid pattern: path should be a table")

    for i, v in ipairs(a1.path) do
        assertElementIsValid(v, false)
    end

    if a1.query ~= nil then
        assert(type(a1.query) == "table", "invalid pattern: query should be a table")
    end

    if type(a1.query) == "table" then
        for i2, i3 in ipairs(a1.query) do
            assertElementIsValid(i3, true)
        end
    end

    if a1.hash ~= nil then
        assert(type(a1.hash) == "table", "invalid pattern: hash should be a table")
    end
end

local function buildElementsFromString(a1, a2)
    -- Line: 127
    -- upvalues: splitAndTrim (val), Cryo (val), StringTrim (val), StringSplit (val)
    return (Cryo.List.map(
        splitAndTrim(a1, if not a2 then "/" else "&"),
        function(a1) -- Line: 130; upvalues: StringTrim (upval), a2 (val), StringSplit (upval)
            local v1
            local v2 = nil
            local v3 = StringTrim(a1)
            local v4 = nil
            local v5 = nil
            local v6 = nil

            if a2 then
                v1 = StringSplit(v3, "=", 2)
                v2 = StringTrim(v1[1])
                v3 = v1[2]

                if string.sub(v2, 1, 1) == "{" then
                    v2 = StringTrim(v2, "{}")
                    v2 = StringSplit(v2, "|", 2)[1]

                    if v3 == nil then
                        v3 = v1[1]
                    end

                    v2 = StringTrim(v2)
                end

                v6 = "multi"
            end

            if v3 ~= nil and string.find(v3, "^{.*}$") then
                v3 = StringTrim(v3, "{}")
                v1 = StringSplit(v3, "|", 2)
                v3 = StringTrim(v1[1])

                if #v1 > 1 then
                    v4 = true

                    if #v1[2] > 1 then
                        v5 = v1[2]
                    end
                end

                v3 = "{" .. v3 .. "}"
            end

            return {
                name = v2,
                value = v3,
                optional = v4,
                default = v5,
                collect = v6,
            }
        end
    ))
end

local function buildQueryStringFromTable(a1) -- Line: 173
    local v1 = {}

    for k, v in pairs(a1) do
        table.insert(v1, k .. "=" .. v)
    end

    return table.concat(v1, "&")
end

local function simplifyPattern(a1)
    -- Line: 182
    -- upvalues: UrlBase (val), splitAndTrim (val), Cryo (val), StringTrim (val), StringSplit (val)
    -- upvalues: buildQueryStringFromTable (val)
    local base = a1.base
    local path = a1.path
    local query = a1.query
    local hash = a1.hash

    if base ~= nil and UrlBase[string.upper(base)] ~= nil then
        base = UrlBase[string.upper(base)]
    end

    if type(path) == "string" then
        local v1 = splitAndTrim(path, "/")
        local map = Cryo.List.map
        local u28 = false
        path = map(
            v1,
            function(a1) -- Line: 130; upvalues: StringTrim (upval), u28 (val), StringSplit (upval)
                local v1
                local v2 = nil
                local v3 = StringTrim(a1)
                local v4 = nil
                local v5 = nil
                local v6 = nil

                if u28 then
                    v1 = StringSplit(v3, "=", 2)
                    v2 = StringTrim(v1[1])
                    v3 = v1[2]

                    if string.sub(v2, 1, 1) == "{" then
                        v2 = StringTrim(v2, "{}")
                        v2 = StringSplit(v2, "|", 2)[1]

                        if v3 == nil then
                            v3 = v1[1]
                        end

                        v2 = StringTrim(v2)
                    end

                    v6 = "multi"
                end

                if v3 ~= nil and string.find(v3, "^{.*}$") then
                    v3 = StringTrim(v3, "{}")
                    v1 = StringSplit(v3, "|", 2)
                    v3 = StringTrim(v1[1])

                    if #v1 > 1 then
                        v4 = true

                        if #v1[2] > 1 then
                            v5 = v1[2]
                        end
                    end

                    v3 = "{" .. v3 .. "}"
                end

                return {
                    name = v2,
                    value = v3,
                    optional = v4,
                    default = v5,
                    collect = v6,
                }
            end
        )
    end

    if type(query) == "table" and query[1] == nil then
        query = buildQueryStringFromTable(query)
    end

    if type(query) == "string" then
        local v2 = splitAndTrim(query, "&")
        local map_2 = Cryo.List.map
        local u55 = true
        query = map_2(
            v2,
            function(a1) -- Line: 130; upvalues: StringTrim (upval), u55 (val), StringSplit (upval)
                local v1
                local v2 = nil
                local v3 = StringTrim(a1)
                local v4 = nil
                local v5 = nil
                local v6 = nil

                if u55 then
                    v1 = StringSplit(v3, "=", 2)
                    v2 = StringTrim(v1[1])
                    v3 = v1[2]

                    if string.sub(v2, 1, 1) == "{" then
                        v2 = StringTrim(v2, "{}")
                        v2 = StringSplit(v2, "|", 2)[1]

                        if v3 == nil then
                            v3 = v1[1]
                        end

                        v2 = StringTrim(v2)
                    end

                    v6 = "multi"
                end

                if v3 ~= nil and string.find(v3, "^{.*}$") then
                    v3 = StringTrim(v3, "{}")
                    v1 = StringSplit(v3, "|", 2)
                    v3 = StringTrim(v1[1])

                    if #v1 > 1 then
                        v4 = true

                        if #v1[2] > 1 then
                            v5 = v1[2]
                        end
                    end

                    v3 = "{" .. v3 .. "}"
                end

                return {
                    name = v2,
                    value = v3,
                    optional = v4,
                    default = v5,
                    collect = v6,
                }
            end
        )
    end

    if type(hash) == "string" then
        local v3 = splitAndTrim(hash, "/")
        local map_3 = Cryo.List.map
        local u75 = false
        hash = map_3(
            v3,
            function(a1) -- Line: 130; upvalues: StringTrim (upval), u75 (val), StringSplit (upval)
                local v1
                local v2 = nil
                local v3 = StringTrim(a1)
                local v4 = nil
                local v5 = nil
                local v6 = nil

                if u75 then
                    v1 = StringSplit(v3, "=", 2)
                    v2 = StringTrim(v1[1])
                    v3 = v1[2]

                    if string.sub(v2, 1, 1) == "{" then
                        v2 = StringTrim(v2, "{}")
                        v2 = StringSplit(v2, "|", 2)[1]

                        if v3 == nil then
                            v3 = v1[1]
                        end

                        v2 = StringTrim(v2)
                    end

                    v6 = "multi"
                end

                if v3 ~= nil and string.find(v3, "^{.*}$") then
                    v3 = StringTrim(v3, "{}")
                    v1 = StringSplit(v3, "|", 2)
                    v3 = StringTrim(v1[1])

                    if #v1 > 1 then
                        v4 = true

                        if #v1[2] > 1 then
                            v5 = v1[2]
                        end
                    end

                    v3 = "{" .. v3 .. "}"
                end

                return {
                    name = v2,
                    value = v3,
                    optional = v4,
                    default = v5,
                    collect = v6,
                }
            end
        )
    end

    return {base = base, path = path, query = query, hash = hash}
end

local function concatValues(a1, a2) -- Line: 214; upvalues: Cryo (val), splitAndTrim (val)
    return table.concat(
        Cryo.List.filter(
            a1,
            function(a1) -- Line: 216; upvalues: a2 (val), splitAndTrim (upval)
                if a2 then
                    return #splitAndTrim(a1, "=") > 1
                end

                return #a1 > 0
            end
        ),
        if not a2 then "/" else "&"
    )
end

local function resolveElement(a1, a2, a3)
    -- Line: 227
    -- upvalues: validateValueType (val), Cryo (val), encodeURIComponent (val), concatValues (val)
    local default

    if a2 == nil then
        a2 = {}
    end

    if type(a1.value) ~= "string" or string.sub(a1.value, 1, 1) ~= "{" then
        default = a1.value
    else
        default = a2[string.sub(a1.value, 2, -2)]

        if default == nil then
            default = a1.default
        end

        if not a1.optional then
            local v1 = "UrlBuilder: missing parameter: `" .. a1.value .. "`"
            assert(default ~= nil, v1)
        end

        if default == nil then
            default = {}
        end

        assert(validateValueType(default), "UrlBuilder: invalid parameter: `" .. a1.value .. "`, should be a string, number, or a table of strings and numbers only")
    end

    if type(default) ~= "table" then
        default = {default}
    end

    local v2 = Cryo.List.map(
        default,
        function(a1) -- Line: 257; upvalues: encodeURIComponent (upval)
            return encodeURIComponent((tostring(a1)))
        end
    )

    if a3 then
        if a1.collect == "csv" then
            v2 = {table.concat(v2, "%2C")}
        end

        v2 = Cryo.List.map(
            v2,
            function(a1_2) -- Line: 265; upvalues: encodeURIComponent (upval), a1 (val)
                return (encodeURIComponent(a1.name)) .. "=" .. a1_2
            end
        )
    end

    return concatValues(v2, a3)
end

local function resolveElementList(a1, a2, a3)
    -- Line: 272
    -- upvalues: Cryo (val), resolveElement (val), concatValues (val)
    return concatValues(
        Cryo.List.map(
            a1 or {},
            function(a1) -- Line: 273; upvalues: resolveElement (upval), a2 (val), a3 (val)
                return resolveElement(a1, a2, a3)
            end
        ),
        a3
    )
end

function u81.new(a1)
    -- Line: 308
    -- upvalues: simplifyPattern (val), assertPatternIsValid (val), StringTrim (val), resolveElementList (val)
    local u4 = simplifyPattern(a1)
    assertPatternIsValid(u4)

    return function(a1, a2) -- Line: 311; upvalues: StringTrim (upval), u4 (ref), resolveElementList (upval)
        local v1 = StringTrim(
            u4.base,
            "/",
            {right = true}
        )
        local v2 = resolveElementList(u4.path, a1, false)

        if #v2 > 0 then
            v1 = v1 .. "/" .. v2
        end

        if string.match(v1, "[^/]/[^/]") == nil then
            v1 = v1 .. "/"
        end

        local v3 = resolveElementList(u4.query, a1, true)

        if #v3 > 0 then
            v1 = v1 .. "?" .. v3
        end

        local v4 = resolveElementList(u4.hash, a1, false)

        if #v4 > 0 then
            v1 = v1 .. "#" .. v4
        end

        if not a2 then
            return v1
        end

        if v1 ~= a2 then
            warn("UrlBuilder: unexpected output for pattern:")
            warn("UrlBuilder: expected `" .. a2 .. "`")
            warn("UrlBuilder: actual `" .. v1 .. "`")
        end

        return a2
    end
end

function u81.fromString(a1) -- Line: 347; upvalues: StringSplit (val), u81 (val), StringTrim (val)
    local v1 = StringSplit(a1, ":", 2)

    if #v1 < 2 then
        v1 = {"", v1[1]}
    end

    local v2 = v1[1]
    v1 = StringSplit(v1[2], "%#", 2)
    local v3 = v1[2] or ""
    v1 = StringSplit(v1[1], "%?", 2)
    local v4 = v1[1] or ""
    local v5 = v1[2] or ""

    if string.sub(v4, 1, 2) == "//" then
        v1 = StringSplit(string.sub(v4, 3), "/", 2)
        v2 = v2 .. "://" .. v1[1]
        v4 = v1[2] or "/"
    end

    return u81.new({
        base = StringTrim(v2),
        path = StringTrim(v4),
        query = StringTrim(v5),
        hash = StringTrim(v3),
    })
end

function u81.addQueryString(a1, a2) -- Line: 376; upvalues: StringTrim (val), Cryo (val), u81 (val)
    local v1 = StringTrim(a1)
    local v2 = string.find(v1, "%?")

    if v2 == nil then
        v1 = v1 .. "?"
    elseif v2 < #v1 then
        v1 = v1 .. "&"
    end

    v1 = v1
        .. (table.concat(
            Cryo.List.map(
                Cryo.Dictionary.keys(a2),
                function(a1) -- Line: 385
                    return "{" .. a1 .. "}"
                end
            ),
            "&"
        ))

    return u81.fromString(v1)(a2)
end

u81.game = GameUrlPatterns(u81)
u81.user = UserUrlPatterns(u81)
u81.catalog = CatalogUrlPatterns(u81)
u81.static = StaticUrlPatterns(u81)
u81.usermoderation = UserModerationPatterns(u81)
u81.accountinformation = AccountInformationPatterns(u81)
u81.sharelinks = ShareLinksUrlPatterns(u81)
u81.economy = EconomyUrlPatterns(u81)
u81.virtualevents = VirtualEventsUrlPatterns(u81)
u81.PlatformAuth = PlatformAuthPatterns(u81)

return u81