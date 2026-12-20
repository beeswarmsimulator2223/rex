-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Scripts.MainViewScripts
-- Decompile time: 3.04 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local ServerScripts = require(Components.Scripts.ServerScripts)
local UtilAndTab = require(Components.UtilAndTab)
local Actions = script.Parent.Parent.Parent.Actions
local ServerScriptsUpdateSearchFilter = require(Actions.ServerScriptsUpdateSearchFilter)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local u42 = {"Active", "Inactive"}
local v1 = Roact.PureComponent:extend("MainViewScripts")

function v1.init(a1) -- Line: 22; upvalues: Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 23; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onCheckboxChanged(a1_2, a2) -- Line: 29; upvalues: a1 (val)
        a1.props.dispatchServerScriptsUpdateSearchFilter(
            nil,
            {[a1_2] = a2}
        )
    end

    function a1.onSearchTermChanged(a1_2) -- Line: 36; upvalues: a1 (val)
        a1.props.dispatchServerScriptsUpdateSearchFilter(
            a1_2,
            {}
        )
    end

    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0, isClientView = true}
end

function v1.didMount(a1) -- Line: 48
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v1.didUpdate(a1) -- Line: 55
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

function v1.render(a1)
    -- Line: 64
    -- upvalues: u42 (val), Roact (val), Constants (val), MainRowPadding (val), UtilAndTab (val), ServerScripts (val)
    local v1
    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local serverTypeFilters = a1.props.serverTypeFilters
    local utilTabHeight = a1.state.utilTabHeight
    local serverSearchTerm = a1.props.serverSearchTerm
    local v2 = {}
    local v3 = a1

    for i, v in ipairs(u42) do
        v1 = serverTypeFilters[v]

        if v1 == nil then
            v1 = true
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
                searchTerm = serverSearchTerm,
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
            ServerScripts,
            {
                layoutOrder = 2,
                size = UDim2.new(1, 0, 1, -utilTabHeight),
                searchTerm = serverSearchTerm,
                scriptFilters = serverTypeFilters,
            }
        )
    end

    v5.ServerScripts = v6

    return createElement("Frame", v4, v5)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 121
        return {
            serverSearchTerm = a1.ScriptsData.serverSearchTerm,
            serverTypeFilters = a1.ScriptsData.serverTypeFilters,
        }
    end,
    function(a1) -- Line: 128; upvalues: ServerScriptsUpdateSearchFilter (val)
        return {
            dispatchServerScriptsUpdateSearchFilter = function(a1_2, a2) -- Line: 130; upvalues: a1 (val), ServerScriptsUpdateSearchFilter (upval)
                a1(ServerScriptsUpdateSearchFilter(a1_2, a2))
            end,
        }
    end
)(v1)