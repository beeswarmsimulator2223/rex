-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Modal.PartialPageModal
-- Decompile time: 4.16 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local ButtonStack = require(Parent.Button.ButtonStack)
local CloseButtonIcon = require(script.Parent.Enum.CloseButtonIcon)
local FitFrameVertical = (require(Parent_2.FitFrame)).FitFrameVertical
local ModalTitle = require(Parent_3.ModalTitle)
local ModalWindow = require(Parent_3.ModalWindow)
local v1 = Roact.PureComponent:extend("PartialPageModal")
local strictInterface = t.strictInterface
local v2 = {screenSize = t.Vector2}
v2[Roact.Children] = t.table
v2.position = t.optional(t.UDim2)
v2.anchorPoint = t.optional(t.Vector2)
v2.title = t.optional(t.string)
v2.titleBackgroundImageProps = t.optional(
    t.strictInterface({
        image = t.string,
        imageHeight = t.number,
        text = t.optional(t.string),
    })
)
v2.bottomPadding = t.optional(t.number)
v2.marginSize = t.optional(t.number)
v2.buttonStackProps = t.optional(ButtonStack.validateProps)
v2.footerContent = t.optional(t.callback)
v2.closeButtonIcon = t.optional(CloseButtonIcon.isEnumValue)
v2.onCloseClicked = t.optional(t.callback)
v2.contentPadding = t.optional(t.UDim)
v1.validateProps = strictInterface(v2)
v1.defaultProps = {marginSize = 24, closeButtonIcon = CloseButtonIcon.Close}

function v1.render(a1)
    -- Line: 66
    -- upvalues: ModalWindow (val), Roact (val), ModalTitle (val), FitFrameVertical (val), ButtonStack (val)
    local screenSize = a1.props.screenSize
    local v1 = a1.props.bottomPadding or 24

    if not ModalWindow:isFullWidth(screenSize.X) then
        v1 = 24
    end

    local createElement = Roact.createElement
    local v2 = {
        isFullHeight = false,
        screenSize = screenSize,
        position = a1.props.position,
        anchorPoint = a1.props.anchorPoint,
    }
    local v3 = {
        TitleContainer = Roact.createElement(
            ModalTitle,
            {
                title = a1.props.title,
                titleBackgroundImageProps = a1.props.titleBackgroundImageProps,
                closeButtonIcon = a1.props.closeButtonIcon,
                onCloseClicked = a1.props.onCloseClicked,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v4 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Position = UDim2.new(0, 0, 0, ModalTitle.TITLE_HEIGHT),
        width = UDim.new(1, 0),
        margin = {top = 0, left = 0, right = 0, bottom = v1},
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        contentPadding = a1.props.contentPadding,
    }
    local v5 = {
        MiddlContent = Roact.createElement(
            FitFrameVertical,
            {
                BackgroundTransparency = 1,
                width = UDim.new(1, -2 * a1.props.marginSize),
            },
            a1.props[Roact.Children]
        ),
    }
    local buttonStackProps = a1.props.buttonStackProps
        and Roact.createElement(
            FitFrameVertical,
            {BackgroundTransparency = 1, LayoutOrder = 2, width = UDim.new(1, 0)},
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24)}
                ),
                Roact.createElement(ButtonStack, a1.props.buttonStackProps),
            }
        )
    v5.Buttons = buttonStackProps
    v5.BottomFrame = if not a1.props.footerContent then
        nil
    else
        Roact.createElement(
            "Frame",
            {
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {FooterContent = a1.props.footerContent()}
        )
    v3.Content = createElement_3(FitFrameVertical, v4, v5)

    return createElement(ModalWindow, v2, v3)
end

return v1