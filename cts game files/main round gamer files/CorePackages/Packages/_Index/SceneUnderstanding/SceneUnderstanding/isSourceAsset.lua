-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.isSourceAsset
-- Decompile time: 1.03 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local safelyAccessProperty = require(SceneUnderstanding.safelyAccessProperty)

return function(a1) -- Line: 26; upvalues: safelyAccessProperty (val); types: a1: userdata
    return 0 < (safelyAccessProperty(a1, "SourceAssetId", -1))
end