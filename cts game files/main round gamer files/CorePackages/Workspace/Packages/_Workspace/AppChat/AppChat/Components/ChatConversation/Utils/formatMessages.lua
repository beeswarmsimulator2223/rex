-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.formatMessages
-- Decompile time: 1.18 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local ArgCheck = require(Parent.ArgCheck)

return function(a1, a2) -- Line: 8; upvalues: ArgCheck (val), Cryo (val), EnumMessageTypes (val)
    ArgCheck.isType(a1, "table", "formatMessages.messages")
    ArgCheck.isType(a2, "table", "formatMessages.messageData")

    return Cryo.List.map(
        a1,
        function(a1) -- Line: 12; upvalues: Cryo (upval), a2 (val), EnumMessageTypes (upval)
            if not a1.placeId and not a1.shareLink then
                return Cryo.Dictionary.join(a2, a1)
            end

            return Cryo.Dictionary.join(
                a2,
                a1,
                {messageType = EnumMessageTypes.Link, content = Cryo.None}
            )
        end
    )
end