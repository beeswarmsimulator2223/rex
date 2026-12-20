-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.AppStyleProvider
-- Decompile time: 10.74 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent
local getTextSizeOffset = require(Parent.Utility.getTextSizeOffset)
local Parent_3 = Parent.Parent
local React = require(Parent_3.React)
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local Foundation = require(Parent_3.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local useTokens = Foundation.Hooks.useTokens
local Object = (require(Parent_3.LuauPolyfill)).Object
local getThemeFromName = require(Parent_2.Themes.getThemeFromName)
local getFontFromName = require(Parent_2.Fonts.getFontFromName)
local Constants = require(Parent_2.Constants)

require(script.Parent.StyleTypes)

local Tokens = require(script.Parent.Tokens)
local StyleContext = require(Parent.Core.Style.StyleContext)
local Logger = require(Parent.Logger)
local UIBloxConfig = require(Parent.UIBloxConfig)
local getTokens = Tokens.getTokens
local getFoundationTokens = Tokens.getFoundationTokens
local Mappers = Tokens.Mappers
local foundationSurfaceTokensDiffer = require(script.Parent.foundationSurfaceTokensDiffer)
local u68 = {
    dark = Foundation.Enums.Theme.Dark,
    light = Foundation.Enums.Theme.Light,
}
local u75 = {
    themeName = Constants.DefaultThemeName,
    fontName = Constants.DefaultFontName,
    deviceType = Constants.DefaultDeviceType,
    settings = Constants.DefaultSettings,
}

local function deriveStyle(a1, a2, a3, a4)
    -- Line: 84
    -- upvalues: getTokens (val), getFoundationTokens (val), Cryo (val), Mappers (val), getThemeFromName (val)
    -- types: a3: number?
    local v1 = a4.Config ~= nil
    local v2 = getTokens(a1, a2, a3)
    local v3 = getFoundationTokens(a1, a2)
    v2 = Mappers.mapColorTokensToFoundation(v2, if not v1 then v3 else Cryo.Dictionary.join(v3, a4))
    local v4 = if not v1 then v3 else a4
    local v5 = Mappers.mapThemeToFoundation(getThemeFromName(a2), v4)

    return {
        tokens = Mappers.addFoundationFlatKeys(v2, if not v1 then v3 else a4),
        theme = v5,
        foundationTokens = v3,
    }
end

local u84 = setmetatable(
    {},
    {__mode = "k"}
)
local u85 = {}

local function getSharedDerivedStyle(a1, a2, a3, a4)
    -- Line: 120
    -- upvalues: u85 (val), u84 (val), deriveStyle (val)
    -- types: a3: number?
    local v1 = u84[if a4.Config == nil then u85 else a4]

    if v1 == nil then
        local v2
        u84[v2] = {}
    end

    local v3 = ("%*|%*|%*"):format(a2, a1, a3)
    local v4 = v1[v3]

    if v4 == nil then
        v1[v3] = (deriveStyle(a1, a2, a3, a4))
    end

    return v4
end

return function(a1)
    -- Line: 136
    -- upvalues: Object (val), u75 (val), React (val), useTokens (val), UIBloxConfig (val), getSharedDerivedStyle (val)
    -- upvalues: deriveStyle (val), getFontFromName (val), Constants (val), getTextSizeOffset (val), StyleContext (val)
    -- upvalues: foundationSurfaceTokensDiffer (val), Roact (val), Logger (val), FoundationProvider (val), u68 (val)
    -- types: a1: table
    local u6 = Object.assign(
        {},
        u75,
        a1.style
    )
    local u10, u11 = React.useState(u6.themeName)
    local settings = u6.settings and u6.settings.scale
    local v1, u19 = React.useState(0)
    local v2 = useTokens()
    local v3 = v2.Config ~= nil
    local v4 = if not UIBloxConfig.shareDerivedStyleTokens then
        deriveStyle(u6.deviceType, u10, settings, v2)
    else
        getSharedDerivedStyle(u6.deviceType, u10, settings, v2)
    local foundationTokens = v4.foundationTokens
    local theme = v4.theme
    local tokens = v4.tokens
    local v5 = {
        Font = getFontFromName(u6.fontName, tokens),
        Theme = theme,
        Tokens = tokens,
        Settings = if not u6.settings then
            Constants.DefaultSettings
        else
            {
                PreferredTransparency = u6.settings.preferredTransparency,
                ReducedMotion = u6.settings.reducedMotion,
                PreferredTextSize = u6.settings.preferredTextSize,
                Scale = u6.settings.scale,
            },
    }
    local u73 = React.useRef(false)
    local useEffect = React.useEffect
    local v6 = {u73, u6.themeName, u11}

    useEffect(
        function() -- Line: 166; upvalues: u73 (val), u11 (val), u6 (val)
            u73.current = true
            u11(u6.themeName)

            return function() -- Line: 169; upvalues: u73 (upval)
                u73.current = false
            end
        end,
        v6
    )

    local useEffect_2 = React.useEffect
    v6 = {u6.settings.preferredTextSize}

    useEffect_2(
        function() -- Line: 174; upvalues: getTextSizeOffset (upval), tokens (val), u19 (val)
            local v1, v2 = getTextSizeOffset(tokens.Typography.BodyLarge.Font)

            if v1 then
                u19(v2)
            end
        end,
        v6
    )

    v6 = {u73, u11}
    local v7 = {u10}
    v6 = React.createElement(
        StyleContext.Provider,
        {
            value = {
                style = v5,
                updateTheme = React.useCallback(
                    function(a1, a2) -- Line: 181; upvalues: u73 (val), u11 (val)
                        if u73.current then
                            u11(a2)
                        end
                    end,
                    v6
                ),
                derivedValues = {textSizeOffset = v1},
                styleMetadata = {
                    ThemeName = React.useMemo(
                        function() -- Line: 187; upvalues: u10 (val), Constants (upval)
                            if (u10:lower()) == Constants.ThemeName.Dark:lower() then
                                return Constants.ThemeName.Dark
                            end

                            if (u10:lower()) == Constants.ThemeName.Light:lower() then
                                return Constants.ThemeName.Light
                            end

                            return Constants.DefaultThemeName
                        end,
                        v7
                    ),
                    HasSurfaceOverrides = if not v3 then false else foundationSurfaceTokensDiffer(foundationTokens, v2),
                },
            },
        },
        Roact.oneChild(a1.children)
    )

    if v3 then
        return v6
    end

    if _G.ENVIRONMENT ~= "PRODUCTION" then
        if _G.ENVIRONMENT == "DEVELOPMENT" or _G.__DEV__ then
            local success
            local Parent = script.Parent.Parent.Parent
            local Packages = Parent:FindFirstAncestor("Packages") or Parent:FindFirstAncestor("CorePackages")

            if not Packages
                or not Packages:FindFirstChild("Dev")
                or not Packages.Dev:FindFirstChild("JestGlobals") then
                success = false
            else
                success = pcall(require, Packages.Dev.JestGlobals)
            end

            if not success then
                Logger:warning((debug.traceback("FoundationProvider not found. Please ensure that the FoundationProvider is present in the component tree.")))
            end
        end
    end

    return React.createElement(
        FoundationProvider,
        {
            theme = u68[u10:lower()],
            device = u6.deviceType,
            preferences = u6.settings,
        },
        v6
    )
end