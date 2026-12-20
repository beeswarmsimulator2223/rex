-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.getOtherParticipants
-- Decompile time: 1.23 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 6; upvalues: Cryo (val); types: a1: table?
    if a1 and a1.participants then
        return Cryo.List.filter(
            a1.participants,
            function(a1) -- Line: 8; upvalues: a2 (val)
                return (tostring(a1)) ~= tostring(a2)
            end
        )
    end

    return {}
end