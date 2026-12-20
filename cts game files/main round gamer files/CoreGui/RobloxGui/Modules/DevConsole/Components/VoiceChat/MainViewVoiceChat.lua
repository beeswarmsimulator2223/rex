-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceChat.MainViewVoiceChat
-- Decompile time: 3.93 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Actions = script.Parent.Parent.Parent.Actions
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(Components.DataConsumer)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local UtilAndTab = require(Components.UtilAndTab)
local v1 = Roact.PureComponent:extend("MainViewVoiceChat")

function v1.init(a1) -- Line: 14; upvalues: Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 15; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onStatsUpdated(a1_2) -- Line: 21; upvalues: a1 (val)
        a1:setState({stats = a1_2})
    end

    a1._statsUpdatedConnection = (a1.props.VoiceChatData:Signal()):Connect(a1.onStatsUpdated)
    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0, stats = {}}
end

function v1.didMount(a1) -- Line: 38
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v1.didUpdate(a1) -- Line: 45
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

function v1.willUnmount(a1) -- Line: 54
    if a1._statsUpdatedConnection then
        a1._statsUpdatedConnection:Disconnect()

        a1._statsUpdatedConnection = nil
    end
end

function v1.render(a1) -- Line: 61; upvalues: Roact (val), Constants (val), MainRowPadding (val), UtilAndTab (val)
    local size = a1.props.size
    local u7 = {
        {key = "rttMs", format = "Round-trip time: %f", defaultValue = 0},
        {key = "incomingPackets", format = "Incoming Packets: %d", defaultValue = 0},
        {key = "outgoingPackets", format = "Outgoing Packets: %d", defaultValue = 0},
        {key = "incomingPacketsLost", format = "Incoming Packets Lost: %d", defaultValue = 0},
        {key = "outgoingPacketsLost", format = "Outgoing Packets Lost: %d", defaultValue = 0},
    }

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 3, Size = size},
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    Padding = UDim.new(0, MainRowPadding),
                }
            ),
            FramePadding = Roact.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 16)}
            ),
            UtilAndTab = Roact.createElement(
                UtilAndTab,
                {
                    layoutOrder = 1,
                    windowWidth = size.X.Offset,
                    formFactor = a1.props.formFactor,
                    tabList = a1.props.tabList,
                    refForParent = a1.utilRef,
                }
            ),
            StatsContainer = Roact.createElement(
                "Frame",
                {LayoutOrder = 2, BackgroundTransparency = 1},
                {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {SortOrder = Enum.SortOrder.LayoutOrder}
                    ),
                    Labels = (function() -- Line: 74; upvalues: u7 (val), Roact (upval), a1 (val), Constants (upval)
                        local createElement, v1
                        local v2 = {}

                        for i, v in ipairs(u7) do
                            createElement = Roact.createElement
                            v1 = {
                                BackgroundTransparency = 1,
                                LayoutOrder = i,
                                Size = UDim2.fromOffset(200, 20),
                                Text = string.format(v.format, a1.state.stats[v.key] or v.defaultValue),
                                TextColor3 = Constants.Color.Text,
                                TextXAlignment = Enum.TextXAlignment.Left,
                            }
                            v2[i] = (createElement("TextLabel", v1))
                        end

                        return Roact.createFragment(v2)
                    end)(),
                }
            ),
        }
    )
end

return DataConsumer(v1, "VoiceChatData")