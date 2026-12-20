-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.useShareSheetViewModel
-- Decompile time: 19.62 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Array = require(Parent.LuauPolyfill).Array
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetUniversalShareSheetStore = require(ShareSheet.Stores.GetUniversalShareSheetStore)
local GetExternalChatMessageSenderStore = require(Parent.AppChat.GetExternalChatMessageSenderStore)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies

require(ShareSheet.Recipients.Recipient)

local RecipientSource = require(ShareSheet.Recipients.RecipientSource)
local useRecipientList = require(ShareSheet.Recipients.useRecipientList)
local getSelectableRecipients = require(ShareSheet.Recipients.getSelectableRecipients)
local useRecipientSearch = require(ShareSheet.Recipients.useRecipientSearch)
local usePeoplePickerSearch = require(script.Parent.PeoplePicker.usePeoplePickerSearch)
local ShareSheetTelemetry = require(ShareSheet.telemetry.ShareSheetTelemetry)

require(script.Parent.ShareSheetView)

local usePeoplePickerViewModel = require(script.Parent.PeoplePicker.usePeoplePickerViewModel)
local useShareSheetRecipientModel = require(script.Parent.useShareSheetRecipientModel)
local useShareSheetSelection = require(script.Parent.useShareSheetSelection)
local useShareSheetSend = require(script.Parent.useShareSheetSend)

return function(a1)
    -- Line: 46
    -- upvalues: GetUniversalShareSheetStore (val), SignalsReact (val), GetExternalChatMessageSenderStore (val)
    -- upvalues: useRecipientList (val), RecipientSource (val), usePeoplePickerSearch (val), useRecipientSearch (val)
    -- upvalues: React (val), getSelectableRecipients (val), useShareSheetSelection (val), useShareSheetSend (val)
    -- upvalues: useShareSheetRecipientModel (val), useLocalization (val), ShareSheetTelemetry (val), Array (val)
    -- upvalues: usePeoplePickerViewModel (val), getAppFeaturePolicies (val)
    -- types: a1: table
    local u2 = GetUniversalShareSheetStore()
    local v1 = SignalsReact.useSignalState(u2.getIsPeoplePickerDisplayed)
    local v2 = SignalsReact.useSignalState(GetExternalChatMessageSenderStore().getSender)
    local u25, v3 = useRecipientList(a1.recipientSource or RecipientSource.DefaultRecipientSource, v2 ~= nil)
    local v4 = usePeoplePickerSearch()
    local v5 = useRecipientSearch(v3, v4.debouncedQuery)
    local u36, u37 = React.useState({})
    local useMemo = React.useMemo
    local v6 = {u25.recipients, u36}
    local v7 = useMemo(
        function() -- Line: 57; upvalues: getSelectableRecipients (upval), u25 (val), u36 (val)
            return getSelectableRecipients(u25.recipients, u36)
        end,
        v6
    )
    local u46 = useShareSheetSelection()
    local selectedConversationIds = u46.selectedConversationIds
    local u61 = useShareSheetSend({
        chatShare = v2,
        context = a1.context,
        recipients = v7,
        recipientSource = a1.recipientSource,
        formatSuccessSnackbarText = a1.formatSuccessSnackbarText,
        onCloseWithReason = a1.onCloseWithReason,
        onSendActivated = u46.onSendActivated,
        onShareSendResultSnackbar = a1.onShareSendResultSnackbar,
        selectedConversationIds = selectedConversationIds,
        telemetryId = a1.telemetryId,
        url = a1.url,
    })
    local u79 = useShareSheetRecipientModel({
        listResult = u25,
        chatShare = v2,
        isOpen = a1.isOpen == true,
        isPeoplePickerDisplayed = v1,
        isSending = u61.isSending,
        searchResult = v5.result,
        pickedRecipients = u36,
        selectedConversationIds = selectedConversationIds,
    })
    local v8 = useLocalization({
        messagePlaceholder = "Feature.UniversalShareSheet.InputPlaceholder.ShareMessage",
        send = "CommonUI.Features.Action.Send",
        share = "Feature.SocialShare.Action.Share",
    })
    local useCallback = React.useCallback
    local v9 = {a1.context, a1.recipientSource, a1.telemetryId}
    local v10 = useCallback(
        function() -- Line: 91; upvalues: ShareSheetTelemetry (upval), a1 (val)
            ShareSheetTelemetry.logInteraction({
                context = a1.context,
                recipientSource = a1.recipientSource,
                telemetryId = a1.telemetryId or "",
                interactionType = ShareSheetTelemetry.InteractionType.CustomMessageComposerFocused,
            })
        end,
        v9
    )
    local useCallback_2 = React.useCallback
    local v11 = {
        a1.context,
        a1.recipientSource,
        a1.telemetryId,
        selectedConversationIds,
        u46.onConversationActivated,
        u61.isSending,
        u79.socialRowRecipients,
        u79.peoplePickerRecipients,
    }
    local v12 = useCallback_2(
        function(a1_2)
            -- Line: 100
            -- upvalues: u61 (val), selectedConversationIds (val), ShareSheetTelemetry (upval), a1 (val), Array (upval)
            -- upvalues: u79 (val), u37 (val), u46 (val)
            -- types: a1_2: string
            if u61.isSending then
                return
            end

            local v1 = if not selectedConversationIds[a1_2] then
                "conversationSelected"
            else
                "conversationDeselected"
            ShareSheetTelemetry.logInteraction({
                context = a1.context,
                telemetryId = a1.telemetryId or "",
                interactionType = v1,
                recipientSource = a1.recipientSource,
                requestedConversationId = a1_2,
            })

            local function hasId(a1) -- Line: 114; upvalues: a1_2 (val)
                return a1.id == a1_2
            end

            local u34 = Array.find(u79.peoplePickerRecipients.recipients, hasId)

            if not u34 then
                u34 = Array.find(u79.socialRowRecipients.recipients, hasId)
            end

            if u34 then
                u37(function(a1) -- Line: 120; upvalues: Array (upval), hasId (val), u34 (val); types: a1: table
                    if Array.find(a1, hasId) then
                        return a1
                    end

                    return (Array.concat(
                        a1,
                        {u34}
                    ))
                end)
            end

            u46.onConversationActivated(a1_2)
        end,
        v11
    )
    local v13 = {u2}
    v9 = React.useCallback(
        function() -- Line: 137; upvalues: u2 (val)
            u2.setIsPeoplePickerDisplayed(true)
        end,
        v13
    )
    local v14 = {u2}
    v11 = React.useCallback(
        function() -- Line: 140; upvalues: u2 (val)
            u2.setIsPeoplePickerDisplayed(false)
        end,
        v14
    )
    local peoplePickerRecipients = u79.peoplePickerRecipients
    v14 = usePeoplePickerViewModel({
        filterQuery = v5.filterQuery,
        recipients = peoplePickerRecipients.recipients,
        isEligibilityLoading = peoplePickerRecipients.isLoading,
        isPeoplePickerDisplayed = v1,
        loadMore = v5.pageList.loadMore,
        listResult = u79.peoplePickerListResult,
        search = v4,
        onBack = v11,
        onConversationActivated = v12,
        selectedConversationIds = selectedConversationIds,
    })
    local v15 = {
        canShareLink = getAppFeaturePolicies().getEligibleForExternalContentSharing(),
        socialRowRecipients = u79.socialRowRecipients,
        context = a1.context,
        isOpen = a1.isOpen == true,
        isPeoplePickerDisplayed = v1,
        isSending = u61.isSending,
        isSocialRowLoading = u79.isSocialRowLoading,
    }
    local messagePlaceholder = a1.messagePlaceholder or v8.messagePlaceholder
    v15.messagePlaceholder = messagePlaceholder
    v15.onComposerFocused = v10
    v15.onCloseWithReason = a1.onCloseWithReason
    v15.onConversationActivated = v12
    v15.onMoreActivated = v9
    v15.onSendActivated = u61.onSendActivated
    v15.peoplePicker = v14.viewModel
    v15.recipientSource = a1.recipientSource
    v15.selectedConversationIds = selectedConversationIds
    v15.sendLabel = v8.send
    v15.shareLabel = v8.share
    v15.telemetryId = a1.telemetryId
    v15.shouldShowSocialRow = u79.shouldShowSocialRow
    v15.url = a1.url

    return v15
end