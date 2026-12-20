-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VirtualList
-- Decompile time: 4.25 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local v1 = Roact.Component:extend("VirtualList")

function v1.init(a1) -- Line: 21; upvalues: Roact (val)
    a1.scrollingRef = Roact.createRef()
    a1.state = {canvasPosY = 0, absSizeY = 0}

    function a1.onScrollPropertyChanged() -- Line: 28; upvalues: a1 (val)
        local current = a1.scrollingRef.current

        if not current then
            return
        end

        local Y = current.CanvasPosition.Y
        local Y_2 = current.AbsoluteSize.Y

        if Y ~= a1.state.canvasPosY or Y_2 ~= a1.state.absSizeY then
            a1:setState({canvasPosY = Y, absSizeY = Y_2})
        end
    end
end

function v1:connectScrollListenersIfNeeded() -- Line: 44
    local current = self.scrollingRef.current

    if current == self.connectedFrame then
        return
    end

    self:disconnectScrollListeners()

    if not current then
        return
    end

    self.connectedFrame = current
    self.canvasPosConnector = (current:GetPropertyChangedSignal("CanvasPosition")):Connect(self.onScrollPropertyChanged)
    self.absSizeConnector = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(self.onScrollPropertyChanged)

    self.onScrollPropertyChanged()
end

function v1:disconnectScrollListeners() -- Line: 59
    if self.canvasPosConnector then
        self.canvasPosConnector:Disconnect()

        self.canvasPosConnector = nil
    end

    if self.absSizeConnector then
        self.absSizeConnector:Disconnect()

        self.absSizeConnector = nil
    end

    self.connectedFrame = nil
end

function v1.didMount(a1) -- Line: 71
    a1:connectScrollListenersIfNeeded()
end

function v1.willUnmount(a1) -- Line: 75
    a1:disconnectScrollListeners()
end

function v1.didUpdate(a1, a2) -- Line: 79
    a1:connectScrollListenersIfNeeded()

    local current = a1.scrollingRef.current

    if not current then
        return
    end

    local Y = current.AbsoluteSize.Y
    local Y_2 = current.CanvasPosition.Y

    if Y ~= a1.state.absSizeY or Y_2 ~= a1.state.canvasPosY then
        a1:setState({absSizeY = Y, canvasPosY = Y_2})
    end

    local items = a2.items or {}
    local v1 = #items
    local items_2 = a1.props.items or {}
    local v2 = #items_2

    if v1 == v2 then
        return
    end

    local v3 = math.min(Y_2, (math.max(0, v2 * a1.props.rowHeight - Y)))

    if v3 ~= current.CanvasPosition.Y then
        current.CanvasPosition = Vector2.new(current.CanvasPosition.X, v3)
    end

    if v3 ~= a1.state.canvasPosY then
        a1:setState({canvasPosY = v3})
    end
end

function v1.render(a1) -- Line: 111; upvalues: Roact (val), Constants (val)
    local v1, v2
    local items = a1.props.items or {}
    local rowHeight = a1.props.rowHeight
    local renderItem = a1.props.renderItem
    local v3 = #items

    if v3 == 0 then
        local createElement = Roact.createElement
        v2 = {TextTransparency = 0.5, BackgroundTransparency = 1}
        local size = a1.props.size or UDim2.new(1, 0, 1, 0)
        v2.Size = size
        v2.Position = a1.props.position
        v2.LayoutOrder = a1.props.layoutOrder
        v2.Text = a1.props.emptyText or ""
        v2.TextColor3 = Constants.Color.Text

        return createElement("TextLabel", v2)
    end

    local canvasPosY = a1.state.canvasPosY
    local absSizeY = a1.state.absSizeY
    v2 = math.floor(canvasPosY / rowHeight) - 4 + 1
    local v4 = v2 + (math.ceil(absSizeY / rowHeight) + 8) - 1
    v2 = math.clamp(v2, 1, v3)
    v4 = math.clamp(v4, 1, v3)
    local v5 = {}

    for i = v2, v4 do
        v1 = "row" .. i
        v5[v1] = (Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, rowHeight),
                Position = UDim2.new(0, 0, 0, (i - 1) * rowHeight),
            },
            {Item = renderItem(items[i], i)}
        ))
    end

    local createElement_3 = Roact.createElement
    local v6 = {}
    local size_2 = a1.props.size or UDim2.new(1, 0, 1, 0)
    v6.Size = size_2
    v6.Position = a1.props.position
    v6.LayoutOrder = a1.props.layoutOrder
    v6.CanvasSize = UDim2.new(0, 0, 0, v3 * rowHeight)
    v6.BackgroundTransparency = 1
    v6.BorderSizePixel = 0
    v6.ScrollBarThickness = 6
    v6.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
    v6[Roact.Ref] = a1.scrollingRef

    return createElement_3("ScrollingFrame", v6, v5)
end

return v1