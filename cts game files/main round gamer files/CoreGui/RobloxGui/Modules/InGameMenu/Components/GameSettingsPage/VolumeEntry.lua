-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.VolumeEntry
-- Decompile time: 3.82 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local PropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("MasterVolume")
local Parent = script.Parent.Parent.Parent
local FFlagRenameVolumeToMainVolume = require(CoreGui.RobloxGui.Modules.Flags.FFlagRenameVolumeToMainVolume)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local SliderEntry = require(script.Parent.SliderEntry)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)

if CoreGui.RobloxGui:FindFirstChild("Sounds") == nil then
    local Folder = Instance.new("Folder")
    Folder.Name = "Sounds"
    Folder.Parent = CoreGui.RobloxGui
end

local u68 = Instance.new("Sound", CoreGui.RobloxGui.Sounds)
u68.Name = "VolumeChangeSound"
u68.Volume = 1
u68.SoundId = "rbxasset://sounds/uuhhh.mp3"
local v1 = Roact.PureComponent:extend("VolumeEntry")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    canCaptureFocus = t.optional(t.boolean),
    isMenuOpen = t.optional(t.boolean),
    buttonRef = t.optional(t.table),
})

function v1.init(a1) -- Line: 41; upvalues: UserGameSettings (val)
    function a1.onVolumeChanged() -- Line: 42; upvalues: a1 (val), UserGameSettings (upval)
        a1:setState({volume = math.floor(UserGameSettings.MasterVolume * 10 + 0.5)})
    end

    a1.onVolumeChanged()
end

function v1.render(a1)
    -- Line: 51
    -- upvalues: Roact (val), SliderEntry (val), FFlagRenameVolumeToMainVolume (val), UserGameSettings (val), u68 (val)
    -- upvalues: SendAnalytics (val), Constants (val), ExternalEventConnection (val), PropertyChangedSignal (val)
    return Roact.createFragment({
        VolumeSlider = Roact.createElement(
            SliderEntry,
            {
                min = 0,
                max = 10,
                stepInterval = 1,
                labelKey = if not FFlagRenameVolumeToMainVolume then
                    "CoreScripts.InGameMenu.GameSettings.Volume"
                else
                    "CoreScripts.InGameMenu.GameSettings.MainVolume",
                LayoutOrder = a1.props.LayoutOrder,
                value = a1.state.volume,
                valueChanged = function(a1)
                    -- Line: 62
                    -- upvalues: UserGameSettings (upval), u68 (upval), SendAnalytics (upval), Constants (upval)
                    UserGameSettings.MasterVolume = a1 / 10
                    u68:Play()

                    SendAnalytics(
                        Constants.AnalyticsSettingsChangeName,
                        nil,
                        {},
                        true
                    )
                end,
                canCaptureFocus = a1.props.canCaptureFocus,
                isMenuOpen = a1.props.isMenuOpen,
                buttonRef = a1.props.buttonRef,
            }
        ),
        VolumeListener = Roact.createElement(
            ExternalEventConnection,
            {event = PropertyChangedSignal, callback = a1.onVolumeChanged}
        ),
    })
end

return v1