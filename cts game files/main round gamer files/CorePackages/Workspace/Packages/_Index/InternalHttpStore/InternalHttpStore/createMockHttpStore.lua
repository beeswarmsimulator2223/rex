-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore.createMockHttpStore
-- Decompile time: 1.43 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)

require(Parent_2.HttpStoreTypes)

return function() -- Line: 20; upvalues: Signals (val)
    local u0 = {}

    local function getOrCreateResponse(a1, a2) -- Line: 29; upvalues: u0 (ref), Signals (upval); types: a1: string
        if not u0[a1] then
            local v1, v2 = Signals.createSignal({status = "NotStarted", config = a2})
            u0[a1] = {get = v1, set = v2}
        end

        return u0[a1]
    end

    return {
        fetch = function(a1, a2) -- Line: 40; upvalues: getOrCreateResponse (val); types: a1: string?
            return getOrCreateResponse(a1 or a2.Url, a2).get,
                function() -- Line: 43
                end
        end,
        cancelAll = function() -- Line: 46
        end,
        setResponse = function(a1, a2) -- Line: 53; upvalues: u0 (ref), Signals (upval); types: a1: string
            if u0[a1] then
                u0[a1].set(a2)
                return
            end

            local v1, v2 = Signals.createSignal(a2)
            u0[a1] = {get = v1, set = v2}
        end,
        reset = function() -- Line: 63; upvalues: u0 (ref)
            u0 = {}
        end,
    }
end