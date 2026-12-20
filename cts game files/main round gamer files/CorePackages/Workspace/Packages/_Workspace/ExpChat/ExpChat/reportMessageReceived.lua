-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.reportMessageReceived
-- Decompile time: 2.34 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Analytics = (require(ExpChat.Parent.ExpChatShared)).Analytics

local function getCounterName(a1) -- Line: 5; types: a1: userdata
    if a1.Status == Enum.TextChatMessageStatus.Success then
        local TextChannel = a1.TextChannel

        if TextChannel then
            local Name = TextChannel.Name

            if string.find(Name, "^RBX") == nil then
                return "expChatMessageReceivedSuccessCustom"
            end

            if Name == "RBXGeneral" then
                return "expChatMessageReceivedSuccessGeneral"
            end

            if Name == "RBXSystem" then
                return "expChatMessageReceivedSuccessSystem"
            end

            if string.find(Name, "^RBXWhisper") then
                return "expChatMessageReceivedSuccessWhisper"
            end

            if string.find(Name, "^RBXTeam") then
                return "expChatMessageReceivedSuccessTeam"
            end

            return "expChatMessageReceivedSuccessCustom"
        end
    end

    if a1.Status == Enum.TextChatMessageStatus.Unknown then
        return "expChatMessageReceivedUnknown"
    end

    if a1.Status == Enum.TextChatMessageStatus.InvalidTextChannelPermissions then
        return "expChatMessageReceivedInvalidTextChannelPermissions"
    end

    if a1.Status == Enum.TextChatMessageStatus.InvalidPrivacySettings then
        return "expChatMessageReceivedInvalidPrivacySettings"
    end

    if a1.Status == Enum.TextChatMessageStatus.TextFilterFailed then
        return "expChatMessageReceivedTextFilterFailed"
    end

    if a1.Status == Enum.TextChatMessageStatus.Floodchecked then
        return "expChatMessageReceivedFloodchecked"
    end

    if a1.Status == Enum.TextChatMessageStatus.MessageTooLong then
        return "expChatMessageReceivedMessageTooLong"
    end

    if a1.Status == Enum.TextChatMessageStatus.ModerationTimeout then
        return "expChatMessageReceivedModerationTimeout"
    end

    return nil
end

return function(a1, a2)
    -- Line: 47
    -- upvalues: getCounterName (val), Analytics (val)
    -- types: a1: number, a2: userdata
    local TextSource = a2.TextSource

    if TextSource and a1 == TextSource.UserId then
        local v1 = getCounterName(a2)

        if v1 then
            Analytics.reportCounter(v1)
        end
    end
end