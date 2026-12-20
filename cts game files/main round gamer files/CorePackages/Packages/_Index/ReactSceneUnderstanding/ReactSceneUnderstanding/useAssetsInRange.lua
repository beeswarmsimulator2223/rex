-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.useAssetsInRange
-- Decompile time: 0.85 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
require(ReactSceneUnderstanding.Parent.SceneUnderstanding)

local SceneAnalysisContext = require(ReactSceneUnderstanding.SceneAnalysisContext)
local useSourceAssets = require(ReactSceneUnderstanding.useSourceAssets)

return function(a1) -- Line: 32; upvalues: SceneAnalysisContext (val), useSourceAssets (val)
    local v1 = SceneAnalysisContext.use()
    return useSourceAssets({rangeQueryOptions = if not a1 then v1.rangeQueryOptions else a1}).assetsInRange
end