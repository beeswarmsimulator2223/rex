-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceModel.AvatarExperienceModel.Stores.LayeredClothingLastSavedSortStore.createLayeredClothingLastSavedSortStore
-- Decompile time: 2.09 ms

local Parent = script:FindFirstAncestor("AvatarExperienceModel").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

local function createEmptyLastSavedSort() -- Line: 26
    return {}
end

return function() -- Line: 30; upvalues: createSessionScopedSignal (val), createEmptyLastSavedSort (val)
    local v1, u3 = createSessionScopedSignal(createEmptyLastSavedSort)
    return {
        getLastSavedSort = v1,
        setLastSavedSort = function(a1) -- Line: 33; upvalues: u3 (val); types: a1: table
            u3(a1)
        end,
        reset = function() -- Line: 37; upvalues: u3 (val)
            u3({})
        end,
    }
end