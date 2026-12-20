-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Memory.MainViewMemory
-- Decompile time: 7.42 ms

local CorePackages = game:GetService("CorePackages")
local Stats = game:GetService("Stats")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local ClientMemory = require(Components.Memory.ClientMemory)
local ServerMemory = require(Components.Memory.ServerMemory)
local UtilAndTab = require(Components.UtilAndTab)
local DataConsumer = require(Components.DataConsumer)
local Actions = script.Parent.Parent.Parent.Actions
local ClientMemoryUpdateSearchFilter = require(Actions.ClientMemoryUpdateSearchFilter)
local ServerMemoryUpdateSearchFilter = require(Actions.ServerMemoryUpdateSearchFilter)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local u62 = game:DefineFastFlag("DevConsoleMemoryTrackingAlert", false)
local v1 = Roact.Component:extend("LogButton")

function v1.init(a1) -- Line: 25
    function a1.onAction() -- Line: 26; upvalues: a1 (val)
        local recurseMemoryTree
        local ClientMemoryData = a1.props.isClientView and a1.props.ClientMemoryData
            or a1.props.ServerMemoryData
        local u9 = "\n"

        local function line(a1) -- Line: 29; upvalues: u9 (ref)
            u9 = u9 .. a1 .. "\n"
        end

        u9 = u9 .. "Name                                       Min   Max\n"
        u9 = u9 .. "----------------------------------------   ---   ---\n"

        function recurseMemoryTree(a1, a2, a3) -- Line: 36; upvalues: u9 (ref), recurseMemoryTree (val)
            local v1 = string.format("%s %s %s %3d   %3d", string.rep(" ", a3), a1, string.rep(" ", 40 - a3 - #a1), a2.min, a2.max)
            u9 = u9 .. v1 .. "\n"

            if a2.children then
                for k, v in pairs(a2.children) do
                    recurseMemoryTree(k, v, a3 + 2)
                end
            end
        end

        recurseMemoryTree("Memory", ClientMemoryData._memoryData.Memory, 0)
        print(u9)
    end
end

function v1.render(a1) -- Line: 58; upvalues: Roact (val), Constants (val)
    local createElement = Roact.createElement
    local v1 = {
        Text = "Log",
        Visible = true,
        BorderSizePixel = 1,
        BackgroundColor3 = Constants.Color.UnselectedGray,
        TextColor3 = Constants.Color.Text,
    }
    v1[Roact.Event.Activated] = a1.onAction

    return createElement("TextButton", v1)
end

local u75 = DataConsumer(v1, "ClientMemoryData", "ServerMemoryData")
local v2 = Roact.Component:extend("MainViewMemory")

function v2.init(a1) -- Line: 71; upvalues: Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 72; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onClientButton() -- Line: 78; upvalues: a1 (val)
        a1:setState({isClientView = true})
    end

    function a1.onServerButton() -- Line: 82; upvalues: a1 (val)
        a1:setState({isClientView = false})
    end

    function a1.onSearchTermChanged(a1_2) -- Line: 86; upvalues: a1 (val)
        if a1.state.isClientView then
            a1.props.dispatchClientMemoryUpdateSearchFilter(
                a1_2,
                {}
            )
            return
        end

        a1.props.dispatchServerMemoryUpdateSearchFilter(
            a1_2,
            {}
        )
    end

    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0, isClientView = true}
end

function v2.didMount(a1) -- Line: 102
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v2.didUpdate(a1) -- Line: 109
    local Offset = a1.utilRef.current.Size.Y.Offset

    if Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Offset})
    end
end

local function shouldDisplayMemoryWarning() -- Line: 120; upvalues: Stats (val)
    return not Stats.MemoryTrackingEnabled
end

function v2.render(a1)
    -- Line: 124
    -- upvalues: u62 (val), Stats (val), Roact (val), MainRowPadding (val), UtilAndTab (val), u75 (ref), Constants (val)
    -- upvalues: ClientMemory (val), ServerMemory (val)
    local v1 = {}
    local size = a1.props.size
    local isDeveloperView = a1.props.isDeveloperView
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local utilTabHeight = a1.state.utilTabHeight
    local isClientView = a1.state.isClientView
    local clientSearchTerm = isClientView and a1.props.clientSearchTerm
        or a1.props.serverSearchTerm
    local v2 = false

    if u62 then
        v2 = not Stats.MemoryTrackingEnabled
    end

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
            onClientButton = isDeveloperView and a1.onClientButton,
            onServerButton = isDeveloperView and a1.onServerButton,
            onSearchTermChanged = a1.onSearchTermChanged,
        },
        {
            u75 and Roact.createElement(
                u75,
                {isClientView = isClientView}
            ),
        }
    )

    if v2 then
        v1.MemoryHeader = Roact.createElement(
            "TextLabel",
            {
                Text = "Memory category counters are disabled. Restart the client with the MicroProfiler on to guarantee counters are enabled.",
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 20),
                Position = UDim2.new(0, 0, 0, 0),
                TextColor3 = Constants.Color.Text,
                BackgroundColor3 = Color3.new(1, 0, 0),
            }
        )
    end

    if utilTabHeight > 0 then
        if not isClientView then
            v1.ServerMemory = Roact.createElement(
                ServerMemory,
                {
                    layoutOrder = 3,
                    size = UDim2.new(1, 0, 1, -utilTabHeight),
                    searchTerm = clientSearchTerm,
                }
            )
        else
            v1.ClientMemory = Roact.createElement(
                ClientMemory,
                {
                    layoutOrder = 3,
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
            LayoutOrder = 4,
            Size = size,
            BackgroundColor3 = Constants.Color.BaseGray,
        },
        v1
    )
end

return (RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 198
        return {
            clientSearchTerm = a1.MemoryData.clientSearchTerm,
            clientTypeFilters = a1.MemoryData.clientTypeFilters,
            serverSearchTerm = a1.MemoryData.serverSearchTerm,
            serverTypeFilters = a1.MemoryData.serverTypeFilters,
        }
    end,
    function(a1) -- Line: 207; upvalues: ClientMemoryUpdateSearchFilter (val), ServerMemoryUpdateSearchFilter (val)
        return {
            dispatchClientMemoryUpdateSearchFilter = function(a1_2, a2) -- Line: 209; upvalues: a1 (val), ClientMemoryUpdateSearchFilter (upval)
                a1(ClientMemoryUpdateSearchFilter(a1_2, a2))
            end,
            dispatchServerMemoryUpdateSearchFilter = function(a1_2, a2) -- Line: 213; upvalues: a1 (val), ServerMemoryUpdateSearchFilter (upval)
                a1(ServerMemoryUpdateSearchFilter(a1_2, a2))
            end,
        }
    end
)(v2))