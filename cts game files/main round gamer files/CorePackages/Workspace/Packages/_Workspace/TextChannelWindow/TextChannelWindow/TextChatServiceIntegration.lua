-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChatServiceIntegration
-- Decompile time: 2.92 ms

local Message = require(script.Parent.Message)
return {
    mapTextChatMessage = function(a1, a2) -- Line: 14; upvalues: Message (val); types: a1: userdata, a2: string
        if a1.TextSource then
            return Message.createUserMessageFromTextChatMessage(a1, a2)
        end

        return Message.createSystemMessageFromTextChatMessage(a1)
    end,
    mapSendingMessage = function(a1, a2) -- Line: 24; upvalues: Message (val); types: a1: userdata, a2: string
        return Message.createUserMessageFromTextChatMessage(a1, a2)
    end,
    applyMessage = function(a1, a2) -- Line: 33; types: a1: table
        local v1

        for i, j in a1 do
            if j.messageId == a2.messageId then
                v1 = table.clone(a1)

                if a2.content == "" then
                    table.remove(v1, i)
                    return v1
                end

                v1[i] = a2

                return v1
            end
        end

        if a2.content == "" then
            return a1
        end

        local v2 = table.clone(a1)
        table.insert(v2, a2)

        return v2
    end,
}