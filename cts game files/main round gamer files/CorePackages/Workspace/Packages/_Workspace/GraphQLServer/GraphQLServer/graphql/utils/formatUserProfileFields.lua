-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.utils.formatUserProfileFields
-- Decompile time: 4.99 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local Parent = GraphQLServer.Parent
local GraphqlToolsUtils = require(Parent.GraphqlToolsUtils)
local LuauPolyfill = require(Parent.LuauPolyfill)
local collectSubFields = GraphqlToolsUtils.collectSubFields
local UserProfileNestedFields = require(GraphQLServer.graphql.enums.UserProfileNestedFields)

return function(a1, a2)
    -- Line: 8
    -- upvalues: collectSubFields (val), LuauPolyfill (val), UserProfileNestedFields (val)
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = (if not a2 then collectSubFields else a2)(a1.schema, a1.fragments, a1.variableValues, a1.returnType, a1.fieldNodes)
    local v10 = {}

    local function v11(a1) -- Line: 20; upvalues: LuauPolyfill (upval)
        local v1 = true

        if a1 ~= nil then
            v1 = true

            if a1 ~= "id" then
                v1 = LuauPolyfill.String.endsWith(a1, "__typename")
            end
        end

        return v1
    end

    local v12 = nil
    local v13 = nil
    local v14 = a1

    for i, j in v9, v12, v13 do
        v1 = j[1]

        if not UserProfileNestedFields[v1] then
            v2 = true

            if v1 ~= nil then
                v2 = true

                if v1 ~= "id" then
                    v2 = LuauPolyfill.String.endsWith(v1, "__typename")
                end
            end

            if not v2 then
                table.insert(v10, v1)
            end
        else
            v3 = v7(v14.schema, v14.fragments, v14.variableValues, v14.returnType, v9[v1])
            v4 = nil
            v5 = nil

            for k, n in v3, v4, v5 do
                v6 = ("%*.%*"):format(v1, n[1])
                v8 = true

                if v6 ~= nil then
                    v8 = true

                    if v6 ~= "id" then
                        v8 = LuauPolyfill.String.endsWith(v6, "__typename")
                    end
                end

                if not v8 then
                    table.insert(v10, v6)
                end
            end
        end
    end

    return v10
end