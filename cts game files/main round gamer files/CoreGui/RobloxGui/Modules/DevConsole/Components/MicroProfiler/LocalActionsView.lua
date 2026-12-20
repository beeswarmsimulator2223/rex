-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MicroProfiler.LocalActionsView
-- Decompile time: 4.11 ms

local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local GameSettings = UserSettings().GameSettings
local BoxButton = require(script.Parent.Parent.BoxButton)
local Constants = require(script.Parent.Parent.Parent.Constants)
local Checkbox = require(script.Parent.Parent.Checkbox)
local MicroProfilerPanel = require(script.Parent.MicroProfilerPanel)
local Roact = require(CorePackages.Packages.Roact)
local v1 = Roact.Component:extend("LocalActionsView")
local u56 = game:DefineFastFlag("DevConsoleMpEnableOpenDumpsFolderButton", false)
local u57 = {
    eventName = "DevConsoleMpToggleOnScreenMpCounter",
    description = "\t\tCounter to track toggling the on-screen MicroProfiler on or off via the Developer Console.\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2025, 11, 17},
}

function v1.init(a1) -- Line: 28; upvalues: GameSettings (val)
    a1:setState({OnScreenMicroProfilerVisible = GameSettings.OnScreenProfilerEnabled})

    a1.onScreenMpToggledConn = (GameSettings:GetPropertyChangedSignal("OnScreenProfilerEnabled")):Connect(function()
        -- Line: 33
        -- upvalues: a1 (val), GameSettings (upval)
        a1:setState({OnScreenMicroProfilerVisible = GameSettings.OnScreenProfilerEnabled})
    end)
end

function v1.willUnmount(a1) -- Line: 40
    if a1.onScreenMpToggledConn then
        if a1.onScreenMpToggledConn.Connected then
            a1.onScreenMpToggledConn:Disconnect()
        end

        a1.onScreenMpToggledConn = nil
    end
end

function v1.toggleOnScreenMicroProfiler(a1, a2)
    -- Line: 49
    -- upvalues: GameSettings (val), TelemetryService (val), u57 (val)
    -- types: a1: table, a2: boolean
    GameSettings.OnScreenProfilerEnabled = a2
    TelemetryService:LogCounter(
        u57,
        {customFields = {visible = ("%*"):format(a2)}},
        1
    )
end

function v1.render(a1)
    -- Line: 59
    -- upvalues: Roact (val), MicroProfilerPanel (val), Constants (val), Checkbox (val), u56 (val), RunService (val)
    -- upvalues: BoxButton (val)
    local v1
    local createElement = Roact.createElement
    local v2 = {Title = "Local actions", LayoutOrder = a1.props.LayoutOrder}
    local v3 = {}
    local v4 = {Name = "LocalActions"}
    local v5 = {}
    local v6 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    v6.UIPadding = Roact.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, Constants.MicroProfilerFormatting.OptionTextPadding),
        }
    )
    v6.OptionLabel = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = "On-screen MicroProfiler visible",
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 1),
            Position = UDim2.new(0, 8, 0, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Constants.Font.MainWindow,
            TextSize = Constants.MicroProfilerFormatting.OptionTextSize,
            TextColor3 = Color3.new(1, 1, 1),
        },
        {
            Roact.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.Grow}
            ),
        }
    )
    v6.CheckboxFrame = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromOffset(Constants.MicroProfilerFormatting.OptionRowHeight, Constants.MicroProfilerFormatting.OptionRowHeight),
        },
        {
            OnScreenMicroProfilerVisibleCheckbox = Roact.createElement(
                Checkbox,
                {
                    Name = "OnScreenMicroProfilerVisibleCheckbox",
                    IsSelected = a1.state.OnScreenMicroProfilerVisible,
                    Size = UDim2.fromOffset(Constants.MicroProfilerFormatting.OptionCheckboxSize, Constants.MicroProfilerFormatting.OptionCheckboxSize),
                    Position = UDim2.fromOffset((Constants.MicroProfilerFormatting.OptionRowHeight - Constants.MicroProfilerFormatting.OptionCheckboxSize) / 2, (Constants.MicroProfilerFormatting.OptionRowHeight - Constants.MicroProfilerFormatting.OptionCheckboxSize) / 2),
                    OnSelectedStateChanged = function(a1_2, a2) -- Line: 115; upvalues: a1 (val); types: a2: boolean
                        a1:toggleOnScreenMicroProfiler(a2)
                    end,
                }
            ),
        }
    )

    if not u56 or not game:GetEngineFeature("OpenLogsFolderApi") or RunService:IsStudio() then
        v1 = nil
    else
        v1 = {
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
        v1.Button = Roact.createElement(
            BoxButton,
            {
                text = "Open dump folder",
                size = UDim2.fromScale(1, 1),
                pos = UDim2.new(0, 0, 0, 0),
                onClicked = function() -- Line: 135
                    game:OpenLogsFolder()
                end,
            }
        )
    end

    v5[1] = v6
    v5[2] = v1
    v4.Rows = v5
    v3[1] = v4
    v2.Sections = v3

    return createElement(MicroProfilerPanel, v2)
end

return v1