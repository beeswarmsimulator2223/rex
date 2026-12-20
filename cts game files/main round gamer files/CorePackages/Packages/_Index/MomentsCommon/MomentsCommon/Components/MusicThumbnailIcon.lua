-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Components.MusicThumbnailIcon
-- Decompile time: 2.01 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local getRbxThumb = Foundation.Utility.getRbxThumb
local useImageLoadingState = require(MomentsCommon.Hooks.useImageLoadingState)
local MusicThumbnailIconSize = require(MomentsCommon.Enums.MusicThumbnailIconSize)
local u24 = {[MusicThumbnailIconSize.Small] = 24, [MusicThumbnailIconSize.Large] = 40}
local u29 = {[MusicThumbnailIconSize.Small] = 2, [MusicThumbnailIconSize.Large] = 4}

return function(a1)
    -- Line: 31
    -- upvalues: getRbxThumb (val), Foundation (val), useImageLoadingState (val), u24 (val), React (val), Image (val)
    -- upvalues: u29 (val), Skeleton (val)
    -- types: a1: table
    local v1 = getRbxThumb(Foundation.Enums.ThumbnailType.Asset, a1.assetId)
    local v2 = useImageLoadingState(v1)
    local v3 = u24[a1.size]

    if v2 then
        return React.createElement(
            Image,
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                cornerRadius = UDim.new(0, u29[a1.size]),
                Image = v1,
                Position = UDim2.fromScale(0.5, 0.5),
                ScaleType = Enum.ScaleType.Fit,
                Size = UDim2.fromOffset(v3, v3),
            }
        )
    end

    return React.createElement(
        Skeleton,
        {
            LayoutOrder = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(v3, v3),
        }
    )
end