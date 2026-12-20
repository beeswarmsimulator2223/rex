-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.useShareSheetRecipientModel
-- Decompile time: 9.71 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)

require(Parent.AppChat.GetExternalChatMessageSenderStore)

local ListRecipientsStatus = require(ShareSheet.Recipients.ListRecipientsStatus)
local Recipient = require(ShareSheet.Recipients.Recipient)
local getSelectableRecipients = require(ShareSheet.Recipients.getSelectableRecipients)
local ShareSheetConstants = require(ShareSheet.ShareSheetConstants)

require(ShareSheet.Types)

local function getCompactRecipients(a1, a2, a3, a4)
    -- Line: 40
    -- upvalues: ShareSheetConstants (val)
    -- types: a1: table, a2: table, a3: table, a4: function
    local v1
    local v2 = {}
    local v3 = {}

    for i = 1, (math.min(#a1, ShareSheetConstants.FIntShareSheetMaxConversations)) do
        v1 = a1[i]
        table.insert(v2, v1)

        v3[v1.id] = true
    end

    for j, k in a2 do
        if a3[k.id] and not v3[k.id] and a4(k) then
            table.insert(v2, k)

            v3[k.id] = true
        end
    end

    return v2
end

return function(a1)
    -- Line: 64
    -- upvalues: React (val), ListRecipientsStatus (val), Recipient (val), ShareSheetConstants (val)
    -- upvalues: getSelectableRecipients (val), getCompactRecipients (val)
    -- types: a1: table
    local isLoading
    local v1 = a1.chatShare ~= nil
    local listResult = a1.listResult
    local v2 = React.useRef(listResult)

    if not a1.isSending then
        v2.current = listResult
    else
        listResult = v2.current
    end

    local v3 = #listResult.recipients > 0
    local v4 = listResult.status == ListRecipientsStatus.Failed
    local v5 = listResult.status == ListRecipientsStatus.Loading
    local isAvailable = false

    if a1.chatShare ~= nil then
        isAvailable = a1.chatShare.isAvailable
    end

    local isOpen = a1.isOpen and isAvailable and v3
    local isGroupChatEnabled = if not a1.chatShare then false else a1.chatShare.isGroupChatEnabled
    local recipients = listResult.recipients
    local v6 = Recipient.useEligibleRecipients({
        recipients = recipients,
        isActive = isOpen,
        isGroupChatEnabled = isGroupChatEnabled,
        maxCount = ShareSheetConstants.FIntShareSheetMaxConversations,
    })
    local searchResult = a1.searchResult
    local v7 = getSelectableRecipients(recipients, a1.pickedRecipients)
    local v8 = Recipient.useEligibleRecipients({
        recipients = if not searchResult then recipients else searchResult.recipients,
        isActive = isOpen and a1.isPeoplePickerDisplayed,
        isGroupChatEnabled = isGroupChatEnabled,
        maxCount = ShareSheetConstants.FIntShareSheetPeoplePickerMaxConversations,
    })
    local v9 = {
        recipients = getCompactRecipients(
            v6.recipients,
            v7,
            a1.selectedConversationIds,
            function(a1_2) -- Line: 102; upvalues: a1 (val), Recipient (upval)
                local v1 = false

                if a1.chatShare ~= nil then
                    v1 = Recipient.canSend(a1.chatShare, a1_2)
                end

                return v1
            end
        ),
        isLoading = v6.isLoading,
    }
    local v10 = {}
    local recipients_4 = if not v8.isLoading then
        v8.recipients
    else
        if v6.isLoading then
            v8.recipients
        else
            if searchResult ~= nil then v8.recipients else v6.recipients
    v10.recipients = recipients_4

    if not searchResult then
        isLoading = if not v4 then v8.isLoading else false
    else
        isLoading = true

        if searchResult.status ~= ListRecipientsStatus.Loading then
            isLoading = false

            if searchResult.status == ListRecipientsStatus.Ready then
                isLoading = v8.isLoading
            end
        end
    end

    v10.isLoading = isLoading
    local v11 = v1 and v5

    return {
        socialRowRecipients = v9,
        isSocialRowLoading = isAvailable and v11,
        peoplePickerRecipients = v10,
        peoplePickerListResult = a1.searchResult or listResult,
        shouldShowSocialRow = isAvailable and (v3 or v11),
    }
end