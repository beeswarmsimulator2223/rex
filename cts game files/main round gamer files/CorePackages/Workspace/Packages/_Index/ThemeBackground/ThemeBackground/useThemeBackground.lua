-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ThemeBackground.ThemeBackground.useThemeBackground
-- Decompile time: 0.74 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local SignalsReact = require(Parent.SignalsReact)
local GetThemeBackgroundStore = require(Parent_2.Stores.GetThemeBackgroundStore)

require(Parent_2.ThemeBackgroundTypes)

return function() -- Line: 11; upvalues: SignalsReact (val), GetThemeBackgroundStore (val)
    return SignalsReact.useSignalState(GetThemeBackgroundStore(false).getThemeBackground)
end