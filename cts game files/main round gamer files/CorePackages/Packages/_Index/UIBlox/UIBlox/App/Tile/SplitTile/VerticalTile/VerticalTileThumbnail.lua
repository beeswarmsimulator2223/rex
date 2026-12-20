-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.VerticalTile.VerticalTileThumbnail
-- Decompile time: 2.78 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_3 = Parent.Parent.Parent
local React = require(Parent_3.React)
local LoadableImage = require(Parent.Loading.LoadableImage)

require(Parent.Style.StyleTypes)

local u21 = UDim.new(0, 8)

return function(a1) -- Line: 27; upvalues: u21 (val), React (val), LoadableImage (val); types: a1: table
    local v1
    local aspectRatio = a1.aspectRatio
    local isTopRounded = a1.isTopRounded
    local isBottomRounded = a1.isBottomRounded
    local thumbnail = a1.thumbnail
    local border = a1.border
    local v2 = isTopRounded and isBottomRounded
    local v3 = not v2 and (isTopRounded or isBottomRounded)
    local CornerRadius = if border == nil then u21 else border.CornerRadius
    local createElement = React.createElement
    local v4 = {BackgroundTransparency = 1}
    local v5 = if not aspectRatio then
        UDim2.new(1, 0, 1, 0)
    else
        UDim2.new(1, 0, aspectRatio, 0)
    v4.Size = v5
    v4.SizeConstraint = if not aspectRatio then nil else Enum.SizeConstraint.RelativeXX
    v5 = {}
    local createElement_2 = React.createElement
    local v6 = {ClipsDescendants = true, BackgroundTransparency = 1, Position = UDim2.fromScale(0, 0)}
    v6.Size = UDim2.fromScale(1, if v3 then 0.5 else 1)
    local v7 = {}
    local createElement_3 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        showFailedStateWhenLoadingFailed = true,
        useShimmerAnimationWhileLoading = true,
        Image = thumbnail,
        Position = UDim2.fromScale(0, 0),
    }
    v8.Size = UDim2.fromScale(1, if v3 then 2 else 1)
    v8.cornerRadius = if v2 then CornerRadius else if not isTopRounded then nil else CornerRadius
    v7.TopImage = createElement_3(LoadableImage, v8)
    v5.TopFrame = createElement_2("Frame", v6, v7)

    if not v3 then
        v1 = nil
    else
        local createElement_4 = React.createElement
        v6 = {
            ClipsDescendants = true,
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromScale(1, 0.5),
        }
        v7 = {}
        local createElement_5 = React.createElement
        v8 = {
            BackgroundTransparency = 1,
            showFailedStateWhenLoadingFailed = true,
            useShimmerAnimationWhileLoading = true,
            Image = thumbnail,
            Position = UDim2.fromScale(0, -1),
            Size = UDim2.fromScale(1, 2),
        }
        v8.cornerRadius = if v2 then CornerRadius else if not isBottomRounded then nil else CornerRadius
        v7.BottomImage = createElement_5(LoadableImage, v8)
        v1 = createElement_4("Frame", v6, v7)
    end

    v5.BottomFrame = v1

    return createElement("Frame", v4, v5)
end