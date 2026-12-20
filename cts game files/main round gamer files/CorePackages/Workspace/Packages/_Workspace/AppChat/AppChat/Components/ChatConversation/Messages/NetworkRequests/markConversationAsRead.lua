-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Messages.NetworkRequests.markConversationAsRead
-- Decompile time: 2.39 ms

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworking = require(AppChat.Parent.AppChatNetworking)
local getDeepValue = require(AppChat.Utils.getDeepValue)
local Logger = require(AppChat.Logger)

return function(a1) -- Line: 8; upvalues: getDeepValue (val), Logger (val), AppChatNetworking (val)
    return function(a1_2)
        -- Line: 9
        -- upvalues: getDeepValue (upval), a1 (val), Logger (upval), AppChatNetworking (upval)
        local v1 = getDeepValue(a1_2:getState(), string.format("ChatAppReducer.Conversations.%s", a1 or ""))

        if v1 and v1.hasUnreadMessages then
            Logger:info("Marking conversation {} as read", a1)

            ;(a1_2:dispatch((AppChatNetworking.rodux.MarkConversation.API(a1)))):catch(function(a1)
                -- Line: 14
                -- upvalues: Logger (upval)
                Logger:error((("AppChatNetworking failure in markConversationAsRead, Status: %*"):format((tostring(a1)))))
            end)
        end
    end
end