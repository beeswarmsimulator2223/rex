-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.utils.mergeResolvers
-- Decompile time: 3.25 ms

local mergeResolvers
local Parent = (script:FindFirstAncestor("GraphQLServer")).Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local mergeDeep = require(script.Parent.mergeDeep)

function mergeResolvers(a1, a2)
    -- Line: 14
    -- upvalues: Array (val), mergeResolvers (val), mergeDeep (val), Boolean (val)
    -- types: a2: table?
    if not a1 then
        return {}
    end

    if Array.isArray(a1) and #a1 == 0 then
        return {}
    end

    if not Array.isArray(a1) then
        return a1
    end

    if #a1 == 1 then
        return a1[1] or {}
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, j in a1, v2, v3 do
        if Array.isArray(j) then
            j = mergeResolvers(j)
        end

        if type(j) == "table" and j then
            table.insert(v1, j)
        end
    end

    local v5 = mergeDeep(v1, true)

    if v4 and v4.exclusions then
        local v6, v7, v8
        v3 = nil
        local v9 = nil

        for k, n in v4.exclusions, v3, v9 do
            v8, v6 = table.unpack(n:split("."), 1, 2)

            if not v6 or v6 == "*" then
                v5[(tostring(v8))] = nil
            elseif Boolean.toJSBoolean(v5[tostring(v8)]) then
                v7 = v5[tostring(v8)]
                v7[(tostring(v6))] = nil
            end
        end
    end

    return v5
end

return mergeResolvers