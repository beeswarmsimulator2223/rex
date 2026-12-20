-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.LocalizationKeys.useLocalizedStrings
-- Decompile time: 1.26 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local React = require(Parent.React)
local LocalizationKeysContext = require(script.Parent.LocalizationKeysContext)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization

return function() -- Line: 8; upvalues: React (val), LocalizationKeysContext (val), useLocalization (val)
    return (useLocalization((React.useContext(LocalizationKeysContext))))
end