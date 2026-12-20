-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsAppLoaded
-- Decompile time: 0.68 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useSignalState = require(Parent.SignalsReact).useSignalState
local GetAppLoadedStore = require(AppChat.Stores.GetAppLoadedStore)

return function() -- Line: 7; upvalues: useSignalState (val), GetAppLoadedStore (val)
    return useSignalState(GetAppLoadedStore(false).getAppLoaded)
end