-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalFeatureRestrictions.UniversalFeatureRestrictions.Utils.showFeatureRestriction
-- Decompile time: 1.09 ms

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local featureRestrictionDisplaySignal = require(UniversalFeatureRestrictions.Signals.featureRestrictionDisplaySignal)

require(UniversalFeatureRestrictions.Common.AbuseVector)

return function(a1, a2) -- Line: 26; upvalues: featureRestrictionDisplaySignal (val); types: a2: table?
    featureRestrictionDisplaySignal:fire({abuseVector = a1, options = a2})
end