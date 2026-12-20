-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Grid.GridView
-- Decompile time: 15.37 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local RoactGamepad = require(Parent_2.RoactGamepad)
local isCallable = require(Parent.Utility.isCallable)
local UIBloxConfig = require(Parent.UIBloxConfig)
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local t = require(Parent_2.t)
local isPositiveVector2 = require(Parent.Utility.isPositiveVector2)
local u32 = Roact.PureComponent:extend("GridView")
u32.validateProps = t.strictInterface({
    renderItem = isCallable,
    itemSize = isPositiveVector2,
    itemPadding = t.Vector2,
    items = t.table,
    maxHeight = t.numberMin(0),
    windowHeight = t.optional(t.numberMin(0)),
    LayoutOrder = t.optional(t.integer),
    onWidthChanged = t.optional(isCallable),
    onNumItemsPerRowChanged = t.optional(isCallable),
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

function u32:itemsAreVisible() -- Line: 60
    local isInDataModel = self.state.isInDataModel

    if isInDataModel then
        isInDataModel = false

        if self.state.containerWidth ~= 0 then
            isInDataModel = self.props.itemSize.X ~= 0
        end
    end

    return isInDataModel
end

u32.defaultProps = {maxHeight = (1 / 0), restorePreviousChildFocus = true, isRoactGamepadEnabled = true}

function u32.init(a1) -- Line: 74; upvalues: Roact (val), RoactGamepad (val)
    a1.currentItemsPerRow = -1
    a1.frameRef = Roact.createRef()
    a1.isMounted = false
    a1.state = {containerWidth = 0, containerYPosition = 0, isInDataModel = false}
    a1.focusableRefs = a1.props.isRoactGamepadEnabled and RoactGamepad.createRefCache() or {}

    function a1.onAncestryChanged(a1_2) -- Line: 87; upvalues: a1 (val)
        if a1_2:IsDescendantOf(game) then
            a1:setState(function(a1) -- Line: 89; upvalues: a1_2 (val)
                if a1.isInDataModel and a1.containerWidth == a1_2.AbsoluteSize.X then
                    return nil
                end

                return {isInDataModel = true, containerWidth = a1_2.AbsoluteSize.X}
            end)
        end
    end
end

function u32.render(a1) -- Line: 102; upvalues: Roact (val), RoactGamepad (val), UIBloxConfig (val)
    local v1, v2
    local items = a1.props.items
    local v3 = #items
    local itemSize = a1.props.itemSize
    local itemPadding = a1.props.itemPadding
    local maxHeight = a1.props.maxHeight
    local containerWidth = a1.state.containerWidth
    local containerYPosition = a1.state.containerYPosition
    local defaultChildIndex = a1.props.defaultChildIndex
    local onNumItemsPerRowChanged = a1.props.onNumItemsPerRowChanged
    local u107 = 1
    local u211 = v3
    local v4 = {}
    local u183 = 0
    local u189 = 0
    local v5 = math.max(1, itemSize.X + itemPadding.X)
    local v6 = math.max(1, itemSize.Y + itemPadding.Y)
    local u238 = math.floor((containerWidth + itemPadding.X) / v5)
    local v7 = math.floor((maxHeight + itemPadding.Y) / v6)

    if u238 ~= a1.currentItemsPerRow then
        a1.currentItemsPerRow = u238

        if onNumItemsPerRowChanged then
            onNumItemsPerRowChanged(u238)
        end
    end

    local v8 = math.min(v7, (math.ceil(v3 / u238)))
    local v9 = v8 * itemSize.Y + (math.max(v8 - 1, 0)) * itemPadding.Y

    if a1.props.windowHeight ~= nil then
        local v10 = math.floor((a1.props.windowHeight + itemPadding.Y) / (itemSize.Y + itemPadding.Y))
            + 2
        local v11 = math.floor((containerYPosition + itemPadding.Y) / (itemSize.Y + itemPadding.Y))
        v1 = math.min(v8, v11 + v10) + 1
        u107 = math.max(1, v11 * u238 + 1)
        u211 = math.min(v3, v1 * u238)
        u189 = v11 * itemSize.Y + v11 * itemPadding.Y
    end

    local function getItemIndexRef(a1_2, a2) -- Line: 152; upvalues: u238 (ref), u107 (ref), u211 (ref), a1 (val)
        local v1 = false

        if a1_2 > 0 then
            v1 = false

            if a2 > 0 then
                v1 = a2 <= u238
            end
        end

        local v2 = 1 + ((a1_2 - 1) * u238 + (a2 - 1))
        local v3 = false

        if u107 <= v2 then
            v3 = v2 <= u211
        end

        return v3 and v1 and a1.focusableRefs[v2] or nil
    end

    local function renderItem(a1_2)
        -- Line: 161
        -- upvalues: u238 (ref), a1 (val), Roact (upval), RoactGamepad (upval), u183 (ref), u189 (ref), itemSize (val)
        -- upvalues: u107 (ref), u211 (ref), items (val), UIBloxConfig (upval)
        local v1 = math.floor((a1_2 - 1) / u238) + 1
        local v2 = 1 + (a1_2 - 1) % u238
        local v3 = a1:itemsAreVisible()

        if not a1.props.isRoactGamepadEnabled then
            local focusableRefs = a1.focusableRefs
            local v4 = a1.focusableRefs[a1_2] or Roact.createRef()
            focusableRefs[a1_2] = v4
        end

        local createElement = Roact.createElement
        local Frame = if not a1.props.isRoactGamepadEnabled then
            "Frame"
        else
            RoactGamepad.Focusable.Frame
        local v5 = {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, u183, 0, u189),
            Size = UDim2.new(0, itemSize.X, 0, itemSize.Y),
        }
        local v6 = v2 - 1
        local v7 = false

        if v1 > 0 then
            v7 = false

            if v6 > 0 then
                v7 = v6 <= u238
            end
        end

        local v8 = 1 + ((v1 - 1) * u238 + (v6 - 1))
        local v9 = false

        if u107 <= v8 then
            v9 = v8 <= u211
        end

        v5.NextSelectionLeft = v9 and v7 and a1.focusableRefs[v8] or nil
        v6 = v2 + 1
        v7 = false

        if v1 > 0 then
            v7 = false

            if v6 > 0 then
                v7 = v6 <= u238
            end
        end

        v8 = 1 + ((v1 - 1) * u238 + (v6 - 1))
        v9 = false

        if u107 <= v8 then
            v9 = v8 <= u211
        end

        v5.NextSelectionRight = v9 and v7 and a1.focusableRefs[v8] or nil
        v6 = v1 - 1
        v7 = false

        if v6 > 0 then
            v7 = false

            if v2 > 0 then
                v7 = v2 <= u238
            end
        end

        v8 = 1 + ((v6 - 1) * u238 + (v2 - 1))
        v9 = false

        if u107 <= v8 then
            v9 = v8 <= u211
        end

        v5.NextSelectionUp = v9 and v7 and a1.focusableRefs[v8] or nil
        v6 = v1 + 1
        v7 = false

        if v6 > 0 then
            v7 = false

            if v2 > 0 then
                v7 = v2 <= u238
            end
        end

        v8 = 1 + ((v6 - 1) * u238 + (v2 - 1))
        v9 = false

        if u107 <= v8 then
            v9 = v8 <= u211
        end

        v5.NextSelectionDown = v9 and v7 and a1.focusableRefs[v8] or nil
        v5[Roact.Ref] = a1.focusableRefs[a1_2]
        v5.onFocusGained = if not a1.props.isRoactGamepadEnabled then
            nil
        else
            a1.props.onFocusGained
        local v10 = {}
        v6 = v3

        if v6 then
            v6 = a1.props.renderItem(
                items[a1_2],
                a1_2,
                if not UIBloxConfig.passRowAndColumnDataToItemInGridView then
                    nil
                else
                    {row = v1, column = v2}
            )
        end

        v10.Content = v6

        return createElement(Frame, v5, v10)
    end

    if v9 < maxHeight then
        local v12
        v1 = false
        local v13 = defaultChildIndex and defaultChildIndex <= v3
        v2 = u211

        for i = u107, v2 do
            if i == defaultChildIndex then
                v1 = true
            end

            v12 = tostring(i)
            v4[v12] = (renderItem(i))
            u183 = math.floor(u183 + itemSize.X + itemPadding.X)

            if containerWidth < u183 + itemSize.X and i < u211 then
                u183 = 0
                u189 = u189 + itemPadding.Y + itemSize.Y
            end
        end

        if v13 and not v1 then
            u183 = (defaultChildIndex - 1) % u238 * (itemSize.X + itemPadding.X)
            u189 = (math.floor((defaultChildIndex - 1) / u238))
                * (itemPadding.Y + itemSize.Y)
            v2 = tostring(defaultChildIndex)
            v4[v2] = (renderItem(defaultChildIndex))
        end
    end

    local createElement = Roact.createElement
    local Frame = if not a1.props.isRoactGamepadEnabled then
        "Frame"
    else
        RoactGamepad.Focusable.Frame
    v2 = {}
    v2.BackgroundTransparency = 1
    v2.LayoutOrder = a1.props.LayoutOrder
    v2.Size = UDim2.new(1, 0, 0, v9)
    local AbsolutePosition = Roact.Change.AbsolutePosition
    v2[AbsolutePosition] = not (a1.props.windowHeight == nil)
        and function(a1_2) -- Line: 238; upvalues: a1 (val)
            if a1.isMounted then
                a1:setState({containerYPosition = -math.min(0, a1_2.AbsolutePosition.Y)})
            end
        end
        or nil

    v2[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 245; upvalues: a1 (val)
        if a1.isMounted then
            if a1.state.isInDataModel then
                a1:setState({containerWidth = a1_2.AbsoluteSize.X})
            end

            if a1.props.onWidthChanged ~= nil then
                a1.props.onWidthChanged(a1_2.AbsoluteSize.X)
            end
        end
    end

    v2[Roact.Event.AncestryChanged] = a1.onAncestryChanged
    local Ref = Roact.Ref
    v2[Ref] = a1.props.frameRef or a1.frameRef
    v2.NextSelectionLeft = a1.props.NextSelectionLeft
    v2.NextSelectionRight = a1.props.NextSelectionRight
    v2.NextSelectionUp = a1.props.NextSelectionUp
    v2.NextSelectionDown = a1.props.NextSelectionDown
    v2.defaultChild = if not a1.props.isRoactGamepadEnabled then
        nil
    else
        if not defaultChildIndex then nil else a1.focusableRefs[defaultChildIndex]
    v2.restorePreviousChildFocus = if not a1.props.isRoactGamepadEnabled then
        nil
    else
        a1.props.restorePreviousChildFocus

    return (createElement(Frame, v2, v4))
end

function u32.didMount(a1) -- Line: 273
    a1.isMounted = true
    local frameRef = a1.props.frameRef

    if not frameRef then
        frameRef = a1.frameRef
    end

    if frameRef:getValue() and frameRef:getValue().AbsoluteSize.X ~= 0 then
        if (frameRef:getValue()):IsDescendantOf(game) then
            a1:setState(function(a1) -- Line: 283; upvalues: frameRef (val)
                if frameRef:getValue() then
                    return {
                        isInDataModel = true,
                        containerWidth = frameRef:getValue().AbsoluteSize.X,
                    }
                end

                return nil
            end)
        end

        if a1.props.onWidthChanged ~= nil then
            delay(
                0,
                function() -- Line: 296; upvalues: frameRef (val), a1 (val)
                    if frameRef:getValue() then
                        a1.props.onWidthChanged(frameRef:getValue().AbsoluteSize.X)
                    end
                end
            )
        end
    end
end

function u32.willUnmount(a1) -- Line: 305
    a1.isMounted = false
end

return Roact.forwardRef(function(a1, a2) -- Line: 309; upvalues: Roact (val), u32 (val), Cryo (val)
    return Roact.createElement(
        u32,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2}
        )
    )
end)