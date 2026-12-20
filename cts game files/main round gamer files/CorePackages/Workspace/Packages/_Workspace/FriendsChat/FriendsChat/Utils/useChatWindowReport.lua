-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Utils.useChatWindowReport
-- Decompile time: 0.69 ms

local TextChatService = game:GetService("TextChatService")
local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 14; upvalues: React (val), TextChatService (val); types: a1: function?
    return React.useCallback(
        function(a1_2) -- Line: 15; upvalues: TextChatService (upval), a1 (val); types: a1_2: userdata
            local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

            if ChatWindowConfiguration and a1 then
                a1(a1_2, ChatWindowConfiguration)
            end
        end,
        {a1}
    )
end