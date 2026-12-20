-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.rewriteURIForGET
-- Decompile time: 4.10 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local encodeURIComponent = require(Parent_2.luaUtils.encodeURIComponent)
local v1 = {}
local serializeFetchParameter = require(script.Parent.serializeFetchParameter).serializeFetchParameter

require(script.Parent.selectHttpOptionsAndBody)

function v1.rewriteURIForGET(a1, a2)
    -- Line: 29
    -- upvalues: encodeURIComponent (val), Array (val), Object (val), Boolean (val), serializeFetchParameter (val)
    -- types: a1: string
    local u2 = {}

    local function addQueryParam(a1, a2)
        -- Line: 39
        -- upvalues: u2 (val), encodeURIComponent (upval)
        -- types: a1: string, a2: string
        table.insert(u2, (("%s=%s"):format(a1, (encodeURIComponent(a2)))))
    end

    if Array.indexOf(Object.keys(a2), "query") ~= -1 then
        table.insert(u2, (("%s=%s"):format("query", (encodeURIComponent(a2.query)))))
    end

    if Boolean.toJSBoolean(a2.operationName) then
        table.insert(u2, (("%s=%s"):format("operationName", (encodeURIComponent(a2.operationName)))))
    end

    if Boolean.toJSBoolean(a2.variables) then
        local u47 = nil
        local success, err = pcall(function()
            -- Line: 51
            -- upvalues: u47 (ref), serializeFetchParameter (upval), a2 (val)
            u47 = serializeFetchParameter(a2.variables, "Variables map", true)
        end)

        if not success then
            return {parseError = err}
        end

        table.insert(u2, (("%s=%s"):format("variables", (encodeURIComponent(u47)))))
    end

    if Boolean.toJSBoolean(a2.extensions) then
        local u71 = nil
        local success_2, err_2 = pcall(function()
            -- Line: 62
            -- upvalues: u71 (ref), serializeFetchParameter (upval), a2 (val)
            u71 = serializeFetchParameter(a2.extensions, "Extensions map")
        end)

        if not success_2 then
            return {parseError = err_2}
        end

        table.insert(u2, (("%s=%s"):format("extensions", (encodeURIComponent(u71)))))
    end

    local v1 = ""
    local v2 = a1
    local v3 = string.find(a1, "#")

    if v3 ~= nil then
        v1 = string.sub(a1, v3)
        v2 = string.sub(a1, 1, v3 - 1)
    end

    return {
        newURI = v2
            .. (if string.find(v2, "?") ~= nil then "&" else "?")
                .. (Array.join(u2, "&")) .. v1,
    }
end

return v1