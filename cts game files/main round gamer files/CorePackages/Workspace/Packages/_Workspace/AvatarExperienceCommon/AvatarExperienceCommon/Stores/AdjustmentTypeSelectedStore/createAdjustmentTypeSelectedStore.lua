-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.AdjustmentTypeSelectedStore.createAdjustmentTypeSelectedStore
-- Decompile time: 1.27 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent

require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local Position = (require(AvatarExperienceCommon.Enums.AdjustmentType)).Position

return function() -- Line: 19; upvalues: createSessionScopedSignal (val), Position (val)
    local v1, u3 = createSessionScopedSignal(Position)
    return {
        getAdjustmentTypeSelected = v1,
        setAdjustmentType = function(a1) -- Line: 22; upvalues: u3 (val)
            u3(a1)
        end,
        reset = function() -- Line: 26; upvalues: u3 (val), Position (upval)
            u3(Position)
        end,
    }
end