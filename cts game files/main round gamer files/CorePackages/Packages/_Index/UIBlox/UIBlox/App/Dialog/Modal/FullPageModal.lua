-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Modal.FullPageModal
-- Decompile time: 5.50 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local FitFrameVertical = require(Parent_3.FitFrame).FitFrameVertical
local ButtonStack = require(Parent.Button.ButtonStack)
local ModalTitle = require(Parent_4.ModalTitle)
local ModalWindow = require(Parent_4.ModalWindow)
local v1 = Roact.PureComponent:extend("FullPageModal")
local strictInterface = t.strictInterface
local v2 = {screenSize = t.Vector2}
v2[Roact.Children] = t.table
v2.position = t.optional(t.UDim2)
v2.title = t.optional(t.string)
v2.marginSize = t.optional(t.number)
v2.buttonStackProps = t.optional(t.table)
v2.footerContent = t.optional(t.callback)
v2.onCloseClicked = t.optional(t.callback)
v2.distanceFromTop = t.optional(t.number)
v1.validateProps = strictInterface(v2)
v1.defaultProps = {marginSize = 24, distanceFromTop = 0}

function v1.init(a1) -- Line: 55; upvalues: ModalTitle (val), UIBloxConfig (val), Roact (val)
    a1.state = {
        buttonFrameSize = Vector2.new(0, 0),
        footerContentSize = Vector2.new(0, 0),
        titleContainerSize = Vector2.new(0, ModalTitle:GetHeight()),
    }
    a1.buttonFrameRef = if not UIBloxConfig.didMountUpdateFullPageModal then
        nil
    else
        Roact.createRef()

    function a1.changeButtonFrameSize(a1_2) -- Line: 63; upvalues: a1 (val)
        if a1.state.buttonFrameSize ~= a1_2.AbsoluteSize then
            a1:setState({buttonFrameSize = a1_2.AbsoluteSize})
        end
    end

    a1.footerContentRef = if not UIBloxConfig.didMountUpdateFullPageModal then
        nil
    else
        Roact.createRef()

    function a1.changeFooterContentSize(a1_2) -- Line: 72; upvalues: a1 (val)
        if a1.state.footerContentSize ~= a1_2.AbsoluteSize then
            a1:setState({footerContentSize = a1_2.AbsoluteSize})
        end
    end

    function a1.changeTitleContainerSize(a1_2) -- Line: 80; upvalues: a1 (val)
        if a1.state.titleContainerSize ~= a1_2.AbsoluteSize then
            a1:setState({titleContainerSize = a1_2.AbsoluteSize})
        end
    end
end

if UIBloxConfig.didMountUpdateFullPageModal then
    function v1.didMount(a1) -- Line: 90
        if a1.buttonFrameRef.current then
            a1:setState({buttonFrameSize = a1.buttonFrameRef.current.AbsoluteSize})
        end

        if a1.footerContentRef.current then
            a1:setState({footerContentSize = a1.footerContentRef.current.AbsoluteSize})
        end
    end
end

function v1.render(a1)
    -- Line: 104
    -- upvalues: Roact (val), ModalWindow (val), ModalTitle (val), FitFrameVertical (val), UIBloxConfig (val)
    -- upvalues: ButtonStack (val)
    local createElement = Roact.createElement
    local v1 = {
        isFullHeight = true,
        screenSize = a1.props.screenSize,
        position = a1.props.position,
        distanceFromTop = a1.props.distanceFromTop,
    }
    local v2 = {
        TitleContainer = Roact.createElement(
            ModalTitle,
            {
                title = a1.props.title,
                onCloseClicked = a1.props.onCloseClicked,
                onTitleSizeChanged = a1.changeTitleContainerSize,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, -a1.state.titleContainerSize.Y),
        Position = UDim2.new(0, 0, 0, a1.state.titleContainerSize.Y),
    }
    local v4 = {}
    local createElement_4 = Roact.createElement
    local v5 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }
    local v6 = createElement_4("UIListLayout", v5)
    local createElement_5 = Roact.createElement
    local v7 = {
        PaddingLeft = UDim.new(0, 0),
        PaddingRight = UDim.new(0, 0),
        PaddingBottom = UDim.new(0, 24),
    }
    v4[1] = v6
    v4[2] = (createElement_5("UIPadding", v7))
    local createElement_6 = Roact.createElement
    local v8 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 2,
        Size = UDim2.new(1, -2 * a1.props.marginSize, 1, -(a1.state.buttonFrameSize.Y + a1.state.footerContentSize.Y)),
    }
    v4.MiddleContent = createElement_6("Frame", v8, a1.props[Roact.Children])
    local buttonStackProps = a1.props.buttonStackProps

    if buttonStackProps then
        local createElement_7 = Roact.createElement
        v8 = {BackgroundTransparency = 1, width = UDim.new(1, 0), LayoutOrder = 2}
        v8[Roact.Change.AbsoluteSize] = a1.changeButtonFrameSize
        local Ref = Roact.Ref
        v8[Ref] = if not UIBloxConfig.didMountUpdateFullPageModal then nil else a1.buttonFrameRef
        buttonStackProps = createElement_7(
            FitFrameVertical,
            v8,
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24)}
                ),
                Roact.createElement(ButtonStack, a1.props.buttonStackProps),
            }
        )
    end

    v4.Buttons = buttonStackProps

    if not a1.props.footerContent then
        v5 = nil
    else
        local createElement_9 = Roact.createElement
        v8 = {
            Size = UDim2.new(1, -2 * a1.props.marginSize, 0, 0),
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        v8[Roact.Change.AbsoluteSize] = a1.changeFooterContentSize
        local Ref_2 = Roact.Ref
        v8[Ref_2] = if not UIBloxConfig.didMountUpdateFullPageModal then nil else a1.footerContentRef
        v5 = createElement_9(
            "Frame",
            v8,
            {
                ContentPadding = Roact.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 24)}
                ),
                ListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                FooterContent = a1.props.footerContent(),
            }
        )
    end

    v4.BottomFrame = v5
    v2.Content = createElement_3("Frame", v3, v4)

    return createElement(ModalWindow, v1, v2)
end

return v1