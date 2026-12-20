-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetFriendsChatMetadataStore
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)
local createFriendsChatMetadataStore = require(script.createFriendsChatMetadataStore)

return Signals.createComputed(function() -- Line: 9; upvalues: createFriendsChatMetadataStore (val)
    return createFriendsChatMetadataStore()
end)