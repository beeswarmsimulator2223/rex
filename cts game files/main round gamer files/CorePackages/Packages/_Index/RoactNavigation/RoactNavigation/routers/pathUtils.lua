-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.pathUtils
-- Decompile time: 9.94 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local String = LuauPolyfill.String
local RegExp = require(Parent_2.RegExp)
local invariant = require(Parent.utils.invariant)
local NavigationActions = require(Parent.NavigationActions)
local pathToRegexp_2 = require(Parent_3.pathToRegexp)
local compile = pathToRegexp_2.compile
local pathToRegexp = pathToRegexp_2.pathToRegexp
local queryString = require(Parent_3.queryString)
local u33 = require(Parent_3:FindFirstChild("ChildIsScreenRouterSymbol.roblox"))
local u39 = require(Parent_3:FindFirstChild("NullPathSymbol.roblox"))
local decodeURIComponent = require(Parent_3.decodeURIComponent)
local u43 = {}

function u43.getParamsFromPath(a1, a2, a3) -- Line: 27; upvalues: Array (val), decodeURIComponent (val)
    return (Array.reduce(
        Array.slice(a2, 2),
        function(a1, a2, a3_2) -- Line: 31; upvalues: a3 (val), decodeURIComponent (upval)
            local v1 = a3[a3_2]

            if v1 and v1.pattern ~= ".*" then
                local name = v1.name
                local v2 = nil

                if a2 then
                    local success, err = pcall(decodeURIComponent, a2)

                    if success then
                        v2 = err
                    end
                end

                a1[name] = v2 or a2

                return a1
            end

            return a1
        end,
        table.clone(a1)
    ))
end

local function getRestOfPath(a1, a2) -- Line: 59; upvalues: Array (val)
    return a1[Array.findIndex(
        a2,
        function(a1) -- Line: 62
            return a1.pattern == ".*"
        end
    ) + 1]
end

local function determineDelimiter(a1, a2) -- Line: 69; upvalues: Array (val), String (val)
    if not Array.isArray(a2) then
        return a2
    end

    if #a2 == 1 then
        return a2[1]
    end

    for i, j in a2 do
        if String.startsWith(a1, j) then
            return j
        end
    end

    return nil
end

function u43.urlToPathAndParams(a1, a2)
    -- Line: 85
    -- upvalues: RegExp (val), queryString (val), determineDelimiter (val)
    local v1 = RegExp("^(.*)\\?(.*)$"):exec(a1)
    local v2 = if not v1 then a1 else v1[2]
    local v3 = queryString.parse(
        if not v1 then {} else v1[3]
    )
    local v4 = determineDelimiter(v2, a2)

    if v4 == nil or v4 == "" then
        v4 = "://"
    end

    local v5 = string.split(v2, v4)[2]

    if v5 == nil then
        v5 = v2
    end

    if v5 == "/" then
        v5 = ""
    end

    if string.sub(v5, -1, -1) == "/" then
        v5 = string.sub(v5, 1, -2)
    end

    return {path = v5, params = v3}
end

function u43.createPathParser(a1, a2, a3)
    -- Line: 112
    -- upvalues: u39 (val), invariant (val), pathToRegexp (val), compile (val), Object (val), Array (val)
    -- upvalues: NavigationActions (val), u43 (val), u33 (val)
    local path, v1, v2, v3, v4, v5, v6
    local paths = a3.paths or {}
    local disableRouteNamePaths = a3.disableRouteNamePaths
    local u119 = {}
    local v7 = nil
    local v8 = nil
    local v9 = a2

    for i in a1, v7, v8 do
        path = nil

        if paths[i] ~= nil then
            path = paths[i]
        elseif type(v9[i]) == "table" then
            path = v9[i].path
        end

        if path == nil then
            path = if not disableRouteNamePaths then i else u39
        end

        v2 = true

        if path ~= u39 then
            v2 = type(path) == "string"
        end

        invariant(v2, "Route path for %s must be specified as a string, or RoactNavigation.NoPath.", i)

        v1 = path ~= u39
        v2 = {}
        v3 = nil

        if v1 then
            v3 = pathToRegexp(path, v2)
        end

        v4 = {}
        v5 = true

        if path ~= "" then
            v5 = not v1
        end

        v6 = {
            exactRe = v3,
            exactReKeys = v2,
            extendedPathRe = pathToRegexp(if not v5 then ("%s/(.*)"):format(path) else "(.*)", v4),
            extendedPathReKeys = v4,
            isWildcard = v5,
        }
        v6.toPath = not (path ~= u39)
            and function() -- Line: 172
                return ""
            end
            or compile(path)
        u119[i] = v6
    end

    local u24 = Object.entries(u119)

    return {
        getActionForPathAndParams = function(a1_2, a2)
            -- Line: 180
            -- upvalues: u24 (ref), a1 (val), Array (upval), NavigationActions (upval), u43 (upval)
            local exactRe, exactReKeys, extendedPathRe, extendedPathReKeys, extendedPathReKeys_2, extendedPathRe_2,
                v1, v2, v3, v4, v5, v6, v7, v8

            if a1_2 == nil then
                a1_2 = ""
            end

            local v9 = if a2 ~= nil then a2 else {}
            local v10 = nil
            local v11 = nil

            for i, j in u24, v10, v11 do
                v7 = j[1]
                v8 = j[2]
                exactRe = v8.exactRe
                exactReKeys = v8.exactReKeys
                extendedPathRe_2 = v8.extendedPathRe
                extendedPathReKeys_2 = v8.extendedPathReKeys
                v3 = a1[v7]
                v4 = exactRe and exactRe:exec(a1_2)

                if v4 and v4.n ~= 0 then
                    v5 = extendedPathRe_2 and extendedPathRe_2:exec(a1_2)
                    v6 = nil

                    if v5 and v3 then
                        v6 = v3.getActionForPathAndParams(
                            v5[Array.findIndex(
                                extendedPathReKeys_2,
                                function(a1) -- Line: 62
                                    return a1.pattern == ".*"
                                end
                            ) + 1],
                            v9
                        )
                    end

                    return NavigationActions.navigate({
                        routeName = v7,
                        params = u43.getParamsFromPath(v9, v4, exactReKeys),
                        action = v6,
                    })
                end
            end

            v10 = nil
            v11 = nil

            for k, n in u24, v10, v11 do
                v7 = n[1]
                v8 = n[2]
                extendedPathRe = v8.extendedPathRe
                extendedPathReKeys = v8.extendedPathReKeys
                v1 = a1[v7]
                v2 = extendedPathRe and extendedPathRe:exec(a1_2)

                if v2 and v2.n ~= 0 then
                    v3 = v2[Array.findIndex(
                        extendedPathReKeys,
                        function(a1) -- Line: 62
                            return a1.pattern == ".*"
                        end
                    ) + 1]
                    v4 = nil

                    if v1 then
                        v4 = v1.getActionForPathAndParams(v3, v9)
                    end

                    if v4 then
                        return NavigationActions.navigate({
                            routeName = v7,
                            params = u43.getParamsFromPath(v9, v2, extendedPathReKeys),
                            action = v4,
                        })
                    end
                end
            end

            return nil
        end,
        getPathAndParamsForRoute = function(a1_2) -- Line: 247; upvalues: a1 (val), u119 (val), Array (upval), Object (upval), u33 (upval)
            local routeName = a1_2.routeName
            local params = a1_2.params
            local v1 = a1[routeName]
            local v2 = u119[routeName]
            local toPath = v2.toPath
            local exactReKeys = v2.exactReKeys
            local v3 = toPath(params)
            local v4 = {}

            if params then
                for i, j in (Array.filter(
                    Object.keys(params),
                    function(a1) -- Line: 257; upvalues: Array (upval), exactReKeys (val)
                        return not Array.find(
                            exactReKeys,
                            function(a1_2) -- Line: 258; upvalues: a1 (val)
                                return a1_2.name == a1
                            end
                        )
                    end
                )) do
                    v4[j] = params[j]
                end
            end

            if v1 and v1 ~= u33 then
                local v5 = v1.getPathAndParamsForState(a1_2)
                local v6 = {}
                local path_2 = if not v3 or v3 == "" then
                    v5.path
                else
                    ("%s/%s"):format(v3, v5.path)
                v6.path = path_2
                v6.params = if not v5.params then v4 else Object.assign(v4, v5.params)

                return v6
            end

            return {path = v3, params = v4}
        end,
    }
end

return u43