-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getRbxThumb.getRbxThumb
-- Decompile time: 3.87 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ThumbnailType = require(Foundation.Enums.ThumbnailType)
local ThumbnailSize = require(Foundation.Enums.ThumbnailSize)
local getAssetIdAsNumeric = require(Foundation.Utility.getAssetIdAsNumeric)
local u17 = {}
local Asset = ThumbnailType.Asset
local v1 = {}
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
v1[ThumbnailSize.Large] = (Vector2.new(420, 420))
u17[Asset] = v1
local Avatar = ThumbnailType.Avatar
v1 = {}
v1[ThumbnailSize.Small] = (Vector2.new(48, 48))
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
v1[ThumbnailSize.Large] = (Vector2.new(420, 420))
v1[ThumbnailSize.XLarge] = (Vector2.new(720, 720))
u17[Avatar] = v1
local AvatarBust = ThumbnailType.AvatarBust
v1 = {}
v1[ThumbnailSize.Small] = (Vector2.new(50, 50))
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
v1[ThumbnailSize.Large] = (Vector2.new(420, 420))
u17[AvatarBust] = v1
local AvatarHeadShot = ThumbnailType.AvatarHeadShot
v1 = {}
v1[ThumbnailSize.Small] = (Vector2.new(48, 48))
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
v1[ThumbnailSize.Large] = (Vector2.new(420, 420))
u17[AvatarHeadShot] = v1
local BadgeIcon = ThumbnailType.BadgeIcon
v1 = {}
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
u17[BadgeIcon] = v1
local BundleThumbnail = ThumbnailType.BundleThumbnail
v1 = {}
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
v1[ThumbnailSize.Large] = (Vector2.new(420, 420))
u17[BundleThumbnail] = v1
local FontFamily = ThumbnailType.FontFamily
v1 = {}
v1[ThumbnailSize.Medium] = (Vector2.new(1200, 80))
u17[FontFamily] = v1
local GameIcon = ThumbnailType.GameIcon
v1 = {}
v1[ThumbnailSize.Small] = (Vector2.new(50, 50))
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
u17[GameIcon] = v1
local GamePass = ThumbnailType.GamePass
v1 = {}
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
u17[GamePass] = v1
local GameThumbnail = ThumbnailType.GameThumbnail
v1 = {}
v1[ThumbnailSize.Small] = (Vector2.new(256, 144))
v1[ThumbnailSize.Medium] = (Vector2.new(384, 216))
v1[ThumbnailSize.Large] = (Vector2.new(480, 270))
v1[ThumbnailSize.XLarge] = (Vector2.new(768, 432))
u17[GameThumbnail] = v1
local GroupIcon = ThumbnailType.GroupIcon
v1 = {}
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
v1[ThumbnailSize.Large] = (Vector2.new(420, 420))
u17[GroupIcon] = v1
local Outfit = ThumbnailType.Outfit
v1 = {}
v1[ThumbnailSize.Medium] = (Vector2.new(150, 150))
v1[ThumbnailSize.Large] = (Vector2.new(420, 420))
u17[Outfit] = v1

return function(a1, a2, a3, a4)
    -- Line: 197
    -- upvalues: u17 (val), ThumbnailSize (val), getAssetIdAsNumeric (val), ThumbnailType (val)
    -- types: a4: table?
    local v1 = u17[a1]
    local v2 = v1[a3 or ThumbnailSize.Medium]
    v1 = getAssetIdAsNumeric(a2)

    if not v2 then
        warn((("Unsupported size %* for media type: %*, defaulting to %*"):format(a3, a1, ThumbnailSize.Medium)))

        v2 = u17[a1][ThumbnailSize.Medium]
    end

    local v3 = ("rbxthumb://type=%*&id=%*&w=%*&h=%*"):format(a1, v1, v2.X, v2.Y)

    if a1 == ThumbnailType.AvatarHeadShot and a4 and a4.includeProfileFrame then
        v3 = v3 .. "&includeprofileframe=true"
    end

    return v3
end