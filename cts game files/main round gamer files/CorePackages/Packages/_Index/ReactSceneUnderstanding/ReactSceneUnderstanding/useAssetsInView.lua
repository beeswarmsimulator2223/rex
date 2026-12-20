-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.useAssetsInView
-- Decompile time: 1.17 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
require(ReactSceneUnderstanding.Parent.SceneUnderstanding)

local SceneAnalysisContext = require(ReactSceneUnderstanding.SceneAnalysisContext)
local useSourceAssets = require(ReactSceneUnderstanding.useSourceAssets)

return function(a1) -- Line: 72; upvalues: SceneAnalysisContext (val), useSourceAssets (val)
    local v1 = SceneAnalysisContext.use()
    return useSourceAssets({viewportQueryOptions = if not a1 then v1.viewportQueryOptions else a1}).assetsInView
end