-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Grid.DefaultMetricsGridView
-- Decompile time: 3.08 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local GridView = require(Parent_2.GridView)

local function validateWindowHeight(a1) -- Line: 15
    if a1.windowHeight ~= nil and a1.maxHeight < a1.windowHeight then
        return false,
            ("windowHeight must be less than or equal to maxHeight\nmaxHeight: %f\nwindowHeight: %f"):format(a1.maxHeight, a1.windowHeight)
    end

    return true
end

local u22 = Roact.PureComponent:extend("DefaultMetricsGridView")
u22.validateProps = t.strictInterface({
    getItemHeight = t.callback,
    getItemMetrics = t.callback,
    windowHeight = t.optional(t.numberMin(0)),
    renderItem = t.callback,
    itemPadding = t.Vector2,
    items = t.table,
    maxHeight = t.numberMin(0),
    LayoutOrder = t.optional(t.integer),
    onNumItemsPerRowChanged = t.optional(t.callback),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    frameRef = t.optional(t.table),
    restorePreviousChildFocus = t.optional(t.boolean),
    onFocusGained = t.optional(t.callback),
    defaultChildIndex = t.optional(t.numberMin(1)),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
u22.defaultProps = {maxHeight = (1 / 0), isRoactGamepadEnabled = true}

function u22.init(a1) -- Line: 75; upvalues: Roact (val)
    a1.isMounted = false
    a1.state = {containerWidth = 0}
    a1.initialSizeCheckerRef = Roact.createRef()
end

function u22.render(a1) -- Line: 85; upvalues: validateWindowHeight (val), Roact (val), GridView (val)
    assert((validateWindowHeight(a1.props)))

    local v1 = a1.props.getItemMetrics(a1.state.containerWidth, a1.props.itemPadding.X)
    local v2 = a1.props.getItemHeight(v1.itemWidth)
    local v3 = Vector2.new(math.max(0, v1.itemWidth), (math.max(0, v2)))
    local createElement = Roact.createElement
    local v4 = {
        renderItem = a1.props.renderItem,
        windowHeight = a1.props.windowHeight,
        maxHeight = a1.props.maxHeight,
        itemSize = v3,
        itemPadding = a1.props.itemPadding,
        items = a1.props.items,
        LayoutOrder = a1.props.LayoutOrder,
        onNumItemsPerRowChanged = a1.props.onNumItemsPerRowChanged,
        NextSelectionLeft = a1.props.NextSelectionLeft,
        NextSelectionRight = a1.props.NextSelectionRight,
        NextSelectionUp = a1.props.NextSelectionUp,
        NextSelectionDown = a1.props.NextSelectionDown,
    }
    v4[Roact.Ref] = a1.props.frameRef
    v4.defaultChildIndex = if not a1.props.isRoactGamepadEnabled then
        nil
    else
        a1.props.defaultChildIndex
    v4.restorePreviousChildFocus = if not a1.props.isRoactGamepadEnabled then
        nil
    else
        a1.props.restorePreviousChildFocus
    v4.onFocusGained = if not a1.props.isRoactGamepadEnabled then
        nil
    else
        a1.props.onFocusGained
    v4.isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled

    function v4.onWidthChanged(a1_2) -- Line: 117; upvalues: a1 (val)
        if a1.isMounted then
            a1:setState({containerWidth = a1_2})
        end
    end

    return createElement(GridView, v4)
end

function u22.didMount(a1) -- Line: 127
    a1.isMounted = true
end

function u22.willUnmount(a1) -- Line: 131
    a1.isMounted = false
end

return Roact.forwardRef(function(a1, a2) -- Line: 135; upvalues: Roact (val), u22 (val), Cryo (val)
    return Roact.createElement(
        u22,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2}
        )
    )
end)