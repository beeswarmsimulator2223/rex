-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useTextSize
-- Decompile time: 3.20 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Components = Foundation.Components

require(Components.Types)

local getTextBoundsAsync = require(Foundation.Utility.getTextBoundsAsync)
local normalizeFontFace = require(Foundation.Utility.normalizeFontFace)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: usePreferences (val), normalizeFontFace (val), ReactUtils (val), getTextBoundsAsync (val), React (val)
    -- types: a1: string?, a3: userdata?
    local preferredTextSize = (usePreferences()).preferredTextSize
    local u8 = normalizeFontFace(a2.Font)
    local FontSize = a2.FontSize
    local useAsync = ReactUtils.useAsync
    local v1 = {a1, a2.Font, FontSize, a3, preferredTextSize}
    local u19 = useAsync(
        function() -- Line: 21; upvalues: a1 (val), FontSize (val), u8 (val), getTextBoundsAsync (upval), a3 (val)
            if a1 ~= nil and FontSize ~= nil and typeof(u8) == "Font" then
                return getTextBoundsAsync(a1, u8, FontSize, if not a3 then nil else a3.X)
            end

            return nil
        end,
        v1
    )
    local u23 = React.useRef(nil)
    local v2 = {u19}

    React.useEffect(
        function() -- Line: 38; upvalues: u19 (val), u23 (val)
            if u19.status == "ok" then
                u23.current = u19.value
            end
        end,
        v2
    )

    if u19.status == "ok" then
        return u19.value
    end

    return u23.current
end