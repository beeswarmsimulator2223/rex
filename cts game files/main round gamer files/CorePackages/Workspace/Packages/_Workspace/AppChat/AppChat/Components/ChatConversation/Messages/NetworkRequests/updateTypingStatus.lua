-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Messages.NetworkRequests.updateTypingStatus
-- Decompile time: 1.23 ms

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworking = require(AppChat.Parent.AppChatNetworking)
local Logger = require(AppChat.Logger)

return function(a1) -- Line: 6; upvalues: AppChatNetworking (val), Logger (val)
    return function(a1_2) -- Line: 7; upvalues: AppChatNetworking (upval), a1 (val), Logger (upval)
        (a1_2:dispatch((AppChatNetworking.rodux.UpdateTypingStatus.API(a1)))):catch(function(a1)
            -- Line: 8
            -- upvalues: Logger (upval)
            Logger:error((("AppChatNetworking failure in updateTypingStatus, Status: %*"):format((tostring(a1)))))
        end)
    end
end