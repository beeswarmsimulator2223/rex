-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.Cell
-- Decompile time: 16.63 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local withStyle = require(Parent.Core.Style.withStyle)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local withSelectionCursorProvider = require(Parent.App.SelectionImage.withSelectionCursorProvider)
local CursorKind = require(Parent.App.SelectionImage.CursorKind)

require(Parent.App.Style.StyleTypes)

local Object = (require(Parent_2.LuauPolyfill)).Object
local ImageSetComponent = require(Parent_2.UIBlox.Core.ImageSet.ImageSetComponent)
local Images = require(Parent_2.UIBlox.App.ImageSet.Images)
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local divideTransparency = require(Parent.Utility.divideTransparency)
local validateFontInfo = require(Parent_2.UIBlox.Core.Style.Validator.validateFontInfo)
local ControlState = require(Parent_2.UIBlox.Core.Control.Enum.ControlState)
local KeyLabel = require(script.Parent.KeyLabel.KeyLabel)
local RoundedFrame = require(script.Parent.RoundedFrame)
local Interactable = require(Parent.Core.Control.Interactable)
local u93 = Images["component_assets/circle_17"]
local v1 = Roact.PureComponent:extend("Cell")
v1.validateProps = t.strictInterface({
    icon = t.optional(t.union(t.table, t.string)),
    text = t.string,
    onActivated = t.callback,
    keyCodeLabel = t.optional(
        t.union(
            t.enum(Enum.KeyCode),
            t.strictInterface({key = t.enum(Enum.KeyCode), axis = t.optional(t.string)})
        )
    ),
    selected = t.optional(t.boolean),
    iconColorOverride = t.optional(t.Color3),
    textColorOverride = t.optional(t.Color3),
    elementHeight = t.integer,
    hasRoundTop = t.boolean,
    hasRoundBottom = t.boolean,
    hasDivider = t.boolean,
    disabled = t.optional(t.boolean),
    stayOnActivated = t.optional(t.boolean),
    renderRightSideGadget = t.optional(t.callback),
    rightSideGadgetSize = t.optional(t.Vector2),
    leftPaddingOffset = t.optional(t.number),
    layoutOrder = t.integer,
    setButtonRef = t.optional(t.union(t.callback, t.table)),
    cursorKind = t.optional(CursorKind.isEnumValue),
    isElementBackgroundVisible = t.optional(t.boolean),
    dividerOffset = t.optional(t.number),
    dividerSize = t.optional(t.number),
    fontStyle = t.optional(t.union(t.string, validateFontInfo)),
    iconSize = t.optional(t.integer),
    selectedIconSize = t.optional(t.integer),
    iconPaddingLeft = t.optional(t.integer),
    textPadding = t.optional(
        t.strictInterface({left = t.integer, right = t.integer})
    ),
    selectedIconPaddingRight = t.optional(t.integer),
    keyLabelPaddingRight = t.optional(t.integer),
    textOnlyPadding = t.optional(t.integer),
    borderCornerRadius = t.optional(t.integer),
    background = t.optional(validateColorInfo),
    selectionOrder = t.optional(t.number),
    selectionCursor = t.optional(t.table),
})
v1.defaultProps = {
    selected = false,
    disabled = false,
    leftPaddingOffset = 0,
    isElementBackgroundVisible = true,
    dividerOffset = 0,
    dividerSize = 1,
    iconSize = 36,
    selectedIconSize = 16,
    iconPaddingLeft = 12,
    selectedIconPaddingRight = 24,
    textOnlyPadding = 24,
    keyLabelPaddingRight = 16,
    borderCornerRadius = 4,
    textPadding = {left = 12, right = 12},
}

function v1.init(a1) -- Line: 134; upvalues: ControlState (val)
    a1.state = {keyLabelWidth = 0, controlState = ControlState.Default}

    function a1.keyLabelSizeChanged(a1_2) -- Line: 141; upvalues: a1 (val)
        a1:setState({keyLabelWidth = a1_2.AbsoluteSize.X})
    end

    function a1.setControlState(a1_2) -- Line: 147; upvalues: a1 (val)
        a1:setState({controlState = a1_2})
    end

    function a1.onStateChanged(a1_2, a2) -- Line: 153; upvalues: a1 (val)
        a1.setControlState(a2)
    end
end

function v1:getImageProperties() -- Line: 158; upvalues: u93 (val), Images (val)
    local ImageRectSize = u93.ImageRectSize
    local ImageRectOffset = u93.ImageRectOffset
    local v1 = 8 * Images.ImagesResolutionScale
    local v2 = 8 * Images.ImagesResolutionScale
    local v3 = Rect.new(v1, v2, ImageRectSize.x - v1, ImageRectSize.y - v2)
    local X = ImageRectSize.X
    local v4 = math.floor(X / 2)

    if self.props.hasRoundTop and self.props.hasRoundBottom then
        return ImageRectSize, ImageRectOffset, v3
    end

    if self.props.hasRoundTop then
        return (Vector2.new(X, v4)), ImageRectOffset, (Rect.new(v4 - 1, v4 - 1, v4 + 1, v4))
    end

    if self.props.hasRoundBottom then
        return (Vector2.new(X, v4)), ImageRectOffset + Vector2.new(0, v4),
            (Rect.new(v4 - 1, 0, v4 + 1, 1))
    end

    return (Vector2.new(1, 1)), ImageRectOffset + Vector2.new(v4, v4), (Rect.new(0, 0, 0, 0))
end

function v1:renderRoundedBackground(a2, a3)
    -- Line: 192
    -- upvalues: Roact (val), RoundedFrame (val)
    -- types: self: table, a2: number
    local v1 = UDim.new(0, self.props.borderCornerRadius)
    return Roact.createElement(
        RoundedFrame,
        {
            zIndex = a2,
            background = a3,
            topCornerRadius = if not self.props.hasRoundTop then nil else v1,
            bottomCornerRadius = if not self.props.hasRoundBottom then nil else v1,
        }
    )
end

function v1.renderWithSelectionCursor(a1, a2)
    -- Line: 202
    -- upvalues: withStyle (val), ControlState (val), divideTransparency (val), Object (val), Roact (val)
    -- upvalues: ImageSetComponent (val), GenericTextLabel (val), KeyLabel (val), Images (val), Interactable (val)
    return withStyle(function(a1_2)
        -- Line: 203
        -- upvalues: a1 (val), ControlState (upval), divideTransparency (upval), Object (upval), Roact (upval)
        -- upvalues: ImageSetComponent (upval), GenericTextLabel (upval), KeyLabel (upval), Images (upval)
        -- upvalues: Interactable (upval)
        local createElement_11, createFragment, keyCodeLabel, v1, v2, v3, v4
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local Settings = a1_2.Settings
        local textOnlyPadding = a1.props.textOnlyPadding

        if a1.props.icon then
            textOnlyPadding = a1.props.iconPaddingLeft
        end

        local iconPaddingLeft = textOnlyPadding + a1.props.leftPaddingOffset
        local keyLabelPaddingRight = 0

        if a1.props.keyCodeLabel then
            keyLabelPaddingRight = a1.props.keyLabelPaddingRight
        elseif a1.props.selected then
            keyLabelPaddingRight = a1.props.selectedIconPaddingRight
        end

        local BackgroundOnPress = {Transparency = 1, Color = Color3.new(1, 1, 1)}

        if a1.state.controlState == ControlState.Pressed then
            BackgroundOnPress = Theme.BackgroundOnPress
        elseif a1.state.controlState == ControlState.Hover then
            BackgroundOnPress = Theme.BackgroundOnHover
        end

        local v5, v6, v7 = a1:getImageProperties()
        local v8 = 0
        local v9 = true

        if a1.props.rightSideGadgetSize == nil then
            if a1.props.icon then
                v9 = false
                iconPaddingLeft = a1.props.iconPaddingLeft
                v8 = a1.props.iconPaddingLeft + a1.props.iconSize
            end

            if a1.props.selected then
                v9 = false
                v8 = v8 + a1.props.selectedIconSize + a1.props.selectedIconPaddingRight
            end

            if a1.props.keyCodeLabel then
                v9 = false
                v8 = v8 + a1.props.keyLabelPaddingRight + a1.state.keyLabelWidth
            end

            v8 = if not v9 then
                v8 + a1.props.textPadding.left + a1.props.textPadding.right
            else
                v8 + a1.props.textOnlyPadding * 2
        else
            v8 = a1.props.rightSideGadgetSize.X + a1.props.iconPaddingLeft
                + a1.props.iconSize
                + a1.props.textPadding.left
        end

        local TextEmphasis = Theme.TextEmphasis

        if a1.props.textColorOverride then
            TextEmphasis = {
                Color = a1.props.textColorOverride,
                Transparency = Theme.TextEmphasis.Transparency,
            }
        end

        if a1.state.controlState == ControlState.Pressed or a1.props.disabled then
            TextEmphasis = {
                Color = TextEmphasis.Color,
                Transparency = divideTransparency(Theme.TextEmphasis.Transparency, 2),
            }
        end

        local BackgroundUIDefault = Theme.BackgroundUIDefault
        local v10 = Object.assign(
            {},
            {
                Color = BackgroundUIDefault.Color,
                Transparency = BackgroundUIDefault.Transparency,
            },
            a1.props.background
        )
        v10.Transparency = v10.Transparency * Settings.PreferredTransparency
        local v11 = {
            Background = if not a1.props.isElementBackgroundVisible then
                nil
            else
                a1:renderRoundedBackground(-1, v10),
        }
        v11.Divider = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundColor3 = Theme.Divider.Color,
                BackgroundTransparency = Theme.Divider.Transparency,
                Size = UDim2.new(1, -a1.props.dividerOffset, 0, a1.props.dividerSize),
                Position = UDim2.new(0, a1.props.dividerOffset, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
                Visible = a1.props.hasDivider,
            }
        )
        v11.StateOverlay = a1:renderRoundedBackground(2, BackgroundOnPress)
        local createElement_2 = Roact.createElement
        local v12 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
        local v13 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, a1.props.textPadding.left),
                }
            ),
        }
        local createElement_4 = Roact.createElement
        local v14 = {PaddingLeft = UDim.new(0, iconPaddingLeft)}
        v13.LeftPadding = createElement_4("UIPadding", v14)
        local icon = a1.props.icon

        if icon then
            local createElement_5 = Roact.createElement
            local Label = ImageSetComponent.Label
            v14 = {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Image = a1.props.icon,
                Size = UDim2.fromOffset(a1.props.iconSize, a1.props.iconSize),
            }
            local iconColorOverride = a1.props.iconColorOverride or Theme.IconEmphasis.Color
            v14.ImageColor3 = iconColorOverride
            v14.ImageTransparency = divideTransparency(Theme.IconEmphasis.Transparency, if not a1.props.disabled then 1 else 2)
            icon = createElement_5(Label, v14)
        end

        v13.Icon = icon
        local createElement_6 = Roact.createElement
        v14 = {BackgroundTransparency = 1, TextWrapped = false, LayoutOrder = 2}
        local fontStyle = a1.props.fontStyle or Font.Header2
        v14.fontStyle = fontStyle
        v14.colorStyle = TextEmphasis
        v14.Size = UDim2.new(1, -v8, 1, 0)
        v14.Text = a1.props.text
        v14.TextTruncate = Enum.TextTruncate.AtEnd
        v14.TextXAlignment = Enum.TextXAlignment.Left
        v13.Text = createElement_6(GenericTextLabel, v14)
        v11.LeftAlignedContent = createElement_2("Frame", v12, v13)
        local createElement_7 = Roact.createElement
        v12 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
        v13 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, a1.props.textPadding.right),
                }
            ),
        }
        v13.RightPadding = Roact.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, keyLabelPaddingRight)}
        )

        if not a1.props.renderRightSideGadget or not a1.props.rightSideGadgetSize then
            createFragment = Roact.createFragment
            v2 = {}
            keyCodeLabel = a1.props.keyCodeLabel

            if keyCodeLabel then
                createElement_11 = Roact.createElement
                v3 = KeyLabel
                v4 = {keyCode = a1.props.keyCodeLabel, LayoutOrder = 2}
                v4[Roact.Change.AbsoluteSize] = a1.keyLabelSizeChanged
                keyCodeLabel = createElement_11(v3, v4)
            end

            v2.KeyLabel = keyCodeLabel
            v2.SelectedIcon = Roact.createElement(
                ImageSetComponent.Label,
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Image = Images["icons/status/success_small"],
                    Size = UDim2.fromOffset(a1.props.selectedIconSize, a1.props.selectedIconSize),
                    ImageColor3 = Theme.IconEmphasis.Color,
                    ImageTransparency = Theme.IconEmphasis.Transparency,
                    Visible = a1.props.selected,
                }
            )
            v1 = createFragment(v2)
        else
            v1 = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 3,
                    Size = UDim2.fromOffset(a1.props.rightSideGadgetSize.X, a1.props.rightSideGadgetSize.Y),
                },
                a1.props.renderRightSideGadget()
            )

            if not v1 then
                createFragment = Roact.createFragment
                v2 = {}
                keyCodeLabel = a1.props.keyCodeLabel

                if keyCodeLabel then
                    createElement_11 = Roact.createElement
                    v3 = KeyLabel
                    v4 = {keyCode = a1.props.keyCodeLabel, LayoutOrder = 2}
                    v4[Roact.Change.AbsoluteSize] = a1.keyLabelSizeChanged
                    keyCodeLabel = createElement_11(v3, v4)
                end

                v2.KeyLabel = keyCodeLabel
                v2.SelectedIcon = Roact.createElement(
                    ImageSetComponent.Label,
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        Image = Images["icons/status/success_small"],
                        Size = UDim2.fromOffset(a1.props.selectedIconSize, a1.props.selectedIconSize),
                        ImageColor3 = Theme.IconEmphasis.Color,
                        ImageTransparency = Theme.IconEmphasis.Transparency,
                        Visible = a1.props.selected,
                    }
                )
                v1 = createFragment(v2)
            end
        end

        v13.RightSideContent = v1
        v11.RightAlignedContent = createElement_7("Frame", v12, v13)
        local createElement_13 = Roact.createElement
        local v15 = Interactable
        v12 = {
            Size = UDim2.new(1, 0, 0, a1.props.elementHeight),
            BackgroundTransparency = 1,
            Image = nil,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = v7,
            ImageRectSize = v5,
            ImageRectOffset = v6,
            SliceScale = 1 / Images.ImagesResolutionScale,
            ImageTransparency = 1,
            ImageColor3 = v10.Color,
            AutoButtonColor = false,
            LayoutOrder = a1.props.layoutOrder,
            BorderSizePixel = 0,
        }
        v12[Roact.Ref] = a1.props.setButtonRef
        v12.SelectionImageObject = a1.props.selectionCursor
        v12.SelectionOrder = a1.props.selectionOrder
        v12.onStateChanged = a1.onStateChanged
        v12[Roact.Event.Activated] = a1.props.onActivated
        v12.isDisabled = a1.props.disabled

        return createElement_13(v15, v12, v11)
    end)
end

function v1.render(a1) -- Line: 417; upvalues: withSelectionCursorProvider (val)
    return withSelectionCursorProvider(function(a1_2) -- Line: 418; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return v1