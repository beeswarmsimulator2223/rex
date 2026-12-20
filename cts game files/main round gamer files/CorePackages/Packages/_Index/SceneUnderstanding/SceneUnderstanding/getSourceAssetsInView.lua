-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.getSourceAssetsInView
-- Decompile time: 1.02 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local queryViewport = require(SceneUnderstanding.queryViewport)
local findSourceAssetsFromDescendant = require(SceneUnderstanding.findSourceAssetsFromDescendant)
local getSourceAssetsFromDescendants = require(SceneUnderstanding.getSourceAssetsFromDescendants)
local isSourceAsset = require(SceneUnderstanding.isSourceAsset)

require(SceneUnderstanding.options.ViewportQueryOptions)

return function(a1, a2)
    -- Line: 62
    -- upvalues: queryViewport (val), isSourceAsset (val), findSourceAssetsFromDescendant (val)
    -- upvalues: getSourceAssetsFromDescendants (val)
    -- types: a1: userdata
    return getSourceAssetsFromDescendants(
        (queryViewport(
            a1,
            function(a1) -- Line: 63; upvalues: isSourceAsset (upval), findSourceAssetsFromDescendant (upval)
                return isSourceAsset(a1) or #findSourceAssetsFromDescendant(a1) > 0
            end,
            a2
        ))
    )
end