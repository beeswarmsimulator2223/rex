-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Stores.GetInspectAvatarHeroStore.createInspectAvatarHeroStore
-- Decompile time: 3.46 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
require(Parent.React)
require(Parent.EditProfileBackground)

return function() -- Line: 24; upvalues: createSessionScopedSignal (val)
    local u2, u3 = createSessionScopedSignal({})
    local u6, u7 = createSessionScopedSignal({})

    return {
        getScenes = u2,
        setScene = function(a1, a2) -- Line: 28; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = u2(false)

            if v1[a1] == a2 then
                return
            end

            local v2 = table.clone(v1)
            v2[a1] = a2

            u3(v2)
        end,
        clearScene = function(a1, a2) -- Line: 40; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = u2(false)

            if v1[a1] ~= a2 then
                return
            end

            local v2 = table.clone(v1)
            v2[a1] = nil

            u3(v2)
        end,
        getChromeFades = u6,
        setChromeFade = function(a1, a2) -- Line: 50; upvalues: u6 (val), u7 (val); types: a1: string
            local v1 = u6(false)

            if v1[a1] == a2 then
                return
            end

            local v2 = table.clone(v1)
            v2[a1] = a2

            u7(v2)
        end,
        reset = function() -- Line: 60; upvalues: u3 (val), u7 (val)
            u3({})
            u7({})
        end,
    }
end