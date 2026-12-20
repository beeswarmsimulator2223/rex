-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Preferences.usePreferences
-- Decompile time: 0.77 ms

local Parent = script.Parent
local Parent_2 = (script:FindFirstAncestor("Foundation")).Parent
local PreferencesContext = require(Parent.PreferencesContext)
local React = require(Parent_2.React)

return function() -- Line: 9; upvalues: React (val), PreferencesContext (val)
    return (React.useContext(PreferencesContext))
end