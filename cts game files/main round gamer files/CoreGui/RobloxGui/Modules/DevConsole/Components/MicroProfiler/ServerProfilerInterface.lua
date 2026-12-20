-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MicroProfiler.ServerProfilerInterface
-- Decompile time: 7.03 ms

local CorePackages = game:GetService("CorePackages")
local GameSettings = (UserSettings()).GameSettings
local FFlagDevConsoleMicroProfilerImproveWording = require(script.Parent.Flags.FFlagDevConsoleMicroProfilerImproveWording)
local u19 = game:DefineFastFlag("DevConsoleMicroProfilerFixAutoTextClear", false)
local getClientReplicator = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local Actions = script.Parent.Parent.Parent.Actions
local SetRCCProfilerState = require(Actions.SetRCCProfilerState)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local ButtonWidth = Constants.MicroProfilerFormatting.ButtonWidth
local ButtonTextSize = Constants.MicroProfilerFormatting.ButtonTextSize
local MainWindow = Constants.Font.MainWindow
local MainWindowHeader = Constants.Font.MainWindowHeader
local UnselectedGray = Constants.Color.UnselectedGray
local SelectedBlue = Constants.Color.SelectedBlue
local UnselectedGray_2 = Constants.Color.UnselectedGray
local v1 = Roact.Component:extend("ServerProfilerInteraface")

function v1.init(a1) -- Line: 35; upvalues: GameSettings (val), getClientReplicator (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 36; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onFocusLostFrameRate(a1, a2, a3) -- Line: 42; upvalues: GameSettings (upval)
        GameSettings.RCCProfilerRecordFrameRate = a1.Text
        a1.Text = GameSettings.RCCProfilerRecordFrameRate
    end

    function a1.onFocusLostTimeFrame(a1, a2, a3) -- Line: 50; upvalues: GameSettings (upval)
        GameSettings.RCCProfilerRecordTimeFrame = a1.Text
        a1.Text = GameSettings.RCCProfilerRecordTimeFrame
    end

    function a1.requestRCCProfilerData(a1_2)
        -- Line: 58
        -- upvalues: getClientReplicator (upval), GameSettings (upval), a1 (val)
        local v1 = getClientReplicator()

        if v1 then
            v1:RequestRCCProfilerData(GameSettings.RCCProfilerRecordFrameRate, GameSettings.RCCProfilerRecordTimeFrame)
            a1.props.dispatchSetRCCProfilerState(true)
        end
    end

    function a1.changeProfilerState(a1_2) -- Line: 71; upvalues: GameSettings (upval), a1 (val)
        return function() -- Line: 72; upvalues: GameSettings (upval), a1_2 (val), a1 (upval)
            GameSettings.OnScreenProfilerEnabled = a1_2
            a1:setState({clientProfilerEnabled = a1_2})
        end
    end

    a1.state = {
        frameRate = GameSettings.RCCProfilerRecordFrameRate,
        timeFrame = GameSettings.RCCProfilerRecordTimeFrame,
    }
end

function v1.render(a1)
    -- Line: 86
    -- upvalues: ButtonWidth (val), Roact (val), FFlagDevConsoleMicroProfilerImproveWording (val)
    -- upvalues: MainWindowHeader (val), ButtonTextSize (val), Constants (val), UnselectedGray_2 (val), MainWindow (val)
    -- upvalues: u19 (val), UnselectedGray (val), SelectedBlue (val)
    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local waitingForRecording = a1.props.waitingForRecording
    local lastFileOutputLocation = a1.props.lastFileOutputLocation
    local utilTabHeight = a1.state.utilTabHeight
    local frameRate = a1.state.frameRate
    local timeFrame = a1.state.timeFrame
    local clientProfilerEnabled = a1.state.clientProfilerEnabled
    local v1 = not waitingForRecording and #lastFileOutputLocation > 0
    local v2 = UDim2.new(0.8, -ButtonWidth, 0, 30)

    UDim2.new(0.6, ButtonWidth, 0, 0)

    local createElement = Roact.createElement
    local v3 = {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 135)}
    local v4 = {
        Label = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, ButtonWidth, 0, 30),
                Position = UDim2.new(0.1, 0, 0, 0),
                Text = if not FFlagDevConsoleMicroProfilerImproveWording then "ServerProfiler" else "Server MicroProfiler",
                Font = MainWindowHeader,
                TextSize = ButtonTextSize,
                TextColor3 = Constants.Color.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                BackgroundColor3 = UnselectedGray_2,
            }
        ),
    }
    v4.HorizontalLine = Roact.createElement(
        "Frame",
        {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 30)}
    )
    v4.LabelFPS = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, ButtonWidth, 0, 30),
            Position = UDim2.new(0.1, 0, 0, 37.5),
            Text = if not FFlagDevConsoleMicroProfilerImproveWording then "Frames Per Second" else "Frames to dump",
            Font = MainWindow,
            TextSize = ButtonTextSize,
            TextColor3 = Constants.Color.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            BackgroundColor3 = UnselectedGray_2,
        }
    )
    local createElement_5 = Roact.createElement
    local v5 = {
        Size = v2,
        Position = UDim2.new(0.09999999999999998, ButtonWidth, 0, 37.5),
        Text = frameRate,
        Font = MainWindow,
        TextSize = ButtonTextSize,
        TextColor3 = Constants.Color.Text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        BackgroundColor3 = UnselectedGray_2,
        BackgroundTransparency = 0,
        ClearTextOnFocus = not u19,
    }
    v5[Roact.Event.FocusLost] = a1.onFocusLostFrameRate
    v4.FPSTextBox = createElement_5("TextBox", v5)
    v4.LabelTimeFrame = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, ButtonWidth, 0, 30),
            Position = UDim2.new(0.1, 0, 0, 67.5),
            Text = if not FFlagDevConsoleMicroProfilerImproveWording then "Seconds to Record" else "Seconds to delay",
            Font = MainWindow,
            TextSize = ButtonTextSize,
            TextColor3 = Constants.Color.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
        }
    )
    local createElement_7 = Roact.createElement
    v5 = {
        Size = v2,
        Position = UDim2.new(0.09999999999999998, ButtonWidth, 0, 67.5),
        Text = timeFrame,
        Font = MainWindow,
        TextSize = ButtonTextSize,
        TextColor3 = Constants.Color.Text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        BackgroundColor3 = UnselectedGray_2,
        BackgroundTransparency = 0,
    }
    v5.ClearTextOnFocus = not u19
    v5[Roact.Event.FocusLost] = a1.onFocusLostTimeFrame
    local v6 = {}
    local createElement_8 = Roact.createElement
    local v7 = {Size = UDim2.new(0, ButtonWidth * 0.7, 0, 30)}
    v7.Position = UDim2.new(1, -ButtonWidth * 0.7, 1, 30)
    v7.Text = if not waitingForRecording then "Start Recording" else "Recording"
    v7.Font = MainWindow
    v7.TextSize = ButtonTextSize
    v7.TextColor3 = Constants.Color.Text
    v7.TextXAlignment = Enum.TextXAlignment.Center
    v7.TextYAlignment = Enum.TextYAlignment.Center
    v7.BackgroundColor3 = waitingForRecording and UnselectedGray or SelectedBlue
    v7.BackgroundTransparency = if not waitingForRecording then 0 else 0.3
    v7.AutoButtonColor = not waitingForRecording
    v7.Active = not waitingForRecording
    v7[Roact.Event.Activated] = a1.requestRCCProfilerData
    v6.GetDumpButton = createElement_8("TextButton", v7)
    v4.TimeFrameTextBox = createElement_7("TextBox", v5, v6)
    v4.OutputPath = v1
        and Roact.createElement(
            "TextLabel",
            {
                Size = UDim2.new(1, 0, 0, 30),
                Position = UDim2.new(0, 0, 0, 97.5),
                Text = lastFileOutputLocation,
                Font = MainWindow,
                TextSize = ButtonTextSize,
                TextColor3 = Constants.Color.Text,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
            }
        )

    return createElement("Frame", v3, v4)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 215
        return {
            waitingForRecording = a1.MicroProfiler.waitingForRecording,
            lastFileOutputLocation = a1.MicroProfiler.lastFileOutputLocation,
        }
    end,
    function(a1) -- Line: 222; upvalues: SetRCCProfilerState (val)
        return {
            dispatchSetRCCProfilerState = function(a1_2, a2) -- Line: 224; upvalues: a1 (val), SetRCCProfilerState (upval)
                a1(SetRCCProfilerState(a1_2, a2))
            end,
        }
    end
)(v1)