-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetEmojiSetsStore
-- Decompile time: 1.09 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)
local createEmojiSetsStore = require(script.createEmojiSetsStore)

return Signals.createComputed(function(a1) -- Line: 9; upvalues: createEmojiSetsStore (val)
    return createEmojiSetsStore()
end)