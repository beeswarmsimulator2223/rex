-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenFaeTrialUpsellAction
-- Decompile time: 10.36 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local getSduiApiStore = require(Parent.SduiSharedUtilities).getSduiApiStore
local setPromptDismissedInPageScope = require(Parent.PromptsServerDrivenUi).setPromptDismissedInPageScope
local startFacialAgeEstimation = require(Parent.SocialUpsell).Thunks.startFacialAgeEstimation
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local SubscriptionGrantType = RobloxSubscriptionPurchaseApp.SubscriptionGrantType
local claimTrial = RobloxSubscriptionPurchaseApp.Network.claimTrial
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagRobloxPlusUpsellRefreshOnComplete = SharedFlags.FFlagRobloxPlusUpsellRefreshOnComplete
local FFlagSduiDismissPromptPageScope = SharedFlags.FFlagSduiDismissPromptPageScope
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u69 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "plus",
    base = (require(Parent.UrlBuilder)).UrlBase.WWW,
    query = {
        {name = "faeFreeTrialConfirmation", value = "true", optional = false},
        {name = "t", value = "{t}", optional = false},
    },
})

return function(a1, a2, a3)
    -- Line: 47
    -- upvalues: FFlagRobloxPlusUpsellRefreshOnComplete (val), AppPage (val), SurfaceName (val), SurfaceContext (val)
    -- upvalues: u69 (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: claimTrial (val), SubscriptionGrantType (val), getSduiApiStore (val)
    -- upvalues: FFlagSduiDismissPromptPageScope (val), setPromptDismissedInPageScope (val), SduiErrorType (val)
    -- upvalues: SduiActionType (val), SduiParseHelpers (val), startFacialAgeEstimation (val)
    local promptType
    local dispatch = a3.dependencies.dispatch
    local localization = a3.dependencies.localization
    local actionParams = FFlagRobloxPlusUpsellRefreshOnComplete and a1 and a1.actionParams or nil

    if not FFlagRobloxPlusUpsellRefreshOnComplete then
        promptType = nil
    else
        promptType = actionParams

        if promptType then
            promptType = actionParams.promptType
        end
    end

    local v1 = localization:Format("Feature.RobloxSubscription.Title.AgeCheckTrial")
    local v2 = localization:Format("Feature.RobloxSubscription.Description.AgeCheckTrial")
    local v3 = localization:Format("Feature.FAE.Action.Continue")
    local v4 = {
        name = AppPage.RobloxSubscriptionUpsell,
        extraProps = {
            purchaseUIOptions = {
                skipGuacPolicy = true,
                showLegalDisclosure = true,
                noPurchaseMethodRequired = true,
                title = v1,
                description = v2,
                ctaText = v3,
            },
            surfaceName = SurfaceName.HomepageFaeTrialBanner,
            surfaceContext = SurfaceContext.InApp,
            onCtaOverride = function(a1, a2)
                -- Line: 81
                -- upvalues: AppPage (upval), u69 (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
                -- upvalues: dispatch (val), NavigateDown (upval), claimTrial (upval), SubscriptionGrantType (upval)
                -- upvalues: FFlagRobloxPlusUpsellRefreshOnComplete (upval), getSduiApiStore (upval)
                -- upvalues: FFlagSduiDismissPromptPageScope (upval), promptType (val), a3 (val)
                -- upvalues: setPromptDismissedInPageScope (upval), SduiErrorType (upval), SduiActionType (upval)
                -- upvalues: SduiParseHelpers (upval), startFacialAgeEstimation (upval)
                local function openConfirmationWebview(a1)
                    -- Line: 82
                    -- upvalues: AppPage (upval), u69 (upval), FFlagSignalsNavP3Dispatch (upval)
                    -- upvalues: NavigationCommands (upval), dispatch (upval), NavigateDown (upval)
                    local v1 = {
                        name = AppPage.GenericWebPage,
                        detail = u69({t = tostring((os.time()))}),
                        extraProps = {title = "", onClose = a1},
                    }

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        return
                    end

                    dispatch(NavigateDown(v1))
                end

                dispatch(
                    startFacialAgeEstimation(
                        "FacialAgeEstimationHomepagePlusFreeTrialBanner",
                        function()
                            -- Line: 98
                            -- upvalues: claimTrial (upval), SubscriptionGrantType (upval), a1 (val)
                            -- upvalues: FFlagRobloxPlusUpsellRefreshOnComplete (upval), getSduiApiStore (upval)
                            -- upvalues: FFlagSduiDismissPromptPageScope (upval), promptType (upval), a3 (upval)
                            -- upvalues: setPromptDismissedInPageScope (upval), openConfirmationWebview (val)
                            -- upvalues: SduiErrorType (upval), SduiActionType (upval), SduiParseHelpers (upval)
                            ((claimTrial(SubscriptionGrantType.FaeFreeTrial)):andThen(function()
                                -- Line: 104
                                -- upvalues: a1 (upval), FFlagRobloxPlusUpsellRefreshOnComplete (upval)
                                -- upvalues: getSduiApiStore (upval), FFlagSduiDismissPromptPageScope (upval)
                                -- upvalues: promptType (upval), a3 (upval), setPromptDismissedInPageScope (upval)
                                -- upvalues: openConfirmationWebview (upval)
                                local u2 = a1

                                if FFlagRobloxPlusUpsellRefreshOnComplete then
                                    function u2()
                                        -- Line: 112
                                        -- upvalues: getSduiApiStore (upval), FFlagSduiDismissPromptPageScope (upval)
                                        -- upvalues: promptType (upval), a3 (upval)
                                        -- upvalues: setPromptDismissedInPageScope (upval), a1 (upval)
                                        local dismissEntry = getSduiApiStore().dismissEntry

                                        if not FFlagSduiDismissPromptPageScope then
                                            if dismissEntry and typeof(promptType) == "string" then
                                                dismissEntry(promptType)
                                            end
                                        elseif typeof(promptType) == "string" then
                                            if dismissEntry then
                                                dismissEntry(promptType)
                                            end

                                            if typeof(a3.configKey) == "string"
                                                and a3.configKey ~= "" then
                                                setPromptDismissedInPageScope(a3.configKey, promptType)
                                            end
                                        end

                                        a1()
                                    end
                                end

                                task.delay(
                                    1,
                                    function() -- Line: 139; upvalues: openConfirmationWebview (upval), u2 (ref)
                                        openConfirmationWebview(u2)
                                    end
                                )
                            end)):catch(function(a1)
                                -- Line: 143
                                -- upvalues: a3 (upval), SduiErrorType (upval), SduiActionType (upval)
                                -- upvalues: SduiParseHelpers (upval)
                                a3.dependencies.logger.reportError(
                                    SduiErrorType.ActionNetworkRequestFailed,
                                    {
                                        name = SduiActionType.OpenFaeTrialUpsell,
                                        message = ("claimTrial failed: %*"):format((SduiParseHelpers.stringifyValue(a1))),
                                    },
                                    a3.appPage
                                )
                            end)
                        end,
                        a2,
                        "HomepagePlusFreeTrialBanner",
                        false,
                        true
                    )
                )
            end,
        },
    }

    if FFlagSignalsNavP3Dispatch then
        NavigationCommands.down(NavigationCommands.fromLegacyPage(v4))
        return
    end

    dispatch(NavigateDown(v4))
end