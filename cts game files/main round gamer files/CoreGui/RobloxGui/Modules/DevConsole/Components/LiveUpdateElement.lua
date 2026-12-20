-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LiveUpdateElement
-- Decompile time: 10.69 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local DataConsumer = require(script.Parent.Parent.Components.DataConsumer)
local Actions = script.Parent.Parent.Actions
local SetActiveTab = require(Actions.SetActiveTab)
local Constants = require(script.Parent.Parent.Constants)
local MsgTypeNamesOrdered = Constants.MsgTypeNamesOrdered
local TopBar = Constants.DefaultFontSize.TopBar
local Text = Constants.Color.Text
local TopBar_2 = Constants.Font.TopBar
local u50 = UDim2.new(0, TopBar, 0, TopBar)
local TextSize = TextService:GetTextSize("Client Mem:", TopBar, TopBar_2, (Vector2.new(0, 0)))
local TextSize_2 = TextService:GetTextSize("Client Memory Usage:", TopBar, TopBar_2, (Vector2.new(0, 0)))
local TextSize_3 = TextService:GetTextSize("Avg. Data Ping:", TopBar, TopBar_2, (Vector2.new(0, 0)))
local v1 = Roact.PureComponent:extend("LiveUpdateElement")

function v1.didMount(a1) -- Line: 35
    a1.totalMemConnector = (a1.props.ClientMemoryData:totalMemSignal()):Connect(function(a1_2)
        -- Line: 37
        -- upvalues: a1 (val)
        a1:setState({totalClientMemory = a1_2})
    end)
    a1.avgPingConnector = (a1.props.ServerStatsData:avgPing()):Connect(function(a1_2) -- Line: 41; upvalues: a1 (val)
        a1:setState({averagePing = a1_2})
    end)
    a1.logWarningErrorConnector = (a1.props.ClientLogData:errorWarningSignal()):Connect(function(a1_2, a2)
        -- Line: 45
        -- upvalues: a1 (val)
        a1:setState({numErrors = a1_2, numWarnings = a2})
    end)

    a1:doSizeCheck()
end

function v1.didUpdate(a1) -- Line: 55
    a1:doSizeCheck()
end

function v1:doSizeCheck() -- Line: 59
    if self.ref.current then
        local v1 = self.ref.current.AbsoluteSize.X < self.state.formFactorThreshold

        if v1 ~= self.state.isSmallerThanFormFactorThreshold then
            self:setState({isSmallerThanFormFactorThreshold = v1})
        end
    end
end

function v1.willUnmount(a1) -- Line: 72
    a1.totalMemConnector:Disconnect()

    a1.totalMemConnector = nil
    a1.avgPingConnector:Disconnect()

    a1.avgPingConnector = nil
    a1.logWarningErrorConnector:Disconnect()

    a1.logWarningErrorConnector = nil
end

function v1.init(a1) -- Line: 83; upvalues: MsgTypeNamesOrdered (val), Roact (val)
    local v1, v2 = a1.props.ClientLogData:getErrorWarningCount()

    function a1.onLogWarningButton() -- Line: 85; upvalues: MsgTypeNamesOrdered (upval), a1 (val)
        local v1 = {}

        for k, v in pairs(MsgTypeNamesOrdered) do
            v1[v] = false
        end

        v1.Warning = true
        a1.props.ClientLogData:setFilters(v1)
        a1.props.dispatchChangeTabClientLog()
    end

    function a1.onLogErrorButton() -- Line: 96; upvalues: MsgTypeNamesOrdered (upval), a1 (val)
        local v1 = {}

        for k, v in pairs(MsgTypeNamesOrdered) do
            v1[v] = false
        end

        v1.Error = true
        a1.props.ClientLogData:setFilters(v1)
        a1.props.dispatchChangeTabClientLog()
    end

    a1.ref = Roact.createRef()
    a1.state = {
        totalClientMemory = 0,
        averagePing = 0,
        formFactorThreshold = 380,
        isSmallerThanFormFactorThreshold = false,
        numErrors = v1,
        numWarnings = v2,
    }
end

function v1.render(a1)
    -- Line: 119
    -- upvalues: TextSize_2 (val), Constants (val), TextSize (val), TextService (val), TopBar (val), TopBar_2 (val)
    -- upvalues: TextSize_3 (val), Roact (val), u50 (val), Text (val)
    local size = a1.props.size
    local position = a1.props.position
    local formFactor = a1.props.formFactor
    local numErrors = a1.state.numErrors
    local numWarnings = a1.state.numWarnings
    local totalClientMemory = a1.state.totalClientMemory
    local averagePing = a1.state.averagePing
    local isSmallerThanFormFactorThreshold = a1.state.isSmallerThanFormFactorThreshold
    local v1 = false
    local X = TextSize_2.X
    local Center = Enum.HorizontalAlignment.Center

    if formFactor == Constants.FormFactor.Small or isSmallerThanFormFactorThreshold then
        position = position + UDim2.new(0, 12, 0, 0)
        X = TextSize.X
        v1 = true
        Center = Enum.HorizontalAlignment.Left
    end

    local v2 = string.format("%d", numErrors)
    local TextSize_4 = TextService:GetTextSize(v2, TopBar, TopBar_2, (Vector2.new(0, 0)))
    local v3 = string.format("%d", numWarnings)
    local TextSize_5 = TextService:GetTextSize(v3, TopBar, TopBar_2, (Vector2.new(0, 0)))
    local v4 = string.format("%d MB", totalClientMemory)
    local TextSize_6 = TextService:GetTextSize(v4, TopBar, TopBar_2, (Vector2.new(0, 0)))
    local v5 = string.format("%d ms", averagePing)
    local TextSize_7 = TextService:GetTextSize(v5, TopBar, TopBar_2, (Vector2.new(0, 0)))

    if formFactor == Constants.FormFactor.Small or isSmallerThanFormFactorThreshold then
        position = position + UDim2.new(0, 12, 0, 0)
        X = TextSize.X
        v1 = true
        Center = Enum.HorizontalAlignment.Left
    end

    local v6 = averagePing > 0
    local createElement = Roact.createElement
    local v7 = {Position = position, Size = size, BackgroundTransparency = 1}
    v7[Roact.Ref] = a1.ref
    local v8 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 6),
                HorizontalAlignment = Center,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v9 = {
        Image = Constants.Image.Error,
        Size = u50,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
    }
    v9[Roact.Event.Activated] = a1.onLogErrorButton
    v8.LogErrorIcon = createElement_3("ImageButton", v9)
    local createElement_4 = Roact.createElement
    v9 = {
        Text = v2,
        TextSize = TopBar,
        TextColor3 = Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = TopBar_2,
        Size = UDim2.new(0, TextSize_4.X, 1, 0),
        BackgroundTransparency = 1,
        LayoutOrder = 2,
    }
    v9[Roact.Event.Activated] = a1.onLogErrorButton
    v8.LogErrorCount = createElement_4("TextButton", v9)
    v8.ErrorWarningPad = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 3}
    )
    local createElement_5 = Roact.createElement
    v9 = {
        Image = Constants.Image.Warning,
        Size = u50,
        BackgroundTransparency = 1,
        LayoutOrder = 4,
    }
    v9[Roact.Event.Activated] = a1.onLogWarningButton
    v8.LogWarningIcon = createElement_5("ImageButton", v9)
    local createElement_6 = Roact.createElement
    v9 = {
        Text = v3,
        TextSize = TopBar,
        TextColor3 = Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = TopBar_2,
        Size = UDim2.new(0, TextSize_5.X, 1, 0),
        BackgroundTransparency = 9,
        LayoutOrder = 5,
    }
    v9[Roact.Event.Activated] = a1.onLogWarningButton
    v8.LogWarningCount = createElement_6("TextButton", v9)
    v8.WarningMemoryPad = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 6}
    )
    local createElement_7 = Roact.createElement
    v9 = {
        Text = if not v1 then "Client Memory Usage:" else "Client Mem:",
        TextSize = TopBar,
        TextColor3 = Constants.Color.WarningYellow,
        TextXAlignment = Enum.TextXAlignment.Right,
        Font = TopBar_2,
        Size = UDim2.new(0, X, 1, 0),
        BackgroundTransparency = 1,
        LayoutOrder = 7,
    }
    v9[Roact.Event.Activated] = a1.props.dispatchChangeTabClientMemory
    v8.MemoryUsage = createElement_7("TextButton", v9)
    local createElement_8 = Roact.createElement
    v9 = {
        Text = v4,
        TextSize = TopBar,
        TextColor3 = Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = TopBar_2,
        Size = UDim2.new(0, TextSize_6.X, 1, 0),
        BackgroundTransparency = 1,
        LayoutOrder = 8,
    }
    v9[Roact.Event.Activated] = a1.props.dispatchChangeTabClientMemory
    v8.MemoryUsage_MB = createElement_8("TextButton", v9)
    v8.MemoryPingPad = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 9}
    )
    local v10 = not v1

    if v10 then
        v10 = v6

        if v10 then
            local createElement_9 = Roact.createElement
            v9 = {
                Text = "Avg. Data Ping:",
                TextSize = TopBar,
                TextColor3 = Constants.Color.WarningYellow,
                TextXAlignment = Enum.TextXAlignment.Right,
                Font = TopBar_2,
                Size = UDim2.new(0, TextSize_3.X, 1, 0),
                BackgroundTransparency = 1,
                LayoutOrder = 10,
            }
            v9[Roact.Event.Activated] = a1.props.dispatchChangeTabNetworkPing
            v10 = createElement_9("TextButton", v9)
        end
    end

    v8.AvgPing = v10
    v10 = not v1

    if v10 then
        v10 = v6

        if v10 then
            local createElement_10 = Roact.createElement
            v9 = {
                Text = v5,
                TextSize = TopBar,
                TextColor3 = Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = TopBar_2,
                Size = UDim2.new(0, TextSize_7.X, 1, 0),
                BackgroundTransparency = 1,
                LayoutOrder = 11,
            }
            v9[Roact.Event.Activated] = a1.props.dispatchChangeTabNetworkPing
            v10 = createElement_10("TextButton", v9)
        end
    end

    v8.AvgPing_ms = v10

    return createElement("Frame", v7, v8)
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 286; upvalues: SetActiveTab (val)
        return {
            dispatchChangeTabClientLog = function() -- Line: 288; upvalues: a1 (val), SetActiveTab (upval)
                a1(SetActiveTab("Log", true))
            end,
            dispatchChangeTabClientMemory = function() -- Line: 291; upvalues: a1 (val), SetActiveTab (upval)
                a1(SetActiveTab("Memory", true))
            end,
            dispatchChangeTabNetworkPing = function() -- Line: 294; upvalues: a1 (val), SetActiveTab (upval)
                a1(SetActiveTab("ServerStats", true))
            end,
        }
    end
)(DataConsumer(v1, "ServerStatsData", "ClientMemoryData", "ClientLogData"))