-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Alert.Alert
-- Decompile time: 8.30 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local RoactGamepad = require(Parent_3.RoactGamepad)
local Cryo = require(Parent_3.Cryo)
local Images = require(Parent.ImageSet.Images)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local withStyle = require(Parent_2.Core.Style.withStyle)
local ButtonStack = require(Parent.Button.ButtonStack)
local FitFrameOnAxis = (require(Parent_3.FitFrame)).FitFrameOnAxis
local AlertType = require(Parent_4.Enum.AlertType)
local AlertTitle = require(Parent_4.AlertTitle)
local v1 = Roact.PureComponent:extend("Alert")
v1.validateProps = t.strictInterface({
    alertType = AlertType.isEnumValue,
    maxWidth = t.optional(t.number),
    minWidth = t.optional(t.number),
    margin = t.optional(t.table),
    anchorPoint = t.optional(t.Vector2),
    onMounted = t.optional(t.callback),
    onAbsoluteSizeChanged = t.optional(t.callback),
    position = t.optional(t.UDim2),
    screenSize = t.Vector2,
    title = t.string,
    titleContent = t.optional(t.callback),
    middleContent = t.optional(t.callback),
    buttonStackInfo = t.optional(ButtonStack.validateProps),
    footerContent = t.optional(t.callback),
    onCloseClicked = t.optional(t.callback),
    defaultChildRef = t.optional(t.union(t.table, t.callback)),
    isMiddleContentFocusable = t.optional(t.boolean),
    isFooterContentFocusable = t.optional(t.boolean),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
v1.defaultProps = {
    maxWidth = 400,
    minWidth = 272,
    isRoactGamepadEnabled = true,
    anchorPoint = Vector2.new(0.5, 0.5),
    margin = {top = 0, bottom = 24, left = 24, right = 24},
    position = UDim2.new(0.5, 0, 0.5, 0),
}

function v1.init(a1) -- Line: 79; upvalues: Roact (val)
    local v1, v2 = Roact.createBinding(Vector2.new(0, 0))
    a1.contentSize = v1
    a1.changeContentSize = v2
    a1.middleContentRef = Roact.createRef()
    a1.footerContentRef = Roact.createRef()
    a1.buttonStackRef = Roact.createRef()
end

function v1.didMount(a1) -- Line: 87
    if a1.props.onMounted then
        a1.props.onMounted()
    end
end

function v1.render(a1)
    -- Line: 93
    -- upvalues: withStyle (val), AlertType (val), Cryo (val), Roact (val), RoactGamepad (val), ImageSetComponent (val)
    -- upvalues: Images (val), FitFrameOnAxis (val), AlertTitle (val), ButtonStack (val)
    local isMiddleContentFocusable = a1.props.isMiddleContentFocusable
    local isFooterContentFocusable = a1.props.isFooterContentFocusable
    local isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled
    local u23 = math.clamp(a1.props.screenSize.X - a1.props.margin.left - a1.props.margin.right, a1.props.minWidth, a1.props.maxWidth)

    return withStyle(function(a1_2)
        -- Line: 104
        -- upvalues: a1 (val), AlertType (upval), Cryo (upval), Roact (upval), isRoactGamepadEnabled (val)
        -- upvalues: isMiddleContentFocusable (val), isFooterContentFocusable (val), RoactGamepad (upval)
        -- upvalues: ImageSetComponent (upval), Images (upval), FitFrameOnAxis (upval), u23 (val), AlertTitle (upval)
        -- upvalues: ButtonStack (upval)
        local Transparency, Transparency_2, v1
        local Theme = a1_2.Theme
        local Color = nil

        if a1.props.alertType ~= AlertType.Interactive then
            Transparency_2 = Theme.BackgroundUIContrast.Transparency
            Transparency = 1
        else
            Color = Theme.BackgroundUIDefault.Color
            Transparency = Theme.BackgroundUIDefault.Transparency
            Transparency_2 = 1
        end

        local buttonStackInfo = a1.props.buttonStackInfo

        if buttonStackInfo then
            local join = Cryo.Dictionary.join
            v1 = {}
            local Ref = Roact.Ref
            v1[Ref] = if not isRoactGamepadEnabled then nil else a1.buttonStackRef
            v1.NextSelectionUp = isRoactGamepadEnabled
                and isMiddleContentFocusable and a1.middleContentRef
                or nil
            v1.NextSelectionDown = isRoactGamepadEnabled
                and isFooterContentFocusable and a1.footerContentRef
                or nil
            v1.isRoactGamepadEnabled = isRoactGamepadEnabled
            buttonStackInfo = join(buttonStackInfo, v1)
        end

        local createElement = Roact.createElement
        local Button = if not isRoactGamepadEnabled then
            ImageSetComponent.Button
        else
            RoactGamepad.Focusable[ImageSetComponent.Button]
        v1 = {}
        v1.Position = a1.props.position
        v1.AnchorPoint = a1.props.anchorPoint
        v1.Size = a1.contentSize:map(function(a1) -- Line: 138
            return UDim2.new(0, a1.X, 0, a1.Y)
        end)
        v1.BackgroundColor3 = Theme.BackgroundUIDefault.Color
        v1.BackgroundTransparency = Transparency_2
        v1.BorderSizePixel = 0
        v1.Image = Images["component_assets/circle_17"]
        v1.ImageColor3 = Color
        v1.ImageTransparency = Transparency
        v1.ScaleType = Enum.ScaleType.Slice
        v1.SliceCenter = Rect.new(8, 8, 9, 9)
        v1.AutoButtonColor = false
        v1.ClipsDescendants = true
        v1.Selectable = false
        local Ref_2 = Roact.Ref
        v1[Ref_2] = if not isRoactGamepadEnabled then nil else a1.props.defaultChildRef
        v1[Roact.Change.AbsoluteSize] = a1.props.onAbsoluteSizeChanged
        v1.defaultChild = if not isRoactGamepadEnabled then nil else a1.buttonStackRef
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = FitFrameOnAxis
        local v4 = {
            contentPadding = UDim.new(0, 24),
            margin = a1.props.margin,
            minimumSize = UDim2.new(0, u23, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }

        v4[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 164; upvalues: a1 (upval)
            a1.changeContentSize(a1_2.AbsoluteSize)
        end

        local v5 = {}
        local createElement_3 = Roact.createElement
        local v6 = AlertTitle
        local v7 = {
            layoutOrder = 1,
            margin = a1.props.margin,
            maxWidth = a1.props.maxWidth,
            minWidth = a1.props.minWidth,
            screenSize = a1.props.screenSize,
            title = a1.props.title,
            titleContent = a1.props.titleContent,
            onCloseClicked = a1.props.onCloseClicked,
        }
        v5.TitleContainer = createElement_3(v6, v7)
        local middleContent = a1.props.middleContent

        if middleContent then
            local createElement_4 = Roact.createElement
            v6 = if not isRoactGamepadEnabled then
                FitFrameOnAxis
            else
                RoactGamepad.Focusable[FitFrameOnAxis]
            v7 = {BackgroundTransparency = 1, LayoutOrder = 2, minimumSize = UDim2.new(1, 0, 0, 0)}
            local Ref_3 = Roact.Ref
            v7[Ref_3] = if not isRoactGamepadEnabled then nil else a1.middleContentRef
            v7.NextSelectionDown = isRoactGamepadEnabled
                and isMiddleContentFocusable and a1.buttonStackRef
                or nil
            middleContent = createElement_4(
                v6,
                v7,
                {Content = a1.props.middleContent()}
            )
        end

        v5.MiddleContent = middleContent
        local createElement_5 = Roact.createElement
        v7 = {BackgroundTransparency = 1, LayoutOrder = 3}
        v7.contentPadding = UDim.new(0, 12)
        v7.minimumSize = UDim2.new(1, 0, 0, 0)
        local v8 = {
            Buttons = buttonStackInfo and Roact.createElement(ButtonStack, buttonStackInfo),
        }
        local footerContent = a1.props.footerContent

        if footerContent then
            local createElement_6 = Roact.createElement
            local v9 = if not isRoactGamepadEnabled then
                FitFrameOnAxis
            else
                RoactGamepad.Focusable[FitFrameOnAxis]
            local v10 = {BackgroundTransparency = 1, LayoutOrder = 5, minimumSize = UDim2.new(1, 0, 0, 0)}
            local Ref_4 = Roact.Ref
            v10[Ref_4] = if not isRoactGamepadEnabled then nil else a1.footerContentRef
            v10.NextSelectionUp = isRoactGamepadEnabled
                and isFooterContentFocusable and a1.buttonStackRef
                or nil
            footerContent = createElement_6(
                v9,
                v10,
                {Content = a1.props.footerContent()}
            )
        end

        v8.FooterContent = footerContent
        v5.Footer = createElement_5(FitFrameOnAxis, v7, v8)
        v2.AlertContents = createElement_2(v3, v4, v5) or nil

        return createElement(Button, v1, v2)
    end)
end

return v1