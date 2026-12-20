-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore.createInspectAvatarSpinIntroStore
-- Decompile time: 0.91 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

return function() -- Line: 16; upvalues: createSessionScopedSignal (val)
    local v1, u3 = createSessionScopedSignal(false)
    local v2, u7 = createSessionScopedSignal(false)

    return {
        getHasPlayedIntro = v1,
        markIntroPlayed = function() -- Line: 20; upvalues: u3 (val)
            u3(true)
        end,
        getHasDragged = v2,
        markDragged = function() -- Line: 24; upvalues: u7 (val)
            u7(true)
        end,
        reset = function() -- Line: 28; upvalues: u3 (val), u7 (val)
            u3(false)
            u7(false)
        end,
    }
end