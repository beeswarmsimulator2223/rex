-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.Initializations.initializeGlobalCommands
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local ExpChatShared = require(Parent.ExpChatShared)

return function(a1) -- Line: 5; upvalues: ExpChatShared (val)
    for i, j in ExpChatShared.GlobalCommands.getGlobalEnabledCommands() do
        a1.trie:insert(j.alias[1])
    end

    return a1.trie
end