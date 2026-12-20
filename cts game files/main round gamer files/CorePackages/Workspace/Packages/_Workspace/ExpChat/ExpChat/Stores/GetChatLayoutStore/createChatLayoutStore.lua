-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChatLayoutStore.createChatLayoutStore
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 11; upvalues: createSignal (val)
    local v1, v2 = createSignal(nil)
    return {getChatWindowWidth = v1, setChatWindowWidth = v2}
end