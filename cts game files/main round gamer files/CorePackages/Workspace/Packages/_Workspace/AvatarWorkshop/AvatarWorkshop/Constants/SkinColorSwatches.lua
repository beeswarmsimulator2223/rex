-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Constants.SkinColorSwatches
-- Decompile time: 0.89 ms

local v1
local DefaultBodyColorRanges = require(script.Parent.DefaultBodyColorRanges)
local v2 = table.create(#DefaultBodyColorRanges)

for i, j in DefaultBodyColorRanges do
    v1 = {id = ("swatch-%*"):format(i), rangeId = j[1]:ToHex()}
    v2[i] = v1
end

return v2