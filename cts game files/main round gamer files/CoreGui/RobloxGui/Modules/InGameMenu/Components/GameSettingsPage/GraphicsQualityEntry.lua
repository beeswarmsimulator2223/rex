-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.GraphicsQualityEntry
-- Decompile time: 4.66 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Rendering = settings().Rendering
local PropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("SavedQualityLevel")
local Parent = script.Parent.Parent.Parent
local ToggleEntry = require(script.Parent.ToggleEntry)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local SliderEntry = require(script.Parent.SliderEntry)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local u55 = #Enum.SavedQualitySetting:GetEnumItems() - 1

local function mapInteger(a1, a2, a3, a4, a5) -- Line: 30
    return (math.clamp(math.floor(a4 + (a1 - a2) * (a5 - a4) / (a3 - a2)), a4, a5))
end

local v1 = Roact.PureComponent:extend("GraphicsQualityEntry")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    canCaptureFocus = t.optional(t.boolean),
    isMenuOpen = t.optional(t.boolean),
})

function v1.init(a1) -- Line: 41; upvalues: UserGameSettings (val)
    local v1 = UserGameSettings.SavedQualityLevel == Enum.SavedQualitySetting.Automatic
    a1:setState({
        quality = if not v1 then UserGameSettings.SavedQualityLevel.Value else 5,
        automatic = v1,
    })

    function a1.onQualityChanged() -- Line: 48; upvalues: UserGameSettings (upval), a1 (val)
        local SavedQualityLevel = UserGameSettings.SavedQualityLevel
        local v1 = {
            quality = not (SavedQualityLevel == Enum.SavedQualitySetting.Automatic)
                and SavedQualityLevel.Value
                or nil,
        }
        v1.automatic = SavedQualityLevel == Enum.SavedQualitySetting.Automatic

        a1:setState(v1)
    end

    if v1 then
        a1:setAutomaticQualityLevel()
        return
    end

    a1:setManualQualityLevel(a1.state.quality)
end

function v1.setAutomaticQualityLevel(a1) -- Line: 65; upvalues: UserGameSettings (val), Rendering (val)
    UserGameSettings.SavedQualityLevel = Enum.SavedQualitySetting.Automatic
    Rendering.QualityLevel = 0
end

function v1.setManualQualityLevel(a1, a2) -- Line: 70; upvalues: u55 (val), Rendering (val), UserGameSettings (val)
    local v1 = Rendering:GetMaxQualityLevel() - 1
    local v2 = math.clamp(math.floor(1 + (a2 - 1) * (v1 - 1) / (u55 - 1)), 1, v1)
    UserGameSettings.SavedQualityLevel = a2
    Rendering.QualityLevel = v2

    return nil
end

function v1.render(a1)
    -- Line: 85
    -- upvalues: Roact (val), ToggleEntry (val), SendAnalytics (val), Constants (val), SliderEntry (val)
    -- upvalues: ExternalEventConnection (val), PropertyChangedSignal (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 156),
            LayoutOrder = a1.props.LayoutOrder,
        },
        {
            Layout = Roact.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder}
            ),
            AutoToggle = Roact.createElement(
                ToggleEntry,
                {
                    LayoutOrder = 1,
                    labelKey = "CoreScripts.InGameMenu.GameSettings.AutoGraphicsQuality",
                    checked = a1.state.automatic,
                    onToggled = function() -- Line: 98; upvalues: a1 (val), SendAnalytics (upval), Constants (upval)
                        if not a1.state.automatic then
                            a1:setAutomaticQualityLevel()
                        else
                            a1:setManualQualityLevel(a1.state.quality)
                        end

                        SendAnalytics(
                            Constants.AnalyticsSettingsChangeName,
                            nil,
                            {},
                            true
                        )
                    end,
                }
            ),
            Slider = Roact.createElement(
                SliderEntry,
                {
                    LayoutOrder = 2,
                    labelKey = "CoreScripts.InGameMenu.GameSettings.ManualGraphicsQuality",
                    min = 1,
                    max = 10,
                    stepInterval = 1,
                    value = a1.state.quality,
                    disabled = a1.state.automatic,
                    valueChanged = function(a1_2) -- Line: 115; upvalues: a1 (val), SendAnalytics (upval), Constants (upval)
                        a1:setManualQualityLevel(a1_2)

                        SendAnalytics(
                            Constants.AnalyticsSettingsChangeName,
                            nil,
                            {},
                            true
                        )
                    end,
                    canCaptureFocus = a1.props.canCaptureFocus,
                    isMenuOpen = a1.props.isMenuOpen,
                }
            ),
            QualityListener = Roact.createElement(
                ExternalEventConnection,
                {event = PropertyChangedSignal, callback = a1.onQualityChanged}
            ),
        }
    )
end

return v1