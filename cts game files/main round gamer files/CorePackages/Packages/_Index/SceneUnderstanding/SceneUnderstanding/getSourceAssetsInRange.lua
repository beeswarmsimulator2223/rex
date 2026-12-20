-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.getSourceAssetsInRange
-- Decompile time: 1.60 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local findSourceAssetsFromDescendant = require(SceneUnderstanding.findSourceAssetsFromDescendant)
local getSourceAssetsFromDescendants = require(SceneUnderstanding.getSourceAssetsFromDescendants)
local isSourceAsset = require(SceneUnderstanding.isSourceAsset)
local RangeQueryOptions = require(SceneUnderstanding.options.RangeQueryOptions)

return function(a1, a2)
    -- Line: 30
    -- upvalues: RangeQueryOptions (val), isSourceAsset (val), findSourceAssetsFromDescendant (val)
    -- upvalues: getSourceAssetsFromDescendants (val)
    -- types: a1: vector
    local v1 = {}
    local v2 = RangeQueryOptions.new(a2)

    for i, j in workspace:GetPartBoundsInRadius(a1, v2.maxDistance) do
        if isSourceAsset(j) or #findSourceAssetsFromDescendant(j) > 0 then
            table.insert(v1, j)
        end
    end

    return getSourceAssetsFromDescendants(v1)
end