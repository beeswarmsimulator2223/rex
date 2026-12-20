-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.PlusUpsellSheetPrompt
-- Decompile time: 8.57 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local default = require(Parent.LinkingProtocol).LinkingProtocol.default
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Logger = require(ServerTriggeredModals.Logger)
local reportPromptImpression = require(ServerTriggeredModals.reportPromptImpression)
local sendModalImpressionEvent = require(Parent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)

require(script.Parent.Types.PromptsTypes)
require(ServerTriggeredModals.SignalStores.createModalSignalStore)
require(ServerTriggeredModals.EntryPoint)

local FFlagRobloxSubscriptionOnboardingSheet = (require(Parent.SharedFlags)).FFlagRobloxSubscriptionOnboardingSheet
local initiateRobloxSubscriptionPurchase = RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local RobloxPlusSheetKind = RobloxSubscriptionPurchaseApp.RobloxPlusSheetKind
local RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionPurchaseApp.RobloxSubscriptionFlowCompleteReason
local u73 = {}
local u76, u77 = Signals.createSignal(nil)

local function useIsScreenFocused() -- Line: 69; upvalues: React (val), RoactNavigation (val)
    local u4 = React.useContext(RoactNavigation.Context)
    local useState = React.useState
    local v1 = false

    if u4 ~= nil then
        v1 = u4.isFocused()
    end

    local v2, u13 = useState(v1)
    local v3 = {u4}

    React.useEffect(
        function() -- Line: 73; upvalues: u4 (val), u13 (val), RoactNavigation (upval)
            if u4 == nil then
                u13(false)
                return
            end

            local u10 = u4.addListener(
                RoactNavigation.Events.WillFocus,
                function() -- Line: 78; upvalues: u13 (upval)
                    u13(true)
                end
            )
            local u17 = u4.addListener(
                RoactNavigation.Events.WillBlur,
                function() -- Line: 81; upvalues: u13 (upval)
                    u13(false)
                end
            )

            u13(u4.isFocused())

            return function() -- Line: 86; upvalues: u10 (val), u17 (val)
                u10.remove()
                u17.remove()
            end
        end,
        v3
    )

    return v2
end

return {
    handlePromptsResponse = function(a1) -- Line: 50; upvalues: LocalUserIdStore (val), u73 (val), u77 (val)
        if type(a1) ~= "table" then
            return
        end

        local custom_prompts = a1.custom_prompts

        if type(custom_prompts) == "table" and custom_prompts.PlusUpsellSheetHomeLaunch ~= nil then
            local v1 = LocalUserIdStore.getCurrentUserId(false)

            if v1 ~= "" and not u73[v1] then
                u73[v1] = true
                u77(v1)
            end
        end
    end,
    usePlusUpsellSheetPrompt = function(a1)
        -- Line: 101
        -- upvalues: SignalsReact (val), u76 (val), useIsScreenFocused (val), useSelector (val), React (val)
        -- upvalues: PromptsEntryPoint (val), LocalUserIdStore (val), u77 (val)
        -- upvalues: FFlagRobloxSubscriptionOnboardingSheet (val), RobloxSubscriptionFlowCompleteReason (val)
        -- upvalues: default (val), initiateRobloxSubscriptionPurchase (val), RobloxPlusSheetKind (val)
        -- upvalues: SurfaceName (val), SurfaceContext (val), reportPromptImpression (val), Logger (val)
        -- upvalues: sendModalImpressionEvent (val)
        -- types: a1: table
        local entryPoint = a1.entryPoint
        local hasShownKey = a1.hasShownKey
        local modalSignalStore = a1.modalSignalStore
        local u7 = SignalsReact.useSignalState(u76)
        local u9 = useIsScreenFocused()
        local u12 = useSelector(function(a1) -- Line: 108
            return a1.CentralOverlay and a1.CentralOverlay.OverlayType
        end)
        local v1 = {entryPoint, u7, u9, u12, modalSignalStore, hasShownKey}

        React.useEffect(
            function()
                -- Line: 112
                -- upvalues: entryPoint (val), PromptsEntryPoint (upval), u7 (val), u9 (val), u12 (val), u76 (upval)
                -- upvalues: modalSignalStore (val), hasShownKey (val), LocalUserIdStore (upval), u77 (upval)
                -- upvalues: FFlagRobloxSubscriptionOnboardingSheet (upval)
                -- upvalues: RobloxSubscriptionFlowCompleteReason (upval), default (upval)
                -- upvalues: initiateRobloxSubscriptionPurchase (upval), RobloxPlusSheetKind (upval)
                -- upvalues: SurfaceName (upval), SurfaceContext (upval), reportPromptImpression (upval), Logger (upval)
                -- upvalues: sendModalImpressionEvent (upval)
                if entryPoint == PromptsEntryPoint.HomepageLaunch and u7 ~= nil then
                    if u9 and u12 == nil then
                        if (u76(false)) ~= u7 then
                            return
                        end

                        local v1 = modalSignalStore.getHasShownGetter(hasShownKey)

                        if not v1(false) then
                            v1 = modalSignalStore.getMetadataGetter(hasShownKey)

                            if not v1(false) then
                                if u7 ~= LocalUserIdStore.getCurrentUserId(false) then
                                    u77(nil)
                                    return
                                end

                                u77(nil)
                                modalSignalStore.setHasShown(hasShownKey, true)

                                v1 = if not FFlagRobloxSubscriptionOnboardingSheet then
                                    nil
                                else
                                    {
                                        onFlowComplete = function(a1)
                                            -- Line: 141
                                            -- upvalues: RobloxSubscriptionFlowCompleteReason (upval), default (upval)
                                            if a1
                                                ~= RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
                                                return
                                            end

                                            default:detectURL("roblox://navigation/plus_onboarding")
                                        end,
                                    }
                                initiateRobloxSubscriptionPurchase(
                                    {sheetKind = RobloxPlusSheetKind.TT},
                                    v1,
                                    nil,
                                    SurfaceName.HomepageLaunchPrompt,
                                    SurfaceContext.InApp
                                )

                                ;(reportPromptImpression("PlusUpsellSheetHomeLaunch", "PlusUpsellSheetHomeLaunch")):catch(function()
                                    -- Line: 160
                                    -- upvalues: Logger (upval)
                                    Logger:warning("Failed to report Plus upsell sheet prompt impression")
                                end)

                                sendModalImpressionEvent("PlusUpsellSheetHomeLaunch", "PlusUpsellSheetHomeLaunch")
                            end
                        end
                    end
                end
            end,
            v1
        )
    end,
    resetForTests = function() -- Line: 167; upvalues: u73 (val), u77 (val)
        table.clear(u73)
        u77(nil)
    end,
}