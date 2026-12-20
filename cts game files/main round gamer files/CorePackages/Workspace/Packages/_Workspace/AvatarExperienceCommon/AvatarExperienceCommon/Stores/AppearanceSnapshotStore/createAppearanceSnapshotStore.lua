-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.AppearanceSnapshotStore.createAppearanceSnapshotStore
-- Decompile time: 1.53 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent

require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local tutils = require(Parent.tutils)

require(AvatarExperienceCommon.State.CharacterHistoryStateChangeButtonActivated)

return function() -- Line: 15; upvalues: createSessionScopedSignal (val), tutils (val)
    local v1, u3 = createSessionScopedSignal(nil)
    return {
        getSnapshot = v1,
        captureSnapshot = function(a1) -- Line: 19; upvalues: u3 (val), tutils (upval)
            u3(tutils.deepCopy(a1))
        end,
        reset = function() -- Line: 22; upvalues: u3 (val)
            u3(nil)
        end,
    }
end