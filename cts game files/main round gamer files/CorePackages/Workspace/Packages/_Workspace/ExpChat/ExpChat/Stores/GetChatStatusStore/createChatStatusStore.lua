-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChatStatusStore.createChatStatusStore
-- Decompile time: 0.54 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 28; upvalues: createSignal (val)
    local Unknown, Unknown_2 = createSignal("Unknown")
    return {getChatStatus = Unknown, setChatStatus = Unknown_2}
end