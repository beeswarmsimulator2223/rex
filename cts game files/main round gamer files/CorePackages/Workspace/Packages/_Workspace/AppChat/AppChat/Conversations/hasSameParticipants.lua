-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.hasSameParticipants
-- Decompile time: 0.75 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local llama = require(Parent.LuaSocialLibrariesDeps).llama

return function(a1) -- Line: 6; upvalues: llama (val)
    if #a1.existing ~= #a1.new then
        return false
    end

    return llama.List.equals(llama.List.sort(a1.existing), (llama.List.sort(a1.new)))
end