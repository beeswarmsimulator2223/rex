-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DataStores.MainViewDataStores
-- Decompile time: 3.10 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local DataStoresChart = require(Components.DataStores.DataStoresChart)
local UtilAndTab = require(Components.UtilAndTab)
local Actions = script.Parent.Parent.Parent.Actions
local DataStoresUpdateSearchFilter = require(Actions.DataStoresUpdateSearchFilter)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local v1 = Roact.PureComponent:extend("MainViewDataStores")

function v1.init(a1) -- Line: 17; upvalues: Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 18; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onSearchTermChanged(a1_2) -- Line: 24; upvalues: a1 (val)
        a1.props.dispatchDataStoresUpdateSearchFilter(
            a1_2,
            {}
        )
    end

    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0}
end

function v1.didMount(a1) -- Line: 35
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v1.didUpdate(a1) -- Line: 42
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

function v1.render(a1)
    -- Line: 51
    -- upvalues: Roact (val), Constants (val), MainRowPadding (val), UtilAndTab (val), DataStoresChart (val)
    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local storesSearchTerm = a1.props.storesSearchTerm
    local utilTabHeight = a1.state.utilTabHeight
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = size,
        BackgroundColor3 = Constants.Color.BaseGray,
    }
    local v2 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, MainRowPadding),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        UtilAndTab = Roact.createElement(
            UtilAndTab,
            {
                layoutOrder = 1,
                windowWidth = size.X.Offset,
                formFactor = formFactor,
                tabList = tabList,
                searchTerm = storesSearchTerm,
                refForParent = a1.utilRef,
                onHeightChanged = a1.onUtilTabHeightChanged,
                onSearchTermChanged = a1.onSearchTermChanged,
            }
        ),
    }
    local v3 = false

    if utilTabHeight > 0 then
        v3 = Roact.createElement(
            DataStoresChart,
            {
                layoutOrder = 2,
                size = UDim2.new(1, 0, 1, -utilTabHeight),
                searchTerm = storesSearchTerm,
            }
        )
    end

    v2.DataStores = v3

    return createElement("Frame", v1, v2)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 91
        return {storesSearchTerm = a1.DataStoresData.storesSearchTerm}
    end,
    function(a1) -- Line: 97; upvalues: DataStoresUpdateSearchFilter (val)
        return {
            dispatchDataStoresUpdateSearchFilter = function(a1_2, a2) -- Line: 99; upvalues: a1 (val), DataStoresUpdateSearchFilter (upval)
                a1(DataStoresUpdateSearchFilter(a1_2, a2))
            end,
        }
    end
)(v1)