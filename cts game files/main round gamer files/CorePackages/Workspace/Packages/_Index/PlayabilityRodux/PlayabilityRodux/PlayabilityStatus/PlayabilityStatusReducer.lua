-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayabilityRodux.PlayabilityRodux.PlayabilityStatus.PlayabilityStatusReducer
-- Decompile time: 0.69 ms

local PlayabilityRodux = script:FindFirstAncestor("PlayabilityRodux")
local Parent = PlayabilityRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local SetPlayabilityStatus = require(PlayabilityRodux.PlayabilityStatus.SetPlayabilityStatus)

return function(a1, a2) -- Line: 7; upvalues: SetPlayabilityStatus (val), Immutable (val)
    local v1 = a1 or {}

    if a2.type == SetPlayabilityStatus.name then
        v1 = Immutable.JoinDictionaries(v1, a2.playabilityStatus)
    end

    return v1
end