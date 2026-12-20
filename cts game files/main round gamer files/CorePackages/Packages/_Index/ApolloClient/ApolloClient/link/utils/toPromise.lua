-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.utils.toPromise
-- Decompile time: 2.35 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

local invariant = (require(Parent_2.jsutils.invariant)).invariant
require(script.Parent.Parent.Parent.utilities)

function v1.toPromise(a1) -- Line: 23; upvalues: Promise (val), invariant (val)
    local u1 = false
    return ((Promise.new(function(a1_2, a2) -- Line: 25; upvalues: a1 (val), u1 (ref), invariant (upval)
        a1:subscribe({
            next = function(a1, a2) -- Line: 27; upvalues: u1 (upval), invariant (upval), a1_2 (val)
                if u1 then
                    invariant.warn("Promise Wrapper does not support multiple results from Observable")
                    return
                end

                u1 = true
                a1_2(a2)
            end,
            error = function(a1, a2_2) -- Line: 35; upvalues: a2 (val)
                a2(a2_2)
            end,
        })
    end)):andThen(function(a1) -- Line: 41; upvalues: Promise (upval)
        return Promise.delay(0):andThenReturn(a1)
    end))
end

return v1