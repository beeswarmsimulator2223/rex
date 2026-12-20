-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.ThumbnailButton
-- Decompile time: 11.01 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local UIBlox = require(Parent.UIBlox)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ControlState = UIBlox.Core.Control.Enum.ControlState
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Interactable = UIBlox.Core.Control.Interactable
local LoadableImage = UIBlox.App.Loading.LoadableImage
local getIconSize = UIBlox.App.ImageSet.getIconSize
local withStyle = UIBlox.Core.Style.withStyle
local HoverButtonBackground = require(script.Parent.HoverButtonBackground)
local u55 = getIconSize(IconSize.Large)
local u59 = UDim2.fromScale(0.4, 0.512)
local u63 = UDim2.fromOffset(64, 48)
local u67 = UDim2.fromScale(0.25, 0.33)
local v1 = Roact.Component:extend("ThumbnailButton")
v1.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.number),
    size = t.optional(t.UDim2),
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    itemKey = t.any,
    imageId = t.optional(t.string),
    isVideo = t.optional(t.boolean),
    useScaledPlayButton = t.optional(t.boolean),
    isSelected = t.optional(t.boolean),
    userInteractionEnabled = t.optional(t.boolean),
    onActivated = t.optional(t.callback),
    onPlayActivated = t.optional(t.callback),
})
v1.defaultProps = {
    imageId = "",
    isVideo = false,
    isSelected = false,
    userInteractionEnabled = true,
    size = UDim2.fromScale(1, 1),
}

function v1.init(a1) -- Line: 57; upvalues: ControlState (val)
    a1:setState({controlState = ControlState.Initialize})

    function a1.onStateChanged(a1_2, a2) -- Line: 62; upvalues: a1 (val)
        a1:setState({controlState = a2})
    end

    function a1.onActivated() -- Line: 68; upvalues: a1 (val)
        if a1.props.onActivated then
            a1.props.onActivated(a1.props.itemKey)
        end
    end

    function a1.onPlayActivated() -- Line: 74; upvalues: a1 (val)
        if a1.props.onPlayActivated then
            a1.props.onPlayActivated(a1.props.itemKey)
        end
    end
end

function v1:renderButton()
    -- Line: 81
    -- upvalues: u59 (val), u63 (val), withStyle (val), ControlState (val), Roact (val), Interactable (val)
    -- upvalues: LoadableImage (val), Button (val), ButtonType (val), Images (val), ImageSetLabel (val), u67 (val)
    -- upvalues: HoverButtonBackground (val)
    local useScaledPlayButton = self.props.useScaledPlayButton
    local u5 = if not useScaledPlayButton then u63 else u59

    return (withStyle(function(a1)
        -- Line: 90
        -- upvalues: self (val), ControlState (upval), Roact (upval), Interactable (upval), LoadableImage (upval)
        -- upvalues: Button (upval), ButtonType (upval), u5 (ref), useScaledPlayButton (val), Images (upval)
        -- upvalues: ImageSetLabel (upval), u67 (upval), HoverButtonBackground (upval)
        local v1
        local layoutOrder = self.props.layoutOrder
        local anchorPoint = self.props.anchorPoint
        local position = self.props.position
        local size = self.props.size
        local isSelected = self.props.isSelected
        local imageId = self.props.imageId
        local isVideo = self.props.isVideo
        local userInteractionEnabled = self.props.userInteractionEnabled
        local v2 = self.state.controlState == ControlState.Hover
        local BackgroundDefault = isSelected and a1.Theme.BackgroundDefault
            or a1.Theme.BackgroundUIDefault
        local createElement = Roact.createElement
        local v3 = Interactable
        local v4 = {
            LayoutOrder = layoutOrder,
            Size = size,
            AnchorPoint = anchorPoint,
            Position = position,
            AutoButtonColor = false,
            BackgroundColor3 = BackgroundDefault.Color,
            BackgroundTransparency = BackgroundDefault.Transparency,
            onStateChanged = self.onStateChanged,
            userInteractionEnabled = userInteractionEnabled,
        }
        v4[Roact.Event.Activated] = self.onActivated
        local v5 = {
            Corner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
        }
        local createElement_3 = Roact.createElement
        local v6 = LoadableImage
        local v7 = {
            useShimmerAnimationWhileLoading = true,
            ZIndex = -1,
            Size = UDim2.fromScale(1, 1),
            cornerRadius = UDim.new(0, 8),
            Image = imageId,
        }
        v5.Tile = createElement_3(v6, v7)

        if not isVideo then
            v1 = nil
        else
            local createElement_4 = Roact.createElement
            v7 = {
                buttonType = ButtonType.PrimaryContextual,
                size = u5,
                anchorPoint = Vector2.new(0.5, 0.5),
                position = UDim2.fromScale(0.5, 0.5),
                icon = if not useScaledPlayButton then Images["icons/common/play"] else nil,
                onActivated = self.onPlayActivated,
            }
            v1 = createElement_4(Button, v7)
        end

        v5.PlayButton = v1
        v5.PlayIcon = if not isVideo or not useScaledPlayButton then
            nil
        else
            Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Size = u67,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = Images["icons/common/play"],
                }
            )
        v5.HoverBackground = v2 and Roact.createElement(HoverButtonBackground) or nil

        return createElement(v3, v4, v5)
    end))
end

function v1.renderEmptyState(a1)
    -- Line: 151
    -- upvalues: withStyle (val), Roact (val), ImageSetLabel (val), u55 (val), Images (val)
    return withStyle(function(a1_2)
        -- Line: 152
        -- upvalues: a1 (val), Roact (upval), ImageSetLabel (upval), u55 (upval), Images (upval)
        return Roact.createElement(
            "Frame",
            {
                LayoutOrder = a1.props.layoutOrder,
                Size = a1.props.size,
                AnchorPoint = a1.props.anchorPoint,
                Position = a1.props.position,
                BackgroundColor3 = a1_2.Theme.BackgroundUIDefault.Color,
                BackgroundTransparency = a1_2.Theme.BackgroundUIDefault.Transparency,
            },
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 8)}
                ),
                Icon = Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(u55, u55),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Image = Images["icons/imageUnavailable"],
                        ImageColor3 = a1_2.Theme.UIDefault.Color,
                        ImageTransparency = a1_2.Theme.UIDefault.Transparency,
                    }
                ),
            }
        )
    end)
end

function v1.render(a1) -- Line: 182
    if a1.props.imageId == "" then
        return a1:renderEmptyState()
    end

    return a1:renderButton()
end

return v1