-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.MobileSettingsView
-- Decompile time: 11.67 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)

game:GetService("ScriptContext")

local ProfilerUtil = require(script.Parent.ProfilerUtil)
local Components = script.Parent.Parent.Parent.Components
local DropDown = require(Components.DropDown)
local Actions = script.Parent.Parent.Parent.Actions
local SetScriptProfilerState = require(Actions.SetScriptProfilerState)
local Constants = require(script.Parent.Parent.Parent.Constants)
local u48 = Constants.GeneralFormatting.MainRowPadding * 2
local SmallFrameHeight = Constants.UtilityBarFormatting.SmallFrameHeight
local MainWindowHeader = Constants.Font.MainWindowHeader
local MainWindow = Constants.Font.MainWindow
local ButtonTextSize = Constants.MicroProfilerFormatting.ButtonTextSize
local Text = Constants.Color.Text
local UnselectedGray_3 = Constants.Color.UnselectedGray
local UnselectedGray = Constants.Color.UnselectedGray
local SelectedBlue = Constants.Color.SelectedBlue
local UnselectedGray_2 = Constants.Color.UnselectedGray
local ButtonWidth = Constants.MicroProfilerFormatting.ButtonWidth
local DropDownArrowHeight = Constants.GeneralFormatting.DropDownArrowHeight
local u71 = DropDownArrowHeight / 2
local DownArrow = Constants.Image.DownArrow
local u79 = game:DefineFastFlag("ScriptProfilerShowPlugins2", false)

local function makeFormattedStringTable(a1, a2) -- Line: 43; types: a1: table, a2: function
    local v1 = table.create(#a1)

    for i, j in a1 do
        table.insert(v1, (a2(j)))
    end

    return v1
end

local function formatTimeSelection(a1) -- Line: 53; upvalues: ProfilerUtil (val)
    if a1 == 0 then
        return "Off"
    end

    return ProfilerUtil.formatTimer(a1)
end

local u82 = {"Callgraph", "Functions"}
local u85 = {0, 1, 60, 300, 600}
local u93 = table.create(#u85)

for i, j in u85 do
    table.insert(u93, (formatTimeSelection(j)))
end

local u104 = {1000, 10000}
local formatFrequency = ProfilerUtil.formatFrequency
local u112 = table.create(#u104)

for k, n in u104 do
    table.insert(u112, (formatFrequency(n)))
end

local u123 = {0, 60, 300, 600}
local u130 = table.create(#u123)

for m, i5 in u123 do
    table.insert(u130, (formatTimeSelection(i5)))
end

local v1 = Roact.PureComponent:extend("MobileSettingsView")

function v1.init(a1) -- Line: 74
end

function v1.didMount(a1) -- Line: 76
end

function v1.didUpdate(a1) -- Line: 78
end

function v1:GetState(a2) -- Line: 80
    local client = if not self.props.isClientView then
        self.props.server
    else
        self.props.client
    return client[a2]
end

function v1:UpdateState(a2, a3) -- Line: 86
    local v1 = table.clone(if not self.props.isClientView then self.props.server else self.props.client)
    v1[a2] = a3

    self.props.dispatchSetScriptProfilerState(self.props.isClientView, v1)
end

function v1.renderToggle(a1, a2, a3, a4)
    -- Line: 95
    -- upvalues: Roact (val), SmallFrameHeight (val), ButtonWidth (val), MainWindowHeader (val), ButtonTextSize (val)
    -- upvalues: Constants (val), UnselectedGray_2 (val), UnselectedGray (val), SelectedBlue (val)
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, SmallFrameHeight),
    }
    local v2 = {
        Label = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, ButtonWidth, 0, SmallFrameHeight),
                Position = UDim2.new(0.1, 0, 0, 0),
                Text = a2,
                Font = MainWindowHeader,
                TextSize = ButtonTextSize,
                TextColor3 = Constants.Color.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                BackgroundColor3 = UnselectedGray_2,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, ButtonWidth * 2, 0, SmallFrameHeight),
    }
    v3.Position = UDim2.new(0.9, -ButtonWidth * 2, 0, 0)
    local v4 = {}
    local createElement_4 = Roact.createElement
    local v5 = {
        Size = UDim2.new(0.5, 0, 1, 0),
        Text = "Off",
        Font = MainWindowHeader,
        TextSize = ButtonTextSize,
        TextColor3 = Constants.Color.Text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    v5.BackgroundColor3 = a3 and UnselectedGray or SelectedBlue

    v5[Roact.Event.Activated] = function() -- Line: 129; upvalues: a4 (val)
        a4(false)
    end

    v4.OffButton = createElement_4("TextButton", v5)
    local createElement_5 = Roact.createElement
    v5 = {
        Size = UDim2.new(0.5, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0, 0),
        Text = "On",
        Font = MainWindowHeader,
        TextSize = ButtonTextSize,
        TextColor3 = Constants.Color.Text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    v5.BackgroundColor3 = a3 and SelectedBlue or UnselectedGray

    v5[Roact.Event.Activated] = function() -- Line: 145; upvalues: a4 (val)
        a4(true)
    end

    v4.OnButton = createElement_5("TextButton", v5)
    v2.ToggleButton = createElement_3("TextLabel", v3, v4)

    return createElement("Frame", v1, v2)
end

function v1:renderStateToggle(a2, a3, a4) -- Line: 153
    return self:renderToggle(
        a2,
        self:GetState(a3),
        function(a1) -- Line: 156; upvalues: self (val), a3 (val)
            self:UpdateState(a3, a1)
        end
    )
end

function v1.renderDropDown(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 161
    -- upvalues: Roact (val), ButtonWidth (val), SmallFrameHeight (val), ButtonTextSize (val), Text (val)
    -- upvalues: MainWindow (val), Constants (val), DownArrow (val), DropDownArrowHeight (val), u71 (val)
    -- upvalues: DropDown (val), MainWindowHeader (val), UnselectedGray_2 (val)
    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, SmallFrameHeight)},
        {
            Label = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, ButtonWidth, 0, SmallFrameHeight),
                    Position = UDim2.new(0.1, 0, 0, 0),
                    Text = a2,
                    Font = MainWindowHeader,
                    TextSize = ButtonTextSize,
                    TextColor3 = Constants.Color.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    BackgroundColor3 = UnselectedGray_2,
                }
            ),
            DropDown = if not a7 then
                Roact.createElement(
                    "Frame",
                    {
                        Position = UDim2.new(0.9, -ButtonWidth, 0, 0),
                        Size = UDim2.new(0, ButtonWidth, 0, SmallFrameHeight),
                    },
                    {
                        Selection = Roact.createElement(
                            DropDown,
                            {
                                buttonSize = UDim2.new(1, 0, 0, SmallFrameHeight),
                                dropDownList = a4,
                                selectedIndex = a6,
                                onSelection = function(a1_2) -- Line: 193; upvalues: a1 (val), a3 (val), a5 (val)
                                    local State = a1:GetState(a3)

                                    if typeof(State) == "boolean" then
                                        State = a1_2 == 2
                                    elseif typeof(State) == "number" then
                                        State = a5[a1_2]
                                    end

                                    a1:UpdateState(a3, State)
                                end,
                            }
                        ),
                    }
                )
            else
                Roact.createElement(
                    "TextButton",
                    {
                        AutoButtonColor = true,
                        BackgroundTransparency = 0,
                        Position = UDim2.new(0.9, -ButtonWidth, 0, 0),
                        Size = UDim2.new(0, ButtonWidth, 0, SmallFrameHeight),
                        Text = a4[a6],
                        TextSize = ButtonTextSize,
                        TextColor3 = Text,
                        Font = MainWindow,
                        BackgroundColor3 = Constants.Color.InactiveBox,
                    },
                    {
                        arrow = Roact.createElement(
                            "ImageLabel",
                            {
                                BackgroundTransparency = 1,
                                Image = DownArrow,
                                Size = UDim2.new(0, DropDownArrowHeight, 0, DropDownArrowHeight),
                                Position = UDim2.new(1, -DropDownArrowHeight - u71, 0.5, -u71),
                            }
                        ),
                    }
                ),
        }
    )
end

function v1.render(a1)
    -- Line: 229
    -- upvalues: Roact (val), Constants (val), u48 (val), u79 (val), u93 (val), u85 (val), u112 (val), u104 (val)
    -- upvalues: ProfilerUtil (val), u130 (val), u123 (val), u82 (val)
    local State = a1:GetState("isProfiling")
    return Roact.createElement(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = a1.props.size,
            BackgroundColor3 = Constants.Color.BaseGray,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
        },
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, u48),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Percentages = a1:renderToggle(
                "Percentages",
                a1.props.usePercentages,
                function(a1_2) -- Line: 245; upvalues: a1 (val)
                    a1.props.dispatchSetScriptProfilerUsePercentages(a1_2)
                end
            ),
            LiveToggle = a1:renderStateToggle("Live Update", "liveUpdate"),
            PluginsToggle = if u79 then a1:renderStateToggle("Show Plugins", "showPlugins") else nil,
            GCToggle = a1:renderStateToggle("GC Overhead", "showGc"),
            AverageDropDown = a1:renderDropDown("Average", "average", u93, u85, (table.find(u85, (a1:GetState("average")))) or 1),
            FrequencyDropDown = a1:renderDropDown("Frequency", "frequency", u112, u104, table.find(u104, a1:GetState("frequency")) or 1, State),
            TimerDropDown = a1:renderDropDown("Timer" .. (if not State then "" else ": " .. ProfilerUtil.formatTimer(a1:GetState("timedProfilingCountdown"))), "timedProfilingDuration", u130, u123, table.find(u123, a1:GetState("timedProfilingDuration")) or 1, State),
            ViewDropDown = a1:renderDropDown("View", "isFunctionsView", u82, nil, if not a1:GetState("isFunctionsView") then 1 else 2),
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 296
        return {
            usePercentages = a1.ScriptProfiler.usePercentages,
            isClientView = a1.ScriptProfiler.isClientView,
            client = a1.ScriptProfiler.client,
            server = a1.ScriptProfiler.server,
        }
    end,
    function(a1) -- Line: 305; upvalues: SetScriptProfilerState (val)
        return {
            dispatchSetScriptProfilerState = function(a1_2, a2) -- Line: 307; upvalues: a1 (val), SetScriptProfilerState (upval)
                if a1_2 then
                    a1(SetScriptProfilerState(a1_2, nil, a2, nil))
                    return
                end

                a1(SetScriptProfilerState(a1_2, nil, nil, a2))
            end,
            dispatchSetScriptProfilerUsePercentages = function(a1_2) -- Line: 315; upvalues: a1 (val), SetScriptProfilerState (upval)
                a1(SetScriptProfilerState(nil, a1_2))
            end,
        }
    end
)(v1)