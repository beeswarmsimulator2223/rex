-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatLanding.getChatLandingConversationInfo
-- Decompile time: 1.94 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
require(Parent.AppChat.GetConversationListStore)

local serializeParticipantIdsForTelemetry = require(script.Parent.Parent.App.serializeParticipantIdsForTelemetry)

local function indexOfConversation(a1, a2) -- Line: 30; types: a1: table, a2: string
    for i, j in a1 do
        if j.id == a2 then
            return i
        end
    end

    return 0
end

return function(a1, a2, a3)
    -- Line: 39
    -- upvalues: serializeParticipantIdsForTelemetry (val)
    -- types: a2: table, a3: boolean
    local v1 = {isFiltered = a3, conversationListCount = #a2, selectedConversationId = a1.id}

    for i, j in a2 do
        if j.id == a1.id then
            v1.selectedIndex = i
            v1.hasUnreadMessages = a1.hasUnreadMessages
            v1.selectedConversationModerationType = a1.moderationType
            v1.selectedConversationUserPendingStatus = a1.userPendingStatus
            v1.participantUserIds = serializeParticipantIdsForTelemetry(a1.participants)
            v1.osaAcknowledgementStatus = a1.osaAcknowledgementStatus

            return v1
        end
    end

    v1.selectedIndex = 0
    v1.hasUnreadMessages = a1.hasUnreadMessages
    v1.selectedConversationModerationType = a1.moderationType
    v1.selectedConversationUserPendingStatus = a1.userPendingStatus
    v1.participantUserIds = serializeParticipantIdsForTelemetry(a1.participants)
    v1.osaAcknowledgementStatus = a1.osaAcknowledgementStatus

    return v1
end