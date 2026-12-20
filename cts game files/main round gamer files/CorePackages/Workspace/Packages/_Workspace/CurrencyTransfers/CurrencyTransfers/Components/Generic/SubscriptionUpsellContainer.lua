-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Generic.SubscriptionUpsellContainer
-- Decompile time: 11.66 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local FFlagCurrencyTransferNoFreeTransfersRemainingUpsell = require(CurrencyTransfers.Flags.FFlagCurrencyTransferNoFreeTransfersRemainingUpsell)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local initiateTransfer = require(CurrencyTransfers.Actions.Send.initiateTransfer)
local processTransfer = require(CurrencyTransfers.Actions.Send.processTransfer)
local acceptTransfer = require(CurrencyTransfers.Actions.Receive.acceptTransfer)
local PromptState = require(CurrencyTransfers.Enums.PromptState)
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local TransferRetryOrigin = require(CurrencyTransfers.Enums.TransferRetryOrigin)
local AmpWizardTransferConstants = require(CurrencyTransfers.Constants.AmpWizardTransferConstants)
local getCounterUserId = require(CurrencyTransfers.Utils.getCounterUserId)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)
local AmpUpsell = require(Parent.AmpUpsell)
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local InExpAmpWizardController = AmpUpsell.InExpAmpWizardController
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext

return function(a1)
    -- Line: 58
    -- upvalues: useTransferStore (val), useLocalization (val), TransferLocalizationKeys (val)
    -- upvalues: TransferOrigination (val), SurfaceContext (val)
    -- upvalues: FFlagCurrencyTransferNoFreeTransfersRemainingUpsell (val), SharedFlags (val)
    -- upvalues: RobloxSubscriptionPurchaseApp (val), SurfaceName (val), React (val), logCurrencyTransferCounter (val)
    -- upvalues: CurrencyTransferTelemetry (val), logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val)
    -- upvalues: PromptState (val), getCounterUserId (val), InExpAmpWizardController (val), AccessResponseEnum (val)
    -- upvalues: TransferRetryOrigin (val), acceptTransfer (val), initiateTransfer (val), processTransfer (val)
    -- upvalues: TransferDirection (val), AmpWizardTransferConstants (val)
    -- types: a1: table
    local u2 = useTransferStore()
    local v1 = useLocalization(TransferLocalizationKeys.Presets.SubscriptionUpsellContainer)
    local direction = a1.direction
    local triggerOnClose = u2.triggerOnClose
    local u12 = u2.getSelectedAmount(false)
    local u15 = u2.getTransferRetryOrigin(false)
    local InGame = if u2.getTransferOrigination(false) ~= TransferOrigination.InExperience then
        SurfaceContext.InApp
    else
        SurfaceContext.InGame
    local v2 = u2.getFreeTransfersExhausted(false)
    local FreeTransfersExhaustedTitle = v1.UpsellSubscriptionTitle or ""

    if FFlagCurrencyTransferNoFreeTransfersRemainingUpsell and v2 then
        FreeTransfersExhaustedTitle = v1.FreeTransfersExhaustedTitle
    end

    local v3 = u2.getTransferClientSessionId(false)
    local u46 = {
        purchaseUIOptions = {title = FreeTransfersExhaustedTitle},
        surfaceName = SurfaceName.RobuxTransferUpsell,
        surfaceContext = InGame,
        analyticsContext = if not SharedFlags.FFlagEnableRobuxTransferFlowEventIngest or v3 == "" then
            nil
        else
            {
                clientSessionId = {
                    clientSessionIdType = RobloxSubscriptionPurchaseApp.PurchaseClientSessionIdType.CurrencyTransferSessionId,
                    clientSessionId = v3,
                },
            },
    }

    React.useEffect(
        function()
            -- Line: 107
            -- upvalues: a1 (val), triggerOnClose (val), logCurrencyTransferCounter (upval), u2 (val)
            -- upvalues: CurrencyTransferTelemetry (upval), SharedFlags (upval), logRobuxTransferFlowEvent (upval)
            -- upvalues: RobuxTransferFlowEventName (upval), PromptState (upval), getCounterUserId (upval)
            -- upvalues: direction (val), InExpAmpWizardController (upval), AccessResponseEnum (upval), u15 (val)
            -- upvalues: TransferRetryOrigin (upval), acceptTransfer (upval), initiateTransfer (upval)
            -- upvalues: processTransfer (upval), u12 (val), TransferDirection (upval), u46 (val)
            -- upvalues: AmpWizardTransferConstants (upval)
            if not a1.ampFeatureCheck then
                triggerOnClose()
                return
            end

            logCurrencyTransferCounter(
                u2,
                CurrencyTransferTelemetry.CurrencyTransferSubscriptionUpsellWizardOpenedCounter,
                {recourseSurface = "subscription"}
            )

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(u2, RobuxTransferFlowEventName.subscription_upsell_wizard_opened)
            end

            local v1 = u2.getPromptState(false)
            u2.setPreviousPromptState(v1)
            u2.setPromptState(PromptState.Hidden)

            local v2 = getCounterUserId(u2, direction)
            local v3 = nil

            if v2 then
                v3 = {{name = "targetUser", type = "UserId", value = tostring(v2)}}
            end

            InExpAmpWizardController.OpenAmpWizardContainerInExp(
                a1.ampFeatureCheck,
                function(a1, a2)
                    -- Line: 136
                    -- upvalues: AccessResponseEnum (upval), logCurrencyTransferCounter (upval), u2 (upval)
                    -- upvalues: CurrencyTransferTelemetry (upval), SharedFlags (upval)
                    -- upvalues: logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval), u15 (upval)
                    -- upvalues: TransferRetryOrigin (upval), acceptTransfer (upval), initiateTransfer (upval)
                    -- upvalues: processTransfer (upval), u12 (upval), direction (upval), TransferDirection (upval)
                    -- upvalues: triggerOnClose (upval)
                    if a1 ~= AccessResponseEnum.Granted then
                        logCurrencyTransferCounter(
                            u2,
                            CurrencyTransferTelemetry.CurrencyTransferSubscriptionUpsellWizardResultDeniedCounter,
                            {recourseSurface = "subscription"}
                        )

                        if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                            logRobuxTransferFlowEvent(u2, RobuxTransferFlowEventName.subscription_upsell_wizard_result_denied)
                        end

                        triggerOnClose()

                        return
                    end

                    logCurrencyTransferCounter(
                        u2,
                        CurrencyTransferTelemetry.CurrencyTransferSubscriptionUpsellWizardResultGrantedCounter,
                        {recourseSurface = "subscription"}
                    )

                    if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                        logRobuxTransferFlowEvent(u2, RobuxTransferFlowEventName.subscription_upsell_wizard_result_granted)
                    end

                    local v1 = u2.getPreviousPromptState(false)

                    if v1 then
                        u2.setPromptState(v1)
                    end

                    if u15 == TransferRetryOrigin.AcceptTransfer then
                        acceptTransfer(u2)
                        return
                    end

                    if u15 == TransferRetryOrigin.InitiateTransfer then
                        initiateTransfer(u2)
                        return
                    end

                    if u15 == TransferRetryOrigin.ProcessTransfer then
                        processTransfer(u2, u12 or 0)
                        return
                    end

                    if direction == TransferDirection.Receive then
                        acceptTransfer(u2)
                        return
                    end

                    processTransfer(u2, u12 or 0)
                end,
                u46,
                AmpWizardTransferConstants.ENTRY_POINT_EVENT_CTX,
                v3,
                AmpWizardTransferConstants.NAMESPACE_NAME
            )
        end,
        {}
    )

    return React.createElement(
        React.Fragment,
        {}
    )
end