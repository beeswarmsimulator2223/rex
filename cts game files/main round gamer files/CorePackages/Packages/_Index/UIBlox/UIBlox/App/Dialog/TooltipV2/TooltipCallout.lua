-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.TooltipV2.TooltipCallout
-- Decompile time: 19.74 ms

local Parent_5 = script.Parent
local Parent = Parent_5.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Parent_4 = Parent_3.Parent
local React = require(Parent_4.React)
local LuauPolyfill = require(Parent_4.LuauPolyfill)

require(Parent_5.Types)

local StyledTextLabel = require(Parent_2.Text.StyledTextLabel)
local Label = require(Parent_3.Core.ImageSet.ImageSetComponent).Label
local Button = require(Parent_2.Button.Button)
local ButtonType = require(Parent_2.Button.Enum.ButtonType)
local StandardButtonSize = require(Parent_3.Core.Button.Enum.StandardButtonSize)
local KeyLabel_2 = Parent_2.Menu.KeyLabel
local KeyLabel = require(KeyLabel_2.KeyLabel)

require(KeyLabel_2.Types)

local getKeyLabelWidth = require(KeyLabel_2.Utilities).getKeyLabelWidth
local useStyle = require(Parent_3.Core.Style.useStyle)
local Constants = require(Parent_5.Constants)
local GetTextSize = require(Parent_3.Core.Text.GetTextSize)
local TooltipOrientation = require(Parent.Tooltip.Enum.TooltipOrientation)
local IconButton = require(Parent_3.App.Button.IconButton)
local IconSize = require(Parent_3.App.ImageSet.Enum.IconSize)
local Images = require(Parent_3.App.ImageSet.Images)
local UIBloxConfig = require(Parent_3.UIBloxConfig)

local function product(a1, a2) -- Line: 32; types: a1: userdata, a2: userdata
    return Vector2.new(a1.X * a2.X, a1.Y * a2.Y)
end

function getOffsetPosition(a1, a2, a3, a4)
    -- Line: 37
    -- upvalues: Constants (val)
    -- types: a1: userdata, a2: userdata, a4: number
    local v1 = Constants.ORIENTATION_VECTOR[a3]
    local v2 = a2 + Vector2.new(a4, a4)

    return a1 + Vector2.new(v1.X * v2.X, v1.Y * v2.Y)
end

local function vectorToPosition(a1) -- Line: 44; types: a1: userdata
    return UDim2.fromOffset(a1.X, a1.Y)
end

local function getContentAnchorPoint(a1) -- Line: 50; upvalues: Constants (val)
    return (Vector2.new(0.5, 0.5)) - 0.5 * Constants.ORIENTATION_VECTOR[a1]
end

local function convertPadding(a1, a2) -- Line: 55; types: a1: number?, a2: number
    return UDim.new(0, a1 or a2)
end

local function addOffsets(a1, a2) -- Line: 60; upvalues: TooltipOrientation (val); types: a1: userdata, a2: table
    return a1
        + Vector2.new(a2[TooltipOrientation.Left] + a2[TooltipOrientation.Right], a2[TooltipOrientation.Top] + a2[TooltipOrientation.Bottom])
end

local function getHotkeysAndWidth(a1, a2, a3)
    -- Line: 68
    -- upvalues: React (val), KeyLabel (val), getKeyLabelWidth (val), Constants (val)
    -- types: a1: table?
    if a1 and #a1 ~= 0 then
        local v1 = {}
        local v2 = 0

        for i, v in ipairs(a1) do
            v1[i] = (React.createElement(
                KeyLabel,
                {keyCode = v, LayoutOrder = i}
            ))
            v2 = v2 + getKeyLabelWidth(v, a3)
        end

        v2 = v2 + Constants.HOTKEY_PADDING * (#a1 - 1)
        v2 = math.max(v2, a2)
        v1.Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, Constants.HOTKEY_PADDING),
            }
        )

        return (React.createElement(
            "Frame",
            {
                Name = "Hotkeys",
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromOffset(v2, 0),
            },
            v1
        )), v2
    end

    return nil, a2
end

return React.forwardRef(function(a1, a2)
    -- Line: 104
    -- upvalues: React (val), useStyle (val), Constants (val), GetTextSize (val), UIBloxConfig (val)
    -- upvalues: getHotkeysAndWidth (val), LuauPolyfill (val), ButtonType (val), StandardButtonSize (val), Button (val)
    -- upvalues: TooltipOrientation (val), Label (val), StyledTextLabel (val), IconButton (val), Images (val)
    -- upvalues: IconSize (val)
    local v1
    assert(a1.headerText or a1.bodyText, "Must supply either header or body")
    assert(not (a1.renderCustomComponents and a1.buttonProps), "renderCustomComponents and buttonProps are not compatible")

    local v2, u20 = React.useState(Vector2.zero)
    local v3 = useStyle()
    local textAlignment = a1.textAlignment or Enum.TextXAlignment.Left
    local v4 = Enum.HorizontalAlignment[textAlignment.Name]
    local Theme = v3.Theme
    local Font = v3.Font
    local Settings = v3.Settings
    local BaseSize = Font.BaseSize
    local CaptionHeader = Font.CaptionHeader
    local v5 = BaseSize * CaptionHeader.RelativeSize
    local MAX_WIDTH = Constants.MAX_WIDTH
    local PaddingLeft = a1.PaddingLeft or Constants.DEFAULT_PADDING
    local v6 = MAX_WIDTH - PaddingLeft
    local PaddingRight = a1.PaddingRight or Constants.DEFAULT_PADDING
    local v7 = v6 - PaddingRight
    v6 = Vector2.new(v7, (1 / 0))
    local v8 = 0
    local v9 = nil

    if a1.headerText then
        local v10 = Vector2.new(v7, 2 * v5)
        v1 = v10

        if a1.onClose then
            v1 = v1 - Vector2.new(Constants.CLOSE_BUTTON_SIZE, 0)
        end

        v8 = math.max(v8, (GetTextSize(a1.headerText, v5, CaptionHeader.Font, v1):Min(v10)).X)
    end

    local BodySmall = if not UIBloxConfig.enableTooltipV2BodyFontFix then
        Font.CaptionBody
    else
        Font.BodySmall
    v1 = nil

    if a1.bodyText then
        v8 = math.max(v8, (GetTextSize(a1.bodyText, BaseSize * BodySmall.RelativeSize, BodySmall.Font, v6)).X)
    end

    if a1.minContentWidth then
        v8 = math.max(v8, a1.minContentWidth)
    end

    local v11, v12 = getHotkeysAndWidth(a1.hotkeyCodes, v8, Font)
    local v13 = v11
    v8 = v12
    v11 = nil

    if a1.renderCustomComponents then
        v11 = {
            Content = a1.renderCustomComponents(v8),
            SizeConstraint = React.createElement(
                "UISizeConstraint",
                {MaxSize = v6}
            ),
        }
    elseif a1.buttonProps then
        v12 = LuauPolyfill.Object.assign(
            {},
            a1.buttonProps,
            {
                buttonType = ButtonType.PrimarySystem,
                standardSize = StandardButtonSize.XSmall,
                fontStyle = CaptionHeader,
            }
        )
        v11 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                }
            ),
            SizeContraint = React.createElement(
                "UISizeConstraint",
                {MinSize = Vector2.new(0, 28)}
            ),
            Button = React.createElement(Button, v12),
        }
    end

    v12 = v11
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 4,
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.new(0, v8, 0, 0),
                Name = if not a1.renderCustomComponents then "ButtonFrame" else "CustomComponents",
            },
            v11
        )
    local v14 = if not v13 or not v12 then
        v13 or v12
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.new(0, v8, 0, 0),
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = UDim.new(0, a1.listPadding or Constants.DEFAULT_LIST_PADDING),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                Hotkeys = v13,
                CustomContent = v12,
            }
        )
    local Large = if not a1.useLargeDropShadow then
        Constants.DropShadow.Small
    else
        Constants.DropShadow.Large
    local v15 = Constants.OPPOSITE_ORIENTATION[a1.orientation]
    local OFFSET = Large.OFFSET
    local v16 = v2
        + Vector2.new(OFFSET[TooltipOrientation.Left] + OFFSET[TooltipOrientation.Right], OFFSET[TooltipOrientation.Top] + OFFSET[TooltipOrientation.Bottom])
    local v17 = table.clone(Large.OFFSET)
    local v18 = Constants.CONTENT_TO_CARET_TIP - v17[v15]
    local v19 = math.max(0, v18)
    v17[v15] = v17[v15] + v19
    local v20 = Vector2.new(v17[TooltipOrientation.Left], v17[TooltipOrientation.Top])
    local v21 = Vector2.zero:Max(Constants.ORIENTATION_VECTOR[a1.orientation] * v19)
    local orientation_2 = a1.orientation
    local v22 = (Vector2.new(0.5, 0.5)) - 0.5 * Constants.ORIENTATION_VECTOR[orientation_2]
    local v23 = v20 + Vector2.new(v2.X * v22.X, v2.Y * v22.Y)
        - a1.contentOffsetVector
        + Constants.ORIENTATION_VECTOR[v15] * Constants.CONTENT_TO_CARET_CENTER
    local v24 = v2
        + Vector2.new(v17[TooltipOrientation.Left] + v17[TooltipOrientation.Right], v17[TooltipOrientation.Top] + v17[TooltipOrientation.Bottom])
    local v25 = math.floor(a1.distanceOffset + 0.5)
    local v26 = (getOffsetPosition(a1.triggerPointCenter, a1.triggerPointRadius, a1.orientation, Constants.CARET_DISTANCE + math.min(0, v18) + v25))
        + a1.contentOffsetVector
    local BackgroundUIDefault = Theme.BackgroundUIDefault
    local backgroundColor = a1.backgroundColor or BackgroundUIDefault.Color
    local backgroundTransparency = a1.backgroundTransparency or BackgroundUIDefault.Transparency
    local v27 = backgroundTransparency * Settings.PreferredTransparency
    local createElement_7 = React.createElement
    local v28 = {
        BorderSizePixel = 0,
        GroupTransparency = a1.transparency,
        Position = UDim2.fromOffset(v26.X, v26.Y),
        Size = UDim2.fromOffset(v24.X, v24.Y),
        AnchorPoint = (Vector2.new(0.5, 0.5)) - 0.5 * Constants.ORIENTATION_VECTOR[a1.orientation],
        BackgroundTransparency = if not a1.canvasBackground then 1 else a1.canvasBackground.Transparency,
        BackgroundColor3 = if not a1.canvasBackground then nil else a1.canvasBackground.Color,
    }
    local v29 = {
        Caret = React.createElement(
            Label,
            {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Image = Constants.CARET_IMAGE,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(v23.X, v23.Y),
                Size = Constants.CARET_SIZE,
                Rotation = Constants.CARET_ROTATION[a1.orientation],
                ImageColor3 = backgroundColor,
                ImageTransparency = v27,
            }
        ),
        DropShadow = React.createElement(
            Label,
            {
                BackgroundTransparency = 1,
                ZIndex = 1,
                Image = Large.IMAGE,
                ImageColor3 = Theme.DropShadow.Color,
                ImageTransparency = Theme.DropShadow.Transparency,
                Position = UDim2.fromOffset(v21.X, v21.Y),
                Size = UDim2.fromOffset(v16.X, v16.Y),
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Large.SLICE_CENTER,
            }
        ),
    }
    local createElement_10 = React.createElement
    local v30 = {
        AutomaticSize = Enum.AutomaticSize.XY,
        Position = UDim2.fromOffset(v20.X, v20.Y),
        BackgroundColor3 = backgroundColor,
        BackgroundTransparency = v27,
    }

    v30[React.Change.AbsoluteSize] = function(a1_2)
        -- Line: 293
        -- upvalues: u20 (val), a1 (val)
        -- types: a1_2: userdata
        u20(a1_2.AbsoluteSize)

        if a1.onContentSizeChanged then
            a1.onContentSizeChanged(a1_2.AbsoluteSize)
        end
    end

    v30.ref = a2
    v30.ZIndex = 2
    local v31 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = v4,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, a1.listPadding or Constants.DEFAULT_LIST_PADDING),
            }
        ),
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, a1.PaddingTop or Constants.DEFAULT_PADDING),
                PaddingBottom = UDim.new(0, a1.PaddingBottom or Constants.DEFAULT_PADDING),
                PaddingLeft = UDim.new(0, a1.PaddingLeft or Constants.DEFAULT_PADDING),
                PaddingRight = UDim.new(0, a1.PaddingRight or Constants.DEFAULT_PADDING),
            }
        ),
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = Constants.CORNER_RADIUS}
        ),
    }
    local headerText_2 = a1.headerText
        and React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 1,
                fluidSizing = false,
                lineHeight = 1,
                text = a1.headerText,
                fontStyle = CaptionHeader,
                colorStyle = Theme.TextEmphasis,
                textYAlignment = Enum.TextYAlignment.Center,
                textXAlignment = textAlignment,
                textTruncate = Enum.TextTruncate.AtEnd,
                size = UDim2.fromOffset(v9.X, v9.Y),
                richText = a1.enableHeaderRichText,
            }
        )
    v31.Header = headerText_2
    local bodyText_2 = a1.bodyText
        and React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 2,
                fluidSizing = false,
                lineHeight = 1,
                text = a1.bodyText,
                fontStyle = BodySmall,
                colorStyle = Theme.TextEmphasis,
                textYAlignment = Enum.TextYAlignment.Center,
                textXAlignment = textAlignment,
                textTruncate = Enum.TextTruncate.None,
                size = UDim2.fromOffset(v1.X, v1.Y),
                richText = a1.enableBodyRichText,
            }
        )
    v31.Body = bodyText_2
    v31.Additional = v14
    v29.Box = createElement_10("Frame", v30, v31)
    local v32 = false

    if a1.onClose ~= nil then
        v32 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 3,
                Size = UDim2.fromOffset(Constants.CLOSE_BUTTON_SIZE, Constants.CLOSE_BUTTON_SIZE),
                Position = UDim2.new(1, -(Constants.CLOSE_BUTTON_SIZE + Constants.CLOSE_BUTTON_PADDING * 2), 0, Constants.CLOSE_BUTTON_SIZE / 2),
            },
            {
                Button = React.createElement(
                    IconButton,
                    {
                        backgroundTransparency = 1,
                        icon = Images["icons/navigation/close"],
                        iconSize = IconSize.Small,
                        size = UDim2.new(1, 0, 1, 0),
                        onActivated = a1.onClose,
                    }
                ),
            }
        )
    end

    v29.CloseButton = v32

    return createElement_7("CanvasGroup", v28, v29)
end)