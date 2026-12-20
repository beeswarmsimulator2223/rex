-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.ApplyingLayeredClothingStore.createApplyingLayeredClothingStore
-- Decompile time: 1.10 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

return function() -- Line: 19; upvalues: createSessionScopedSignal (val)
    local v1, u3 = createSessionScopedSignal(false)
    return {
        getApplyingLayeredClothing = v1,
        startedApplyingLayeredClothing = function() -- Line: 22; upvalues: u3 (val)
            u3(true)
        end,
        finishedApplyingLayeredClothing = function() -- Line: 26; upvalues: u3 (val)
            u3(false)
        end,
        reset = function() -- Line: 30; upvalues: u3 (val)
            u3(false)
        end,
    }
end