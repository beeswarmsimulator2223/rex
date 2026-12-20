-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.useRegistryStyleSheet
-- Decompile time: 2.81 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Foundation.Enums.ColorMode)
require(Foundation.Enums.Device)

local React = require(Parent.React)
require(Foundation.Enums.ThemeName)
require(Foundation.Providers.Style.Tokens)

local StyleSheetRegistry = require(Foundation.StyleSheet.StyleSheetRegistry)

return function(a1, a2, a3, a4, a5) -- Line: 16; upvalues: React (val), StyleSheetRegistry (val); types: a4: number
    local u8 = React.useRef({})
    local v1 = {a1, a2, a3, a4, a5}
    local u18 = React.useMemo(
        function() -- Line: 26; upvalues: StyleSheetRegistry (upval), a2 (val), a3 (val), a4 (val), a5 (val), a1 (val)
            return StyleSheetRegistry.resolveStyleSheet(a2, a3, a4, a5, a1)
        end,
        v1
    )
    local u22 = React.useRef(u18)
    u22.current = u18
    v1 = React.useCallback(
        function(a1) -- Line: 32; upvalues: u8 (val), StyleSheetRegistry (upval), u22 (val)
            for i, j in a1 do
                u8.current[j] = true
            end

            StyleSheetRegistry.addStyleTags(u22.current, a1)
        end,
        {}
    )
    local v2 = {u18}

    React.useLayoutEffect(
        function() -- Line: 39; upvalues: u8 (val), StyleSheetRegistry (upval), u18 (val)
            local v1 = {}

            for i in u8.current do
                table.insert(v1, i)
            end

            StyleSheetRegistry.addStyleTags(u18, v1)
            StyleSheetRegistry.acquireStyleSheet(u18)

            return function() -- Line: 48; upvalues: StyleSheetRegistry (upval), u18 (upval)
                StyleSheetRegistry.releaseStyleSheet(u18)
            end
        end,
        v2
    )

    return u18, v1
end