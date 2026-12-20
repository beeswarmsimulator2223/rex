-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationStore.createConversationStore
-- Decompile time: 11.96 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local createProxy = require(Parent.SignalsExperimental).createProxy
local u13 = {
    oldestConversationIsFetched = false,
    isFetchingConversations = false,
    isFetchingNextPage = false,
    hasFetchedInitialPage = false,
    isExhausted = false,
}
local u14 = {
    "oldestConversationIsFetched",
    "isFetchingConversations",
    "isFetchingNextPage",
    "hasFetchedInitialPage",
    "isExhausted",
    "nextCursor",
    "error",
}
local u22 = {}

for i, j in u14 do
    u22[j] = true
end

local function normalizeConversation(a1) -- Line: 98
    if a1 ~= nil and a1.id ~= nil then
        return {
            id = tostring(a1.id),
            source = a1.source,
            type = a1.type,
            createdAt = a1.createdAt,
            clientId = a1.clientId,
            initiator = a1.initiator,
            participants = a1.participants,
            conversationType = a1.conversationType,
            title = a1.title,
            titleForViewer = a1.titleForViewer,
            isDefaultTitle = a1.isDefaultTitle,
            lastUpdated = a1.lastUpdated,
            previewMessageId = a1.previewMessageId,
            previewContent = a1.previewContent,
            hasUnreadMessages = a1.hasUnreadMessages,
            hasGroupUp = a1.hasGroupUp,
            usersTyping = a1.usersTyping,
            isUserLeaving = a1.isUserLeaving,
            serverState = a1.serverState,
            pinnedGame = a1.pinnedGame,
            moderationType = a1.moderationType,
            userPendingStatus = a1.userPendingStatus,
            participantPendingStatus = a1.participantPendingStatus,
            callButtonEligibility = a1.callButtonEligibility,
            osaAcknowledgementStatus = a1.osaAcknowledgementStatus,
            userOptedIntoChatMessages = a1.userOptedIntoChatMessages,
            initialLoadingStatus = a1.initialLoadingStatus,
        }
    end

    return nil
end

local function mergePreservedLocalFields(a1, a2) -- Line: 134; upvalues: Cryo (val); types: a1: table?, a2: table
    if a1 == nil then
        return a2
    end

    return Cryo.Dictionary.join(
        a2,
        {
            usersTyping = a1.usersTyping,
            isUserLeaving = a1.isUserLeaving,
            pinnedGame = a1.pinnedGame,
        }
    )
end

local function copyListStatus(a1, a2) -- Line: 146; upvalues: u14 (val)
    local v1 = {}
    local v2 = a1(a2)

    for i, j in u14 do
        v1[j] = v2[j]
    end

    return v1
end

local function clearProxy(a1) -- Line: 155
    for i in a1 do
        a1[i] = nil
    end
end

return function()
    -- Line: 161
    -- upvalues: createProxy (val), u13 (val), u14 (val), normalizeConversation (val), Cryo (val), u22 (val)
    local u2 = createProxy({})
    local u5 = createProxy({})
    local u10 = createProxy(table.clone(u13))
    local u11 = {}

    return {
        getConversation = function(a1, a2) -- Line: 169; upvalues: u2 (val); types: a1: string
            return u2(a2)[a1]
        end,
        getConversations = function(a1) -- Line: 173; upvalues: u2 (val)
            local v1 = {}

            for i, j in (u2(a1)) do
                if j ~= nil then
                    table.insert(v1, j)
                end
            end

            return v1
        end,
        getParticipantMetadata = function(a1, a2) -- Line: 183; upvalues: u5 (val); types: a1: string
            return u5(a2)[a1]
        end,
        getListStatus = function(a1) -- Line: 187; upvalues: u10 (val), u14 (upval)
            local v1 = {}
            local v2 = u10(a1)

            for i, j in u14 do
                v1[j] = v2[j]
            end

            return v1
        end,
        listStatus = u10,
        addClearListener = function(a1) -- Line: 230; upvalues: u11 (val); types: a1: function
            table.insert(u11, a1)
        end,
        upsertConversation = function(a1, a2)
            -- Line: 191
            -- upvalues: normalizeConversation (upval), u2 (val), Cryo (upval)
            -- types: a2: boolean?
            local v1
            local v2 = normalizeConversation(a1)

            if v2 == nil then
                return
            end

            local id = v2.id

            if a2 ~= false then
                local v3 = u2[id]
                v1 = if v3 ~= nil then
                    Cryo.Dictionary.join(
                        v2,
                        {
                            usersTyping = v3.usersTyping,
                            isUserLeaving = v3.isUserLeaving,
                            pinnedGame = v3.pinnedGame,
                        }
                    )
                else
                    v2
            else
                v1 = v2
            end

            u2[id] = v1
        end,
        removeConversation = function(a1) -- Line: 203; upvalues: u2 (val), u5 (val); types: a1: string
            u2[a1] = nil
            u5[a1] = nil
        end,
        setParticipantMetadata = function(a1, a2) -- Line: 208; upvalues: u5 (val); types: a1: string, a2: table
            u5[a1] = a2
        end,
        setUsersTyping = function(a1, a2) -- Line: 212; upvalues: u2 (val), Cryo (upval); types: a1: string, a2: table
            local v1 = u2[a1]

            if v1 == nil then
                return
            end

            u2[a1] = (Cryo.Dictionary.join(
                v1,
                {usersTyping = a2}
            ))
        end,
        setListStatus = function(a1) -- Line: 222; upvalues: u22 (upval), u10 (val), Cryo (upval); types: a1: table
            local v1
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                if u22[i] == true then
                    v1 = if j ~= Cryo.None then j else nil
                    u10[i] = v1
                end
            end
        end,
        clear = function()
            -- Line: 234
            -- upvalues: u2 (val), u5 (val), u10 (val), u13 (upval), u22 (upval), Cryo (upval), u11 (val)
            local v1
            local v2 = u2

            for i in v2 do
                v2[i] = nil
            end

            v2 = u5

            for j in v2 do
                v2[j] = nil
            end

            v2 = u10

            for k in v2 do
                v2[k] = nil
            end

            local v3 = nil
            local v4 = nil

            for n, m in u13, v3, v4 do
                if u22[n] == true then
                    v1 = if m ~= Cryo.None then m else nil
                    u10[n] = v1
                end
            end

            for i5, i6 in u11 do
                i6()
            end
        end,
    }
end