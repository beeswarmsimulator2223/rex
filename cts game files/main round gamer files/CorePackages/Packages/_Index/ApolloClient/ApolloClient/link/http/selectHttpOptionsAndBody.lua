-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.selectHttpOptionsAndBody
-- Decompile time: 3.59 ms

local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local print = require(Parent.GraphQL).print

require(script.Parent.Parent.core.types)

local headersToLowerCase = nil
v1.fallbackHttpConfig = {
    http = {includeQuery = true, includeExtensions = false},
    headers = {accept = "*/*", ["content-type"] = "application/json"},
    options = {method = "POST"},
}

function v1.selectHttpOptionsAndBody(a1, a2, ...)
    -- Line: 112
    -- upvalues: Object (val), Array (val), headersToLowerCase (ref), Boolean (val), print (val)
    -- types: a2: table
    local v1 = {...}
    local u11 = Object.assign(
        {},
        a2.options,
        {headers = a2.headers, credentials = a2.credentials}
    )
    local http = if a2.http == nil then {} else a2.http

    Array.forEach(
        v1,
        function(a1)
            -- Line: 131
            -- upvalues: u11 (ref), Object (upval), headersToLowerCase (upval), Boolean (upval), http (ref)
            u11 = Object.assign(
                {},
                u11,
                a1.options,
                {
                    headers = Object.assign(
                        {},
                        u11.headers,
                        headersToLowerCase(a1.headers)
                    ),
                }
            )

            if Boolean.toJSBoolean(a1.credentials) then
                u11.credentials = a1.credentials
            end

            http = Object.assign(
                {},
                http,
                a1.http
            )
        end
    )

    local operationName = a1.operationName
    local extensions = a1.extensions
    local variables = a1.variables
    local query = a1.query
    local v2 = {operationName = operationName, variables = variables}

    if http.includeExtensions then
        v2.extensions = extensions
    end

    if http.includeQuery then
        v2.query = print(query)
    end

    return {options = u11, body = v2}
end

function headersToLowerCase(a1) -- Line: 163; upvalues: Array (val), Object (val); types: a1: table?
    if a1 == nil then
        return a1
    end

    local u1 = {}
    Array.forEach(
        Object.keys(a1),
        function(a1_2) -- Line: 166; upvalues: u1 (val), a1 (val); types: a1_2: string
            local v1 = string.lower(a1_2)
            u1[v1] = a1[a1_2]
        end
    )

    return u1
end

return v1