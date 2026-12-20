-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.RefreshScrollingFrame.RefreshScrollingFrame
-- Decompile time: 10.98 ms

local UserInputService = game:GetService("UserInputService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local Otter = dependencies.Otter
local t = dependencies.t
local Cryo = dependencies.Cryo
local withStyle = UIBlox.Style.withStyle
local getIconSize = UIBlox.App.ImageSet.getIconSize
local ExternalEventConnection = require(script.Parent.ExternalEventConnection)
local Spinner = require(script.Parent.Spinner)
local u45 = getIconSize(UIBlox.App.ImageSet.Enum.IconSize.Medium)
local u48 = {dampingRatio = 1, frequency = 3.5}

local function lerp(a1, a2, a3) -- Line: 37
    local v1 = math.min(1, (math.max(0, a3)))
    return a1 * (1 - v1) + a2 * v1
end

local u54 = Roact.PureComponent:extend("RefreshScrollingFrameNew")
u54.defaultProps = {ScrollingElement = "ScrollingFrame", refreshThreshold = 52, scrollingElementProps = {}}
local interface = t.interface
local v1 = {
    ScrollingElement = t.union(t.string, t.callback, t.table),
    scrollingElementProps = t.optional(t.table),
    refreshThreshold = t.number,
    forwardRef = t.optional(t.table),
    onCanvasPositionChangedCallback = t.optional(t.callback),
    onStatusBarTapped = t.optional(t.callback),
    refresh = t.optional(t.callback),
    usesBuilderIcon = t.optional(t.boolean),
}
v1[Roact.Children] = (t.optional(t.any))
u54.validateProps = interface(v1)

function u54.init(a1) -- Line: 67; upvalues: u54 (val), Roact (val), Otter (val), u48 (val), UserGameSettings (val)
    a1.state = {isRefreshing = false}
    a1.startHeight = 0
    a1.isUserInteracting = false
    local forwardRef = a1.props.forwardRef
    local v1 = ("%s does not support function ref forwarding"):format((tostring(u54)))

    assert(type(forwardRef) ~= "function", v1)

    a1.scrollingFrameRef = forwardRef or Roact.createRef()
    a1.spinnerFrameRef = Roact.createRef()
    a1.spinnerRef = Roact.createRef()

    function a1.updateSpinner(a1_2) -- Line: 88; upvalues: a1 (val)
        if a1.spinnerFrameRef.current then
            local v1
            a1.spinnerFrameRef.current.Size = UDim2.new(1, 0, 0, a1_2)
            local v2 = a1_2 / a1.props.refreshThreshold

            if not a1.props.usesBuilderIcon then
                local current_2 = a1.spinnerRef.current
                v1 = math.min(1, (math.max(0, v2)))
                current_2.ImageTransparency = 1 * (1 - v1) + 0 * v1
            else
                local current = a1.spinnerRef.current
                v1 = math.min(1, (math.max(0, v2)))
                current.TextTransparency = 1 * (1 - v1) + 0 * v1
            end

            if not a1.state.isRefreshing then
                local current_3 = a1.spinnerRef.current
                local v3 = math.min(1, (math.max(0, v2)))
                current_3.Rotation = -240 * (1 - v3) + 0 * v3
            end
        end
    end

    a1.motor = Otter.createSingleMotor(0)

    a1.motor:onStep(a1.updateSpinner)

    function a1.resetSpinner() -- Line: 119; upvalues: a1 (val), Otter (upval), u48 (upval)
        local v1 = u48
        a1.motor:setGoal((Otter.spring(0, v1)))
    end

    function a1.scrollBack() -- Line: 123; upvalues: a1 (val), UserGameSettings (upval)
        if a1.scrollingFrameRef.current then
            if UserGameSettings.ReducedMotion then
                a1.scrollingFrameRef.current.CanvasPosition = Vector2.new(0, 0)
                return
            end

            a1.scrollingFrameRef.current:ScrollToTop()
        end
    end

    function a1.dispatchRefresh() -- Line: 133; upvalues: a1 (val), Otter (upval), u48 (upval)
        local refresh = a1.props.refresh
        local refreshThreshold = a1.props.refreshThreshold
        local isRefreshing = a1.state.isRefreshing

        if refresh == nil then
            return
        end

        if not isRefreshing then
            a1:setState({isRefreshing = true})

            local v1 = u48
            a1.motor:setGoal((Otter.spring(refreshThreshold, v1)))

            local function onRefreshComplete() -- Line: 149; upvalues: a1 (upval)
                if a1.isMounted then
                    a1:setState({isRefreshing = false})
                    a1.resetSpinner()
                end
            end

            refresh():andThen(onRefreshComplete, onRefreshComplete)
        end
    end

    function a1.onInputBegan(a1_2) -- Line: 162; upvalues: a1 (val)
        if not a1.isUserInteracting then
            a1.startHeight = a1.scrollingFrameRef.current.CanvasPosition.Y
        end

        a1.isUserInteracting = true
    end

    function a1.onInputEnded(a1_2) -- Line: 171; upvalues: a1 (val)
        a1.isUserInteracting = false
        local startHeight = a1.startHeight
        a1.startHeight = 0

        if a1.props.refresh ~= nil and a1.scrollingFrameRef.current then
            local v1 = -a1.scrollingFrameRef.current.CanvasPosition.Y

            if a1.props.refreshThreshold < v1 and startHeight < v1 then
                a1.dispatchRefresh()
                return
            end

            if v1 > 0 then
                a1.resetSpinner()
            end
        end
    end

    function a1.statusBarTapCallback() -- Line: 191; upvalues: a1 (val)
        if a1.props.onStatusBarTapped then
            a1.props.onStatusBarTapped()
        end

        a1.scrollBack()
    end

    function a1.onCanvasPositionChanged(a1_2) -- Line: 198; upvalues: a1 (val), Otter (upval)
        if a1.props.onCanvasPositionChangedCallback ~= nil then
            a1.props.onCanvasPositionChangedCallback(a1_2)
        end

        if a1.props.refresh ~= nil
            and a1.isUserInteracting
            and not a1.state.isRefreshing then
            local v1 = -a1_2.CanvasPosition.Y
            local refreshThreshold = a1.props.refreshThreshold

            if v1 >= 0 and v1 <= refreshThreshold then
                a1.motor:setGoal((Otter.instant(v1)))
            end
        end
    end

    function a1.onCanvasSizeChanged(a1_2) -- Line: 213; upvalues: a1 (val)
        if a1.props.onCanvasSizeChangedCallback ~= nil then
            a1.props.onCanvasSizeChangedCallback(a1_2)
        end
    end
end

function u54.didMount(a1) -- Line: 220
    a1.isMounted = true
    a1.resetSpinner()
end

function u54.willUnmount(a1) -- Line: 225
    a1.isMounted = false
    a1.motor:destroy()

    a1.motor = nil
end

function u54.render(a1)
    -- Line: 232
    -- upvalues: Roact (val), withStyle (val), Cryo (val), Spinner (val), u45 (val), ExternalEventConnection (val)
    -- upvalues: UserInputService (val)
    local u4 = a1.props[Roact.Children]
    local isRefreshing = a1.state.isRefreshing

    return withStyle(function(a1_2)
        -- Line: 236
        -- upvalues: Roact (upval), a1 (val), Cryo (upval), Spinner (upval), u45 (upval), isRefreshing (val), u4 (val)
        -- upvalues: ExternalEventConnection (upval), UserInputService (upval)
        local createElement = Roact.createElement
        local ScrollingElement = a1.props.ScrollingElement
        local join = Cryo.Dictionary.join
        local v1 = {}
        v1[Roact.Change.CanvasPosition] = a1.onCanvasPositionChanged
        v1[Roact.Change.CanvasSize] = a1.onCanvasSizeChanged
        v1[Roact.Ref] = a1.scrollingFrameRef
        local v2 = join(v1, a1.props.scrollingElementProps)
        v1 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v3 = {
            Size = UDim2.new(1, 0, 0, 0),
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            ClipsDescendants = false,
        }
        v3[Roact.Ref] = a1.spinnerFrameRef
        local v4 = {}
        local createElement_4 = Roact.createElement
        local v5 = Spinner
        local v6 = {
            Size = UDim2.new(0, u45, 0, u45),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, 0),
            isSpinning = isRefreshing,
        }
        v6[Roact.Ref] = a1.spinnerRef
        v4.Spinner = createElement_4(v5, v6)
        v1.SpinnerFrame = createElement_3("Frame", v3, v4)
        v1.Content = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 1, 0),
            },
            u4
        )
        v1.inputBegan = Roact.createElement(
            ExternalEventConnection,
            {event = UserInputService.InputBegan, callback = a1.onInputBegan}
        )
        v1.inputEnded = Roact.createElement(
            ExternalEventConnection,
            {event = UserInputService.InputEnded, callback = a1.onInputEnded}
        )
        v1.statusBarTapped = Roact.createElement(
            ExternalEventConnection,
            {event = UserInputService.StatusBarTapped, callback = a1.statusBarTapCallback}
        )

        return createElement(ScrollingElement, v2, v1)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 289; upvalues: Roact (val), u54 (val), Cryo (val)
    return Roact.createElement(
        u54,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)