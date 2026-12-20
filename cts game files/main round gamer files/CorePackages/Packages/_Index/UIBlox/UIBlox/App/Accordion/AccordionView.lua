-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Accordion.AccordionView
-- Decompile time: 11.03 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local SpringAnimatedItem = require(Parent.Utility.SpringAnimatedItem)
local u15 = {dampingRatio = 1, frequency = 3.5}
local v1 = Roact.PureComponent:extend("AccordionView")
v1.validateProps = t.strictInterface({
    items = t.table,
    itemWidth = t.number,
    itemHeight = t.number,
    renderItem = t.callback,
    placeholderColor = t.Color3,
    placeholderBaseTransparency = t.number,
    collapseButtonSize = t.number,
    renderCollapseButton = t.callback,
    LayoutOrder = t.optional(t.integer),
    maxItemsInCompactView = t.numberPositive,
    onExpand = t.optional(t.callback),
    onCollapse = t.optional(t.callback),
})
v1.defaultProps = {maxItemsInCompactView = 3}

function v1.init(a1) -- Line: 48; upvalues: Roact (val)
    a1.state = {expanded = false, isExpandButtonPressed = false}

    function a1.onExpandButtonActivated() -- Line: 54; upvalues: a1 (val)
        if a1.props.onExpand then
            a1.props.onExpand()
        end

        a1:setState({expanded = true, isExpandButtonPressed = false})
    end

    function a1.onCollapseButtonActivated() -- Line: 64; upvalues: a1 (val)
        if a1.props.onCollapse then
            a1.props.onCollapse()
        end

        a1:setState({expanded = false})
    end

    function a1.onExpandButtonInputBegan(a1_2, a2) -- Line: 73; upvalues: a1 (val)
        if a2.UserInputState == Enum.UserInputState.Begin then
            if a2.UserInputType == Enum.UserInputType.Touch
                or a2.UserInputType == Enum.UserInputType.MouseButton1 then
                a1:setState({isExpandButtonPressed = true})
            end
        end
    end

    function a1.onExpandButtonInputEnded() -- Line: 87; upvalues: a1 (val)
        if a1.state.isExpandButtonPressed then
            a1:setState({isExpandButtonPressed = false})
        end
    end

    a1.rootFrameRef = Roact.createRef()

    function a1.onListLayoutAbsoluteContentSizeChanged(a1_2) -- Line: 97; upvalues: a1 (val)
        if a1.rootFrameRef.current then
            local itemWidth = a1.props.itemWidth
            local v1 = a1:getCompactTotalHeight()
            a1.rootFrameRef.current.Size = UDim2.new(0, itemWidth, 0, (math.max(a1_2.AbsoluteContentSize.Y, v1)))
        end
    end
end

function v1:getCompactTotalHeight() -- Line: 108
    local items = self.props.items
    local itemHeight = self.props.itemHeight
    local maxItemsInCompactView = self.props.maxItemsInCompactView
    local v1 = #items

    if v1 == 0 then
        return 0
    end

    return itemHeight + (math.min(maxItemsInCompactView, v1) - 1) * 10
end

function v1:getLayoutInfo() -- Line: 121
    local v1
    local items = self.props.items
    local itemWidth = self.props.itemWidth
    local itemHeight = self.props.itemHeight
    local placeholderBaseTransparency = self.props.placeholderBaseTransparency
    local maxItemsInCompactView = self.props.maxItemsInCompactView
    local expanded = self.state.expanded
    local v2 = {}
    local v3 = #items
    local v4 = math.min(maxItemsInCompactView, v3)
    local v5 = 0

    if v4 > 1 then
        v5 = (1 - placeholderBaseTransparency) / (v4 - 1)
    end

    for i = 1, v3 do
        if expanded or i == 1 then
            v2[i] = {
                placeholderTransparency = 1,
                itemTransparency = 0,
                width = itemWidth,
                height = itemHeight,
            }
        else
            v1 = if not (i <= maxItemsInCompactView) then
                {
                    height = 0,
                    placeholderTransparency = 1,
                    itemTransparency = 1,
                    width = itemWidth - (i - 1) * 20,
                }
            else
                {
                    height = 10,
                    itemTransparency = 1,
                    width = itemWidth - (i - 1) * 20,
                    placeholderTransparency = placeholderBaseTransparency + v5 * (i - 2),
                }
            v2[i] = v1
        end
    end

    return v2
end

function v1.render(a1) -- Line: 175; upvalues: Roact (val), SpringAnimatedItem (val), u15 (val)
    local AnimatedFrame_3, createElement_8, v1, v2
    local items = a1.props.items
    local v3 = #items

    if v3 == 0 then
        return nil
    end

    local LayoutOrder = a1.props.LayoutOrder
    local itemWidth = a1.props.itemWidth
    local renderItem = a1.props.renderItem
    local placeholderColor = a1.props.placeholderColor
    local collapseButtonSize = a1.props.collapseButtonSize
    local renderCollapseButton = a1.props.renderCollapseButton
    local expanded = a1.state.expanded
    local isExpandButtonPressed = a1.state.isExpandButtonPressed
    local v4 = a1:getLayoutInfo()
    local v5 = {}
    local createElement = Roact.createElement
    local v6 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, if not expanded then 0 else 10),
    }
    v6[Roact.Change.AbsoluteContentSize] = a1.onListLayoutAbsoluteContentSizeChanged
    v5.Layout = createElement("UIListLayout", v6)
    v5.Scaler = Roact.createElement(
        SpringAnimatedItem.AnimatedUIScale,
        {
            springOptions = u15,
            animatedValues = {scale = if not isExpandButtonPressed then 1 else 0.9},
            mapValuesToProps = function(a1) -- Line: 208
                return {Scale = a1.scale}
            end,
        }
    )
    local createElement_3 = Roact.createElement
    local AnimatedFrame = SpringAnimatedItem.AnimatedFrame
    v6 = {springOptions = u15}
    v6.animatedValues = {sizeOffsetY = expanded and collapseButtonSize + 1 or 0}

    function v6.mapValuesToProps(a1) -- Line: 221; upvalues: collapseButtonSize (val)
        return {Size = UDim2.new(0, collapseButtonSize, 0, a1.sizeOffsetY)}
    end

    local v7 = {BackgroundTransparency = 1, ClipsDescendants = true}
    local Children = Roact.Children
    local v8 = {}
    local createElement_4 = Roact.createElement
    local AnimatedFrame_2 = SpringAnimatedItem.AnimatedFrame
    local v9 = {
        springOptions = u15,
        animatedValues = {positionOffsetY = if not expanded then collapseButtonSize / 2 else 0},
        mapValuesToProps = function(a1) -- Line: 235
            return {Position = UDim2.new(0, 0, 0, a1.positionOffsetY)}
        end,
    }
    local v10 = {
        Size = UDim2.new(0, collapseButtonSize, 0, collapseButtonSize),
        BackgroundTransparency = 1,
    }
    v10[Roact.Children] = {Button = renderCollapseButton(a1.onCollapseButtonActivated)}
    v9.regularProps = v10
    v8.ButtonMoveContainer = createElement_4(AnimatedFrame_2, v9)
    v7[Children] = v8
    v6.regularProps = v7
    v5.CollapseButton = createElement_3(AnimatedFrame, v6)

    for i, v in ipairs(items) do
        v8 = v4[i]
        v1 = "Item" .. tostring(i)
        createElement_8 = Roact.createElement
        AnimatedFrame_3 = SpringAnimatedItem.AnimatedFrame
        v10 = {
            springOptions = u15,
            animatedValues = {width = v8.width, height = v8.height},
            mapValuesToProps = function(a1) -- Line: 262
                return {Size = UDim2.new(0, a1.width, 0, a1.height)}
            end,
        }
        v2 = {
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = i + 1,
            ZIndex = v3 + 1 - i,
            ClipsDescendants = true,
        }
        v2[Roact.Children] = {
            Item = renderItem(items[i], v8.itemTransparency, u15),
            Placeholder = Roact.createElement(
                SpringAnimatedItem.AnimatedFrame,
                {
                    key = "Placeholder",
                    springOptions = u15,
                    animatedValues = {transparency = v8.placeholderTransparency},
                    mapValuesToProps = function(a1) -- Line: 282
                        return {BackgroundTransparency = a1.transparency}
                    end,
                    regularProps = {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundColor3 = placeholderColor,
                    },
                }
            ),
        }
        v10.regularProps = v2
        v5[v1] = (createElement_8(AnimatedFrame_3, v10))
    end

    local v11 = v3 > 1 and not expanded
    local createElement_5 = Roact.createElement
    local v12 = {
        Size = UDim2.new(0, itemWidth, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = LayoutOrder,
    }
    v12[Roact.Ref] = a1.rootFrameRef
    v8 = {}
    local createElement_6 = Roact.createElement
    v9 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    v8.ContentFrame = createElement_6("Frame", v9, v5)
    v1 = v11

    if v1 then
        local createElement_7 = Roact.createElement
        v9 = {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = v3 + 1,
            Text = "",
        }
        v9[Roact.Event.Activated] = a1.onExpandButtonActivated
        v9[Roact.Event.InputBegan] = a1.onExpandButtonInputBegan
        v9[Roact.Event.InputEnded] = a1.onExpandButtonInputEnded
        v1 = createElement_7("TextButton", v9)
    end

    v8.ClickToExpandButton = v1

    return createElement_5("Frame", v12, v8)
end

return v1