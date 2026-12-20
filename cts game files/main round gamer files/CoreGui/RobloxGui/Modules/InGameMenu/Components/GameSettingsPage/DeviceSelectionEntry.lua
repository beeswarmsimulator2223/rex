-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.DeviceSelectionEntry
-- Decompile time: 5.84 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local SoundService = game:GetService("SoundService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local DropDownSelection = require(Parent.Components.DropDownSelection)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local u53 = (require(CorePackages.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local u58 = Roact.PureComponent:extend("DeviceSelectionEntry")
local Flags = Parent.Flags
local GetFFlagTruncateDeviceSelection = require(Flags.GetFFlagTruncateDeviceSelection)
local GetFFlagVoiceChatUILogging = require(RobloxGui.Modules.Flags.GetFFlagVoiceChatUILogging)
u58.DeviceType = {Input = "Input", Output = "Output"}
u58.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    deviceType = t.string,
    isMenuOpen = t.boolean,
    canOpen = t.optional(t.boolean),
    canCaptureFocus = t.optional(t.boolean),
})
u58.defaultProps = {canOpen = true}

function u58.init(a1)
    -- Line: 41
    -- upvalues: default (val), SoundService (val), GetFFlagVoiceChatUILogging (val), u53 (val)
    a1:setState({selectedIndex = 0, ready = false, deviceNames = {}, deviceGuids = {}})

    ;((default:asyncInit()):andThen(function() -- Line: 50; upvalues: a1 (val), default (upval), SoundService (upval)
        a1:setState({ready = true})
        default:SetupParticipantListeners()

        if SoundService.DeviceListChanged then
            SoundService.DeviceListChanged:Connect(function() -- Line: 56; upvalues: a1 (upval)
                if a1.props.isMenuOpen then
                    a1:pollDevices(a1.props.deviceType)
                end
            end)
        end
    end)):catch(function() -- Line: 63; upvalues: GetFFlagVoiceChatUILogging (upval), u53 (upval)
        if GetFFlagVoiceChatUILogging() then
            u53:warning("Failed to init VoiceChatServiceManager")
        end
    end)
end

function u58.render(a1)
    -- Line: 70
    -- upvalues: Roact (val), ThemedTextLabel (val), u58 (val), DropDownSelection (val)
    -- upvalues: GetFFlagTruncateDeviceSelection (val), default (val)
    if a1.state.ready
        and a1.state.deviceNames ~= nil
        and #a1.state.deviceNames ~= 0 then
        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.new(1, 0, 0, 120),
                LayoutOrder = a1.props.LayoutOrder,
            },
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24)}
                ),
                InputLabel = Roact.createElement(
                    ThemedTextLabel,
                    {
                        fontKey = "Body",
                        themeKey = "TextDefault",
                        Size = UDim2.new(1, 0, 0, 56),
                        Position = UDim2.new(0, 0, 0, 0),
                        AnchorPoint = Vector2.new(0, 0),
                        Text = if a1.props.deviceType ~= u58.DeviceType.Input then
                            "Output Device"
                        else
                            "Input Device",
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
                Dropdown = Roact.createElement(
                    DropDownSelection,
                    {
                        placeHolderText = "",
                        enabled = true,
                        localize = false,
                        Size = UDim2.new(1, 0, 0, 44),
                        Position = UDim2.new(0, 0, 0, 56),
                        truncate = GetFFlagTruncateDeviceSelection(),
                        selections = a1.state.deviceNames,
                        selectedIndex = a1.state.selectedIndex,
                        selectionParentName = a1.props.deviceType .. "DeviceSelectionEntryDropdown",
                        canOpen = a1.props.canOpen,
                        canCaptureFocus = a1.props.canCaptureFocus,
                        selectionChanged = function(a1_2) -- Line: 107; upvalues: default (upval), a1 (val)
                            default:SwitchDevice(a1.props.deviceType, a1.state.deviceNames[a1_2], a1.state.deviceGuids[a1_2])
                            a1:setState({selectedIndex = a1_2})
                        end,
                    }
                ),
            }
        )
    end

    return nil
end

function u58.pollDevices(a1, a2) -- Line: 122; upvalues: default (val), GetFFlagVoiceChatUILogging (val), u53 (val)
    spawn(function()
        -- Line: 123
        -- upvalues: default (upval), a2 (val), a1 (val), GetFFlagVoiceChatUILogging (upval), u53 (upval)
        local Devices_2, Devices_3, Devices_4, Devices = default:GetDevices(a2)

        if Devices_2 then
            a1:setState({deviceNames = Devices_3, deviceGuids = Devices_4, selectedIndex = Devices})
            return
        end

        if GetFFlagVoiceChatUILogging() then
            u53:warning("Errors in get {} Device info", a2)
        end

        a1:setState({selectedIndex = 0, deviceNames = {}, deviceGuids = {}})
    end)
end

function u58.willUpdate(a1, a2) -- Line: 144
    if not a1.props.isMenuOpen and a2.isMenuOpen then
        a1:pollDevices(a2.deviceType)
    end
end

return u58