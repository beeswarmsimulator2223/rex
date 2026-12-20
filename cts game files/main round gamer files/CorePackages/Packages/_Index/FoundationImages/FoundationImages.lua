-- Script path: game:GetService("CorePackages").Packages._Index.FoundationImages.FoundationImages
-- Decompile time: 1.24 ms

local Flags = require(script.Flags)
require(script.ImagesTypes)

local v1 = {
    getResolutionScale = require(script.getResolutionScale),
    Images = require(script.Images),
    IconImages_DEPRECATED = if not Flags.FoundationImagesLazyDeprecatedIcons then
        require(script.DeprecatedIconImages)
    else
        nil,
    Flags = Flags,
}

if Flags.FoundationImagesLazyDeprecatedIcons then
    local v2 = {
        __index = function(a1, a2) -- Line: 23
            if a2 ~= "IconImages_DEPRECATED" then
                return nil
            end

            local DeprecatedIconImages = require(script.DeprecatedIconImages)
            rawset(a1, a2, DeprecatedIconImages)

            return DeprecatedIconImages
        end,
    }
    setmetatable(v1, v2)
end

return v1