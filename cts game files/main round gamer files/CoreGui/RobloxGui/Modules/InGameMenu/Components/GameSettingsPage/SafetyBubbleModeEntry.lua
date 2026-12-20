-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.SafetyBubbleModeEntry
-- Decompile time: 6.69 ms

local CorePackages = game:GetService("CorePackages")
local GameSettings = UserSettings().GameSettings
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = require(CorePackages.Packages.Roact)
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Parent = script.Parent.Parent.Parent
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local PropertyChangedSignal = GameSettings:GetPropertyChangedSignal("VRSafetyBubbleMode")
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local InputLabel = require(script.Parent.InputLabel)
local RadioButtonList = UIBlox.App.InputButton.RadioButtonList
local withLocalization = require(Parent.Localization.withLocalization)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local u62 = require(Parent.Flags.FFlagFixSafetyBubbleWidth)()
local u63 = {
    Title = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeTitle",
    Description = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeDescription",
    ["Enum.VRSafetyBubbleMode.NoOne"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeNoOne",
    ["Enum.VRSafetyBubbleMode.OnlyFriends"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeOnlyFriends",
    ["Enum.VRSafetyBubbleMode.Anyone"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeAnyone",
}
local EnumItems = Enum.VRSafetyBubbleMode:GetEnumItems()

local function getSafetyBubbleModeIndex(a1) -- Line: 36; upvalues: LuauPolyfill (val), EnumItems (val)
    return LuauPolyfill.Array.indexOf(EnumItems, a1)
end

local function setSafetyBubbleModeByIndex(a1)
    -- Line: 40
    -- upvalues: EnumItems (val), GameSettings (val), SendAnalytics (val), Constants (val)
    local v1 = EnumItems[a1]
    GameSettings.VRSafetyBubbleMode = v1

    SendAnalytics(
        Constants.AnalyticsSettingsChangeName,
        Constants.AnalyticsSettingsSafetyBubbleModeChangeName,
        {mode = tostring(v1)}
    )
end

local v1 = Roact.PureComponent:extend("SafetyBubbleModeEntry")
v1.validateProps = t.strictInterface({LayoutOrder = t.optional(t.integer)})

function v1.init(a1) -- Line: 53; upvalues: GameSettings (val), LuauPolyfill (val), EnumItems (val)
    a1:setState({
        selectedMode = LuauPolyfill.Array.indexOf(EnumItems, GameSettings.VRSafetyBubbleMode),
    })
end

function v1.render(a1)
    -- Line: 59
    -- upvalues: withLocalization (val), u63 (val), Roact (val), ExternalEventConnection (val)
    -- upvalues: PropertyChangedSignal (val), GameSettings (val), LuauPolyfill (val), EnumItems (val), InputLabel (val)
    -- upvalues: ThemedTextLabel (val), RadioButtonList (val), SendAnalytics (val), Constants (val), u62 (val)
    return withLocalization(u63)(function(a1_2)
        -- Line: 60
        -- upvalues: Roact (upval), ExternalEventConnection (upval), PropertyChangedSignal (upval), a1 (val)
        -- upvalues: GameSettings (upval), LuauPolyfill (upval), EnumItems (upval), InputLabel (upval), u63 (upval)
        -- upvalues: ThemedTextLabel (upval), RadioButtonList (upval), SendAnalytics (upval), Constants (upval)
        -- upvalues: u62 (upval)
        local createFragment = Roact.createFragment
        local v1 = {
            VRSafetyBubbleModeListener = Roact.createElement(
                ExternalEventConnection,
                {
                    event = PropertyChangedSignal,
                    callback = function()
                        -- Line: 64
                        -- upvalues: a1 (upval), GameSettings (upval), LuauPolyfill (upval), EnumItems (upval)
                        a1:setState({
                            selectedMode = LuauPolyfill.Array.indexOf(EnumItems, GameSettings.VRSafetyBubbleMode),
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
            InputLabel = Roact.createElement(
                InputLabel,
                {
                    LayoutOrder = 1,
                    localizationKey = u63.Title,
                    Size = UDim2.new(1, 0, 0, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    AnchorPoint = Vector2.new(0, 0),
                }
            ),
            InputDescription = Roact.createElement(
                ThemedTextLabel,
                {
                    themeKey = "TextDefault",
                    fontKey = "CaptionHeader",
                    TextWrapped = true,
                    LayoutOrder = 2,
                    Text = a1_2.Description,
                    Size = UDim2.new(0.9, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
        }
        local createElement_7 = Roact.createElement
        local v4 = {layoutOrder = 3, automaticSize = true}
        local v5 = EnumItems
        v4.radioButtons = LuauPolyfill.Array.map(
            v5,
            function(a1, a2) -- Line: 108; upvalues: a1_2 (val)
                return {label = a1_2[tostring(a1)]}
            end
        )

        function v4.onActivated(a1)
            -- Line: 113
            -- upvalues: EnumItems (upval), GameSettings (upval), SendAnalytics (upval), Constants (upval)
            local v1 = EnumItems[a1]
            GameSettings.VRSafetyBubbleMode = v1

            SendAnalytics(
                Constants.AnalyticsSettingsChangeName,
                Constants.AnalyticsSettingsSafetyBubbleModeChangeName,
                {mode = tostring(v1)}
            )
        end

        v4.currentValue = a1.state.selectedMode
        v4.padding = UDim.new(0, 20)
        local v6 = if not u62 then UDim2.new(0, 0, 0, 20) else UDim2.new(1, 0, 0, 20)
        v4.elementSize = v6
        v3.RadioList = createElement_7(RadioButtonList, v4)
        v1.SafetyBubbleModeEntrySelector = createElement_2("Frame", v2, v3)

        return createFragment(v1)
    end)
end

return v1