-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals
-- Decompile time: 2.81 ms

local SharedFlags = require(script.Parent.SharedFlags)
local SduiV2 = require(script.SduiV2)
local PromptsHandler = require(script.SduiV2.PromptsHandler)
local FFlagLuaAppsServerTriggeredModals = SharedFlags.FFlagLuaAppsServerTriggeredModals
local FFlagEnableProfileCompletion = SharedFlags.FFlagEnableProfileCompletion
local FFlagEnableSduiV2HomepagePrompts = SharedFlags.FFlagEnableSduiV2HomepagePrompts
local FFlagEnableHomepagePromptsForModalsAndBanners = SharedFlags.FFlagEnableHomepagePromptsForModalsAndBanners
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagEdpOpenPromptsHandlerEnabled = SharedFlags.FFlagEdpOpenPromptsHandlerEnabled
local FFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlags.FFlagNotificationStreamPromptsHandlerEnabled
local FFlagEventRsvpPushUpsellEnabled = SharedFlags.FFlagEventRsvpPushUpsellEnabled

return {
    ["jest.config"] = script["jest.config"],
    CheckForSduiModal = if not FFlagLuaAppsServerTriggeredModals then nil else require(script.CheckForSduiModal),
    SduiModal = if not FFlagLuaAppsServerTriggeredModals then nil else require(script.SduiModal),
    PromptsContainer = require(script.PromptsContainer),
    CheckForPrompts = if not FFlagEnableSduiV2HomepagePrompts then nil else require(script.CheckForPrompts),
    PromptsConstants = require(script.PromptsConstants),
    fetchPrompts = SduiV2.fetchPrompts,
    PromptsEntryPoint = SduiV2.PromptsEntryPoint,
    PromptStyle = SduiV2.PromptStyle,
    usePromptEntries = if not FFlagEnableHomepagePromptsForModalsAndBanners then nil else SduiV2.usePromptEntries,
    PromptsSystemBanner = if not FFlagEnableHomepagePromptsForModalsAndBanners then
        nil
    else
        require(script.PromptsSystemBanner),
    reportPromptImpression = if not FFlagEnableProfileCompletion then nil else require(script.reportPromptImpression),
    PromptsHandler = PromptsHandler.PromptsHandler,
    EdpGameLeavePromptsHandler = if not FFlagEdpGameLeavePromptsHandlerEnabled then
        nil
    else
        require(script.SduiV2.EdpGameLeavePromptsHandler),
    EdpOpenPromptsHandler = if not FFlagEdpOpenPromptsHandlerEnabled then
        nil
    else
        require(script.SduiV2.EdpOpenPromptsHandler),
    ChatPromptsHandler = if not FFlagChatPushUpsellPromptsEnabled then
        nil
    else
        require(script.SduiV2.ChatPromptsHandler),
    StreamPromptsHandler = if not FFlagNotificationStreamPromptsHandlerEnabled then
        nil
    else
        require(script.SduiV2.StreamPromptsHandler),
    registerPromptsTriggerActions = if not FFlagEventRsvpPushUpsellEnabled then
        nil
    else
        require(script.SduiV2.registerPromptsTriggerActions),
}