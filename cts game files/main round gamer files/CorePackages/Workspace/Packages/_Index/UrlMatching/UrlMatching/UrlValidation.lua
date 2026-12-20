-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UrlMatching.UrlMatching.UrlValidation
-- Decompile time: 9.11 ms

local Parent = script.Parent.Parent
local Cryo = require(Parent.Cryo)
local Regex = require(script.Parent.Regex)
local RegExp = require(Parent.RegExp)
local StringUtilities = require(Parent.StringUtilities)
local StringSplit = StringUtilities.StringSplit
local StringTrim = StringUtilities.StringTrim
local ParseQuery = StringUtilities.ParseQuery
local FFlagAppChatEarlyTestingLinks = require(Parent.SharedFlags).FFlagAppChatEarlyTestingLinks

require(script.Parent.Types)

local function filterParams(a1, a2) -- Line: 21; upvalues: Cryo (val); types: a1: table, a2: boolean
    return Cryo.List.filter(
        a1,
        function(a1) -- Line: 22; upvalues: a2 (val)
            local v1 = true

            if a1.optional ~= a2 then
                v1 = not a2 and a1.optional == nil
            end

            return v1
        end
    )
end

local function requiredParams(a1) -- Line: 27; upvalues: filterParams (val); types: a1: table
    return filterParams(a1, false)
end

local function optionalParams(a1) -- Line: 31; upvalues: filterParams (val); types: a1: table
    return filterParams(a1, true)
end

local function mapValidToArgName(a1)
    -- Line: 35
    -- upvalues: Regex (val), FFlagAppChatEarlyTestingLinks (val), RegExp (val)
    -- types: a1: table
    return function(a1_2)
        -- Line: 36
        -- upvalues: Regex (upval), a1 (val), FFlagAppChatEarlyTestingLinks (upval), RegExp (upval)
        local v1 = Regex.matchWhole(Regex.oneOrMore(a1_2.pattern))
        local v2 = a1[a1_2.name]

        if FFlagAppChatEarlyTestingLinks and type(v2) ~= "string" then
            return nil
        end

        if v2 ~= nil and RegExp(v1):exec(v2) then
            return a1_2.name
        end

        return nil
    end
end

local function validateParams(a1, a2)
    -- Line: 50
    -- upvalues: Cryo (val), Regex (val), FFlagAppChatEarlyTestingLinks (val), RegExp (val)
    -- types: a1: table?, a2: table
    local u3 = a1

    if not u3 then
        u3 = {}
    end

    local filter = Cryo.List.filter
    local u9 = false
    local v1 = filter(
        a2,
        function(a1) -- Line: 22; upvalues: u9 (val)
            local v1 = true

            if a1.optional ~= u9 then
                v1 = not u9 and a1.optional == nil
            end

            return v1
        end
    )

    local function v2(a1)
        -- Line: 36
        -- upvalues: Regex (upval), u3 (val), FFlagAppChatEarlyTestingLinks (upval), RegExp (upval)
        local v1 = Regex.matchWhole(Regex.oneOrMore(a1.pattern))
        local v2 = u3[a1.name]

        if FFlagAppChatEarlyTestingLinks and type(v2) ~= "string" then
            return nil
        end

        if v2 ~= nil and RegExp(v1):exec(v2) then
            return a1.name
        end

        return nil
    end

    local v3 = Cryo.List.filterMap(v1, v2)

    if #v3 ~= #v1 then
        return false, {}
    end

    local filter_2 = Cryo.List.filter
    local u28 = true
    local u47 = Cryo.List.toSet(
        (Cryo.List.join(
            v3,
            (Cryo.List.filterMap(
                filter_2(
                    a2,
                    function(a1) -- Line: 22; upvalues: u28 (val)
                        local v1 = true

                        if a1.optional ~= u28 then
                            v1 = not u28 and a1.optional == nil
                        end

                        return v1
                    end
                ),
                v2
            ))
        ))
    )

    return true,
        (Cryo.Dictionary.filter(
            u3,
            function(a1, a2) -- Line: 65; upvalues: u47 (val)
                return u47[a2] ~= nil
            end
        ))
end

local function validatePathParams(a1, a2)
    -- Line: 71
    -- upvalues: Cryo (val), validateParams (val)
    -- types: a1: table, a2: table
    local v1 = #a1
    local filter = Cryo.List.filter
    local u7 = false

    if v1
        < #filter(
            a2,
            function(a1) -- Line: 22; upvalues: u7 (val)
                local v1 = true

                if a1.optional ~= u7 then
                    v1 = not u7

                    if v1 then
                        if a1.optional == nil then
                            v1 = true
                        else
                            v1 = false
                        end
                    end
                end

                return v1
            end
        ) then
        return false, {}
    end

    return validateParams(
        Cryo.Dictionary.map(
            a2,
            function(a1_2, a2) -- Line: 79; upvalues: a1 (val)
                return a1[a2], a1_2.name
            end
        ),
        a2
    )
end

local function validateUrlParams(a1, a2)
    -- Line: 85
    -- upvalues: StringTrim (val), StringSplit (val), ParseQuery (val), Cryo (val), validatePathParams (val)
    -- upvalues: validateParams (val)
    local v1 = if not a1.path then "" else StringTrim(a1.path, "/")
    local v2 = Cryo.Dictionary.map(
        ParseQuery(a1.query),
        function(a1) -- Line: 90
            if #a1 == 1 then
                return a1[1]
            end

            return a1
        end
    )
    local pathParams = a2.pathParams or {}
    local v3, v4 = validatePathParams(
        if v1 == "" then {} else StringSplit(v1, "/"),
        pathParams
    )

    if not v3 then
        return false, {}
    end

    local v5, v6 = validateParams(
        v2,
        a2.queryParams or {}
    )

    if not v5 then
        return false, {}
    end

    return true, Cryo.Dictionary.union(v4, v6)
end

return {
    validateUrlMatch = function(a1, a2) -- Line: 107; upvalues: RegExp (val), validateUrlParams (val)
        local v1, v2

        for i, j in a2 do
            v1 = RegExp(i, "i")

            if v1:test(a1.matchedPath) then
                v1, v2 = validateUrlParams(a1.url, j)

                if v1 then
                    return v1, j.paramCallback(v2)
                end
            end
        end

        return false, nil
    end,
    validateUrlParams = validateUrlParams,
}