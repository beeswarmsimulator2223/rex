-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.serializeFetchParameter
-- Decompile time: 1.75 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Error = LuauPolyfill.Error
local Array = LuauPolyfill.Array
local HttpService = game:GetService("HttpService")
local v1 = {}
local InvariantError = (require(Parent_2.jsutils.invariant)).InvariantError

function v1.serializeFetchParameter(a1, a2, a3)
    -- Line: 27
    -- upvalues: Array (val), HttpService (val), InvariantError (val), Error (val)
    -- types: a2: string, a3: boolean?
    local u3 = nil
    local success, err = pcall(function()
        -- Line: 29
        -- upvalues: Array (upval), a1 (val), a3 (val), u3 (ref), HttpService (upval)
        if Array.isArray(a1) and #a1 == 0 and a3 then
            u3 = "{}"
            return
        end

        u3 = HttpService:JSONEncode(a1)
    end)

    if not success then
        local v1 = InvariantError.new(("Network request failed. %s is not serializable: %s"):format(a2, err))
        v1.parseError = Error.new(err)

        error(v1)
    end

    return u3
end

return v1