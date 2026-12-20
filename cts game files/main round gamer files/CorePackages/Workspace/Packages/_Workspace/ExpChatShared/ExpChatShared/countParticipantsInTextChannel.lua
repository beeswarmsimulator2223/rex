-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.countParticipantsInTextChannel
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("ExpChatShared")).Parent
local List = require(Parent.llama).List

return function(a1) -- Line: 5; upvalues: List (val); types: a1: userdata
    return List.count(
        a1:GetChildren(),
        function(a1) -- Line: 6; types: a1: userdata
            return a1:IsA("TextSource")
        end
    )
end