-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Log.MainViewLog
-- Decompile time: 6.38 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local ClientLog = require(Components.Log.ClientLog)
local ServerLog = require(Components.Log.ServerLog)
local UtilAndTab = require(Components.UtilAndTab)
local DataConsumer = require(Components.DataConsumer)
local Actions = script.Parent.Parent.Parent.Actions
local SetActiveTab = require(Actions.SetActiveTab)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local MsgTypeNamesOrdered = Constants.MsgTypeNamesOrdered
local v1 = Roact.PureComponent:extend("MainViewLog")

function v1.init(a1) -- Line: 21; upvalues: Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 22; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onClientButton() -- Line: 28; upvalues: a1 (val)
        a1.props.dispatchSetActiveTab("Log", true)
    end

    function a1.onServerButton() -- Line: 32; upvalues: a1 (val)
        a1.props.dispatchSetActiveTab("Log", false)
    end

    function a1.onCheckboxChanged(a1_2, a2) -- Line: 36; upvalues: a1 (val)
        if a1.props.isClientView then
            a1.props.ClientLogData:setFilter(a1_2, a2)
            return
        end

        a1.props.ServerLogData:setFilter(a1_2, a2)
    end

    function a1.filterUpdated() -- Line: 44; upvalues: a1 (val)
        if a1.forceUpdate then
            a1:forceUpdate()
            return
        end

        a1:setState({})
    end

    function a1.onSearchTermChanged(a1_2) -- Line: 52; upvalues: a1 (val)
        if a1.props.isClientView then
            a1.props.ClientLogData:setSearchTerm(a1_2)
            return
        end

        a1.props.ServerLogData:setSearchTerm(a1_2)
    end

    a1.clientFilterConnection = (a1.props.ClientLogData:filterUpdatedSignal()):Connect(a1.filterUpdated)
    a1.serverFilterConnection = (a1.props.ServerLogData:filterUpdatedSignal()):Connect(a1.filterUpdated)
    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0}
end

function v1.didMount(a1) -- Line: 73
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v1.didUpdate(a1) -- Line: 80
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

function v1.willUnmount(a1) -- Line: 89
    if a1.clientFilterConnection then
        a1.clientFilterConnection:Disconnect()

        a1.clientFilterConnection = nil
    end

    if a1.serverFilterConnection then
        a1.serverFilterConnection:Disconnect()

        a1.serverFilterConnection = nil
    end
end

function v1.render(a1)
    -- Line: 100
    -- upvalues: Roact (val), MainRowPadding (val), MsgTypeNamesOrdered (val), UtilAndTab (val), ClientLog (val)
    -- upvalues: ServerLog (val), Constants (val)
    local v1
    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local isDeveloperView = a1.props.isDeveloperView
    local tabList = a1.props.tabList
    local isClientView = a1.props.isClientView
    local utilTabHeight = a1.state.utilTabHeight
    local v2 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, MainRowPadding),
            }
        ),
    }
    local v3 = if not isClientView then
        a1.props.ServerLogData:getFilters()
    else
        a1.props.ClientLogData:getFilters()
    local v4 = {}

    for i, v in ipairs(MsgTypeNamesOrdered) do
        v1 = {name = v, state = v3[v]}
        v4[i] = v1
    end

    v2.UtilAndTab = Roact.createElement(
        UtilAndTab,
        {
            layoutOrder = 1,
            windowWidth = size.X.Offset,
            formFactor = formFactor,
            tabList = tabList,
            orderedCheckboxState = v4,
            isClientView = isClientView,
            searchTerm = if not isClientView then
                a1.props.ServerLogData:getSearchTerm()
            else
                a1.props.ClientLogData:getSearchTerm(),
            refForParent = a1.utilRef,
            onClientButton = isDeveloperView and a1.onClientButton,
            onServerButton = isDeveloperView and a1.onServerButton,
            onCheckboxChanged = a1.onCheckboxChanged,
            onSearchTermChanged = a1.onSearchTermChanged,
        }
    )

    if utilTabHeight > 0 then
        if not isClientView then
            v2.ServerLog = Roact.createElement(
                ServerLog,
                {layoutOrder = 2, size = UDim2.new(1, 0, 1, -utilTabHeight)}
            )
        else
            v2.ClientLog = Roact.createElement(
                ClientLog,
                {layoutOrder = 2, size = UDim2.new(1, 0, 1, -utilTabHeight)}
            )
        end
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = size,
            BackgroundColor3 = Constants.Color.BaseGray,
        },
        v2
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 177
        return {isClientView = a1.MainView.isClientView}
    end,
    function(a1) -- Line: 183; upvalues: SetActiveTab (val)
        return {
            dispatchSetActiveTab = function(a1_2, a2) -- Line: 185; upvalues: a1 (val), SetActiveTab (upval)
                a1(SetActiveTab(a1_2, a2))
            end,
        }
    end
)(DataConsumer(v1, "ClientLogData", "ServerLogData"))