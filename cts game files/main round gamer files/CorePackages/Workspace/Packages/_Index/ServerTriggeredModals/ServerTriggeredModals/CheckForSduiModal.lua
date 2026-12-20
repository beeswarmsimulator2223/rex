-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.CheckForSduiModal
-- Decompile time: 8.37 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local CentralOverlay = require(Parent.CentralOverlay)
local DeepLink = require(Parent.DeepLink)
local useSignalState = require(Parent.SignalsReact).useSignalState
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local RoactServiceTags = require(Parent.RoactServiceTags)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNavigation = require(Parent.RoactNavigation)
local SharedFlags = require(Parent.SharedFlags)
local NotificationsUpsell = require(Parent.NotificationsUpsell)
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local useModalSignalStore = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local Logger = require(ServerTriggeredModals.Logger)
local EntryPoint = require(ServerTriggeredModals.EntryPoint)
local fetchModalMetadata = require(ServerTriggeredModals.fetchModalMetadata)
local useHandleCustomModalCallback = require(ServerTriggeredModals.useHandleCustomModalCallback)
local FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals = SharedFlags.FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals
local FFlagEnableDeepLinkHistoryWithModalAPI = SharedFlags.FFlagEnableDeepLinkHistoryWithModalAPI
local FFlagSignalsNavP3hMisc = SharedFlags.FFlagSignalsNavP3hMisc
local withNavigationFocusIgnoringNavigation = if not FFlagSignalsNavP3hMisc then
    nil
else
    require(Parent.RobloxAppNavigation).withNavigationFocusIgnoringNavigation
local u76 = game:DefineFastInt("ServerTriggeredModalTrafficPercent", 0)
local u82 = game:DefineFastFlag("LuaAppAvoidPushUpsellConflicts", false)

local function CheckForSduiModal(a1)
    -- Line: 40
    -- upvalues: useRoactService (val), RoactServiceTags (val), useDispatch (val), useModalSignalStore (val)
    -- upvalues: useSignalState (val), EntryPoint (val), FFlagEnableDeepLinkHistoryWithModalAPI (val), DeepLink (val)
    -- upvalues: u82 (val), React (val), FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals (val)
    -- upvalues: useHandleCustomModalCallback (val), NotificationsUpsell (val), Logger (val), u76 (val)
    -- upvalues: fetchModalMetadata (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- types: a1: table
    local u4 = useRoactService(RoactServiceTags.RoactNetworking)
    local u6 = useDispatch()
    local u8 = useModalSignalStore()
    local u14 = useSignalState(u8.getMetadataGetter(EntryPoint.HomepageLaunch))
    local u20 = useSignalState(u8.getHasShownGetter(EntryPoint.HomepageLaunch))
    local u32 = nil

    if FFlagEnableDeepLinkHistoryWithModalAPI then
        u32 = useSignalState((DeepLink.DeepLinkLuaReceiverStatusStore(false)).getDeepLinkLuaPostAuthReceiverStatus)
    end

    local u41 = nil
    local u42 = nil

    if u82 then
        local v1, v2 = React.useState(false)
        u41 = v1
        u42 = v2
    end

    local u51 = nil
    local u52 = nil

    if u82 then
        local v3, v4 = React.useState(false)
        u51 = v3
        u52 = v4
    end

    local isFocused = a1.isFocused
    local u66 = if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then
        nil
    else
        useHandleCustomModalCallback(EntryPoint.HomepageLaunch, u4)

    if u82 then
        React.useEffect(
            function() -- Line: 71; upvalues: u52 (ref), NotificationsUpsell (upval), u42 (ref), Logger (upval)
                u52(true)

                ;(((NotificationsUpsell.setupPushNotificationsUpsell.ShouldShowUpsell(NotificationsUpsell.NotificationsUpsellConstants.ModalKey.PushUpsellHome, false)):andThen(function(a1)
                    -- Line: 75
                    -- upvalues: u42 (upval)
                    if not a1 then
                        return
                    end

                    u42(true)
                end)):catch(function(a1) -- Line: 81; upvalues: Logger (upval)
                    Logger:error((("Failed to evaluate push upsell: %*"):format(a1)))
                end)):finally(function() -- Line: 84; upvalues: u52 (upval)
                    u52(false)
                end)
            end,
            {}
        )
    end

    local v5 = {u4, if not FFlagEnableDeepLinkHistoryWithModalAPI then nil else u32}
    React.useEffect(
        function()
            -- Line: 90
            -- upvalues: u76 (upval), FFlagEnableDeepLinkHistoryWithModalAPI (upval), u32 (ref), DeepLink (upval)
            -- upvalues: fetchModalMetadata (upval), u4 (val), EntryPoint (upval), Logger (upval)
            if u76 <= math.random(0, 99) then
                return
            end

            if FFlagEnableDeepLinkHistoryWithModalAPI
                and u32 ~= DeepLink.DeepLinkLuaPostAuthReceiverStatus.Ready then
                return
            end

            local u18 = (fetchModalMetadata(u4, EntryPoint.HomepageLaunch)):catch(function(a1)
                -- Line: 101
                -- upvalues: Logger (upval)
                Logger:error((("Failed to fetch modal metadata for home page launch: %*"):format(a1)))
            end)

            return function() -- Line: 105; upvalues: u18 (val)
                u18:cancel()
            end
        end,
        v5
    )

    v5 = {
        u20,
        u14,
        isFocused,
        u6,
        if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then nil else u66,
        if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then nil else u8,
        if not u82 then nil else u51,
        if not u82 then nil else u41,
    }
    React.useEffect(
        function()
            -- Line: 111
            -- upvalues: u20 (val), u14 (val), isFocused (val), u82 (upval), u51 (ref), u41 (ref), u8 (val)
            -- upvalues: EntryPoint (upval), FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals (upval), u66 (val)
            -- upvalues: u6 (val), SetCentralOverlay (upval), CentralOverlayType (upval)
            if u20 or not u14 or not isFocused then
                return
            end

            if not u82 then
                u8.setHasShown(EntryPoint.HomepageLaunch, true)

                if FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then
                    if u14.isCustomHandler then
                        u66(u14)
                        return
                    end

                    u6(
                        SetCentralOverlay(
                            CentralOverlayType.SduiModal,
                            {
                                sduiComponentConfig = u14.sduiConfig,
                                modalId = u14.modalId,
                                modalType = u14.modalType,
                            }
                        )
                    )

                    return
                end

                u6(
                    SetCentralOverlay(
                        CentralOverlayType.SduiModal,
                        {
                            sduiComponentConfig = u14.sduiConfig,
                            modalId = u14.modalId,
                            modalType = u14.modalType,
                        }
                    )
                )

                return
            end

            if not u51 and not u41 then
                u8.setHasShown(EntryPoint.HomepageLaunch, true)

                if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then
                    u6(
                        SetCentralOverlay(
                            CentralOverlayType.SduiModal,
                            {
                                sduiComponentConfig = u14.sduiConfig,
                                modalId = u14.modalId,
                                modalType = u14.modalType,
                            }
                        )
                    )
                    return
                end

                if u14.isCustomHandler then
                    u66(u14)
                    return
                end

                u6(
                    SetCentralOverlay(
                        CentralOverlayType.SduiModal,
                        {
                            sduiComponentConfig = u14.sduiConfig,
                            modalId = u14.modalId,
                            modalType = u14.modalType,
                        }
                    )
                )
            end
        end,
        v5
    )

    return nil
end

if FFlagSignalsNavP3hMisc then
    return withNavigationFocusIgnoringNavigation(CheckForSduiModal)
end

return React.memo((RoactNavigation.withNavigationFocus(CheckForSduiModal)))