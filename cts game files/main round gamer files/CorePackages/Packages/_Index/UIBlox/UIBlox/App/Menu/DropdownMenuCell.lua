-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.DropdownMenuCell
-- Decompile time: 14.02 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Cryo = require(Parent_3.Cryo)
local Foundation = require(Parent_3.Foundation)
local Interactable = require(Core.Control.Interactable)
local ControlState = require(Core.Control.Enum.ControlState)
local withStyle = require(Core.Style.withStyle)
local useStyle = require(Parent_2.Core.Style.useStyle)
local withSelectionCursorProvider = require(Parent.SelectionImage.withSelectionCursorProvider)
local useCursorByType = require(Parent.SelectionCursor.useCursorByType)
local CursorType = require(Parent.SelectionCursor.CursorType)
local CursorKind = require(Parent.SelectionImage.CursorKind)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local Skeleton = Foundation.Skeleton
local IconSize = require(Parent.Constant.IconSize)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local validateImage = require(Core.ImageSet.Validator.validateImage)
local getContentStyle = require(Core.Button.getContentStyle)
local validateTypographyInfo = require(Core.Style.Validator.validateTypographyInfo)
local validateColorInfo = require(Core.Style.Validator.validateColorInfo)
local StyleDefaults = require(script.Parent.StyleDefaults)
local u94 = Roact.PureComponent:extend("DropdownMenuCell")

local function getColorFromMap(a1, a2) -- Line: 40; upvalues: ControlState (val)
    local v1 = a1[a2] or a1[ControlState.Default]
    return {Color = v1.Color, Transparency = v1.Transparency}
end

local function getButtonStyle(a1, a2, a3, a4, a5) -- Line: 48; upvalues: ControlState (val)
    local v1 = a1(a2, a3, a4)

    if a3 ~= ControlState.Disabled and a3 ~= ControlState.Pressed and a5 then
        v1.Transparency = 0.5 * v1.Transparency + 0.5
    end

    return v1
end

local function getButtonContentStyle(a1, a2, a3, a4, a5, a6) -- Line: 56; upvalues: ControlState (val)
    local v1 = a1(a2, a3, a4)

    if a3 ~= ControlState.Disabled and a3 ~= ControlState.Pressed then
        if a5 or not a6 then
            v1.Transparency = 0.5 * v1.Transparency + 0.5
        end
    end

    return v1
end

function u94.init(a1) -- Line: 68; upvalues: ControlState (val)
    a1:setState({controlState = ControlState.Initialize})

    function a1.onStateChanged(a1_2, a2) -- Line: 73; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end
end

local union = t.union
local interface = t.interface
local v1 = {}
v1[ControlState.Default] = t.string
local v2 = union(
    interface(v1),
    t.interface({[ControlState.Default] = validateColorInfo})
)
u94.validateProps = t.interface({
    icon = t.optional(validateImage),
    text = t.optional(t.string),
    textFont = t.optional(validateTypographyInfo),
    buttonImage = validateImage,
    buttonStateColorMap = v2,
    contentStateColorMap = v2,
    textStateColorMap = t.optional(v2),
    iconStateColorMap = t.optional(v2),
    isDisabled = t.optional(t.boolean),
    isActivated = t.optional(t.boolean),
    hasContent = t.optional(t.boolean),
    isLoading = t.optional(t.boolean),
    onActivated = t.callback,
    onStateChanged = t.optional(t.callback),
    userInteractionEnabled = t.optional(t.boolean),
    iconSize = t.optional(t.number),
    containerPadding = t.optional(
        t.strictInterface({left = t.number, right = t.number})
    ),
    iconTextSpacing = t.optional(t.number),
    border = t.optional(
        t.strictInterface({cornerRadius = t.number, size = t.number})
    ),
    enableTokenOverride = t.optional(t.boolean),
    selectionOrder = t.optional(t.number),
    selectionCursor = t.optional(t.any),
})
u94.defaultProps = {
    isDisabled = false,
    isLoading = false,
    iconTextSpacing = 5,
    enableTokenOverride = false,
    SliceCenter = Rect.new(8, 8, 9, 9),
    iconSize = IconSize.Regular,
    containerPadding = {left = 12, right = 20},
    border = {cornerRadius = 8, size = 1},
}

function u94.render(a1)
    -- Line: 186
    -- upvalues: withStyle (val), withSelectionCursorProvider (val), t (val), CursorKind (val), getColorFromMap (val)
    -- upvalues: getContentStyle (val), ControlState (val), Roact (val), Skeleton (val), GenericTextLabel (val)
    -- upvalues: ImageSetComponent (val), Cryo (val), Interactable (val)
    return withStyle(function(a1_2)
        -- Line: 187
        -- upvalues: withSelectionCursorProvider (upval), t (upval), a1 (val), CursorKind (upval)
        -- upvalues: getColorFromMap (upval), getContentStyle (upval), ControlState (upval), Roact (upval)
        -- upvalues: Skeleton (upval), GenericTextLabel (upval), ImageSetComponent (upval), Cryo (upval)
        -- upvalues: Interactable (upval)
        return withSelectionCursorProvider(function(a1_3)
            -- Line: 188
            -- upvalues: t (upval), a1_2 (val), a1 (upval), CursorKind (upval), getColorFromMap (upval)
            -- upvalues: getContentStyle (upval), ControlState (upval), Roact (upval), Skeleton (upval)
            -- upvalues: GenericTextLabel (upval), ImageSetComponent (upval), Cryo (upval), Interactable (upval)
            local v1, v2, v3, v4, v5
            assert(t.table(a1_2), "Style provider is missing.")

            local controlState = a1.state.controlState
            local text = a1.props.text
            local icon = a1.props.icon
            local iconSize = a1.props.iconSize
            local containerPadding = a1.props.containerPadding
            local iconTextSpacing = a1.props.iconTextSpacing
            local isLoading = a1.props.isLoading
            local isDisabled = a1.props.isDisabled
            local buttonStateColorMap = a1.props.buttonStateColorMap
            local contentStateColorMap = a1.props.contentStateColorMap
            local v6 = a1.props.textStateColorMap or contentStateColorMap
            local v7 = a1.props.iconStateColorMap or contentStateColorMap

            if isLoading then
                isDisabled = true
            end

            local selectionCursor = a1.props.selectionCursor
                or a1_3 and a1_3(CursorKind.RoundedRectNoInset)
            local v8 = if not a1.props.enableTokenOverride then getContentStyle else getColorFromMap
            local isActivated = a1.props.isActivated
            local v9 = v8(buttonStateColorMap, controlState, a1_2)

            if controlState ~= ControlState.Disabled
                and controlState ~= ControlState.Pressed
                and isActivated then
                v9.Transparency = 0.5 * v9.Transparency + 0.5
            end

            local v10 = text

            if v10 then
                local isActivated_2 = a1.props.isActivated
                local hasContent = a1.props.hasContent
                v10 = v8(v6, controlState, a1_2)

                if controlState ~= ControlState.Disabled and controlState ~= ControlState.Pressed then
                    if isActivated_2 or not hasContent then
                        v10.Transparency = 0.5 * v10.Transparency + 0.5
                    end
                end
            end

            local v11 = icon

            if v11 then
                local isActivated_3 = a1.props.isActivated
                v11 = v8(v7, controlState, a1_2)

                if controlState ~= ControlState.Disabled
                    and controlState ~= ControlState.Pressed
                    and isActivated_3 then
                    v11.Transparency = 0.5 * v11.Transparency + 0.5
                end
            end

            local buttonImage = a1.props.buttonImage
            local textFont = if not a1.props.enableTokenOverride then
                a1_2.Font.Header2
            else
                a1.props.textFont
            local right = if icon == nil then
                containerPadding.right
            else
                iconSize + iconTextSpacing + containerPadding.right

            if not isLoading then
                v2 = a1.props[Roact.Children]

                if not v2 then
                    v2 = {
                        TextContainer = Roact.createElement(
                            "Frame",
                            {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                            {
                                UIListLayout = Roact.createElement(
                                    "UIListLayout",
                                    {
                                        FillDirection = Enum.FillDirection.Horizontal,
                                        VerticalAlignment = Enum.VerticalAlignment.Center,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                    }
                                ),
                                Padding = Roact.createElement(
                                    "UIPadding",
                                    {PaddingLeft = UDim.new(0, containerPadding.left)}
                                ),
                                Text = if not text then
                                    nil
                                else
                                    Roact.createElement(
                                        GenericTextLabel,
                                        {
                                            BackgroundTransparency = 1,
                                            LayoutOrder = 1,
                                            TextWrapped = false,
                                            Text = text,
                                            fontStyle = textFont,
                                            colorStyle = v10,
                                            Size = UDim2.new(1, -right, 1, 0),
                                            TextTruncate = Enum.TextTruncate.AtEnd,
                                            TextXAlignment = Enum.TextXAlignment.Left,
                                        }
                                    ),
                            }
                        ),
                    }
                    local createElement_6 = Roact.createElement
                    v5 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
                    local v12 = {
                        UIListLayout = Roact.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                            }
                        ),
                    }
                    v12.Padding = Roact.createElement(
                        "UIPadding",
                        {PaddingRight = UDim.new(0, containerPadding.right)}
                    )
                    local v13 = icon
                        and Roact.createElement(
                            ImageSetComponent.Label,
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 2,
                                Size = UDim2.fromOffset(iconSize, iconSize),
                                Image = icon,
                                ImageColor3 = v11.Color,
                                ImageTransparency = v11.Transparency,
                            }
                        )
                        or nil
                    v12.Icon = v13
                    v2.IconContainer = createElement_6("Frame", v5, v12)
                end

                v1 = v2
            else
                v1 = {
                    isLoadingShimmer = Roact.createElement(
                        Skeleton,
                        {Size = UDim2.fromScale(1, 1)}
                    ),
                }
            end

            v2 = {
                isActivated = Cryo.None,
                hasContent = Cryo.None,
                icon = Cryo.None,
                text = Cryo.None,
                textFont = Cryo.None,
                buttonImage = Cryo.None,
                buttonStateColorMap = Cryo.None,
                contentStateColorMap = Cryo.None,
                textStateColorMap = Cryo.None,
                iconStateColorMap = Cryo.None,
                iconSize = Cryo.None,
                containerPadding = Cryo.None,
                iconTextSpacing = Cryo.None,
                border = Cryo.None,
                enableTokenOverride = Cryo.None,
                onActivated = Cryo.None,
                isLoading = Cryo.None,
            }
            v2[Roact.Children] = Cryo.None
            v2.isDisabled = isDisabled
            v2.onStateChanged = a1.onStateChanged
            v2.userInteractionEnabled = a1.props.userInteractionEnabled
            v2.ScaleType = Enum.ScaleType.Slice
            v2.BackgroundTransparency = 1
            v2.AutoButtonColor = false
            v2.selectionCursor = Cryo.None
            v2.SelectionImageObject = selectionCursor
            v2.SelectionOrder = a1.props.selectionOrder
            v2[Roact.Event.Activated] = a1.props.onActivated

            if not a1.props.enableTokenOverride then
                v5 = UDim2.new(1, 0, 1, 0)
                v4 = {}
                v3 = Cryo.Dictionary.join(
                    a1.props,
                    {
                        Image = buttonImage,
                        ImageColor3 = v9.Color,
                        ImageTransparency = v9.Transparency,
                    },
                    v2
                )
            else
                local size = a1.props.border.size
                v5 = UDim2.new(1, -2 * size, 1, -2 * size)
                v4 = {
                    UIStroke = Roact.createElement(
                        "UIStroke",
                        {
                            Color = v9.Color,
                            Transparency = v9.Transparency,
                            Thickness = size,
                        }
                    ),
                    UICorner = Roact.createElement(
                        "UICorner",
                        {
                            CornerRadius = UDim.new(0, a1.props.border.cornerRadius),
                        }
                    ),
                }
                v3 = Cryo.Dictionary.join(a1.props, v2)
            end

            return Roact.createElement(
                Interactable,
                v3,
                {
                    ButtonContent = Roact.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = v5},
                        Cryo.Dictionary.join(v4, v1)
                    ),
                }
            )
        end)
    end)
end

return function(a1)
    -- Line: 383
    -- upvalues: useCursorByType (val), CursorType (val), Cryo (val), useStyle (val), StyleDefaults (val), Roact (val)
    -- upvalues: u94 (val)
    local v1 = Cryo.Dictionary.join(
        a1,
        {selectionCursor = useCursorByType(CursorType.RoundedRectNoInset)}
    )

    if a1.enableTokenOverride then
        v1 = Cryo.Dictionary.join(StyleDefaults.getDropdownMenuCellDefaultTokens((useStyle())), a1)
    end

    return Roact.createElement(u94, v1)
end