-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.GetAvatarsTabSearchInfoStore.createAvatarsTabSearchInfoStore
-- Decompile time: 1.48 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
require(Parent.Signals)

local SignalsExperimental = require(Parent.SignalsExperimental)
local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

return function() -- Line: 15; upvalues: createSessionScopedSignal (val), SignalsExperimental (val)
    local v1, u3 = createSessionScopedSignal(nil)
    local v2, u7 = createSessionScopedSignal(nil)

    return {
        getSearchUuid = v1,
        getKeyword = v2,
        setAvatarsTabSearchInfo = function(a1, a2)
            -- Line: 21
            -- upvalues: SignalsExperimental (upval), u3 (val), u7 (val)
            -- types: a1: string, a2: string
            SignalsExperimental.batch(function() -- Line: 22; upvalues: u3 (upval), a1 (val), u7 (upval), a2 (val)
                u3(a1)
                u7(a2)
            end)
        end,
        reset = function() -- Line: 28; upvalues: SignalsExperimental (upval), u3 (val), u7 (val)
            SignalsExperimental.batch(function() -- Line: 29; upvalues: u3 (upval), u7 (upval)
                u3(nil)
                u7(nil)
            end)
        end,
    }
end