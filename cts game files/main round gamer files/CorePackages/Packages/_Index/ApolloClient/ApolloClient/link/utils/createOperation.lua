-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.utils.createOperation
-- Decompile time: 1.77 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local Object = (require(Parent.LuauPolyfill)).Object

require(script.Parent.Parent.core.types)

function v1.createOperation(a1, a2) -- Line: 19; upvalues: Object (val)
    local u7 = Object.assign(
        {},
        a1
    )
    return (setmetatable(
        a2,
        {
            __index = {
                setContext = function(a1, a2) -- Line: 22; upvalues: u7 (ref), Object (upval)
                    if typeof(a2) == "function" then
                        u7 = Object.assign(
                            {},
                            u7,
                            a2(u7)
                        )
                        return
                    end

                    u7 = Object.assign(
                        {},
                        u7,
                        a2
                    )
                end,
                getContext = function(a1) -- Line: 30; upvalues: Object (upval), u7 (ref)
                    return Object.assign(
                        {},
                        u7
                    )
                end,
            },
        }
    ))
end

return v1