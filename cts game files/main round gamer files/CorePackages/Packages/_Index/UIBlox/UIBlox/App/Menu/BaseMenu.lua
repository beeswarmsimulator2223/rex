-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.BaseMenu
-- Decompile time: 20.11 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local RoactGamepad = require(Parent_3.RoactGamepad)
local Roact = require(Parent_3.Roact)
local React = require(Parent_3.React)
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local withStyle = require(Parent_2.Core.Style.withStyle)
local useStyle = require(Parent_2.Core.Style.useStyle)
local validateColorInfo = require(Parent_2.Core.Style.Validator.validateColorInfo)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local validateButtonProps = require(script.Parent.validateButtonProps)
local VerticalScrollView = require(Parent.Container.VerticalScrollView)
local Images = require(Parent.ImageSet.Images)
local withSelectionCursorProvider = require(Parent.SelectionImage.withSelectionCursorProvider)
local CursorKind = require(Parent.SelectionImage.CursorKind)
local setDefault = require(Parent_2.Utility.setDefault)
local Cell = require(script.Parent.Cell)
local RoundedFrame = require(script.Parent.RoundedFrame)
local StyleDefaults = require(script.Parent.StyleDefaults)
local u81 = Images["component_assets/dropshadow_17_8"]
local u86 = Roact.PureComponent:extend("BaseMenu")
u86.validateProps = t.strictInterface({
    buttonProps = validateButtonProps,
    width = t.optional(t.UDim),
    position = t.optional(t.union(t.UDim2, t.table)),
    anchorPoint = t.optional(t.Vector2),
    layoutOrder = t.optional(t.number),
    topElementRounded = t.optional(t.boolean),
    bottomElementRounded = t.optional(t.boolean),
    setFirstItemRef = t.optional(t.union(t.callback, t.table)),
    setFrameRef = t.optional(t.union(t.callback, t.table)),
    stayOnActivated = t.optional(t.boolean),
    maxHeight = t.optional(t.number),
    showDropShadow = t.optional(t.boolean),
    fixedListHeight = t.optional(t.number),
    isElementBackgroundVisible = t.optional(t.boolean),
    isElementDividerVisible = t.optional(t.boolean),
    elementHeight = t.optional(t.number),
    borderCornerRadius = t.optional(t.integer),
    background = t.optional(validateColorInfo),
    enableTokenOverride = t.optional(t.boolean),
    renderHeader = t.optional(t.callback),
    headerHeight = t.optional(t.number),
    selectionOrder = t.optional(t.number),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
u86.defaultProps = {
    topElementRounded = true,
    bottomElementRounded = true,
    showDropShadow = false,
    isElementBackgroundVisible = true,
    isElementDividerVisible = true,
    elementHeight = 56,
    borderCornerRadius = 4,
    enableTokenOverride = true,
    headerHeight = 0,
    isRoactGamepadEnabled = true,
    width = UDim.new(1, 0),
    position = UDim2.new(0, 0, 0, 0),
}

function u86.init(a1) -- Line: 98; upvalues: RoactGamepad (val)
    a1.gamepadRefs = a1.props.isRoactGamepadEnabled and RoactGamepad.createRefCache() or {}
end

function u86.renderFixedHeightMenu(a1, a2, a3, a4)
    -- Line: 102
    -- upvalues: setDefault (val), Roact (val), ImageSetComponent (val), u81 (val), VerticalScrollView (val)
    local fixedListHeight = a2.fixedListHeight
    local v1 = setDefault(a2.borderCornerRadius, 8)
    local BackgroundUIDefault = a3.Theme.BackgroundUIDefault
    local v2 = setDefault(
        a2.background,
        {
            Color = BackgroundUIDefault.Color,
            Transparency = BackgroundUIDefault.Transparency,
        }
    )
    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        AnchorPoint = a2.anchorPoint,
        LayoutOrder = a2.layoutOrder,
        Size = UDim2.new(a2.width.Scale, a2.width.Offset, 0, fixedListHeight),
        Position = a2.position,
    }
    local v4 = {}
    local v5 = a2.showDropShadow
        and Roact.createElement(
            ImageSetComponent.Label,
            {
                ZIndex = 2,
                BackgroundTransparency = 1,
                Position = UDim2.new(0.5, 0, 0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(1, 16, 1, 16),
                Image = u81,
                ImageColor3 = a3.Theme.DropShadow.Color,
                ImageTransparency = a3.Theme.DropShadow.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(16, 16, 16, 16),
            }
        )
        or nil
    v4.DropShadow = v5
    v4.ContentFrame = Roact.createElement(
        "Frame",
        {
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundColor3 = v2.Color,
            BackgroundTransparency = v2.Transparency,
        },
        {
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1)}
            ),
            ClippingFrame = Roact.createElement(
                "Frame",
                {
                    ZIndex = 4,
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 1, -v1 * 2),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    AnchorPoint = Vector2.new(0, 0.5),
                },
                {
                    ScrollingFrame = Roact.createElement(
                        VerticalScrollView,
                        {
                            selectable = false,
                            canvasSizeY = UDim.new(0, #a2.buttonProps * a2.elementHeight),
                        },
                        a4
                    ),
                }
            ),
        }
    )

    return createElement("Frame", v3, v4)
end

function u86.render(a1)
    -- Line: 157
    -- upvalues: Cryo (val), Roact (val), CursorKind (val), withSelectionCursorProvider (val), RoactGamepad (val)
    -- upvalues: Cell (val), withStyle (val), setDefault (val), ImageSetComponent (val), u81 (val), RoundedFrame (val)
    local bottomElementRounded, gamepadRefs, join, topElementRounded, v1, v2
    local headerHeight = a1.props.headerHeight
    local v3 = a1.props.elementHeight * 7.5 + headerHeight
    local u238 = #a1.props.buttonProps * a1.props.elementHeight + headerHeight
    local u249 = false

    if v3 <= u238 then
        u238 = v3
        u249 = true
    end

    local maxHeight = a1.props.maxHeight

    if maxHeight and maxHeight > 0 and maxHeight < u238 then
        u238 = (math.max(math.floor((maxHeight - a1.props.elementHeight * 0.5 - headerHeight) / a1.props.elementHeight), 1)
            + 0.5)
            * a1.props.elementHeight
            + headerHeight
        u249 = true
    end

    local u216 = {}

    for i, v in ipairs(a1.props.buttonProps) do
        join = Cryo.Dictionary.join
        v2 = {elementHeight = a1.props.elementHeight}
        topElementRounded = a1.props.topElementRounded

        if topElementRounded then
            topElementRounded = false

            if i == 1 then
                topElementRounded = not u249
            end
        end

        v2.hasRoundTop = topElementRounded
        bottomElementRounded = a1.props.bottomElementRounded

        if bottomElementRounded then
            bottomElementRounded = false

            if i == #a1.props.buttonProps then
                bottomElementRounded = not u249
            end
        end

        v2.hasRoundBottom = bottomElementRounded
        v2.hasDivider = if not a1.props.isElementDividerVisible then
            false
        else
            i < #a1.props.buttonProps
        v2.layoutOrder = i
        v2.inputBindingKey = Cryo.None
        v2.setButtonRef = not (i ~= 1) and a1.props.setFirstItemRef or nil
        v2.isElementBackgroundVisible = a1.props.isElementBackgroundVisible
        v2.borderCornerRadius = a1.props.borderCornerRadius
        v2.background = a1.props.background
        v1 = join(v, v2)

        if not a1.props.isRoactGamepadEnabled then
            gamepadRefs = a1.gamepadRefs
            v2 = a1.gamepadRefs[i] or Roact.createRef()
            gamepadRefs[i] = v2
        end

        if not v1.hasRoundBottom or not v1.hasRoundTop then
            RoundedRectNoInset = if not v1.hasRoundBottom then
                if not v1.hasRoundTop then CursorKind.Square else CursorKind.BulletUp
            else
                CursorKind.BulletDown
        else
            local RoundedRectNoInset = CursorKind.RoundedRectNoInset
        end

        local u190 = Cryo.Dictionary.join(
            v1,
            {cursorKind = RoundedRectNoInset, selectionOrder = a1.props.selectionOrder}
        )
        v2 = "cell " .. i
        u216[v2] = (withSelectionCursorProvider(function(a1_2)
            -- Line: 212
            -- upvalues: Roact (upval), a1 (val), RoactGamepad (upval), i (val), v (val), RoundedRectNoInset (ref)
            -- upvalues: Cell (upval), u190 (ref)
            local createElement = Roact.createElement
            local Frame = if not a1.props.isRoactGamepadEnabled then
                "Frame"
            else
                RoactGamepad.Focusable.Frame
            local v1 = {
                Size = UDim2.new(a1.props.width, UDim.new(0, a1.props.elementHeight)),
                BackgroundTransparency = 1,
                LayoutOrder = i,
            }
            v1[Roact.Ref] = a1.gamepadRefs[i]
            v1.NextSelectionUp = i > 1 and a1.gamepadRefs[i - 1] or nil
            v1.NextSelectionDown = i < #a1.props.buttonProps and a1.gamepadRefs[i + 1]
                or nil
            v1.inputBindings = if not a1.props.isRoactGamepadEnabled then
                nil
            else
                {
                    Activated = RoactGamepad.Input.onBegin(
                        Enum.KeyCode.ButtonA,
                        v.onActivated,
                        {key = v.inputBindingKey}
                    ),
                }
            v1.SelectionImageObject = a1_2(RoundedRectNoInset)

            return createElement(
                Frame,
                v1,
                {Cell = Roact.createElement(Cell, u190)}
            )
        end))
    end

    u216.layout = Roact.createElement(
        "UIListLayout",
        {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )

    return (withStyle(function(a1_2)
        -- Line: 245
        -- upvalues: setDefault (upval), a1 (val), u249 (ref), u216 (val), Roact (upval), u238 (ref)
        -- upvalues: ImageSetComponent (upval), u81 (upval), RoundedFrame (upval), headerHeight (val)
        local createElement_3, v1, v2
        local Theme = a1_2.Theme
        local BackgroundUIDefault = Theme.BackgroundUIDefault
        local v3 = setDefault(
            a1.props.background,
            {
                Color = BackgroundUIDefault.Color,
                Transparency = BackgroundUIDefault.Transparency,
            }
        )
        local isElementBackgroundVisible = a1.props.isElementBackgroundVisible
        local topElementRounded = u249 and a1.props.topElementRounded and isElementBackgroundVisible
        local bottomElementRounded = u249
            and a1.props.bottomElementRounded and isElementBackgroundVisible
        local v4 = (if not topElementRounded then 0 else 1) + (if not bottomElementRounded then 0 else 1)
        local renderHeader = a1.props.renderHeader

        if a1.props.fixedListHeight then
            return a1:renderFixedHeightMenu(a1.props, a1_2, u216)
        end

        local createElement = Roact.createElement
        local v5 = {
            BackgroundTransparency = 1,
            AnchorPoint = a1.props.anchorPoint,
            LayoutOrder = a1.props.layoutOrder,
            Size = UDim2.new(a1.props.width.Scale, a1.props.width.Offset, 0, u238),
            Position = a1.props.position,
        }
        local v6 = {}
        local v7 = a1.props.showDropShadow
            and Roact.createElement(
                ImageSetComponent.Label,
                {
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.new(1, 16, 1, 16),
                    Image = u81,
                    ImageColor3 = a1_2.Theme.DropShadow.Color,
                    ImageTransparency = a1_2.Theme.DropShadow.Transparency,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(16, 16, 16, 16),
                }
            )
            or nil
        v6.DropShadow = v7

        if topElementRounded then
            createElement_3 = Roact.createElement
            v1 = {
                zIndex = -1,
                background = v3,
                topCornerRadius = if not topElementRounded then
                    nil
                else
                    UDim.new(0, a1.props.borderCornerRadius),
                bottomCornerRadius = if not bottomElementRounded then
                    nil
                else
                    UDim.new(0, a1.props.borderCornerRadius),
            }
            v7 = createElement_3(RoundedFrame, v1)
        elseif not bottomElementRounded then
            v7 = nil
        else
            createElement_3 = Roact.createElement
            v1 = {
                zIndex = -1,
                background = v3,
                topCornerRadius = if not topElementRounded then
                    nil
                else
                    UDim.new(0, a1.props.borderCornerRadius),
                bottomCornerRadius = if not bottomElementRounded then
                    nil
                else
                    UDim.new(0, a1.props.borderCornerRadius),
            }
            v7 = createElement_3(RoundedFrame, v1)
        end

        v6.Background = v7
        local createElement_4 = Roact.createElement
        v1 = {
            ZIndex = 3,
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 1, -(a1.props.borderCornerRadius * v4)),
            Position = UDim2.fromScale(0, if not topElementRounded then 0 else 0.5),
            AnchorPoint = Vector2.new(0, if not topElementRounded then 0 else 0.5),
        }
        local v8 = {
            HeaderFrame = if not (if topElementRounded then false else not not renderHeader) then
                nil
            else
                Roact.createElement(
                    "Frame",
                    {
                        Selectable = false,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, headerHeight),
                        Position = UDim2.fromOffset(0, 0),
                        AnchorPoint = Vector2.new(0, 0),
                    },
                    {Header = renderHeader()}
                ),
        }
        local createElement_6 = Roact.createElement
        local v9 = {}
        v9[Roact.Ref] = a1.props.setFrameRef
        v9.Selectable = false
        v9.BackgroundTransparency = 1
        v9.Size = UDim2.new(1, if not topElementRounded then 0 else -4, 1, if not v2 then 0 else -headerHeight)
        v9.Position = if not v2 then nil else UDim2.fromOffset(0, headerHeight)
        v9.BorderSizePixel = 0
        v9.ScrollBarThickness = if not u249 then 0 else 4
        v9.ScrollBarImageColor3 = Theme.UIEmphasis.Color
        v9.ScrollBarImageTransparency = Theme.UIEmphasis.Transparency
        v9.ScrollingDirection = Enum.ScrollingDirection.Y
        v9.CanvasSize = UDim2.new(1, 0, 0, #a1.props.buttonProps * a1.props.elementHeight)
        v9.ClipsDescendants = v2
        v8.ScrollingFrame = createElement_6("ScrollingFrame", v9, u216)
        v6.ClippingFrame = createElement_4("Frame", v1, v8)

        return createElement("Frame", v5, v6)
    end))
end

return function(a1) -- Line: 341; upvalues: useStyle (val), Cryo (val), StyleDefaults (val), React (val), u86 (val)
    local v1 = a1

    if a1.enableTokenOverride then
        local v2 = useStyle()
        local v3 = {}

        for i, v in ipairs(a1.buttonProps) do
            v3[i] = (Cryo.Dictionary.join(v, StyleDefaults.getCellDefaultTokens(v2)))
        end

        v1 = Cryo.Dictionary.join(
            v1,
            StyleDefaults.getBaseMenuDefaultTokens(v2),
            {buttonProps = v3}
        )
    end

    return React.createElement(u86, v1)
end