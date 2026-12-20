-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.BaseTile.TileThumbnail
-- Decompile time: 5.87 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local t = require(Parent_2.t)
local withStyle = require(Parent.Core.Style.withStyle)
local useStyleMetadata = require(Parent.Core.Style.useStyleMetadata)
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local LoadableImage = require(Parent.App.Loading.LoadableImage)
local TileSelectionOverlay = require(Parent_3.TileSelectionOverlay)
local TileUnselectedOverlay = require(Parent_3.TileUnselectedOverlay)
local u45 = Roact.PureComponent:extend("TileThumbnail")
u45.validateProps = t.strictInterface({
    hasRoundedCorners = t.optional(t.boolean),
    cornerRadius = t.optional(t.UDim),
    Image = t.optional(t.union(t.string, t.table)),
    imageSize = t.optional(t.UDim2),
    imageColor = t.optional(t.Color3),
    imageTransparency = t.optional(t.number),
    isSelected = t.optional(t.boolean),
    multiSelect = t.optional(t.boolean),
    overlayComponents = t.optional(t.table),
    backgroundImage = t.optional(t.union(t.string, t.table)),
    scaleType = t.optional(t.enum(Enum.ScaleType)),
    onThumbnailLoaded = t.optional(t.callback),
    hasSurfaceOverrides = t.optional(t.boolean),
})
u45.defaultProps = {
    imageTransparency = 0,
    imageSize = UDim2.fromScale(1, 1),
    cornerRadius = UDim.new(0, 10),
    scaleType = Enum.ScaleType.Stretch,
}

function u45.render(a1)
    -- Line: 67
    -- upvalues: withStyle (val), Roact (val), ImageSetComponent (val), LoadableImage (val), TileSelectionOverlay (val)
    -- upvalues: TileUnselectedOverlay (val)
    local hasRoundedCorners = a1.props.hasRoundedCorners
    local Image = a1.props.Image
    local imageSize = a1.props.imageSize
    local imageColor = a1.props.imageColor
    local imageTransparency = a1.props.imageTransparency
    local isSelected = a1.props.isSelected
    local multiSelect = a1.props.multiSelect
    local overlayComponents = a1.props.overlayComponents
    local backgroundImage = a1.props.backgroundImage
    local cornerRadius = a1.props.cornerRadius
    local scaleType = a1.props.scaleType
    local u27 = typeof(Image) == "table"

    return withStyle(function(a1_2)
        -- Line: 82
        -- upvalues: a1 (val), Roact (upval), ImageSetComponent (upval), backgroundImage (val), u27 (val), Image (val)
        -- upvalues: imageColor (val), imageTransparency (val), imageSize (val), scaleType (val)
        -- upvalues: hasRoundedCorners (val), cornerRadius (val), LoadableImage (upval), overlayComponents (val)
        -- upvalues: isSelected (val), TileSelectionOverlay (upval), multiSelect (val), TileUnselectedOverlay (upval)
        local createElement_6, v1, v2
        local Theme = a1_2.Theme
        local hasSurfaceOverrides = a1.props.hasSurfaceOverrides
        local createElement = Roact.createElement
        local v3 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
        local v4 = {}
        local createElement_2 = Roact.createElement
        local v5 = {
            BorderSizePixel = 0,
            ZIndex = 0,
            BackgroundColor3 = Theme.PlaceHolder.Color,
            BackgroundTransparency = Theme.PlaceHolder.Transparency,
            Size = UDim2.fromScale(1, 1),
        }
        local v6 = {}
        local createElement_3 = Roact.createElement
        local Label = ImageSetComponent.Label
        local v7 = {BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 0, Image = backgroundImage}
        v7.ImageColor3 = if not hasSurfaceOverrides then
            nil
        else
            Theme.BackgroundUIDefault.Color:Lerp(Theme.PlayerBackgroundDefault.Color, Theme.Overlay.Transparency)
        v7.AnchorPoint = Vector2.new(0.5, 0.5)
        v7.Position = UDim2.fromScale(0.5, 0.5)
        v7.Size = UDim2.fromScale(1, 1)
        local v8 = {}

        if not u27 then
            createElement_6 = Roact.createElement
            v2 = {
                BackgroundTransparency = 1,
                showFailedStateWhenLoadingFailed = true,
                useShimmerAnimationWhileLoading = true,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = Theme.PlaceHolder.Color,
                Image = Image,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = imageSize,
            }
            v2.cornerRadius = hasRoundedCorners and cornerRadius or nil
            v2.ScaleType = scaleType
            v2.onLoaded = a1.props.onThumbnailLoaded
            v1 = createElement_6(LoadableImage, v2)
        else
            local createElement_4 = Roact.createElement
            local Label_2 = ImageSetComponent.Label
            v2 = {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Image = Image}
            v2.ImageColor3 = imageColor or Theme.UIEmphasis.Color
            v2.ImageTransparency = imageTransparency
            v2.Position = UDim2.fromScale(0.5, 0.5)
            v2.Size = imageSize
            v2.ScaleType = scaleType
            local v9 = {}
            local v10 = hasRoundedCorners
                and Roact.createElement(
                    "UICorner",
                    {CornerRadius = cornerRadius}
                )
                or nil
            v9.UICorner = v10
            v1 = createElement_4(Label_2, v2, v9)

            if not v1 then
                createElement_6 = Roact.createElement
                v2 = {
                    BackgroundTransparency = 1,
                    showFailedStateWhenLoadingFailed = true,
                    useShimmerAnimationWhileLoading = true,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundColor3 = Theme.PlaceHolder.Color,
                    Image = Image,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = imageSize,
                }
                v2.cornerRadius = hasRoundedCorners and cornerRadius or nil
                v2.ScaleType = scaleType
                v2.onLoaded = a1.props.onThumbnailLoaded
                v1 = createElement_6(LoadableImage, v2)
            end
        end

        v8.ImageSetImage = v1
        v1 = hasRoundedCorners and Roact.createElement(
            "UICorner",
            {CornerRadius = cornerRadius}
        )
            or nil
        v8.UICorner = v1
        v6.BackgroundImage = createElement_3(Label, v7, v8)
        local v11 = hasRoundedCorners and Roact.createElement(
            "UICorner",
            {CornerRadius = cornerRadius}
        )
            or nil
        v6.UICorner = v11
        v4.ImageContainer = createElement_2("Frame", v5, v6)
        v4.ComponentsFrame = overlayComponents
            and Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.new(1, 0, 1, 0)},
                overlayComponents
            )
        v4.SelectionOverlay = isSelected
            and Roact.createElement(
                TileSelectionOverlay,
                {ZIndex = 2, cornerRadius = hasRoundedCorners and cornerRadius or nil}
            )
        v4.UnselectedOverlay = multiSelect
            and not isSelected and Roact.createElement(
                TileUnselectedOverlay,
                {ZIndex = 2}
            )

        return createElement("Frame", v3, v4)
    end)
end

return function(a1) -- Line: 165; upvalues: useStyleMetadata (val), Roact (val), u45 (val), Cryo (val)
    local v1 = useStyleMetadata()
    return Roact.createElement(
        u45,
        Cryo.Dictionary.join(
            a1,
            {hasSurfaceOverrides = if not v1 then false else v1.HasSurfaceOverrides}
        )
    )
end