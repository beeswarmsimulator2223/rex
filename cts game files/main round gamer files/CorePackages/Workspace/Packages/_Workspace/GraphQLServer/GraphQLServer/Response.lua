-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.Response
-- Decompile time: 2.98 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local Promise = require(Parent.Promise)
local Error = (require(Parent.LuauPolyfill)).Error
local stringify = (require(Parent.GraphQL)).stringify
local u17 = {}
u17.__index = u17

function u17.new(a1) -- Line: 19; upvalues: u17 (val)
    local v1 = {body = a1}
    setmetatable(v1, u17)

    return v1
end

function u17.text(a1) -- Line: 28; upvalues: Promise (val), stringify (val), Error (val)
    return Promise.new(function(a1_2, a2) -- Line: 29; upvalues: a1 (val), stringify (upval), Error (upval)
        local success, err = pcall(function() -- Line: 30; upvalues: a1 (upval), stringify (upval)
            if a1.body.errors then
                local errors_2, v1

                for i, j in a1.body.errors do
                    if type(j) == "table" and j.name == "GraphQLError" then
                        errors_2 = a1.body.errors
                        v1 = {
                            message = j.message,
                            locations = j.locations,
                            extensions = j.extensions,
                            path = j.path,
                        }
                        errors_2[i] = v1
                    end
                end
            end

            return stringify(a1.body)
        end)

        if success then
            a1_2(err)
            return
        end

        a2(Error.new(err))
    end)
end

return u17