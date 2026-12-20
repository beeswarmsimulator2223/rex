-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalFeatureRestrictions.UniversalFeatureRestrictions.Utils.showFeatureRestrictionDirect
-- Decompile time: 2.36 ms

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local Parent = UniversalFeatureRestrictions.Parent

require(UniversalFeatureRestrictions.Common.AbuseVector)

local featureRestrictionDisplayDirectSignal = require(UniversalFeatureRestrictions.Signals.featureRestrictionDisplayDirectSignal)
require(Parent.ModerationCommon.Types)

return function(a1, a2, a3) -- Line: 30; upvalues: featureRestrictionDisplayDirectSignal (val); types: a3: table?
    featureRestrictionDisplayDirectSignal:fire({abuseVector = a1, moderationDetail = a2, options = a3})
end