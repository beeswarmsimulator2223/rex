-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.MessageListV2Container
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local MessageListV2View = require(script.Parent.MessageListV2View)
local useMessageListV2ViewModel = require(script.Parent.useMessageListV2ViewModel)

local function ConversationMessageList(a1)
    -- Line: 12
    -- upvalues: useMessageListV2ViewModel (val), React (val), MessageListV2View (val)
    return React.createElement(MessageListV2View, (useMessageListV2ViewModel(a1)))
end

return React.memo(function(a1) -- Line: 17; upvalues: React (val), ConversationMessageList (val)
    local v1 = table.clone(a1)
    v1.key = a1.conversationId

    return React.createElement(ConversationMessageList, v1)
end)