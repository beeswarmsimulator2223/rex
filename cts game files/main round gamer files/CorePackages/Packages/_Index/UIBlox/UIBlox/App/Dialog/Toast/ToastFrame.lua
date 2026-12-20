-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Toast.ToastFrame
-- Decompile time: 8.11 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Cryo = require(Parent_3.Cryo)
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local ToastIcon = require(Parent_4.ToastIcon)
local ToastText = require(Parent_4.ToastText)
local Button = require(Parent.Button.Button)
local ButtonType = require(Parent.Button.Enum.ButtonType)
local StandardButtonSize = require(Parent_2.Core.Button.Enum.StandardButtonSize)
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local v1 = Roact.PureComponent:extend("ToastFrame")
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    buttonProps = t.optional(
        t.strictInterface({
            buttonDimensions = t.Vector2,
            buttonText = t.string,
            onActivated = t.callback,
        })
    ),
    iconProps = t.optional(ToastIcon.validateProps),
    iconChildren = t.optional(t.table),
    isCompact = t.optional(t.boolean),
    layoutOrder = t.optional(t.integer),
    padding = t.numberMin(0),
    position = t.optional(t.UDim2),
    size = t.UDim2,
    subtitleTextProps = t.optional(ToastText.validateProps),
    textFrameSize = t.UDim2,
    titleTextProps = ToastText.validateProps,
    buttonType = t.optional(ButtonType.isEnumValue),
})
v1.defaultProps = {padding = 0, size = UDim2.new(1, 0, 1, 0), textFrameSize = UDim2.new(1, 0, 1, 0)}

local function renderToastIcon(a1, a2) -- Line: 48; upvalues: Roact (val), ToastIcon (val), Cryo (val)
    if not a1 then
        return nil
    end

    if type(a1.Image) == "function" then
        return a1.Image(a1)
    end

    return Roact.createElement(
        ToastIcon,
        Cryo.Dictionary.join(
            a1,
            {LayoutOrder = 1}
        ),
        a2
    )
end

function v1.render(a1)
    -- Line: 65
    -- upvalues: ButtonType (val), UIBloxConfig (val), Roact (val), renderToastIcon (val), ToastText (val), Cryo (val)
    -- upvalues: Button (val), StandardButtonSize (val)
    local buttonProps = a1.props.buttonProps
    local buttonText = buttonProps and buttonProps.buttonText
    local Y = buttonProps and buttonProps.buttonDimensions.Y
    local X = buttonProps and buttonProps.buttonDimensions.X
    local v1 = nil

    if buttonProps then
        v1 = buttonProps.buttonType or ButtonType.PrimarySystem
    end

    local isCompact = a1.props.isCompact
    local iconProps = a1.props.iconProps
    local onActivated = buttonProps and buttonProps.onActivated
    local padding = a1.props.padding
    local subtitleTextProps = a1.props.subtitleTextProps
    local v2 = if not UIBloxConfig.useFoundationToastButtonSizing then 0 else padding
    local Center = if subtitleTextProps then
        if not isCompact then Enum.VerticalAlignment.Center else Enum.VerticalAlignment.Top
    else
        Enum.VerticalAlignment.Center
    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        AnchorPoint = a1.props.anchorPoint,
        LayoutOrder = a1.props.layoutOrder,
        Position = a1.props.position,
        Size = a1.props.size,
    }
    local v4 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = if not isCompact then
                    Enum.FillDirection.Horizontal
                else
                    Enum.FillDirection.Vertical,
                Padding = UDim.new(0, padding),
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = if not isCompact then
                    Enum.HorizontalAlignment.Left
                else
                    Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local v5 = false

    if padding > 0 then
        v5 = Roact.createElement(
            "UIPadding",
            {
                PaddingBottom = UDim.new(0, padding),
                PaddingLeft = UDim.new(0, padding),
                PaddingRight = UDim.new(0, padding),
                PaddingTop = UDim.new(0, padding),
            }
        )
    end

    v4.UIPadding = v5
    local createElement_4 = Roact.createElement
    local v6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        LayoutOrder = 1,
        AnchorPoint = a1.props.anchorPoint,
        Position = a1.props.position,
    }
    local size = if not buttonProps then
        a1.props.size
    else
        if not isCompact then
            UDim2.new(1, -X - v2, 1, 0)
        else
            UDim2.new(1, 0, 1, -Y - v2)
    v6.Size = size
    v4.ToastMessageFrame = createElement_4(
        "Frame",
        v6,
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, padding),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Center
                        or (if not isCompact then
                            Enum.VerticalAlignment.Center
                        else
                            Enum.VerticalAlignment.Top),
                }
            ),
            ToastIcon = renderToastIcon(iconProps, a1.props.iconChildren),
            ToastTextFrame = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 2, Size = a1.props.textFrameSize},
                {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    ToastTitle = Roact.createElement(
                        ToastText,
                        Cryo.Dictionary.join(
                            a1.props.titleTextProps,
                            {LayoutOrder = 1}
                        )
                    ),
                    ToastSubtitle = subtitleTextProps
                        and Roact.createElement(
                            ToastText,
                            Cryo.Dictionary.join(
                                subtitleTextProps,
                                {LayoutOrder = 2}
                            )
                        ),
                }
            ),
        }
    )
    v4.ToastButton = buttonProps
        and Roact.createElement(
            Button,
            {
                layoutOrder = 2,
                buttonType = v1,
                fitContent = not isCompact,
                maxWidth = if isCompact then nil else buttonProps.buttonDimensions.X,
                onActivated = onActivated,
                standardSize = StandardButtonSize.Small,
                text = buttonText,
            }
        )

    return createElement("Frame", v3, v4)
end

return v1