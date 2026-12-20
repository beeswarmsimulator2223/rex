-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.StyleProvider
-- Decompile time: 6.63 ms

local Parent = script.Parent
local Foundation = script:FindFirstAncestor("Foundation")
local Parent_2 = Foundation.Parent
local React = require(Parent_2.React)
local ColorMode = require(Foundation.Enums.ColorMode)
local Device = require(Foundation.Enums.Device)
local StyleSheetContext = require(Parent.StyleSheetContext)
local TagsContext = require(Parent.TagsContext)
local TextSizeOffsetContext = require(Parent.TextSizeOffsetContext)
local ThemeName = require(Foundation.Enums.ThemeName)
local Tokens = require(Parent.Tokens)
local TokensContext = require(Parent.TokensContext)
local VariantsContext = require(Parent.VariantsContext)
local getTextSizeOffset = require(Foundation.Utility.getTextSizeOffset)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local withDefaults = require(Foundation.Utility.withDefaults)
local getTokens = Tokens.getTokens
local useRegistryStyleSheet = require(Parent.useRegistryStyleSheet)
local u58 = {
    scale = 1,
    themeName = ThemeName.Default,
    colorMode = ColorMode.Dark,
    device = Device.Desktop,
}

return function(a1)
    -- Line: 57
    -- upvalues: withDefaults (val), u58 (val), VariantsContext (val), React (val), getTokens (val)
    -- upvalues: usePreferences (val), getTextSizeOffset (val), useRegistryStyleSheet (val), TokensContext (val)
    -- upvalues: TextSizeOffsetContext (val), TagsContext (val), StyleSheetContext (val)
    -- types: a1: table
    local v1
    local v2 = {themeName = a1.themeName}
    local colorMode = a1.colorMode or a1.theme
    v2.colorMode = colorMode
    v2.device = a1.device
    v2.scale = a1.scale
    local u13 = withDefaults(v2, u58)
    v2 = VariantsContext.useVariantsState()
    local useMemo = React.useMemo
    local v3 = {
        u13.colorMode,
        u13.device,
        u13.scale,
        a1.tokenOverrides,
        u13.themeName,
    }
    local v4 = useMemo(
        function() -- Line: 68; upvalues: getTokens (upval), u13 (val), a1 (val)
            return getTokens(u13.colorMode, u13.device, u13.scale, a1.tokenOverrides, u13.themeName)
        end,
        v3
    )
    local v5 = {(usePreferences()).preferredTextSize}
    local v6 = React.useMemo(
        function() -- Line: 89; upvalues: getTextSizeOffset (upval)
            return getTextSizeOffset() or 0
        end,
        v5
    )
    v1, v5 = useRegistryStyleSheet(u13.themeName, u13.colorMode, u13.device, u13.scale, a1.tokenOverrides)

    return React.createElement(
        TokensContext.Provider,
        {value = v4},
        {
            TextSizeOffsetContext = React.createElement(
                TextSizeOffsetContext.Provider,
                {value = v6},
                {
                    VariantsContext = React.createElement(
                        VariantsContext.Provider,
                        {value = v2},
                        {
                            TagsContext = React.createElement(
                                TagsContext.Provider,
                                {value = v5},
                                React.createElement(
                                    StyleSheetContext.Provider,
                                    {value = v1},
                                    a1.children
                                )
                            ),
                            StyleSheet = React.createElement(
                                "StyleLink",
                                {StyleSheet = v1}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end