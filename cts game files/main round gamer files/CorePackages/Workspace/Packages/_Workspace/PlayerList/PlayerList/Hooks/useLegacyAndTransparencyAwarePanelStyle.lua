-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.useLegacyAndTransparencyAwarePanelStyle
-- Decompile time: 1.26 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local usePreferredBackgroundStyle = require(Parent_2.Hooks.usePreferredBackgroundStyle)

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), usePreferredBackgroundStyle (val), React (val)
    -- types: a1: boolean?
    local v1 = usePreferredBackgroundStyle(useTokens().Color.OverMedia.OverMedia_0)
    local v2 = a1 == true

    return {
        panelTag = React.useMemo(
            function() -- Line: 28
                return {
                    ["col fill size-full-0 padding-large gap-medium align-x-center align-y-center"] = true,
                }
            end,
            {}
        ),
        backgroundStyle = if not v2 then v1 else nil,
    }
end