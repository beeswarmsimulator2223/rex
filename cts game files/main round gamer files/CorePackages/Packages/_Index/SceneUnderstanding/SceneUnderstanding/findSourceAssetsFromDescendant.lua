-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.findSourceAssetsFromDescendant
-- Decompile time: 0.61 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local isSourceAsset = require(SceneUnderstanding.isSourceAsset)

return function(a1) -- Line: 5; upvalues: isSourceAsset (val); types: a1: userdata
    local v1 = {}
    local Parent = a1.Parent

    while Parent do
        if isSourceAsset(Parent) then
            table.insert(v1, Parent)
        end

        Parent = Parent.Parent
    end

    return v1
end