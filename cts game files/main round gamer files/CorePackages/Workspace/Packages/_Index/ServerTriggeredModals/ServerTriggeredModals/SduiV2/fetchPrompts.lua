-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.fetchPrompts
-- Decompile time: 7.31 ms

local HttpService = game:GetService("HttpService")
local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)

require(script.Parent.Types.PromptsTypes)

local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local NativePushNotificationPermissionPrompt = require(Parent.NotificationsUpsell).NativePushNotificationPermissionPrompt
local ChatPushUpsellLegacyPrompt = require(Parent.NotificationsUpsell).ChatPushUpsellLegacyPrompt
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local parsePageEntriesFromResponse = SduiSharedUtilities.SduiProtobufResponseHelpers.parsePageEntriesFromResponse
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local FFlagSduiExtendedCapabilitiesPrompts = require(Parent.SharedFlags).FFlagSduiExtendedCapabilitiesPrompts
local FFlagPushNotificationsUpsellHomePromptsExperiment = require(Parent.SharedFlags).FFlagPushNotificationsUpsellHomePromptsExperiment
local FFlagSplitPaneEducationalTour = require(Parent.SharedFlags).FFlagSplitPaneEducationalTour
local SplitPaneTourPrompt = if not FFlagSplitPaneEducationalTour then
    nil
else
    require(script.Parent.SplitPaneTourPrompt)
local FFlagPlusUpsellSheetHomePrompt = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local PlusUpsellSheetPrompt = if not FFlagPlusUpsellSheetHomePrompt then
    nil
else
    require(script.Parent.PlusUpsellSheetPrompt)
local FFlagPromptsEdpOpenReplaceOnFetch = require(Parent.SharedFlags).FFlagPromptsEdpOpenReplaceOnFetch
local FFlagChatPushUpsellPromptsEnabled = require(Parent.SharedFlags).FFlagChatPushUpsellPromptsEnabled
local FFlagEventRsvpPushUpsellEnabled = require(Parent.SharedFlags).FFlagEventRsvpPushUpsellEnabled

local function getPromptsUrl(a1, a2, a3)
    -- Line: 50
    -- upvalues: UrlBuilder (val), UrlBase (val), HttpService (val)
    -- types: a2: table?, a3: table?
    local v1 = {entryPoint = a1}

    if a3 ~= nil then
        v1.promptStyle = table.concat(a3, ",")
    end

    local v2 = UrlBuilder.new({path = "modals-api/v1/prompts", base = UrlBase.APIS, query = v1})()

    if a2 == nil then
        return v2
    end

    return (("%*&clientAttributes=%*"):format(v2, (HttpService:UrlEncode((HttpService:JSONEncode(a2))))))
end

local function isChatLandingRequest(a1)
    -- Line: 76
    -- upvalues: FFlagChatPushUpsellPromptsEnabled (val), PromptsEntryPoint (val)
    return FFlagChatPushUpsellPromptsEnabled and a1.entryPoint == PromptsEntryPoint.ChatLandingOpen
end

local function getParsePageEntriesFromResponse(a1, a2)
    -- Line: 80
    -- upvalues: FFlagEventRsvpPushUpsellEnabled (val), PromptsEntryPoint (val), parsePageEntriesFromResponse (val)
    -- upvalues: FFlagChatPushUpsellPromptsEnabled (val), ChatPushUpsellLegacyPrompt (val)
    -- upvalues: FFlagPushNotificationsUpsellHomePromptsExperiment (val), NativePushNotificationPermissionPrompt (val)
    -- upvalues: FFlagSplitPaneEducationalTour (val), FFlagPlusUpsellSheetHomePrompt (val), SplitPaneTourPrompt (val)
    -- upvalues: PlusUpsellSheetPrompt (val)
    -- types: a2: function?
    if FFlagEventRsvpPushUpsellEnabled
        and a1.entryPoint == PromptsEntryPoint.AppEventRsvpGoing
        and a2 ~= nil then
        return function(a1) -- Line: 89; upvalues: parsePageEntriesFromResponse (upval), a2 (val)
            local v1 = parsePageEntriesFromResponse(a1)
            a2(v1)

            return v1
        end
    end

    if FFlagChatPushUpsellPromptsEnabled and a1.entryPoint == PromptsEntryPoint.ChatLandingOpen then
        return function(a1)
            -- Line: 96
            -- upvalues: ChatPushUpsellLegacyPrompt (upval), parsePageEntriesFromResponse (upval)
            ChatPushUpsellLegacyPrompt.handlePromptsResponse(a1)
            return parsePageEntriesFromResponse(a1)
        end
    end

    if a1.entryPoint ~= PromptsEntryPoint.HomepageLaunch then
        return nil
    end

    if FFlagPushNotificationsUpsellHomePromptsExperiment
        and NativePushNotificationPermissionPrompt.isEnabled() then
        return function(a1)
            -- Line: 109
            -- upvalues: FFlagPushNotificationsUpsellHomePromptsExperiment (upval)
            -- upvalues: NativePushNotificationPermissionPrompt (upval), FFlagSplitPaneEducationalTour (upval)
            -- upvalues: SplitPaneTourPrompt (upval), FFlagPlusUpsellSheetHomePrompt (upval)
            -- upvalues: PlusUpsellSheetPrompt (upval), parsePageEntriesFromResponse (upval)
            if FFlagPushNotificationsUpsellHomePromptsExperiment
                and NativePushNotificationPermissionPrompt.isEnabled() then
                NativePushNotificationPermissionPrompt.handlePromptsResponse(a1)
            end

            if FFlagSplitPaneEducationalTour then
                SplitPaneTourPrompt.handlePromptsResponse(a1)
            end

            if FFlagPlusUpsellSheetHomePrompt then
                PlusUpsellSheetPrompt.handlePromptsResponse(a1)
            end

            return parsePageEntriesFromResponse(a1)
        end
    end

    if not FFlagSplitPaneEducationalTour and not FFlagPlusUpsellSheetHomePrompt then
        return nil
    end

    return function(a1)
        -- Line: 109
        -- upvalues: FFlagPushNotificationsUpsellHomePromptsExperiment (upval)
        -- upvalues: NativePushNotificationPermissionPrompt (upval), FFlagSplitPaneEducationalTour (upval)
        -- upvalues: SplitPaneTourPrompt (upval), FFlagPlusUpsellSheetHomePrompt (upval), PlusUpsellSheetPrompt (upval)
        -- upvalues: parsePageEntriesFromResponse (upval)
        if FFlagPushNotificationsUpsellHomePromptsExperiment
            and NativePushNotificationPermissionPrompt.isEnabled() then
            NativePushNotificationPermissionPrompt.handlePromptsResponse(a1)
        end

        if FFlagSplitPaneEducationalTour then
            SplitPaneTourPrompt.handlePromptsResponse(a1)
        end

        if FFlagPlusUpsellSheetHomePrompt then
            PlusUpsellSheetPrompt.handlePromptsResponse(a1)
        end

        return parsePageEntriesFromResponse(a1)
    end
end

return function(a1, a2, a3)
    -- Line: 132
    -- upvalues: Parent (val), FFlagSduiExtendedCapabilitiesPrompts (val), SduiSharedUtilities (val)
    -- upvalues: getSduiApiStore (val), SduiResponseType (val), UrlBuilder (val), UrlBase (val), getPromptsUrl (val)
    -- upvalues: FFlagPromptsEdpOpenReplaceOnFetch (val), FFlagSduiAllowNoConfigsBuilt (val)
    -- upvalues: getParsePageEntriesFromResponse (val), FFlagEventRsvpPushUpsellEnabled (val)
    -- types: a2: boolean?, a3: function?
    local ServiceContractsProto = require(Parent.ServiceContractsProto)
    local GetEligiblePromptsResponse = ServiceContractsProto.apppageplatform.prompts.prompts.GetEligiblePromptsResponse
    local GetEligiblePromptsRequest = ServiceContractsProto.apppageplatform.prompts.prompts.GetEligiblePromptsRequest
    local v1 = if not FFlagSduiExtendedCapabilitiesPrompts then
        nil
    else
        SduiSharedUtilities.SduiCapabilities.buildClientCapabilities()
    local v2 = {
        entry_points = {a1.entryPoint},
        client_attributes = a1.clientAttributes,
        client_capabilities = v1,
        prompt_styles = a1.promptStyles,
    }
    local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
    local v3 = {responseType = SduiResponseType.ProtobufJson}
    local v4 = if not FFlagSduiExtendedCapabilitiesPrompts then
        getPromptsUrl(a1.entryPoint, a1.clientAttributes, a1.promptStyles)
    else
        UrlBuilder.new({path = "modals-api/v1/prompts", base = UrlBase.APIS})()
    v3.url = v4
    v3.surfaceKey = a1.surfaceKey
    v3.configKey = a1.configKey
    v3.clearOnEmptyResponse = a1.clearOnEmptyResponse
    v3.replaceOnFetch = if not FFlagPromptsEdpOpenReplaceOnFetch then nil else a1.replaceOnFetch
    v3.allowNoConfigsBuilt = if not FFlagSduiAllowNoConfigsBuilt then nil else a1.allowNoConfigsBuilt
    v3.loadTimer = a1.loadTimer
    v3.apiProto = GetEligiblePromptsResponse
    v3.parsePageEntriesFromResponse = getParsePageEntriesFromResponse(a1, a3)
    v3.postConfig = if not FFlagSduiExtendedCapabilitiesPrompts then
        nil
    else
        {
            contentType = SduiSharedUtilities.SduiApiStorePostConfigContentType.Proto,
            protoMessage = GetEligiblePromptsRequest,
            body = GetEligiblePromptsRequest.new(v2),
        }
    local v5 = fetchIfNeeded(v3, a2)

    if FFlagEventRsvpPushUpsellEnabled then
        return v5
    end

    return nil
end