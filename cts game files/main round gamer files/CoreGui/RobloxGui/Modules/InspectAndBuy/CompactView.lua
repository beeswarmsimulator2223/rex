-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.CompactView
-- Decompile time: 1.42 ms

local Colors = require(script.Parent.Colors)
local Constants = require(script.Parent.Parent.TopBar.Constants)
local v1 = {
    ContainerBackgroundTransparency = 0,
    UseContainerAspectRatio = false,
    MaxAssetCardsPerRow = 3,
    AvatarHeadShotSize = 48,
    TopSizeY = 90,
    ClipsDescendants = false,
    AssetCardMaxSizeX = 108,
    AssetCardMaxSizeY = 157,
    BorderPaddingSize = 20,
    AssetTextMaxSize = 14,
    ContainerBackgroundColor = Colors.Carbon,
    ContainerSize = function(a1) -- Line: 10; upvalues: Constants (val); types: a1: number
        return UDim2.new(1, 0, 1, -Constants.TopBarHeight * a1)
    end,
    ContainerAnchorPoint = Vector2.new(0.5, 0),
    ContainerPosition = function(a1) -- Line: 15; upvalues: Constants (val); types: a1: number
        return UDim2.new(0.5, 0, 0, Constants.TopBarHeight * a1)
    end,
    PlayerViewportSize = UDim2.new(1, 0, 0.41, 0),
    AssetListSize = UDim2.new(1, 0, 0.59, -42),
    AssetListPosition = UDim2.new(0, 0, 0.41, 42),
    CloseButtonPosition = UDim2.new(0, 6, 0, -20),
    DetailsThumbnailFrameSize = UDim2.new(1, 0, 0.4, 0),
    DetailsThumbnailFramePosition = UDim2.new(0, 0, 0, 15),
    DetailsThumbnailAnchorPoint = Vector2.new(0.5, 0.5),
    DetailsThumbnailPosition = UDim2.new(0.5, 0, 0.5, 0),
    DetailsThumbnailARDominantAxis = Enum.DominantAxis.Height,
    DetailsFramePosition = UDim2.new(0, 15, 0.4, 15),
    DetailsFrameSize = UDim2.new(1, -30, 0.6, -30),
    DefaultCameraOffset = CFrame.new(0, 2, -5),
    ToolOffset = CFrame.new(0, 2, -8),
    TryOnPosition = UDim2.new(0, 0, 0, 15),
    TryOnSize = UDim2.new(1, 0, 0.4, 0),
}
local v2 = {
    __newindex = function(a1, a2, a3) -- Line: 44
    end,
    __index = function(a1, a2) -- Line: 45
        error("CompactView table has no value: " .. tostring(a2))
    end,
}

setmetatable(v1, v2)

return v1