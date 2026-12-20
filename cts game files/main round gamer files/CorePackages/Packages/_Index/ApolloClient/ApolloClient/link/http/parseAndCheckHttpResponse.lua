-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.parseAndCheckHttpResponse
-- Decompile time: 3.20 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error

require(Parent_2.luaUtils.Response)

local HttpService = game:GetService("HttpService")
local v1 = {}

require(script.Parent.Parent.core.types)

local throwServerError = require(script.Parent.Parent.utils).throwServerError
local hasOwnProperty = require(Parent_2.luaUtils.hasOwnProperty)

function v1.parseAndCheckHttpResponse(a1)
    -- Line: 34
    -- upvalues: HttpService (val), Error (val), throwServerError (val), Array (val), hasOwnProperty (val)
    return function(a1_2)
        -- Line: 35
        -- upvalues: HttpService (upval), Error (upval), throwServerError (upval), Array (upval), hasOwnProperty (upval)
        -- upvalues: a1 (val)
        return ((a1_2:text()):andThen(function(a1)
            -- Line: 38
            -- upvalues: HttpService (upval), Error (upval), a1_2 (val)
            -- types: a1: string
            local success, err = pcall(function() -- Line: 39; upvalues: HttpService (upval), a1 (val)
                return (HttpService:JSONDecode(a1)), true
            end)

            if not success then
                local v1 = Error.new(err)
                v1.name = "ServerParseError"
                v1.response = a1_2
                v1.statusCode = a1_2.status
                v1.bodyText = a1

                error(v1)
            end

            return err
        end)):andThen(function(a1_3)
            -- Line: 54
            -- upvalues: a1_2 (val), throwServerError (upval), Array (upval), hasOwnProperty (upval), a1 (upval)
            if a1_2.status ~= nil and 300 <= a1_2.status then
                throwServerError(a1_2, a1_3, ("Response not successful: Received status code %s"):format((tostring(a1_2.status))))
            end

            if not Array.isArray(a1_3)
                and not hasOwnProperty(a1_3, "data")
                and not hasOwnProperty(a1_3, "errors") then
                throwServerError(
                    a1_2,
                    a1_3,
                    ("Server response was missing for query '%s'."):format(
                        Array.isArray(a1)
                            and Array.join(
                                Array.map(
                                    a1,
                                    function(a1) -- Line: 77
                                        return a1.operationName
                                    end
                                ),
                                ", "
                            )
                            or a1.operationName
                    )
                )
            end

            return a1_3
        end)
    end
end

return v1