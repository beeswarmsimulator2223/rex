-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetFriendsChatSettingsStore
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)
local createFriendsChatSettingsStore = require(script.createFriendsChatSettingsStore)

return Signals.createComputed(function() -- Line: 9; upvalues: createFriendsChatSettingsStore (val)
    return createFriendsChatSettingsStore()
end)