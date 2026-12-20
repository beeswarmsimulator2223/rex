-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.getSourceAssetsFromDescendants
-- Decompile time: 1.35 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local isSourceAsset = require(SceneUnderstanding.isSourceAsset)
local findSourceAssetsFromDescendant = require(SceneUnderstanding.findSourceAssetsFromDescendant)

return function(a1)
    -- Line: 17
    -- upvalues: isSourceAsset (val), findSourceAssetsFromDescendant (val)
    -- types: a1: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if isSourceAsset(j) then
            table.insert(v1, j)
        end

        for k, n in findSourceAssetsFromDescendant(j) do
            if not table.find(v1, n) then
                table.insert(v1, n)
            end
        end
    end

    return v1
end