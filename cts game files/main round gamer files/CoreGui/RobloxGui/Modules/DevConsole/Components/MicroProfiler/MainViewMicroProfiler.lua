-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MicroProfiler.MainViewMicroProfiler
-- Decompile time: 8.91 ms

local CorePackages = game:GetService("CorePackages")
game:GetService("LogService")

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GameSettings = (UserSettings()).GameSettings
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local UtilAndTab = require(Components.UtilAndTab)
local ServerProfilerInterface = require(script.Parent.ServerProfilerInterface)
local MicroProfilerView = require(script.Parent.MicroProfilerView)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local ButtonWidth = Constants.MicroProfilerFormatting.ButtonWidth
local ButtonTextSize = Constants.MicroProfilerFormatting.ButtonTextSize
local MainWindow = Constants.Font.MainWindow
local MainWindowHeader = Constants.Font.MainWindowHeader
local UnselectedGray = Constants.Color.UnselectedGray
local SelectedBlue = Constants.Color.SelectedBlue
local UnselectedGray_2 = Constants.Color.UnselectedGray
local FFlagDevConsoleMicroProfilerImproveWording = require(script.Parent.Flags.FFlagDevConsoleMicroProfilerImproveWording)
local u74 = game:DefineFastFlag("DevConsoleMicroProfilerNewLayout", false)
local v1 = Roact.Component:extend("MainViewProfiler")

function v1.init(a1) -- Line: 35; upvalues: GameSettings (val), RbxAnalyticsService (val), Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 36; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.changeProfilerState(a1_2)
        -- Line: 42
        -- upvalues: GameSettings (upval), a1 (val), RbxAnalyticsService (upval)
        return function()
            -- Line: 43
            -- upvalues: GameSettings (upval), a1_2 (val), a1 (upval), RbxAnalyticsService (upval)
            GameSettings.OnScreenProfilerEnabled = a1_2
            a1:setState({clientProfilerEnabled = a1_2})
            RbxAnalyticsService:ReportCounter("MicroprofilerDevConsolePressed")
        end
    end

    a1.microProfilerChangedConnection = (GameSettings:GetPropertyChangedSignal("OnScreenProfilerEnabled")):Connect(function()
        -- Line: 54
        -- upvalues: a1 (val), GameSettings (upval)
        a1:setState({clientProfilerEnabled = GameSettings.OnScreenProfilerEnabled})
    end)
    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0}
end

function v1.didMount(a1) -- Line: 67
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v1.willUnmount(a1) -- Line: 75
    if a1.microProfilerChangedConnection then
        a1.microProfilerChangedConnection:Disconnect()

        a1.microProfilerChangedConnection = nil
    end
end

function v1.didUpdate(a1) -- Line: 82
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

function v1:renderNewLayout()
    -- Line: 91
    -- upvalues: Roact (val), Constants (val), MainRowPadding (val), UtilAndTab (val), MicroProfilerView (val)
    local size = self.props.size
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = size,
            BackgroundColor3 = Constants.Color.BaseGray,
        },
        {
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
                    formFactor = self.props.formFactor,
                    tabList = self.props.tabList,
                    refForParent = self.utilRef,
                    onHeightChanged = self.onUtilTabHeightChanged,
                }
            ),
            MicroProfilerView = Roact.createElement(
                MicroProfilerView,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 1, -self.state.utilTabHeight),
                }
            ),
        }
    )
end

function v1.render(a1)
    -- Line: 123
    -- upvalues: u74 (val), ButtonWidth (val), Roact (val), Constants (val), MainRowPadding (val), UtilAndTab (val)
    -- upvalues: FFlagDevConsoleMicroProfilerImproveWording (val), MainWindowHeader (val), ButtonTextSize (val)
    -- upvalues: UnselectedGray_2 (val), UnselectedGray (val), SelectedBlue (val), ServerProfilerInterface (val)
    if u74 then
        return a1:renderNewLayout()
    end

    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local utilTabHeight = a1.state.utilTabHeight
    local frameRate = a1.state.frameRate
    local timeFrame = a1.state.timeFrame
    local waitingForData = a1.state.waitingForData
    local clientProfilerEnabled = a1.state.clientProfilerEnabled
    local outputPath = a1.state.outputPath

    UDim2.new(0.8, -ButtonWidth, 0, 30)
    UDim2.new(0.6, ButtonWidth, 0, 0)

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
    }
    v2.UtilAndTab = Roact.createElement(
        UtilAndTab,
        {
            layoutOrder = 1,
            windowWidth = size.X.Offset,
            formFactor = formFactor,
            tabList = tabList,
            refForParent = a1.utilRef,
            onHeightChanged = a1.onUtilTabHeightChanged,
        }
    )
    local createElement_4 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, -utilTabHeight),
        CanvasSize = UDim2.new(1, 0, 1, -utilTabHeight),
    }
    local v4 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, MainRowPadding * 2),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_6 = Roact.createElement
    local v5 = {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 90)}
    local v6 = {
        Label = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, ButtonWidth, 0, 30),
                Position = UDim2.new(0.1, 0, 0, 0),
                Text = if not FFlagDevConsoleMicroProfilerImproveWording then "MicroProfiler" else "Client MicroProfiler",
                Font = MainWindowHeader,
                TextSize = ButtonTextSize,
                TextColor3 = Constants.Color.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                BackgroundColor3 = UnselectedGray_2,
            }
        ),
    }
    v6.HorizontalLine = Roact.createElement(
        "Frame",
        {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 30)}
    )
    local createElement_9 = Roact.createElement
    local v7 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.8, -ButtonWidth, 0, 30),
        Position = UDim2.new(0.09999999999999998, ButtonWidth, 0, 37.5),
    }
    local v8 = {}
    local createElement_10 = Roact.createElement
    local v9 = {
        Size = UDim2.new(0.5, 0, 1, 0),
        Text = "Off",
        Font = MainWindowHeader,
        TextSize = ButtonTextSize,
        TextColor3 = Constants.Color.Text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    v9.BackgroundColor3 = clientProfilerEnabled and UnselectedGray or SelectedBlue
    v9[Roact.Event.Activated] = (a1.changeProfilerState(false))
    v8.OffButton = createElement_10("TextButton", v9)
    local createElement_11 = Roact.createElement
    v9 = {Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0)}
    v9.Text = if not FFlagDevConsoleMicroProfilerImproveWording then "Client" else "On"
    v9.Font = MainWindowHeader
    v9.TextSize = ButtonTextSize
    v9.TextColor3 = Constants.Color.Text
    v9.TextXAlignment = Enum.TextXAlignment.Center
    v9.TextYAlignment = Enum.TextYAlignment.Center
    v9.BackgroundColor3 = clientProfilerEnabled and SelectedBlue or UnselectedGray
    v9[Roact.Event.Activated] = (a1.changeProfilerState(true))
    v8.ClientButton = createElement_11("TextButton", v9)
    v6.ToggleButton = createElement_9("TextLabel", v7, v8)
    v4.MicroProfilerRow = createElement_6("Frame", v5, v6)
    v4.HorizontalLine = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, MainRowPadding),
        }
    )
    v4.ServerProfiler = Roact.createElement(
        ServerProfilerInterface,
        {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 135)}
    )
    v2.MainFrame = createElement_4("ScrollingFrame", v3, v4)

    return createElement("Frame", v1, v2)
end

return v1