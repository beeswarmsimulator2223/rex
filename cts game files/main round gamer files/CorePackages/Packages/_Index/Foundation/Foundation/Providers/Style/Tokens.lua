-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.Tokens
-- Decompile time: 5.56 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.RbxDesignFoundations)

local ColorMode = require(Foundation.Enums.ColorMode)
local DeprecatedTokenUtilities = require(script.DeprecatedTokenUtilities)
local Device = require(Foundation.Enums.Device)
local Flags = require(Foundation.Utility.Flags)
local ThemeName = require(Foundation.Enums.ThemeName)
local TokenProcessingUtilities = require(script.TokenProcessingUtilities)

require(Foundation.Components.Types)

local themeGenerators = require(script.themeGenerators)

local function getPlatformScale(a1, a2) -- Line: 25; upvalues: Flags (val), Device (val); types: a2: number?
    if Flags.FoundationDisableTokenScaling then
        return 1
    end

    if a2 == nil then
        a2 = 1
    end

    local v1 = math.clamp(a2, 0, (1 / 0))

    return (if a1 ~= Device.Console then 1 else 1.5) * v1
end

local function applyTokenOverrides(a1, a2) -- Line: 40; upvalues: TokenProcessingUtilities (val); types: a2: table
    local v1

    for i, j in a2 do
        v1 = TokenProcessingUtilities.resolveTokenOverride(a1, i, j)

        if v1 ~= nil then
            TokenProcessingUtilities.setTokenValue(a1, i, v1)
        end
    end

    return a1
end

local function buildTokens(a1, a2, a3)
    -- Line: 51
    -- upvalues: applyTokenOverrides (val), Flags (val), DeprecatedTokenUtilities (val)
    -- types: a1: function, a2: number, a3: table?
    local v1 = a1(a2)
    local v2 = {
        Assets = v1.Assets,
        Color = v1.Color,
        Config = v1.Config,
        DarkMode = v1.DarkMode,
        Ease = v1.Ease,
        LightMode = v1.LightMode,
        Inverse = v1.Inverse,
        Size = v1.Size,
        Padding = v1.Padding,
        Margin = v1.Margin,
        Gap = v1.Gap,
        Gutter = v1.Gutter,
        Radius = v1.Radius,
        Stroke = v1.Stroke,
        LineHeight = v1.LineHeight,
        FontSize = v1.FontSize,
        FontWeight = v1.FontWeight,
        Time = v1.Time,
        Typography = v1.Typography,
    }

    if a3 then
        applyTokenOverrides(v2, a3)
    end

    if Flags.FoundationRemoveDeprecatedSemanticTokens then
        v2.Semantic = nil
        return v2
    end

    v2.Semantic = DeprecatedTokenUtilities.getDeprecatedSemanticTokens(v2, a2)

    return v2
end

local u44 = {}

local function getTokens(a1, a2, a3, a4, a5)
    -- Line: 93
    -- upvalues: Device (val), Flags (val), ThemeName (val), u44 (val), buildTokens (val), themeGenerators (val)
    -- types: a3: number?, a4: table?
    local v1
    local Desktop = a2 or Device.Desktop
    local v2 = a3

    if not Flags.FoundationDisableTokenScaling then
        if v2 == nil then
            v2 = 1
        end

        v2 = math.clamp(v2, 0, (1 / 0))
        v1 = (if Desktop ~= Device.Console then 1 else 1.5) * v2
    else
        v1 = 1
    end

    if Flags.FoundationShareTokenSets and a4 == nil then
        local Default = a5 or ThemeName.Default
        local v3 = ("%*|%*|%*"):format(Default, a1, v1)
        local v4 = u44[v3]

        if v4 == nil then
            u44[v3] = (buildTokens(themeGenerators.getGenerator(Default, a1), v1, nil))
        end

        return v4
    end

    return (buildTokens(themeGenerators.getGenerator(a5 or ThemeName.Default, a1), v1, a4))
end

return {getTokens = getTokens, defaultTokens = getTokens(ColorMode.Dark, Device.Desktop)}