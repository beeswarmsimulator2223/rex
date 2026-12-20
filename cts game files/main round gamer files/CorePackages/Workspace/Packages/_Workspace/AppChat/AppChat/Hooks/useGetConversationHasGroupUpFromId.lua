-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useGetConversationHasGroupUpFromId
-- Decompile time: 1.27 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local getDeepValue = require(AppChat.Utils.getDeepValue)

return function(a1) -- Line: 7; upvalues: useSelector (val), getDeepValue (val); types: a1: string
    return useSelector(function(a1_2) -- Line: 8; upvalues: getDeepValue (upval), a1 (val)
        return getDeepValue(a1_2, (("ChatAppReducer.Conversations.%*.hasGroupUp"):format(a1)))
    end)
end