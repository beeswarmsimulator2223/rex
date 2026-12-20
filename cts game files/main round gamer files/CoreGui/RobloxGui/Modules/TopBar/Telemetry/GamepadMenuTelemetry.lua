-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Telemetry.GamepadMenuTelemetry
-- Decompile time: 2.92 ms

local TelemetryService = game:GetService("TelemetryService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GamepadMenu = script.Parent.Parent.Components.Presentation.GamepadMenu

require(GamepadMenu.EnumGamepadMenuOptions)

local EngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local u29 = game:DefineFastInt("GamepadMenuActionThrottleHundrethsPercent", 0)

local function mapProp(a1, a2) -- Line: 26; types: a2: function
    if a1 ~= nil then
        return (a2(a1))
    end

    return nil
end

local u31 = {}
u31.__index = u31

function u31.new() -- Line: 34; upvalues: u31 (val)
    return (setmetatable(
        {},
        u31
    ))
end

function u31.onOptionSelected(a1)
    -- Line: 39
    -- upvalues: u29 (val), EngineFeature (val), RbxAnalyticsService (val), TelemetryService (val)
    -- types: a1: table
    local v1 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
        Enum.TelemetryStandardizedField.AddSessionInfo,
    }
    local v2 = {menu_option_name = a1.menuOptionName}
    local usedShortcut = a1.usedShortcut
    local _tostring = tostring
    v2.used_shortcut = if usedShortcut == nil then nil else _tostring(usedShortcut)
    local isToggleOpen = a1.isToggleOpen
    local _tostring_2 = tostring
    v2.is_toggle_open = if isToggleOpen == nil then nil else _tostring_2(isToggleOpen)

    if not EngineFeature then
        v1 = {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        }
        v2.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    else
        table.insert(v1, Enum.TelemetryStandardizedField.AddPlaySessionId)
    end

    TelemetryService:LogEvent(
        {
            eventName = "coreui_gamepad_menu_action",
            description = "Event fired from the client every time GamepadMenu Options are Selected",
            links = "https://github.rbx.com/Roblox/proto-schemas/pull/5803",
            backends = {"EventIngest"},
            throttlingPercentage = u29,
            lastUpdated = {25, 4, 30},
        },
        {standardizedFields = v1, customFields = v2}
    )
end

u31.default = u31.new()

return u31