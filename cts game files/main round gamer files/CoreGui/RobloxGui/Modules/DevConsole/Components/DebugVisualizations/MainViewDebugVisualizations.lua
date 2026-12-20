-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DebugVisualizations.MainViewDebugVisualizations
-- Decompile time: 3.52 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local DebugVisualizationsChart = require(Components.DebugVisualizations.DebugVisualizationsChart)
local UtilAndTab = require(Components.UtilAndTab)
local Actions = script.Parent.Parent.Parent.Actions
local DebugVisualizationsUpdateSearchFilter = require(Actions.DebugVisualizationsUpdateSearchFilter)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local u42 = {"Performance", "Behavior", "Constraints", "Forces", "Networking", "Collision"}
local v1 = Roact.Component:extend("MainViewDebugVisualizations")

function v1.init(a1) -- Line: 26; upvalues: Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 27; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onCheckboxChanged(a1_2, a2) -- Line: 33; upvalues: a1 (val)
        a1.props.dispatchDebugVisualizationsUpdateSearchFilter(
            nil,
            {[a1_2] = a2}
        )
    end

    function a1.onSearchTermChanged(a1_2) -- Line: 39; upvalues: a1 (val)
        a1.props.dispatchDebugVisualizationsUpdateSearchFilter(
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
    -- upvalues: u42 (val), Roact (val), Constants (val), MainRowPadding (val), UtilAndTab (val)
    -- upvalues: DebugVisualizationsChart (val)
    local v1
    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local debugVisualizationsSearchTerm = a1.props.debugVisualizationsSearchTerm
    local debugVisualizationsTypeFilters = a1.props.debugVisualizationsTypeFilters
    local utilTabHeight = a1.state.utilTabHeight
    local v2 = {}
    local v3 = a1

    for i, v in ipairs(u42) do
        v1 = debugVisualizationsTypeFilters[v]

        if v1 == nil then
            v1 = false
        end

        v2[i] = {name = v, state = v1}
    end

    local createElement = Roact.createElement
    local v4 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = size,
        BackgroundColor3 = Constants.Color.BaseGray,
    }
    local v5 = {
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
                orderedCheckboxState = v2,
                searchTerm = debugVisualizationsSearchTerm,
                refForParent = v3.utilRef,
                onHeightChanged = v3.onUtilTabHeightChanged,
                onCheckboxChanged = v3.onCheckboxChanged,
                onSearchTermChanged = v3.onSearchTermChanged,
            }
        ),
    }
    local v6 = false

    if utilTabHeight > 0 then
        v6 = Roact.createElement(
            DebugVisualizationsChart,
            {
                layoutOrder = 2,
                size = UDim2.new(1, 0, 1, -utilTabHeight),
                searchTerm = debugVisualizationsSearchTerm,
                typeFilters = debugVisualizationsTypeFilters,
            }
        )
    end

    v5.DebugVisualizations = v6

    return createElement("Frame", v4, v5)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 121
        return {
            debugVisualizationsSearchTerm = a1.DebugVisualizationsData.debugVisualizationsSearchTerm,
            debugVisualizationsTypeFilters = a1.DebugVisualizationsData.debugVisualizationsTypeFilters,
        }
    end,
    function(a1) -- Line: 128; upvalues: DebugVisualizationsUpdateSearchFilter (val)
        return {
            dispatchDebugVisualizationsUpdateSearchFilter = function(a1_2, a2) -- Line: 130; upvalues: a1 (val), DebugVisualizationsUpdateSearchFilter (upval)
                a1(DebugVisualizationsUpdateSearchFilter(a1_2, a2))
            end,
        }
    end
)(v1)