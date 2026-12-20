-- Script path: game:GetService("CorePackages").Packages._Index.FoundationImages.FoundationImages.Flags
-- Decompile time: 0.47 ms

local Parent = (script:FindFirstAncestor("FoundationImages")).Parent
local SafeFlags = require(Parent.SafeFlags)

return {
    FoundationImagesWhitelistedIconAssets = SafeFlags.createGetFString("FoundationImagesWhitelistedIconAssets", "")(),
    FoundationImagesLazyDeprecatedIcons = SafeFlags.createGetFFlag("FoundationImagesLazyDeprecatedIcons")(),
}