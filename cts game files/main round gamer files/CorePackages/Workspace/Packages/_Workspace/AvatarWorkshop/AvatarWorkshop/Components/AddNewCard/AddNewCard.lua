-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AddNewCard.AddNewCard
-- Decompile time: 2.16 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local TileShape = require(AvatarWorkshop.Constants.TileShape)

return function(a1)
    -- Line: 23
    -- upvalues: React (val), Foundation (val), StateLayerAffordance (val), TileShape (val), IconName (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    local createElement = React.createElement
    local View = Foundation.View
    local v1 = {tag = "size-full", LayoutOrder = a1.LayoutOrder}
    local v2 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v3 = {
        tag = "col gap-small size-full-0 auto-y",
        testId = "avatar-workshop-add-new-card",
        onActivated = a1.onActivated,
        stateLayer = {affordance = StateLayerAffordance.None},
    }
    local v4 = {}
    local createElement_3 = React.createElement
    local Image = Foundation.Image
    local v5 = {
        tag = "radius-medium clip bg-shift-200",
        LayoutOrder = 1,
        Image = "",
        Size = UDim2.new(1, 0, 0, TileShape.MAX_THUMBNAIL_HEIGHT),
    }
    local v6 = {}
    local TALL_ASPECT = if a1.tileShape ~= "Tall" then
        TileShape.SQUARE_ASPECT
    else
        TileShape.TALL_ASPECT
    v6.AspectRatio = TALL_ASPECT
    v6.AspectType = Enum.AspectType.FitWithinMaxSize
    v6.DominantAxis = Enum.DominantAxis.Width
    v5.aspectRatio = v6
    v5.ScaleType = Enum.ScaleType.Crop
    v4.Thumbnail = createElement_3(Image, v5)
    v2.Card = createElement_2(View_2, v3, v4)
    v2.Icon = React.createElement(
        Foundation.Icon,
        {
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            name = IconName.PlusLarge,
            size = IconSize.Large,
        }
    )

    return createElement(View, v1, v2)
end