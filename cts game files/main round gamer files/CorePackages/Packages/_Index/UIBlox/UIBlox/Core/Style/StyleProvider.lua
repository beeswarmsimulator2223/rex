-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.StyleProvider
-- Decompile time: 5.09 ms

local Parent_2 = script.Parent
local Parent_3 = Parent_2.Parent.Parent
local Style = Parent_3.App.Style
local Roact = require(Parent_3.Parent.Roact)
local t = require(Parent_3.Parent.t)
local validateStyle = require(Style.Validator.validateStyle)
local StyleContext = require(Parent_2.StyleContext)
local getTextSizeOffset = require(Parent_3.Utility.getTextSizeOffset)

require(Style.StyleTypes)

local Themes = require(Style.Themes)
local Constants = require(Style.Constants)
local getFontFromName = require(Style.Fonts.getFontFromName)
local Tokens = require(Style.Tokens)
local getTokens = Tokens.getTokens
local getFoundationTokens = Tokens.getFoundationTokens
local Mappers = Tokens.Mappers
local Parent = Parent_3.Parent
local Object = require(Parent.LuauPolyfill).Object
local EnablePreferredTextSizeSetting = require(Parent.UIBlox.Core.Utility.GetEngineFeatureSafe)("EnablePreferredTextSizeSetting")
local v1 = Roact.Component:extend("StyleProvider")
local strictInterface = t.strictInterface
local v2 = {style = t.optional(validateStyle), derivedValues = t.optional(t.table)}
v2[Roact.Children] = t.table
v1.validateProps = strictInterface(v2)
local u74 = {Theme = Themes.DarkTheme}
u74.Settings = {
    PreferredTransparency = 1,
    ReducedMotion = false,
    Scale = 1,
    PreferredTextSize = if not EnablePreferredTextSizeSetting then nil else Enum.PreferredTextSize.Medium,
}
local u82 = {textSizeOffset = 0}

function v1.init(a1) -- Line: 54
    a1:setState({style = a1.props.style, derivedValues = a1.props.derivedValues})
end

function v1:updateTextSizeOffset(a2) -- Line: 63; upvalues: getTextSizeOffset (val)
    local v1, v2 = getTextSizeOffset(a2)

    if v1 then
        self:setState({derivedValues = {textSizeOffset = v2}})
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 74
    if a3.style
        and a3.style.Settings.PreferredTextSize
            ~= a1.state.style.Settings.PreferredTextSize then
        a1:updateTextSizeOffset(a1.state.style.Font.Body.Font)
    end
end

function v1.render(a1)
    -- Line: 83
    -- upvalues: Object (val), u74 (val), u82 (val), Themes (val), Constants (val), getTokens (val)
    -- upvalues: getFoundationTokens (val), Mappers (val), getFontFromName (val), Roact (val), StyleContext (val)
    local v1 = Object.assign(
        {},
        u74,
        a1.state.style
    )
    local v2 = Object.assign(
        {},
        u82,
        a1.state.derivedValues
    )

    if v1.Tokens == nil then
        local Light = if v1.Theme ~= Themes.LightTheme then
            Constants.ThemeName.Dark
        else
            Constants.ThemeName.Light
        local DefaultDeviceType = Constants.DefaultDeviceType
        local Scale = v1.Settings.Scale
        local v3 = getTokens(DefaultDeviceType, Light, Scale)
        local v4 = getFoundationTokens(DefaultDeviceType, Light, Scale)
        v3 = Mappers.mapColorTokensToFoundation(v3, v4)
        v1.Theme = Mappers.mapThemeToFoundation(v1.Theme, v4)
        v1.Tokens = Mappers.addFoundationFlatKeys(v3, v4)
    end

    if v1.Font == nil then
        v1.Font = getFontFromName(Constants.FontName.Gotham, v1.Tokens)
    end

    return Roact.createElement(
        StyleContext.Provider,
        {
            value = {
                style = v1,
                update = function(a1_2, a2) -- Line: 108; upvalues: a1 (val)
                    if a1.mounted then
                        a1:setState({style = a2})
                    end
                end,
                derivedValues = v2,
            },
        },
        Roact.oneChild(a1.props[Roact.Children])
    )
end

function v1.didMount(a1) -- Line: 121
    a1.mounted = true
end

function v1.willUnmount(a1) -- Line: 125
    a1.mounted = false
end

return v1