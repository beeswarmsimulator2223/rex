-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Network.MainViewNetwork
-- Decompile time: 4.09 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local ClientNetwork = require(Components.Network.ClientNetwork)
local ServerNetwork = require(Components.Network.ServerNetwork)
local UtilAndTab = require(Components.UtilAndTab)
local Actions = script.Parent.Parent.Parent.Actions
local ClientNetworkUpdateSearchFilter = require(Actions.ClientNetworkUpdateSearchFilter)
local ServerNetworkUpdateSearchFilter = require(Actions.ServerNetworkUpdateSearchFilter)
local SetActiveTab = require(Actions.SetActiveTab)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local v1 = Roact.Component:extend("MainViewNetwork")

function v1.init(a1) -- Line: 20; upvalues: Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 21; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onClientButton() -- Line: 27; upvalues: a1 (val)
        a1.props.dispatchSetActiveTab("Network", true)
    end

    function a1.onServerButton() -- Line: 31; upvalues: a1 (val)
        a1.props.dispatchSetActiveTab("Network", false)
    end

    function a1.onSearchTermChanged(a1_2) -- Line: 35; upvalues: a1 (val)
        if a1.props.isClientView then
            a1.props.dispatchClientNetworkUpdateSearchFilter(
                a1_2,
                {}
            )
            return
        end

        a1.props.dispatchServerNetworkUpdateSearchFilter(
            a1_2,
            {}
        )
    end

    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0}
end

function v1.didMount(a1) -- Line: 50
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v1.didUpdate(a1) -- Line: 57
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

function v1.render(a1)
    -- Line: 66
    -- upvalues: Roact (val), MainRowPadding (val), UtilAndTab (val), ClientNetwork (val), ServerNetwork (val)
    -- upvalues: Constants (val)
    local v1 = {}
    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local isClientView = a1.props.isClientView
    local utilTabHeight = a1.state.utilTabHeight
    local clientSearchTerm = isClientView and a1.props.clientSearchTerm
        or a1.props.serverSearchTerm
    v1.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, MainRowPadding),
        }
    )
    v1.UtilAndTab = Roact.createElement(
        UtilAndTab,
        {
            layoutOrder = 1,
            windowWidth = size.X.Offset,
            formFactor = formFactor,
            tabList = tabList,
            isClientView = isClientView,
            searchTerm = clientSearchTerm,
            refForParent = a1.utilRef,
            onHeightChanged = a1.onUtilTabHeightChanged,
            onClientButton = a1.onClientButton,
            onServerButton = a1.onServerButton,
            onSearchTermChanged = a1.onSearchTermChanged,
        }
    )

    if utilTabHeight > 0 then
        if not isClientView then
            v1.ServerNetwork = Roact.createElement(
                ServerNetwork,
                {
                    layoutOrder = 2,
                    size = UDim2.new(1, 0, 1, -utilTabHeight),
                    searchTerm = clientSearchTerm,
                }
            )
        else
            v1.ClientNetwork = Roact.createElement(
                ClientNetwork,
                {
                    layoutOrder = 2,
                    size = UDim2.new(1, 0, 1, -utilTabHeight),
                    searchTerm = clientSearchTerm,
                }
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
        v1
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 121
        return {
            isClientView = a1.MainView.isClientView,
            clientSearchTerm = a1.NetworkData.clientSearchTerm,
            serverSearchTerm = a1.NetworkData.serverSearchTerm,
        }
    end,
    function(a1)
        -- Line: 129
        -- upvalues: ClientNetworkUpdateSearchFilter (val), ServerNetworkUpdateSearchFilter (val), SetActiveTab (val)
        return {
            dispatchClientNetworkUpdateSearchFilter = function(a1_2, a2) -- Line: 131; upvalues: a1 (val), ClientNetworkUpdateSearchFilter (upval)
                a1(ClientNetworkUpdateSearchFilter(a1_2, a2))
            end,
            dispatchServerNetworkUpdateSearchFilter = function(a1_2, a2) -- Line: 135; upvalues: a1 (val), ServerNetworkUpdateSearchFilter (upval)
                a1(ServerNetworkUpdateSearchFilter(a1_2, a2))
            end,
            dispatchSetActiveTab = function(a1_2, a2) -- Line: 138; upvalues: a1 (val), SetActiveTab (upval)
                a1(SetActiveTab(a1_2, a2))
            end,
        }
    end
)(v1)