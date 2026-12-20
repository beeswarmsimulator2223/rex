-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Preferences.PreferencesProvider
-- Decompile time: 2.13 ms

local Parent = script.Parent
local Foundation = script:FindFirstAncestor("Foundation")
local Parent_2 = Foundation.Parent
local React = require(Parent_2.React)
local PreferencesContext = require(Parent.PreferencesContext)
local withDefaults = require(Foundation.Utility.withDefaults)
local u18 = {
    preferredTransparency = 1,
    reducedMotion = false,
    scale = 1,
    preferredTextSize = Enum.PreferredTextSize.Medium,
}

return function(a1) -- Line: 30; upvalues: React (val), withDefaults (val), u18 (val), PreferencesContext (val)
    return React.createElement(
        PreferencesContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 32; upvalues: withDefaults (upval), a1 (val), u18 (upval)
                    return withDefaults(
                        {
                            preferredTextSize = a1.preferredTextSize,
                            preferredTransparency = a1.preferredTransparency,
                            reducedMotion = a1.reducedMotion,
                        },
                        u18
                    )
                end,
                {a1.preferredTextSize, a1.preferredTransparency, a1.reducedMotion}
            ),
        },
        a1.children
    )
end