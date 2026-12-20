-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.getLastMessageWithFilter
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 13; upvalues: Cryo (val); types: a1: table?, a2: function
    if a1 and #a1 ~= 0 then
        local v1 = Cryo.List.findWhere(a1, a2)
        return v1 and a1[v1].messageId or nil
    end

    return nil
end