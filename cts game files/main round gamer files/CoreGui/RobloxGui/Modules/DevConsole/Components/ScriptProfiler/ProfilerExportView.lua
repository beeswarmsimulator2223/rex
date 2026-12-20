-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.ProfilerExportView
-- Decompile time: 7.57 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)

game:GetService("ScriptContext")

local ScriptProfilerService = game:GetService("ScriptProfilerService")
require(script.Parent.ProfilerDataFormatV2)

local Components = script.Parent.Parent.Parent.Components
local ScrollingTextBox = require(Components.ScrollingTextBox)
local Actions = script.Parent.Parent.Parent.Actions
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local MainWindowHeader = Constants.Font.MainWindowHeader
local MainWindow = Constants.Font.MainWindow
local ButtonTextSize = Constants.MicroProfilerFormatting.ButtonTextSize
local UnselectedGray = Constants.Color.UnselectedGray
local ButtonWidth = Constants.MicroProfilerFormatting.ButtonWidth
local v1 = Roact.PureComponent:extend("ProfilerExportView")

local function generateDefaultExportName(a1, a2, a3) -- Line: 31; types: a1: boolean, a3: string
    local v1 = ""
    local SessionStartTime = a2 and a2.SessionStartTime

    if SessionStartTime then
        v1 = os.date("%Y%b%d-%H%M%S-", SessionStartTime / 1000) or ""
    end

    return "scriptprofiler-" .. v1 .. (if not a1 then "server" else "client") .. a3
end

function v1.init(a1) -- Line: 45
end

function v1.didMount(a1) -- Line: 47
    local v1 = {}
    local data = a1.props.client.data
    local v2 = ""
    local SessionStartTime = data and data.SessionStartTime

    if SessionStartTime then
        v2 = os.date("%Y%b%d-%H%M%S-", SessionStartTime / 1000) or ""
    end

    v1.exportFilenameClient = "scriptprofiler-" .. v2 .. "client.json"
    local data_2 = a1.props.server.data
    v2 = ""
    local SessionStartTime_2 = data_2 and data_2.SessionStartTime

    if SessionStartTime_2 then
        v2 = os.date("%Y%b%d-%H%M%S-", SessionStartTime_2 / 1000) or ""
    end

    v1.exportFilenameServer = "scriptprofiler-" .. v2 .. "server.json"
    a1:setState(v1)
end

function v1.didUpdate(a1) -- Line: 54
end

function v1.renderExportInputAndButton(a1, a2, a3, a4)
    -- Line: 56
    -- upvalues: Roact (val), UnselectedGray (val), ButtonTextSize (val), MainWindow (val), Constants (val)
    -- upvalues: ScrollingTextBox (val), MainWindowHeader (val), ScriptProfilerService (val)
    -- types: a1: table, a2: boolean, a3: string, a4: string
    local v1
    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 0,
        Size = UDim2.new(0.9, 0, 0, 30),
        Position = UDim2.new(0.05, 0, 0, 37.5),
        BackgroundColor3 = UnselectedGray,
        Text = if not a4 then "Complete a profiling session to export data" else "",
        TextSize = ButtonTextSize,
        Font = MainWindow,
        TextColor3 = Constants.Color.Text,
    }

    if not a4 then
        v1 = {}
    else
        v1 = {
            InputField = Roact.createElement(
                ScrollingTextBox,
                {
                    ShowNativeInput = true,
                    ClearTextOnFocus = false,
                    PlaceholderText = "Filename for export",
                    Text = a3,
                    TextSize = ButtonTextSize,
                    Font = MainWindow,
                    Size = UDim2.new(0.8, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    TextColor3 = Constants.Color.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextBoxFocusLost = function(a1_2, a2_2, a3) -- Line: 86; upvalues: a2 (val), a1 (val)
                        if a2 then
                            a1:setState({exportFilenameClient = a1_2.text})
                            return
                        end

                        a1:setState({exportFilenameServer = a1_2.text})
                    end,
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v3 = {
            Size = UDim2.new(0.2, 0, 1, 0),
            Position = UDim2.new(0.8, 0, 0, 0),
            Text = "Export",
            Font = MainWindowHeader,
            TextSize = ButtonTextSize,
            TextColor3 = Constants.Color.Text,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            BackgroundColor3 = UnselectedGray,
        }

        v3[Roact.Event.Activated] = function()
            -- Line: 110
            -- upvalues: ScriptProfilerService (upval), a4 (val), a3 (val), a2 (val), a1 (val)
            local v1 = ScriptProfilerService:SaveScriptProfilingData(a4, a3)

            if a2 then
                a1:setState({clientSavePath = v1})
                return
            end

            a1:setState({serverSavePath = v1})
        end

        v1.ExportButton = createElement_3("TextButton", v3)
    end

    return createElement("TextLabel", v2, v1)
end

function v1:renderExportSection(a2, a3)
    -- Line: 129
    -- upvalues: Roact (val), ButtonWidth (val), MainWindowHeader (val), ButtonTextSize (val), Constants (val)
    -- upvalues: UnselectedGray (val)
    -- types: self: table, a2: boolean, a3: string
    local clientSavePath, exportFilenameClient, serializedData

    if not a2 then
        exportFilenameClient = self.state.exportFilenameServer
        serializedData = self.props.server.serializedData
        clientSavePath = self.state.serverSavePath
    else
        exportFilenameClient = self.state.exportFilenameClient
        serializedData = self.props.client.serializedData
        clientSavePath = self.state.clientSavePath
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 90)},
        {
            Label = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, ButtonWidth, 0, 30),
                    Position = UDim2.new(0.1, 0, 0, 0),
                    Text = a3,
                    Font = MainWindowHeader,
                    TextSize = ButtonTextSize,
                    TextColor3 = Constants.Color.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    BackgroundColor3 = UnselectedGray,
                }
            ),
            HorizontalLine = Roact.createElement(
                "Frame",
                {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 30)}
            ),
            Export = self:renderExportInputAndButton(a2, exportFilenameClient, serializedData),
            SavedPath = if clientSavePath then
                Roact.createElement(
                    "TextBox",
                    {
                        BackgroundTransparency = 1,
                        TextEditable = false,
                        ClearTextOnFocus = false,
                        Size = UDim2.new(0.95, 0, 0, 30),
                        Position = UDim2.new(0.05, 0, 0, 75),
                        Text = "Saved to " .. clientSavePath,
                        Font = MainWindowHeader,
                        TextSize = ButtonTextSize,
                        TextColor3 = Constants.Color.Text,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        BackgroundColor3 = UnselectedGray,
                    }
                )
            else
                nil,
        }
    )
end

function v1.render(a1) -- Line: 188; upvalues: Roact (val), Constants (val), MainRowPadding (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = a1.props.size,
            BackgroundColor3 = Constants.Color.BaseGray,
        },
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, MainRowPadding * 2),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Row = a1:renderExportSection(true, "Client"),
            HorizontalLine = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.new(1, 0, 0, MainRowPadding),
                }
            ),
            Row2 = a1:renderExportSection(false, "Server"),
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 212
        return {client = a1.ScriptProfiler.client, server = a1.ScriptProfiler.server}
    end,
    nil
)(v1)