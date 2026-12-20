-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppAssets.RobloxAppAssets.GetImageData
-- Decompile time: 0.64 ms

local GetImageSetData = require(script.Parent.GetImageSetData)
local GetImageSetPathPattern = require(script.Parent.GetImageSetPathPattern)
local Images = require(script.Parent.Parent.FoundationImages).Images

require(script.Parent.types)

return function(a1, a2)
    -- Line: 9
    -- upvalues: GetImageSetData (val), Images (val), GetImageSetPathPattern (val)
    -- types: a1: string, a2: number?
    local v1 = GetImageSetData(a2 or Images.ImagesResolutionScale)[a1]

    if v1 == nil then
        return nil
    end

    return {
        Image = GetImageSetPathPattern(v1.ImageSet),
        ImageRectSize = v1.ImageRectSize,
        ImageRectOffset = v1.ImageRectOffset,
    }
end