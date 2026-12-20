-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.RequestOrchestrator.MainViewRequestOrchestrator
-- Decompile time: 7.84 ms

local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local Roact = require(CorePackages.Packages.Roact)
local Parent = script.Parent.Parent
local UtilAndTab = require(Parent.UtilAndTab)
local DropDown = require(Parent.DropDown)
local OrchestratorRow = require(script.Parent.OrchestratorRow)
local RequestOrchestratorData = require(script.Parent.RequestOrchestratorData)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local Mono = Constants.Font.Mono
local u48 = Color3.fromRGB(220, 220, 220)
local u49 = {}
u49.BatchCreated = {RequestOrchestratorData.registerBatch, RequestOrchestratorData.trackQueueOnCreated}
u49.BatchSent = {RequestOrchestratorData.openSendAttempt, RequestOrchestratorData.drainQueueOnSent}
u49.BatchResponseReceived = {RequestOrchestratorData.settleBatch}
u49.BatchRetrying = {RequestOrchestratorData.reclassifyOnRetry, RequestOrchestratorData.requeueRetryOps}
u49.BatchExhausted = {RequestOrchestratorData.markExhausted, RequestOrchestratorData.clearQueueOnExhausted}
u49.OperationEnqueued = {RequestOrchestratorData.enqueueOperation}
u49.CacheItemAdded = {RequestOrchestratorData.recordCacheItemAdded}
u49.CacheHit = {RequestOrchestratorData.recordCacheHit}

local function makeLabel(a1, a2) -- Line: 37; upvalues: Roact (val), u48 (val), Mono (val)
    return Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextSize = 11,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 0, 22),
            Text = a1,
            TextColor3 = u48,
            Font = Mono,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = a2,
        }
    )
end

local function cloneSet(a1) -- Line: 51
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = v
    end

    return v1
end

local v1 = Roact.Component:extend("MainViewRequestOrchestrator")

function v1.init(a1) -- Line: 61; upvalues: RequestOrchestratorData (val), Roact (val)
    a1.model = RequestOrchestratorData.new()
    a1.connections = {}
    a1.utilRef = Roact.createRef()

    function a1.onUtilTabHeightChanged(a1_2) -- Line: 66; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onTypeToggle(a1_2) -- Line: 70; upvalues: a1 (val)
        local v1 = {}

        for k, v in pairs(a1.state.selectedTypes) do
            v1[k] = v
        end

        v1[a1_2] = not v1[a1_2] or nil
        a1:setState({selectedTypes = v1})
    end

    a1.state = {utilTabHeight = 0, selectedTypes = {}}
end

function v1:observeType(a2) -- Line: 83; upvalues: RequestOrchestratorData (val)
    local v1 = RequestOrchestratorData.observeType(self.model, a2)

    if v1 then
        local v2 = {}

        for k, v in pairs(self.state.selectedTypes) do
            v2[k] = v
        end

        v2[v1] = true
        self:setState({selectedTypes = v2})
    end
end

function v1.didMount(a1) -- Line: 92; upvalues: RequestOrchestratorData (val), u49 (val), RunService (val)
    local connections_2, v1
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})

    local RequestOrchestratorService = game:GetService("RequestOrchestratorService")
    local success, err = pcall(function() -- Line: 101; upvalues: RequestOrchestratorService (val)
        return RequestOrchestratorService:GetRegisteredOrchestrators()
    end)

    if success and err then
        local v2 = RequestOrchestratorData.observeTypes(a1.model, err)

        if #v2 > 0 then
            local v3 = {}

            for k, v in pairs(a1.state.selectedTypes) do
                v3[k] = v
            end

            for i, i2 in ipairs(v2) do
                v3[i2] = true
            end

            a1:setState({selectedTypes = v3})
        end
    end

    for k2, j in pairs(u49) do
        connections_2 = a1.connections
        v1 = RequestOrchestratorService[k2]
        connections_2[k2] = (v1:Connect(function(a1_2) -- Line: 116; upvalues: a1 (val), j (val)
            local v1 = a1_2.orchestratorType or "Unknown"
            a1:observeType(v1)

            for i, v in ipairs(j) do
                v(a1.model, v1, a1_2)
            end

            a1:setState({})
        end))
    end

    a1.connections.heartbeat = RunService.Heartbeat:Connect(function()
        -- Line: 127
        -- upvalues: RequestOrchestratorData (upval), a1 (val)
        RequestOrchestratorData.advanceTime(a1.model)
        a1:setState({})
    end)
end

function v1.willUnmount(a1) -- Line: 133
    for k, v in pairs(a1.connections) do
        v:Disconnect()
    end

    a1.connections = {}
end

function v1.didUpdate(a1) -- Line: 140
    local Offset = a1.utilRef.current.Size.Y.Offset

    if Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Offset})
    end
end

function v1.render(a1)
    -- Line: 147
    -- upvalues: Roact (val), MainRowPadding (val), UtilAndTab (val), makeLabel (val), DropDown (val)
    -- upvalues: OrchestratorRow (val), Constants (val)
    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local utilTabHeight = a1.state.utilTabHeight
    local selectedTypes = a1.state.selectedTypes
    local allTypes = a1.model.allTypes
    local v1 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, MainRowPadding),
            }
        ),
    }
    local createElement_2 = Roact.createElement
    local v2 = {
        layoutOrder = 1,
        windowWidth = size.X.Offset,
        formFactor = formFactor,
        tabList = tabList,
        refForParent = a1.utilRef,
        onHeightChanged = a1.onUtilTabHeightChanged,
    }
    v1.UtilAndTab = createElement_2(UtilAndTab, v2)

    if utilTabHeight > 0 then
        local createElement_6, v3, v4, v5
        local v6 = 0
        local v7 = nil

        for i, v in ipairs(allTypes) do
            if selectedTypes[i] then
                v6 = v6 + 1
                v7 = v
            end
        end

        v2 = if #allTypes ~= 0 then
            if v6 ~= 0 then
                if v6 ~= 1 then
                    if v6 ~= #allTypes then
                        string.format("%d selected", v6)
                    else
                        string.format("All (%d)", v6)
                else
                    v7
            else
                "(none)"
        else
            "(waiting for traffic)"
        v1.Controls = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 24)},
            {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 4),
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                ShowLabel = makeLabel("Show", 1),
                TypeDropDown = Roact.createElement(
                    DropDown,
                    {
                        layoutOrder = 2,
                        buttonSize = UDim2.new(0, 220, 0, 22),
                        dropDownList = allTypes,
                        selectedSet = selectedTypes,
                        onToggle = a1.onTypeToggle,
                        summaryText = v2,
                    }
                ),
            }
        )
        local v8 = a1

        for i2, i3 in ipairs(allTypes) do
            if selectedTypes[i2] then
                v3 = "Row_" .. i3
                createElement_6 = Roact.createElement
                v4 = {orchestratorType = i3}
                v5 = v8.model.batchesByType[i3] or {}
                v4.batches = v5
                v4.queue = v8.model.queues[i3]
                v4.cache = v8.model.cacheByType[i3]
                v4.observedMaxBatchSize = v8.model.observedMaxByType[i3]
                v4.panelWidth = size.X.Offset
                v4.now = v8.model.now
                v4.size = UDim2.new(1, 0, 0, 52)
                v4.layoutOrder = 2 + i2
                v1[v3] = (createElement_6(OrchestratorRow, v4))
            end
        end
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 4,
            Size = size,
            BackgroundColor3 = Constants.Color.BaseGray,
        },
        v1
    )
end

return v1