-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Actions.SduiOpenIncomingTransferUpsellAction
-- Decompile time: 14.25 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local IncomingTransferHomepagePromptDismiss = require(CurrencyTransfers.Utils.IncomingTransferHomepagePromptDismiss)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local FFlagSduiDismissPromptPageScope = SharedFlags.FFlagSduiDismissPromptPageScope

local function parseTransferRequestIdFromUrl(a1) -- Line: 26; types: a1: string
    local v1
    local v2 = string.find(string.lower(a1), "transferrequestid=", 1, true)

    if not v2 then
        return nil
    end

    local v3 = string.sub(a1, v2 + 18)
    local v4 = string.find(v3, "&", 1, true)

    if (if not v4 then v3 else string.sub(v3, 1, v4 - 1)) == "" then
        return nil
    end

    return v1
end

local function resolveTransferId(a1) -- Line: 43; upvalues: parseTransferRequestIdFromUrl (val); types: a1: table
    local transferId = a1.transferId

    if typeof(transferId) == "string" and transferId ~= "" then
        return transferId
    end

    local url = a1.url

    if typeof(url) == "string" and url ~= "" then
        return (parseTransferRequestIdFromUrl(url))
    end

    return nil
end

return function(a1, a2, a3)
    -- Line: 58
    -- upvalues: SduiErrorType (val), SduiActionType (val), parseTransferRequestIdFromUrl (val)
    -- upvalues: IncomingTransferHomepagePromptDismiss (val), SduiParseHelpers (val)
    -- upvalues: FFlagSduiDismissPromptPageScope (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    local v1
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenIncomingTransferUpsell},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local transferId = actionParams.transferId

    if typeof(transferId) ~= "string" or transferId == "" then
        local url = actionParams.url
        v1 = if typeof(url) ~= "string" then
            nil
        else
            if url == "" then nil else parseTransferRequestIdFromUrl(url)
    else
        v1 = transferId
    end

    if v1 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Invalid or missing transferId (set transferId or url with transferrequestid)",
                propName = "transferId",
                name = SduiActionType.OpenIncomingTransferUpsell,
            },
            a3.appPage
        )
        return
    end

    local promptType = actionParams.promptType

    if typeof(promptType) ~= "string" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "promptType",
                name = SduiActionType.OpenIncomingTransferUpsell,
                message = ("Invalid or missing promptType: %*"):format(promptType),
            },
            a3.appPage
        )
        return
    end

    local promptId = actionParams.promptId

    if promptId ~= nil and typeof(promptId) ~= "string" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "promptId",
                name = SduiActionType.OpenIncomingTransferUpsell,
                message = ("Invalid promptId: %*"):format(promptId),
            },
            a3.appPage
        )
        return
    end

    local v2 = IncomingTransferHomepagePromptDismiss.createCallbacks({
        networking = a3.dependencies.networking,
        promptId = promptId,
        optimisticHidePromptType = promptType,
        onReportPromptDismissFailed = function(a1)
            -- Line: 110
            -- upvalues: a3 (val), SduiErrorType (upval), SduiActionType (upval), SduiParseHelpers (upval)
            a3.dependencies.logger.reportError(
                SduiErrorType.ActionNetworkRequestFailed,
                {
                    name = SduiActionType.OpenIncomingTransferUpsell,
                    message = "reportPromptDismiss failed: " .. SduiParseHelpers.stringifyValue(a1),
                },
                a3.appPage
            )
        end,
        configKey = if not FFlagSduiDismissPromptPageScope then nil else a3.configKey,
    })
    local v3 = {
        name = AppPage.TransferRobuxFlow,
        extraProps = {
            direction = "receive",
            transferId = v1,
            onPromptOptimisticHide = v2.optimisticHide,
            onPromptDismissCommitted = v2.commitDismiss,
        },
    }

    if FFlagSignalsNavP3Dispatch then
        NavigationCommands.down(NavigationCommands.fromLegacyPage(v3))
        return
    end

    a3.dependencies.dispatch(NavigateDown(v3))
end