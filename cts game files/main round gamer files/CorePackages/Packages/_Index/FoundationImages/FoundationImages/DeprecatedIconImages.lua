-- Script path: game:GetService("CorePackages").Packages._Index.FoundationImages.FoundationImages.DeprecatedIconImages
-- Decompile time: 2.62 ms

local v1
local Parent = script.Parent
local GetDeprecatedIconImageSetData = require(Parent.Deprecated.GetDeprecatedIconImageSetData)
local StaticFallbackImages = require(Parent.Deprecated.StaticFallbackImages)
local v2 = GetDeprecatedIconImageSetData((require(Parent.getResolutionScale)()))
local Parent_2 = Parent.Parent
local uiblox = require(Parent_2.BuilderIcons).Migration.uiblox
local whitelistedIconAssets = require(Parent.whitelistedIconAssets)
local v3 = {}
local v4 = nil
local v5 = nil

for i, j in v2, v4, v5 do
    if uiblox[i] and whitelistedIconAssets[i] == nil then
        v1 = {}

        for k, n in j do
            if k ~= "ImageSet" then
                v1[k] = n
            else
                v1.Image = StaticFallbackImages[n]
            end
        end

        v3[i] = v1
    end
end

return v3