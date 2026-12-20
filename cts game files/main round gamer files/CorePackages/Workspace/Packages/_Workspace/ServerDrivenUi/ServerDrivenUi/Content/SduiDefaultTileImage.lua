-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiDefaultTileImage
-- Decompile time: 1.98 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
require(Parent.Foundation)

local React = require(Parent.React)
local LoadableImage = (require(Parent.UIBlox)).App.Loading.LoadableImage

return function(a1) -- Line: 18; upvalues: React (val), LoadableImage (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        showFailedStateWhenLoadingFailed = true,
        useShimmerAnimationWhileLoading = true,
        ZIndex = -2,
        BackgroundColor3 = a1.thumbnailBackgroundStyle and a1.thumbnailBackgroundStyle.Color3 or nil,
    }
    v1.BackgroundTransparency = a1.thumbnailBackgroundStyle
        and a1.thumbnailBackgroundStyle.Transparency
        or 1
    v1.Image = a1.image
    v1.Size = UDim2.new(1, 0, 1, if not a1.isContained then 0 else a1.cardCornerRadius)
    v1.cornerRadius = UDim.new(0, a1.cardCornerRadius)
    v1.ScaleType = if not a1.isContained then nil else Enum.ScaleType.Tile
    v1.TileSize = if not a1.isContained then
        nil
    else
        UDim2.new(1, 0, 1, -a1.cardCornerRadius)

    return createElement(LoadableImage, v1)
end