-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.Sources.createChatInboxRecipientList
-- Decompile time: 3.55 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local GetConversationListStore = require(Parent.AppChat.GetConversationListStore)
local Signals = require(Parent.Signals)
local fetchConversationListPageToSignals = require(Parent.AppChat.fetchConversationListPageToSignals)
local ListRecipientsStatus = require(ShareSheet.Recipients.ListRecipientsStatus)
local Recipient = require(ShareSheet.Recipients.Recipient)

require(ShareSheet.Types)

return function()
    -- Line: 16
    -- upvalues: GetConversationListStore (val), Signals (val), Recipient (val), ListRecipientsStatus (val)
    -- upvalues: fetchConversationListPageToSignals (val)
    local u2 = GetConversationListStore(false)
    local u3 = {}
    local u7 = Signals.createComputed(function(a1) -- Line: 23; upvalues: u2 (val), u3 (ref), Recipient (upval)
        local v1
        local v2 = u2.getConversations(a1)
        local v3 = table.create(#v2)
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in v2, v5, v6 do
            v1 = u3[j] or Recipient.fromConversation(j)
            v4[j] = v1
            v3[i] = v1
        end

        u3 = v4

        return v3
    end)
    local u11 = Signals.createComputed(function(a1)
        -- Line: 36
        -- upvalues: u7 (val), u2 (val), ListRecipientsStatus (upval)
        local v1 = u7(a1)
        local v2 = u2.getListStatus(a1)
        local v3 = v2.isFetchingConversations == true
        local v4 = {recipients = v1}
        local Failed = if v2.error == nil then
            if #v1 ~= 0 then
                ListRecipientsStatus.Ready
            else
                if v3 then
                    ListRecipientsStatus.Loading
                else
                    if v2.hasFetchedInitialPage == true then
                        ListRecipientsStatus.Ready
                    else
                        ListRecipientsStatus.Loading
        else
            ListRecipientsStatus.Failed
        v4.status = Failed
        v4.nextPageToken = if v2.oldestConversationIsFetched ~= true then v2.nextCursor else nil
        v4.isFetchingNextPage = v3

        return v4
    end)

    return {
        getResult = u11,
        refresh = function() -- Line: 55; upvalues: fetchConversationListPageToSignals (upval)
            fetchConversationListPageToSignals()
        end,
        loadMore = function(a1) -- Line: 58; upvalues: u11 (val), fetchConversationListPageToSignals (upval); types: a1: string
            if u11(false).nextPageToken == a1 then
                fetchConversationListPageToSignals({cursor = a1})
            end
        end,
    }
end