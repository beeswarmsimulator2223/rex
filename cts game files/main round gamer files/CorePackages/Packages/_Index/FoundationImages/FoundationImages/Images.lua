-- Script path: game:GetService("CorePackages").Packages._Index.FoundationImages.FoundationImages.Images
-- Decompile time: 4.07 ms

local v1, v2, v3, v4
local Parent = script.Parent
local GetImageSetData = require(Parent.Generated.GetImageSetData)
local FallbackImages = require(Parent.Generated.FallbackImages)

require(Parent.ImagesTypes)

local getResolutionScale = require(Parent.getResolutionScale)
local CorePackages = game:GetService("CorePackages")
local v5, v6 = GetImageSetData((getResolutionScale()))
local v7 = v6
local Parent_2 = Parent.Parent
local uiblox = require(Parent_2.BuilderIcons).Migration.uiblox
local whitelistedIconAssets = require(Parent.whitelistedIconAssets)

local function getStaticLuaAppsPackageDir() -- Line: 19; upvalues: CorePackages (val)
    if CorePackages == nil then
        return nil
    end

    return "LuaPackages/Packages/_Index/FoundationImages/FoundationImages"
end

local function getImagePath(a1, a2) -- Line: 29; upvalues: FallbackImages (val); types: a1: string?, a2: string
    if a1 == nil then
        return FallbackImages[a2]
    end

    return string.format("rbxasset://%s/SpriteSheets/%s.png", a1, a2)
end

local v8 = if CorePackages ~= nil then "LuaPackages/Packages/_Index/FoundationImages/FoundationImages" else nil
local v9 = {}
local v10 = nil
local v11 = nil

for i, j in v5, v10, v11 do
    if whitelistedIconAssets[i] ~= nil then
        v2 = "invalid sourceData from GetImageSetData for scale " .. (tostring(v7))
        assert(typeof(j) == "table", v2)

        v1 = {}
        v2 = nil
        v3 = nil

        for k, n in j, v2, v3 do
            if k ~= "ImageSet" then
                v1[k] = n
            else
                v4 = if v8 ~= nil then
                    string.format("rbxasset://%s/SpriteSheets/%s.png", v8, n)
                else
                    FallbackImages[n]
                v1.Image = v4
            end
        end

        v9[i] = v1
    elseif not uiblox[i] then
        v2 = "invalid sourceData from GetImageSetData for scale " .. (tostring(v7))
        assert(typeof(j) == "table", v2)

        v1 = {}
        v2 = nil
        v3 = nil

        for m, i5 in j, v2, v3 do
            if m ~= "ImageSet" then
                v1[m] = i5
            else
                v4 = if v8 ~= nil then
                    string.format("rbxasset://%s/SpriteSheets/%s.png", v8, i5)
                else
                    FallbackImages[i5]
                v1.Image = v4
            end
        end

        v9[i] = v1
    end
end

v11 = {
    __index = function(a1, a2) -- Line: 62; upvalues: uiblox (val)
        if not uiblox[a2] then
            error(("%q is not a valid member of Images"):format((tostring(a2))), 2)
            return
        end

        local v1 = {
            ImageRectOffset = Vector2.new(0, 0),
            ImageRectSize = Vector2.new(0, 0),
            Image = a2,
        }
        a1[a2] = v1

        return v1
    end,
}
setmetatable(v9, v11)

return v9