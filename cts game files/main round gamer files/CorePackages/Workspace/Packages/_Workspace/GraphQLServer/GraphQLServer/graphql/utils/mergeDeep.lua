-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.utils.mergeDeep
-- Decompile time: 3.84 ms

local mergeDeep
local Parent = (script:FindFirstAncestor("GraphQLServer")).Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Array = LuauPolyfill.Array

local function isObject(a1) -- Line: 9; upvalues: Array (val)
    local v1 = false

    if typeof(a1) == "table" then
        local v2 = Array.isArray(a1) and #a1 > 0
        v1 = not v2
    end

    return v1
end

function mergeDeep(a1, a2) -- Line: 13; upvalues: Array (val), Object (val), mergeDeep (val); types: a2: boolean?
    local v1, v2, v3
    local v4 = a1[1] or {}
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a1, v6, v7 do
        v3 = false

        if typeof(v4) == "table" then
            v1 = Array.isArray(v4) and #v4 > 0
            v3 = not v1
        end

        if v3 then
            v3 = false

            if typeof(j) == "table" then
                v1 = Array.isArray(j) and #j > 0
                v3 = not v1
            end

            if v3 then
                for k, n in j do
                    if type(n) ~= "table" then
                        Object.assign(
                            v5,
                            {[k] = n}
                        )
                    elseif v5[k] ~= nil then
                        v2 = {v5[k], n}
                        v5[k] = (mergeDeep(v2, a2))
                    else
                        Object.assign(
                            v5,
                            {[k] = n}
                        )
                    end
                end
            end
        end
    end

    return v5
end

return mergeDeep