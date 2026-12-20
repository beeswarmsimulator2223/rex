-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.getUnreadStore
-- Decompile time: 0.77 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Signals = require(DataHydration.Parent.Signals)
local createUnreadStore = require(script.Parent.createUnreadStore)
local getCreatorAgentChatStore = require(script.Parent.getCreatorAgentChatStore)

return Signals.createComputed(function() -- Line: 6; upvalues: createUnreadStore (val), getCreatorAgentChatStore (val)
    return createUnreadStore(getCreatorAgentChatStore(false))
end)