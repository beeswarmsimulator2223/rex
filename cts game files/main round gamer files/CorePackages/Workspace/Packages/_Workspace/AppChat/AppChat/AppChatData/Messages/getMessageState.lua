-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Messages.getMessageState
-- Decompile time: 2.66 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Enums = require(AppChat.MessageData.Enums)

require(AppChat.AppChatData.Types)

local MessageStatus = Enums.MessageStatus
local MessageVisibility = Enums.MessageVisibility

return function(a1) -- Line: 23; upvalues: MessageStatus (val), MessageVisibility (val); types: a1: table
    if a1.status == MessageStatus.Pending then
        return {deliveryState = "Pending", visibility = "Visible"}
    end

    if a1.status == MessageStatus.Failed then
        return {deliveryState = "Failed", visibility = "Visible"}
    end

    if a1.status == MessageStatus.Moderated then
        return {deliveryState = "Rejected", visibility = "Moderated"}
    end

    if a1.status ~= MessageStatus.Hidden and a1.visibility ~= MessageVisibility.Hidden then
        return {deliveryState = "Sent", visibility = "Visible"}
    end

    return {deliveryState = "Sent", visibility = "Hidden"}
end