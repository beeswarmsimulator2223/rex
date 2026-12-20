-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.errors
-- Decompile time: 4.81 ms

local v1 = {}
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local toJSBoolean = require(script.Parent.utilities.globals.null).toJSBoolean
local invariant_3 = (require(Parent_2.jsutils.invariant)).invariant
local DEV = require(Parent_2.utilities).DEV

invariant_3(typeof(DEV) == "boolean", (tostring(DEV)))
require(Parent.GraphQL)

local isNonEmptyArray = require(Parent_2.utilities).isNonEmptyArray
local hasOwnProperty = require(Parent_2.luaUtils.hasOwnProperty)
local v2 = {__index = Error}
local u57 = setmetatable(
    {},
    v2
)
u57.__index = u57

function v1.isApolloError(a1) -- Line: 43; upvalues: hasOwnProperty (val)
    return hasOwnProperty(a1, "graphQLErrors")
end

local function generateErrorMessage(a1)
    -- Line: 49
    -- upvalues: isNonEmptyArray (val), Array (val), Boolean (val), toJSBoolean (val)
    local concat
    local v1 = ""

    if not isNonEmptyArray(a1.graphQLErrors) then
        if isNonEmptyArray(a1.clientErrors) then
            concat = Array.concat

            for k, v in pairs(
                (concat(
                    Boolean.toJSBoolean(a1.graphQLErrors) and a1.graphQLErrors or {},
                    Boolean.toJSBoolean(a1.clientErrors) and a1.clientErrors or {}
                ))
            ) do
                v1 = v1
                    .. ("%s\n"):format(if not toJSBoolean(v) then "Error message not found." else v.message)
            end
        end
    elseif isNonEmptyArray(a1.graphQLErrors) then
        concat = Array.concat

        for k2, i in pairs(
            (concat(
                Boolean.toJSBoolean(a1.graphQLErrors) and a1.graphQLErrors or {},
                Boolean.toJSBoolean(a1.clientErrors) and a1.clientErrors or {}
            ))
        ) do
            v1 = v1
                .. ("%s\n"):format(if not toJSBoolean(i) then "Error message not found." else i.message)
        end
    elseif isNonEmptyArray(a1.clientErrors) then
        concat = Array.concat

        for k3, j in pairs(
            (concat(
                Boolean.toJSBoolean(a1.graphQLErrors) and a1.graphQLErrors or {},
                Boolean.toJSBoolean(a1.clientErrors) and a1.clientErrors or {}
            ))
        ) do
            v1 = v1
                .. ("%s\n"):format(if not toJSBoolean(j) then "Error message not found." else j.message)
        end
    end

    if a1.networkError ~= nil then
        local networkError = a1.networkError
        v1 = v1
            .. ("%s\n"):format(if typeof(networkError) ~= "string" then if not networkError.message then networkError.error else networkError.message else networkError)
    end

    return (string.gsub(v1, "\n$", ""))
end

function u57.new(a1)
    -- Line: 104
    -- upvalues: Error (val), Boolean (val), generateErrorMessage (val), u57 (val)
    -- types: a1: table
    local graphQLErrors = a1.graphQLErrors
    local clientErrors = a1.clientErrors
    local networkError = a1.networkError
    local errorMessage = a1.errorMessage
    local extraInfo = a1.extraInfo
    local v1 = Error.new(errorMessage)
    v1.graphQLErrors = Boolean.toJSBoolean(graphQLErrors) and graphQLErrors or {}
    v1.clientErrors = Boolean.toJSBoolean(clientErrors) and clientErrors or {}
    v1.networkError = Boolean.toJSBoolean(networkError) and networkError or nil
    v1.message = Boolean.toJSBoolean(errorMessage) and errorMessage or generateErrorMessage(v1)
    v1.extraInfo = extraInfo

    return (setmetatable(v1, u57))
end

v1.ApolloError = u57

return v1