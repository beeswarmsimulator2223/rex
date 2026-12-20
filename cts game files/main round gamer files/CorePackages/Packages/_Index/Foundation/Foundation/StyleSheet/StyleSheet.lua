-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.StyleSheet
-- Decompile time: 3.09 ms

local Parent = script.Parent
local Foundation = script:FindFirstAncestor("Foundation")
local Parent_2 = Foundation.Parent
local React = require(Parent_2.React)

require(Foundation.Providers.Style.Tokens)
require(Parent.Rules.Types)

local createStyleSheetRules = require(Parent.createStyleSheetRules)
local getOverrideAttributes = require(Parent.getOverrideAttributes)
local useGeneratedRules = require(Foundation.Utility.useGeneratedRules)

require(Foundation.Enums.ColorMode)
require(Foundation.Enums.Device)
require(Foundation.Enums.ThemeName)

return React.memo(function(a1)
    -- Line: 34
    -- upvalues: React (val), useGeneratedRules (val), getOverrideAttributes (val), createStyleSheetRules (val)
    -- types: a1: table
    local u4, v1 = React.useState(nil)
    local u9 = React.useRef({})
    local v2 = {u4}

    React.useLayoutEffect(
        function() -- Line: 39; upvalues: a1 (val), u4 (val)
            if a1.setStyleSheetRef and a1.setStyleSheetRef.current then
                a1.setStyleSheetRef.current(u4)
            end
        end,
        v2
    )

    local u20 = useGeneratedRules(a1.themeName, a1.colorMode, a1.device)
    local useMemo = React.useMemo
    local v3 = {a1.themeName, a1.colorMode, a1.device, a1.tokenOverrides}
    local u29 = useMemo(
        function() -- Line: 48; upvalues: getOverrideAttributes (upval), a1 (val)
            return getOverrideAttributes(a1.themeName, a1.colorMode, a1.device, a1.tokenOverrides)
        end,
        v3
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            FoundationStyleSheet = React.createElement(
                "StyleSheet",
                {ref = v1},
                (React.useMemo(
                    function()
                        -- Line: 59
                        -- upvalues: u4 (val), createStyleSheetRules (upval), u20 (val), a1 (val), u9 (val), u29 (val)
                        if u4 then
                            return createStyleSheetRules(u20, a1.tags, u4, u9.current, a1.scale, u29)
                        end

                        return nil
                    end,
                    {u4, u20, a1.tags, a1.scale, u29}
                ))
            ),
            FoundationStyleLink = React.createElement(
                "StyleLink",
                {StyleSheet = u4}
            ),
        }
    )
end)