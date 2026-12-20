-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.UiModeStyleProvider
-- Decompile time: 18.75 ms

local Style = script:FindFirstAncestor("Style")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = Style.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useDeviceType = require(Parent.RobloxAppHooks).useDeviceType
local AppearanceContext = require(script.Parent.AppearanceContext)
local SceneOverridesRegistry = require(script.Parent.SceneOverridesRegistry)
local AppStyleProvider = require(Parent.UIBlox).App.Style.AppStyleProvider
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local ThemeName = Foundation.Enums.ThemeName
local getUIScale = require(Parent.Display).GetDisplayStore(false).getUIScale
local EngineFeature = game:DefineFastFlag("LuaAppEnableWindowsHandheldTokenScale", false)
    and game:GetEngineFeature("EnableDisplaySize")
local v1 = game:DefineFastFlag("DebugLuaAppEnableTokenScale", false)
local u74 = EngineFeature or v1
local FFlagAppNavBarPerItemThemeOverride = require(Parent.SharedFlags).FFlagAppNavBarPerItemThemeOverride
local UiModeBrandThemeContext = if not FFlagAppNavBarPerItemThemeOverride then
    nil
else
    require(script.Parent.UiModeBrandThemeContext)
local FFlagAppClassicThemeGreenButtonColors = require(script.Parent.FFlagAppClassicThemeGreenButtonColors)
local u91 = {}
u91["Color.ActionEmphasis.Background.Color3"] = Color3.fromHex("#137F1F")
u91["Color.ActionSoftEmphasis.Background.Color3"] = Color3.fromHex("#137F1F")
u91["Color.ActionSoftEmphasis.Foreground.Color3"] = Color3.fromHex("#E2F8E3")
local u101 = {}
u101["Color.ActionEmphasis.Background.Color3"] = Color3.fromHex("#12891D")
u101["Color.ActionEmphasis.Foreground.Color3"] = Color3.fromHex("#FFFFFF")
u101["Color.ActionSoftEmphasis.Background.Color3"] = Color3.fromHex("#12891D")
u101["Color.ActionSoftEmphasis.Foreground.Color3"] = Color3.fromHex("#022708")
local u114 = {dark = ColorMode.Dark, light = ColorMode.Light}

local function useTokenScale() -- Line: 73; upvalues: SignalsReact (val), getUIScale (val)
    return (SignalsReact.useSignalState(getUIScale))
end

local function UiModeStyleProvider(a1)
    -- Line: 78
    -- upvalues: useDeviceType (val), u74 (val), SignalsReact (val), getUIScale (val), React (val)
    -- upvalues: UserGameSettings (val), Cryo (val), FFlagAppClassicThemeGreenButtonColors (val), ThemeName (val)
    -- upvalues: u114 (val), ColorMode (val), u101 (val), u91 (val), FoundationProvider (val)
    -- upvalues: SceneOverridesRegistry (val), AppStyleProvider (val)
    -- types: a1: table
    local u2 = useDeviceType()
    local u9 = nil

    if u74 then
        u9 = SignalsReact.useSignalState(getUIScale)
    end

    local u19, u20 = React.useState({
        preferredTransparency = UserGameSettings.PreferredTransparency,
        reducedMotion = UserGameSettings.ReducedMotion,
        preferredTextSize = UserGameSettings.PreferredTextSize,
    })
    React.useEffect(
        function() -- Line: 92; upvalues: u20 (val), UserGameSettings (upval)
            local function updateSettings() -- Line: 93; upvalues: u20 (upval), UserGameSettings (upval)
                u20({
                    preferredTransparency = UserGameSettings.PreferredTransparency,
                    reducedMotion = UserGameSettings.ReducedMotion,
                    preferredTextSize = UserGameSettings.PreferredTextSize,
                })
            end

            local u9 = (UserGameSettings:GetPropertyChangedSignal("PreferredTransparency")):Connect(updateSettings)
            local u18 = (UserGameSettings:GetPropertyChangedSignal("ReducedMotion")):Connect(updateSettings)
            local u27 = (UserGameSettings:GetPropertyChangedSignal("PreferredTextSize")):Connect(updateSettings)

            return function() -- Line: 107; upvalues: u9 (val), u18 (val), u27 (val)
                u9:Disconnect()
                u18:Disconnect()
                u27:Disconnect()
            end
        end,
        {}
    )

    local style = a1.style
    local v1 = {style, u2, u19, u9}
    local v2 = React.useMemo(
        function() -- Line: 115; upvalues: Cryo (upval), style (val), u2 (val), u74 (upval), u19 (val), u9 (ref)
            local join = Cryo.Dictionary.join
            local v1 = {}
            local deviceType = style.deviceType or u2
            v1.deviceType = deviceType

            return join(
                v1,
                style,
                {
                    settings = if not u74 then u19 else Cryo.Dictionary.join(
                        u19,
                        {scale = u9}
                    ),
                }
            )
        end,
        v1
    )
    local v3 = v2.foundationThemeName ~= nil
    v1 = nil

    if FFlagAppClassicThemeGreenButtonColors and v2.foundationThemeName == ThemeName.Classic then
        v1 = if not (u114[v2.themeName:lower()] == ColorMode.Light) then u91 else u101
    end

    return (React.createElement(
        FoundationProvider,
        {
            device = v2.deviceType,
            colorMode = u114[v2.themeName:lower()],
            themeName = v2.foundationThemeName,
            preferences = v2.settings,
            tokenOverrides = v1,
        },
        (React.createElement(
            SceneOverridesRegistry,
            {isActive = v3},
            (React.createElement(
                AppStyleProvider,
                {style = v2},
                a1.children
            ))
        ))
    ))
end

return function(a1)
    -- Line: 164
    -- upvalues: React (val), FFlagAppNavBarPerItemThemeOverride (val), Cryo (val), AppearanceContext (val)
    -- upvalues: UiModeStyleProvider (val), UiModeBrandThemeContext (val)
    -- types: a1: table
    local v1, v2 = React.useState(a1.style.themeName)
    local themeName = if not FFlagAppNavBarPerItemThemeOverride then
        v1
    else
        if not a1.syncThemeFromProps then v1 else a1.style.themeName
    local v3 = table.clone(a1)
    local join = Cryo.Dictionary.join
    local style = v3.style
    local v4 = {themeName = themeName}
    local foundationThemeName = if not a1.foundationThemeName then
        Cryo.None
    else
        a1.foundationThemeName
    v4.foundationThemeName = foundationThemeName
    v3.style = join(style, v4)
    local v5 = React.createElement(
        AppearanceContext.Provider,
        {value = {theme = themeName, setTheme = v2}},
        React.createElement(UiModeStyleProvider, v3)
    )

    if FFlagAppNavBarPerItemThemeOverride then
        return React.createElement(
            UiModeBrandThemeContext.Provider,
            {value = {foundationThemeName = a1.foundationThemeName}},
            v5
        )
    end

    return v5
end