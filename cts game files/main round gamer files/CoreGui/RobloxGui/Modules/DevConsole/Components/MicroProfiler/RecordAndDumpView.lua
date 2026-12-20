-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MicroProfiler.RecordAndDumpView
-- Decompile time: 7.03 ms

local CorePackages = game:GetService("CorePackages")
local MicroProfilerService = game:GetService("MicroProfilerService")
local TelemetryService = game:GetService("TelemetryService")
local BoxButton = require(script.Parent.Parent.BoxButton)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MicroProfilerPanel = require(script.Parent.MicroProfilerPanel)
local NumberInput = require(script.Parent.Parent.NumberInput)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local GameSettings = UserSettings().GameSettings
local Actions = script.Parent.Parent.Parent.Actions
local AppendRecentDumpPath = require(Actions.AppendRecentDumpPath)
local SetRCCProfilerState = require(Actions.SetRCCProfilerState)
local getClientReplicator = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local v1 = Roact.Component:extend("RecordAndDumpView")
local u74 = {
    eventName = "DevConsoleMpRecordAndDumpCounter",
    description = "\t\tCounter to track the action of using the Developer Console to record and save MicroProfiler\n\t\tdumps for either the client or server.\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2025, 11, 24},
}

function v1:logRecordAndDumpAction(a2)
    -- Line: 41
    -- upvalues: TelemetryService (val), u74 (val)
    -- types: self: table, a2: string
    TelemetryService:LogCounter(
        u74,
        {
            customFields = {
                context = a2,
                secondsToDelay = self.state[("%*SecondsToDelay"):format(a2)],
                framesToRecord = self.state[("%*FramesToRecord"):format(a2)],
            },
        },
        1
    )
end

function v1.numericInputRow(a1, a2) -- Line: 51; upvalues: Roact (val), Constants (val), NumberInput (val)
    return {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 8),
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingBottom = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, Constants.MicroProfilerFormatting.OptionTextPadding),
                PaddingRight = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4),
            }
        ),
        OptionLabel = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Font = Constants.Font.MainWindow,
                Text = a2.Text,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = Constants.MicroProfilerFormatting.OptionTextSize,
                TextXAlignment = Enum.TextXAlignment.Left,
                Position = UDim2.fromOffset(8, 0),
                Size = UDim2.fromScale(0, 1),
            },
            {
                UIFlexItem = Roact.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Fill}
                ),
            }
        ),
        NumberInput = Roact.createElement(
            NumberInput,
            {
                LayoutOrder = 3,
                Size = UDim2.new(0, 72, 1, 0),
                OnNumberInputChanged = a2.OnNumberInputChanged,
                Range = a2.Range,
                DefaultValue = a2.DefaultValue,
                IntegerOnly = a2.IntegerOnly,
            }
        ),
        NumberLimitsHint = Roact.createElement(
            "TextLabel",
            {
                TextSize = 12,
                TextTransparency = 0.5,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                Font = Constants.Font.Log,
                Text = ("(%*-%*)"):format(a2.Range.Min, a2.Range.Max),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                BorderColor3 = Color3.fromRGB(0, 0, 0),
                Size = UDim2.new(0, 32, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Right,
            }
        ),
    }
end

function v1:recordAndDumpRows(a2) -- Line: 104; upvalues: GameSettings (val), Roact (val), BoxButton (val)
    local u4 = a2.Context == "Client"
    local v1 = {}
    local v2 = {Text = "Number of frames to record", IntegerOnly = true, Context = a2.Context}
    local ClientFramesToRecord = if not u4 then
        self.state.ServerFramesToRecord
    else
        self.state.ClientFramesToRecord
    v2.DefaultValue = ClientFramesToRecord
    v2.Range = NumberRange.new(1, 60)

    function v2.OnNumberInputChanged(a1)
        -- Line: 114
        -- upvalues: u4 (val), self (val), GameSettings (upval)
        -- types: a1: number
        if u4 then
            self:setState({ClientFramesToRecord = a1})
            return
        end

        GameSettings.RCCProfilerRecordFrameRate = a1
        self:setState({ServerFramesToRecord = a1})
    end

    local v3 = self:numericInputRow(v2)
    local v4 = {Text = "Seconds to delay", IntegerOnly = true, Context = a2.Context}
    local ClientSecondsToDelay = if not u4 then
        self.state.ServerSecondsToDelay
    else
        self.state.ClientSecondsToDelay
    v4.DefaultValue = ClientSecondsToDelay
    v4.Range = NumberRange.new(1, 4)

    function v4.OnNumberInputChanged(a1)
        -- Line: 133
        -- upvalues: u4 (val), self (val), GameSettings (upval)
        -- types: a1: number
        if u4 then
            self:setState({ClientSecondsToDelay = a1})
            return
        end

        GameSettings.RCCProfilerRecordTimeFrame = a1
        self:setState({ServerSecondsToDelay = a1})
    end

    local v5 = self:numericInputRow(v4)
    v2 = {
        UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
                PaddingTop = UDim.new(0, 2),
            }
        ),
    }
    local createElement_2 = Roact.createElement
    local v6 = {}
    local Recording = if not u4 then
        if not self.props.IsServerRecording then
            a2.RecordButtonText.Idle
        else
            a2.RecordButtonText.Recording
    else
        if not self.state.IsClientRecording then
            a2.RecordButtonText.Idle
        else
            a2.RecordButtonText.Recording
    v6.text = Recording
    v6.size = UDim2.fromScale(1, 1)
    v6.pos = UDim2.new(0, 0, 0, 0)
    v6.onClicked = a2.OnRecordButtonClicked
    v6.enabled = if not u4 then
        not self.props.IsServerRecording
    else
        not self.state.IsClientRecording
    v2.Button = createElement_2(BoxButton, v6)
    v1[1] = v3
    v1[2] = v5
    v1[3] = v2

    return v1
end

function v1.init(a1) -- Line: 170; upvalues: GameSettings (val)
    a1.state = {
        IsClientRecording = false,
        ClientFramesToRecord = 32,
        ClientSecondsToDelay = 1,
        ServerFramesToRecord = GameSettings.RCCProfilerRecordFrameRate,
        ServerSecondsToDelay = GameSettings.RCCProfilerRecordTimeFrame,
    }
    a1.RecordingTasks = {}
end

function v1.willUnmount(a1) -- Line: 187
    if a1.RecordingTasks.Client
        and coroutine.status(a1.RecordingTasks.Client) ~= "dead" then
        task.cancel(a1.RecordingTasks.Client)
    end
end

function v1.render(a1)
    -- Line: 193
    -- upvalues: Roact (val), MicroProfilerPanel (val), MicroProfilerService (val), getClientReplicator (val)
    return Roact.createElement(
        MicroProfilerPanel,
        {
            Title = "Record and dump",
            LayoutOrder = a1.props.LayoutOrder,
            Sections = {
                {
                    Name = "Client",
                    Rows = a1:recordAndDumpRows({
                        Context = "Client",
                        RecordButtonText = {Idle = "Begin client recording", Recording = "Recording client..."},
                        OnRecordButtonClicked = function() -- Line: 203; upvalues: a1 (val), MicroProfilerService (upval)
                            if a1.state.IsClientRecording then
                                return
                            end

                            a1:logRecordAndDumpAction("Client")
                            a1:setState({IsClientRecording = true})

                            a1.RecordingTasks.Client = task.spawn(function()
                                -- Line: 211
                                -- upvalues: MicroProfilerService (upval), a1 (upval)
                                local v1 = MicroProfilerService:DumpToFileAsync(a1.state.ClientSecondsToDelay, a1.state.ClientFramesToRecord)
                                a1.props.dispatchAppendRecentDumpPath(v1)

                                a1:setState(function(a1) -- Line: 219
                                    return {IsClientRecording = false}
                                end)

                                a1.RecordingTasks.Client = nil
                            end)
                        end,
                    }),
                },
                {
                    Name = "Server",
                    Rows = a1:recordAndDumpRows({
                        Context = "Server",
                        RecordButtonText = {Idle = "Begin server recording", Recording = "Recording server..."},
                        OnRecordButtonClicked = function() -- Line: 235; upvalues: a1 (val), getClientReplicator (upval)
                            if a1.props.IsServerRecording then
                                return
                            end

                            local v1 = getClientReplicator()

                            if not v1 then
                                return
                            end

                            a1:logRecordAndDumpAction("Server")
                            v1:RequestRCCProfilerData(a1.state.ServerFramesToRecord, a1.state.ServerSecondsToDelay)
                            a1.props.dispatchSetRCCProfilerState(true)
                        end,
                    }),
                },
            },
        }
    )
end

return RoactRodux.connect(
    function(a1, a2) -- Line: 260
        return {IsServerRecording = a1.MicroProfiler.waitingForRecording}
    end,
    function(a1) -- Line: 266; upvalues: AppendRecentDumpPath (val), SetRCCProfilerState (val)
        return {
            dispatchAppendRecentDumpPath = function(a1_2) -- Line: 268; upvalues: a1 (val), AppendRecentDumpPath (upval); types: a1_2: string
                a1(AppendRecentDumpPath(a1_2))
            end,
            dispatchSetRCCProfilerState = function(a1_2, a2)
                -- Line: 271
                -- upvalues: a1 (val), SetRCCProfilerState (upval)
                -- types: a1_2: boolean, a2: string?
                a1(SetRCCProfilerState(a1_2, a2))
            end,
        }
    end
)(v1)