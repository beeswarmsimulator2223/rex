-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useIsPlaytestMode
-- Decompile time: 0.42 ms

local CorePackages = game:GetService("CorePackages")
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local GetPlaytestModeStore = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon.GetPlaytestModeStore)

return function() -- Line: 7; upvalues: GetPlaytestModeStore (val), SignalsReact (val)
    return SignalsReact.useSignalState((GetPlaytestModeStore(false)).getIsPlaytestMode)
end