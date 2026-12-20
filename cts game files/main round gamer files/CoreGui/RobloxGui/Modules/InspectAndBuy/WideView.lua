-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.WideView
-- Decompile time: 1.72 ms

local Colors = require(script.Parent.Colors)
local Constants = require(script.Parent.Parent.TopBar.Constants)
local v1 = {
    UseContainerAspectRatio = false,
    ContainerBackgroundTransparency = 0.3,
    ContainerAspectRatio = 0.9,
    MaxAssetCardsPerRow = 4,
    AvatarHeadShotSize = 48,
    TopSizeY = 50,
    ClipsDescendants = true,
    AssetCardMaxSizeX = 190,
    AssetCardMaxSizeY = 279,
    BorderPaddingSize = 40,
    AssetTextMaxSize = 18,
    ContainerBackgroundColor = Colors.Black,
    ContainerSize = function(a1) -- Line: 10; upvalues: Constants (val); types: a1: number
        return UDim2.new(0.7, 0, 0.95, -Constants.TopBarHeight * a1)
    end,
    ContainerAnchorPoint = Vector2.new(0.5, 0.5),
    ContainerPosition = function(a1) -- Line: 15; upvalues: Constants (val); types: a1: number
        return UDim2.new(0.5, 0, 0.5, Constants.TopBarHeight * a1)
    end,
    PlayerViewportSize = UDim2.new(0.33, 0, 1, -42),
    AssetListSize = UDim2.new(0.67, 0, 1, -42),
    AssetListPosition = UDim2.new(0.33, 0, 0, 42),
    CloseButtonPosition = UDim2.new(0, 6, 0, -30),
    DetailsThumbnailFrameSize = UDim2.new(0.4, 0, 1, -30),
    DetailsThumbnailFramePosition = UDim2.new(0, 25, 0, 30),
    DetailsThumbnailAnchorPoint = Vector2.new(0.5, 0),
    DetailsThumbnailPosition = UDim2.new(0.5, 0, 0, 0),
    DetailsThumbnailARDominantAxis = Enum.DominantAxis.Width,
    DetailsFramePosition = UDim2.new(0.4, 30, 0, 30),
    DetailsFrameSize = UDim2.new(0.6, -30, 1, -30),
    DefaultCameraOffset = CFrame.new(0, 2, -5),
    ToolOffset = CFrame.new(0, 2, -8),
    TryOnPosition = UDim2.new(0, 25, 0, 30),
    TryOnSize = UDim2.new(0.4, 0, 1, -30),
}
local v2 = {
    __newindex = function(a1, a2, a3) -- Line: 44
    end,
    __index = function(a1, a2) -- Line: 45
        error("WideView table has no value: " .. tostring(a2))
    end,
}

setmetatable(v1, v2)

return v1