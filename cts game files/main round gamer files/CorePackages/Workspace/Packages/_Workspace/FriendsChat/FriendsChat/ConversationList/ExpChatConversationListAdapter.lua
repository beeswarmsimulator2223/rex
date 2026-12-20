-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.ExpChatConversationListAdapter
-- Decompile time: 30.49 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local AppChat = require(Parent.AppChat)
local AppChatNetworking = require(Parent.AppChatNetworking)
local ConversationChannels = require(Parent.AppChat.ConversationChannels)
local createConversationFromFriendPlaceholder = require(Parent.AppChat.createConversationFromFriendPlaceholder)
local fetchConversationDetailsToSignals = require(Parent.AppChat.fetchConversationDetailsToSignals)
local fetchConversationListPageToSignals = require(Parent.AppChat.fetchConversationListPageToSignals)
local getConversationTitle = require(Parent.AppChat.getConversationTitle)
local GetConversationStore = require(Parent.AppChat.GetConversationStore)
local logger = AppChat.Components.ChatConversation.logger

local function getMessageTimestamp(a1) -- Line: 75
    if type(a1.created_at) == "string" then
        local success, err = pcall(function() -- Line: 77; upvalues: a1 (val)
            return DateTime.fromIsoDate(a1.created_at)
        end)

        if success then
            return err
        end
    end

    return nil
end

local function getUnixTime(a1) -- Line: 88
    if a1 == nil then
        return nil
    end

    if typeof(a1) == "DateTime" then
        return a1.UnixTimestamp
    end

    if type(a1) == "table" and a1.GetUnixTimestamp ~= nil then
        return a1:GetUnixTimestamp()
    end

    return nil
end

local function getPreviewContent(a1) -- Line: 101
    return a1.preview_content or a1.content
end

local function getMessageUnixTime(a1) -- Line: 105
    local v1

    if type(a1.created_at) ~= "string" then
        v1 = nil
    else
        local success, err = pcall(function() -- Line: 77; upvalues: a1 (val)
            return DateTime.fromIsoDate(a1.created_at)
        end)
        v1 = if not success then nil else err
    end

    if v1 ~= nil then
        return v1.UnixTimestamp
    end

    return nil
end

local function isPreviewableMessage(a1) -- Line: 110
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.id ~= nil then
            v1 = false

            if a1.is_previewable == true then
                local preview_content = a1.preview_content or a1.content
                v1 = preview_content ~= nil
            end
        end
    end

    return v1
end

local function getNewestPreviewableMessage(a1) -- Line: 119; types: a1: table
    local UnixTimestamp, err, preview_content, success, v1, v2
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        v1 = false

        if j ~= nil then
            v1 = false

            if j.id ~= nil then
                v1 = false

                if j.is_previewable == true then
                    preview_content = j.preview_content or j.content
                    v1 = preview_content ~= nil
                end
            end
        end

        if v1 then
            if type(j.created_at) ~= "string" then
                v2 = nil
            else
                success, err = pcall(function() -- Line: 77; upvalues: j (val)
                    return DateTime.fromIsoDate(j.created_at)
                end)
                v2 = if not success then nil else err
            end

            UnixTimestamp = if v2 == nil then nil else v2.UnixTimestamp

            if v3 == nil then
                v3 = j
                v4 = UnixTimestamp
            elseif UnixTimestamp ~= nil then
                if v4 == nil or v4 < UnixTimestamp then
                    v3 = j
                    v4 = UnixTimestamp
                end
            end
        end
    end

    return v3
end

local function shouldUpdatePreview(a1, a2) -- Line: 138; types: a2: userdata?
    local UnixTimestamp

    if a2 == nil then
        return true
    end

    local lastUpdated = a1.lastUpdated

    if (if lastUpdated ~= nil then
        if typeof(lastUpdated) ~= "DateTime" then
            if type(lastUpdated) ~= "table" then
                nil
            else
                if lastUpdated.GetUnixTimestamp == nil then nil else lastUpdated:GetUnixTimestamp()
        else
            lastUpdated.UnixTimestamp
    else
        nil)
        == nil then
        return true
    end

    return UnixTimestamp <= a2.UnixTimestamp
end

local function isUnreadCandidateMessage(a1, a2) -- Line: 151; types: a2: table?
    if a1 ~= nil and a1.is_badgeable == true then
        local sender_user_id = a1.sender_user_id

        if sender_user_id == nil then
            return false
        end

        if a2 ~= nil
            and a2.localUserId ~= nil
            and (tostring(sender_user_id)) == tostring(a2.localUserId) then
            return false
        end

        return true
    end

    return false
end

local function hasNewerUnreadMessage(a1, a2) -- Line: 172; types: a1: table, a2: table?
    if a2 ~= nil and a2.hasUnreadMessages == true then
        local UnixTimestamp_2, err, sender_user_id, success, v1, v2
        local unreadFreshnessLastUpdated = a2.unreadFreshnessLastUpdated
        local v3 = (if unreadFreshnessLastUpdated ~= nil then
            if typeof(unreadFreshnessLastUpdated) ~= "DateTime" then
                if type(unreadFreshnessLastUpdated) ~= "table" then
                    nil
                else
                    if unreadFreshnessLastUpdated.GetUnixTimestamp == nil then
                        nil
                    else
                        unreadFreshnessLastUpdated:GetUnixTimestamp()
            else
                unreadFreshnessLastUpdated.UnixTimestamp
        else
            nil)
            or 0
        local v4 = nil
        local v5 = nil

        for i, j in a1, v4, v5 do
            if j == nil then
                v1 = false
            elseif j.is_badgeable == true then
                sender_user_id = j.sender_user_id
                v1 = if sender_user_id == nil then
                    false
                else
                    if a2 == nil or a2.localUserId == nil then
                        true
                    else
                        (tostring(sender_user_id)) ~= tostring(a2.localUserId)
            else
                v1 = false
            end

            if v1 then
                if type(j.created_at) ~= "string" then
                    v2 = nil
                else
                    success, err = pcall(function() -- Line: 77; upvalues: j (val)
                        return DateTime.fromIsoDate(j.created_at)
                    end)
                    v2 = if not success then nil else err
                end

                UnixTimestamp_2 = if v2 == nil then nil else v2.UnixTimestamp

                if UnixTimestamp_2 ~= nil and v3 < UnixTimestamp_2 then
                    return true
                end
            end
        end

        return false
    end

    return false
end

return {
    ConversationSource = ConversationChannels.Source,
    createConversationFromFriendPlaceholder = createConversationFromFriendPlaceholder,
    fetchConversationDetailsToSignals = fetchConversationDetailsToSignals,
    fetchConversationListPageToSignals = fetchConversationListPageToSignals,
    getConversationStore = function() -- Line: 29; upvalues: GetConversationStore (val)
        return GetConversationStore(false)
    end,
    getConversationTitle = getConversationTitle,
    isFriendPlaceholder = function(a1, a2)
        -- Line: 33
        -- upvalues: GetConversationStore (val), ConversationChannels (val)
        -- types: a1: string?
        if a1 ~= nil and a1 ~= "" then
            local v1 = GetConversationStore(false).getConversation(a1, a2 or false)

            if v1 ~= nil then
                return v1.source == ConversationChannels.Source.Friends
            end

            return string.sub(a1, 1, 8) == "friends:"
        end

        return false
    end,
    markConversationRead = function(a1, a2)
        -- Line: 44
        -- upvalues: GetConversationStore (val), AppChatNetworking (val), logger (val)
        -- types: a1: string, a2: boolean?
        local v1 = GetConversationStore(false)
        local v2 = v1.getConversation(a1, false)
        local v3 = a2 == true

        if v2 == nil then
            if not v3 or not v3 then
                return
            end

            return (AppChatNetworking.http.MarkConversationRead(nil, a1)):catch(function(a1_2)
                -- Line: 63
                -- upvalues: logger (upval), a1 (val)
                logger:warning((("Failed to mark conversation read for %*: %*"):format(a1, (tostring(a1_2)))))
            end)
        end

        if v2.hasUnreadMessages == true then
            local v4 = table.clone(v2)
            v4.hasUnreadMessages = false

            v1.upsertConversation(v4, false)

            v3 = true
        end

        if not v3 then
            return
        end

        return (AppChatNetworking.http.MarkConversationRead(nil, a1)):catch(function(a1_2)
            -- Line: 63
            -- upvalues: logger (upval), a1 (val)
            logger:warning((("Failed to mark conversation read for %*: %*"):format(a1, (tostring(a1_2)))))
        end)
    end,
    removeConversation = function(a1) -- Line: 71; upvalues: GetConversationStore (val); types: a1: string
        GetConversationStore(false).removeConversation(a1)
    end,
    updateConversationPreviewFromMessages = function(a1, a2, a3)
        -- Line: 197
        -- upvalues: GetConversationStore (val), fetchConversationListPageToSignals (val), logger (val)
        -- upvalues: hasNewerUnreadMessage (val), getNewestPreviewableMessage (val)
        -- types: a1: string, a2: table, a3: table?
        local v1
        local v2 = GetConversationStore(false)
        local v3 = v2.getConversation(a1, false)

        if v3 == nil then
            if a3 ~= nil and a3.refreshListOnMissingConversation == true then
                (fetchConversationListPageToSignals()):catch(function(a1) -- Line: 206; upvalues: logger (upval)
                    logger:warning((("Failed to refresh conversation list after realtime update: %*"):format((tostring(a1)))))
                end)
            end

            return false, (hasNewerUnreadMessage(a2, a3))
        end

        local v4 = nil
        local u27 = getNewestPreviewableMessage(a2)

        if u27 ~= nil then
            local v5

            if type(u27.created_at) ~= "string" then
                v1 = nil
            else
                local success, err = pcall(function() -- Line: 77; upvalues: u27 (val)
                    return DateTime.fromIsoDate(u27.created_at)
                end)
                v1 = if not success then nil else err
            end

            if v1 ~= nil then
                local lastUpdated = v3.lastUpdated
                local UnixTimestamp = if lastUpdated ~= nil then
                    if typeof(lastUpdated) ~= "DateTime" then
                        if type(lastUpdated) ~= "table" then
                            nil
                        else
                            if lastUpdated.GetUnixTimestamp == nil then
                                nil
                            else
                                lastUpdated:GetUnixTimestamp()
                    else
                        lastUpdated.UnixTimestamp
                else
                    nil
                v5 = if UnixTimestamp ~= nil then UnixTimestamp <= v1.UnixTimestamp else true
            else
                v5 = true
            end

            if v5 then
                v4 = table.clone(v3)
                v4.previewMessageId = tostring(u27.id)
                local preview_content = u27.preview_content or u27.content
                v4.previewContent = preview_content
                v4.lastUpdated = v1 or DateTime.now()
            end
        end

        v1 = hasNewerUnreadMessage(a2, a3)

        if v3.hasUnreadMessages ~= true and v1 then
            v4 = v4 or table.clone(v3)
            v4.hasUnreadMessages = true
        end

        if v4 == nil then
            return false, v1
        end

        v2.upsertConversation(v4, false)

        return true, v1
    end,
}