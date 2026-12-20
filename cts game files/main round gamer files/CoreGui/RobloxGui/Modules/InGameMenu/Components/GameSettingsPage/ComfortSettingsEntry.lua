-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.ComfortSettingsEntry
-- Decompile time: 6.35 ms

local CorePackages = game:GetService("CorePackages")
local GameSettings = UserSettings().GameSettings
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = require(CorePackages.Packages.Roact)
local t = InGameMenuDependencies.t
local SegmentedControl = InGameMenuDependencies.UIBlox.App.Control.SegmentedControl
local Parent = script.Parent.Parent.Parent
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local PropertyChangedSignal = GameSettings:GetPropertyChangedSignal("VRComfortSetting")
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local withLocalization = require(Parent.Localization.withLocalization)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local u53 = {
    Description = "CoreScripts.InGameMenu.GameSettings.ComfortSettingsDescription",
    ["Enum.VRComfortSetting.Comfort"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingComfort",
    ["Enum.VRComfortSetting.Normal"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingNormal",
    ["Enum.VRComfortSetting.Expert"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingExpert",
    ["Enum.VRComfortSetting.Custom"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingCustom",
}
local EnumItems = Enum.VRComfortSetting:GetEnumItems()

local function getComfortSettingIndex(a1) -- Line: 40; upvalues: LuauPolyfill (val), EnumItems (val)
    return LuauPolyfill.Array.indexOf(EnumItems, a1)
end

local function setComfortSettingByIndex(a1)
    -- Line: 44
    -- upvalues: EnumItems (val), GameSettings (val), SendAnalytics (val), Constants (val)
    local v1 = EnumItems[a1]
    GameSettings.VRComfortSetting = v1

    SendAnalytics(
        Constants.AnalyticsSettingsChangeName,
        Constants.AnalyticsSettingsVRComfortSettingChangeName,
        {mode = tostring(v1)}
    )
end

local v1 = Roact.PureComponent:extend("ComfortSettingsEntry")
v1.validateProps = t.strictInterface({LayoutOrder = t.optional(t.integer)})

function v1.init(a1) -- Line: 57; upvalues: GameSettings (val), LuauPolyfill (val), EnumItems (val)
    a1:setState({
        selectedMode = LuauPolyfill.Array.indexOf(EnumItems, GameSettings.VRComfortSetting),
    })
end

function v1.render(a1)
    -- Line: 63
    -- upvalues: withLocalization (val), u53 (val), Roact (val), ExternalEventConnection (val)
    -- upvalues: PropertyChangedSignal (val), GameSettings (val), LuauPolyfill (val), EnumItems (val)
    -- upvalues: ThemedTextLabel (val), SegmentedControl (val), SendAnalytics (val), Constants (val)
    return withLocalization(u53)(function(a1_2)
        -- Line: 64
        -- upvalues: Roact (upval), ExternalEventConnection (upval), PropertyChangedSignal (upval), a1 (val)
        -- upvalues: GameSettings (upval), LuauPolyfill (upval), EnumItems (upval), ThemedTextLabel (upval)
        -- upvalues: SegmentedControl (upval), SendAnalytics (upval), Constants (upval)
        local createFragment = Roact.createFragment
        local v1 = {
            VRComfortSettingListener = Roact.createElement(
                ExternalEventConnection,
                {
                    event = PropertyChangedSignal,
                    callback = function()
                        -- Line: 68
                        -- upvalues: a1 (upval), GameSettings (upval), LuauPolyfill (upval), EnumItems (upval)
                        a1:setState({
                            selectedMode = LuauPolyfill.Array.indexOf(EnumItems, GameSettings.VRComfortSetting),
                        })
                    end,
                }
            ),
        }
        local createElement_2 = Roact.createElement
        local v2 = {
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.props.LayoutOrder,
        }
        local v3 = {
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, 24),
                    PaddingRight = UDim.new(0, 24),
                    PaddingBottom = UDim.new(0, 15),
                    PaddingTop = UDim.new(0, 15),
                }
            ),
            ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 20),
                }
            ),
            InputDescription = Roact.createElement(
                ThemedTextLabel,
                {
                    themeKey = "TextDefault",
                    fontKey = "CaptionHeader",
                    TextWrapped = true,
                    LayoutOrder = 1,
                    Text = a1_2.Description,
                    Size = UDim2.new(0.9, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
        }
        local createElement_6 = Roact.createElement
        local v4 = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v5 = {}
        local createElement_7 = Roact.createElement
        local v6 = SegmentedControl
        local v7 = {
            width = UDim.new(1, 0),
            selectedTabIndex = a1.state.selectedMode,
            onTabActivated = function(a1)
                -- Line: 113
                -- upvalues: EnumItems (upval), GameSettings (upval), SendAnalytics (upval), Constants (upval)
                local v1 = EnumItems[a1]
                GameSettings.VRComfortSetting = v1

                SendAnalytics(
                    Constants.AnalyticsSettingsChangeName,
                    Constants.AnalyticsSettingsVRComfortSettingChangeName,
                    {mode = tostring(v1)}
                )
            end,
        }
        local v8 = EnumItems
        v7.tabs = LuauPolyfill.Array.map(
            v8,
            function(a1, a2) -- Line: 116; upvalues: a1_2 (val)
                return {tabName = a1_2[tostring(a1)]}
            end
        )
        v5.SegmentedControl = createElement_7(v6, v7)
        v3.Frame = createElement_6("Frame", v4, v5)
        v1.ComfortSettingEntrySelector = createElement_2("Frame", v2, v3)

        return createFragment(v1)
    end)
end

return v1