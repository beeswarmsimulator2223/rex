-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PendingState.PendingStateModalContainer
-- Decompile time: 14.41 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local AppChatNetworking = require(Parent.AppChatNetworking)
local Cryo = require(Parent.Cryo)
local LuaAppNavigationContext = require(AppChat.LuaAppNavigationContext)
local React = require(Parent.React)
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local memo = React.memo
local useCallback = React.useCallback
local useContext = React.useContext
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useNavigation = require(Parent.Navigation).useNavigation
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local AccessResponseEnum = require(Parent.AmpUpsell).AmpEnums.AccessResponseEnum
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local FFlagAppChatUseSignalsForModals = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStore = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Stores.GetModalsStore)
local ModalConfiguration = require(AppChat.Models.ModalConfiguration)
local useConversationModal = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Hooks.useConversationModal)
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local refreshAllUnfilteredThreadsDetails = require(AppChat.Conversations.Thunks.refreshAllUnfilteredThreadsDetails)
local UnfilteredThreadsAMPFeatureName = require(AppChat.Components.UnfilteredThreadsAMPFeatureName)
local ConversationModal = require(script.Parent.Parent.ConversationModal.ConversationModal)
local u128 = {}

function u128.showNetworkErrorToast() -- Line: 52
end

function u128.onHeightChanged() -- Line: 53
end

local u131 = {pending_state_phone_verify = true, pending_state_ineligible = true}
local u132 = {
    pending_state_phone_verify = "ConversationPvUpsell",
    pending_state_ineligible = "ConversationIneligibleModal",
}

function PendingStateModalContainer(a1)
    -- Line: 67
    -- upvalues: Cryo (val), u128 (val), useLocalUserId (val), useAnalytics (val), useContext (val)
    -- upvalues: LuaAppNavigationContext (val), useNavigation (val), useDispatch (val)
    -- upvalues: FFlagAppChatUseSignalsForModals (val), useConversationModal (val), GetModalsStore (val)
    -- upvalues: ModalConfiguration (val), useSelector (val), getDeepValue2 (val), u132 (val), u131 (val)
    -- upvalues: useEffectOnMount (val), useEffect (val), AppChatNetworking (val), useCallback (val), AppPage (val)
    -- upvalues: UnfilteredThreadsAMPFeatureName (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateBack (val), AccessResponseEnum (val), refreshAllUnfilteredThreadsDetails (val)
    -- upvalues: NavigateDown (val), React (val), ConversationModal (val)
    -- types: a1: table
    local v1
    local u6 = Cryo.Dictionary.union(u128, a1)
    local u8 = useLocalUserId()
    local u10 = useAnalytics()
    local u13 = useContext(LuaAppNavigationContext)
    local u15 = useNavigation()
    local u17 = useDispatch()
    local modal_variant = (if not FFlagAppChatUseSignalsForModals then useSelector(function(a1) -- Line: 80; upvalues: getDeepValue2 (upval), u6 (val)
        return getDeepValue2(a1, (("ChatAppReducer.Modals.pendingStateModals.%*"):format(u6.conversationId)))
    end) or {} else useConversationModal(GetModalsStore(false).getPendingStateModals, u6.conversationId) or ModalConfiguration.defaultPendingStateModal).modal_variant
    local u42 = getDeepValue2(v1, "modal_layout.id")
    local u46 = getDeepValue2(v1, "modal_layout.seen_record_action")
    local u48 = u132[modal_variant]
    local u50 = u131[modal_variant]
    local v2 = getDeepValue2(v1, "modal_layout.buttons")
    local v3 = v2 and v2[1]
    local v4 = v2 and v2[2]

    useEffectOnMount(function() -- Line: 93; upvalues: u10 (val), u50 (val), u48 (val), u6 (val)
        if u10 and u50 and u48 then
            u10.fireAnalyticsEvent(
                ("%*Rendered"):format(u48),
                {conversationId = u6.conversationId}
            )
        end
    end)

    local v5 = {u17, u50, u46, u42, u6.conversationId}
    useEffect(
        function() -- Line: 102; upvalues: u50 (val), u17 (val), AppChatNetworking (upval), u46 (val), u42 (val)
            if u50 then
                u17(AppChatNetworking.rodux.RecordModalSequenceResponse.API(u46, "pending_state_modal", u42)):catch(function(a1)
                    -- Line: 110
                    warn("Error in PendingStateModalContainer -> RecordModalSequenceResponse seen: " .. tostring(a1))
                end)
            end
        end,
        v5
    )

    v5 = {u17}
    local u99 = useCallback(
        function(a1, a2) -- Line: 124; upvalues: u17 (val), AppChatNetworking (upval)
            return u17(AppChatNetworking.rodux.RemoveUserFromConversation.API(a2, a1))
        end,
        v5
    )
    local v6 = {u13, u10, u48, u6.conversationId, u15}
    local v7 = useCallback(
        function() -- Line: 128; upvalues: u10 (val), u48 (val), u6 (val), u15 (val), u13 (val)
            if u10 and u48 then
                u10.fireAnalyticsEvent(
                    ("%*LearnMoreClicked"):format(u48),
                    {conversationId = u6.conversationId}
                )
            end

            if u15 then
                u13.navigateToUnfilteredThreadsLearnMore(u15.navigate)
                return
            end

            u13.navigateToUnfilteredThreadsLearnMore()
        end,
        v6
    )
    local v8 = {u17, u48, u10, u6.conversationId}
    v5 = useCallback(
        function()
            -- Line: 140
            -- upvalues: u10 (val), u48 (val), u6 (val), AppPage (upval), UnfilteredThreadsAMPFeatureName (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u17 (val), NavigateBack (upval)
            -- upvalues: AccessResponseEnum (upval), refreshAllUnfilteredThreadsDetails (upval), NavigateDown (upval)
            if u10 and u48 then
                u10.fireAnalyticsEvent(
                    ("%*ContinueClicked"):format(u48),
                    {conversationId = u6.conversationId}
                )
            end

            local v1 = {
                name = AppPage.AmpWizardContainer,
                extraProps = {
                    featureName = UnfilteredThreadsAMPFeatureName,
                    completionCallback = function(a1, a2)
                        -- Line: 150
                        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u17 (upval)
                        -- upvalues: NavigateBack (upval), AccessResponseEnum (upval), u10 (upval), u48 (upval)
                        -- upvalues: u6 (upval), refreshAllUnfilteredThreadsDetails (upval)
                        if not FFlagSignalsNavP3Dispatch then
                            u17(NavigateBack(true))
                        else
                            NavigationCommands.back(true)
                        end

                        if a1 ~= AccessResponseEnum.Granted then
                            if u10 and u48 then
                                u10.fireAnalyticsEvent(
                                    ("%*Failed"):format(u48),
                                    {conversationId = u6.conversationId}
                                )
                            end

                            return
                        end

                        if u10 and u48 then
                            u10.fireAnalyticsEvent(
                                ("%*Succeeded"):format(u48),
                                {conversationId = u6.conversationId}
                            )
                        end

                        u17(refreshAllUnfilteredThreadsDetails(u6.conversationId))
                    end,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u17(NavigateDown(v1))
        end,
        v8
    )
    local v9 = {u8, u6.conversationId, u48, u10, u99, u6.showNetworkErrorToast}
    v6 = useCallback(
        function() -- Line: 181; upvalues: u10 (val), u48 (val), u6 (val), u99 (val), u8 (val)
            if u10 and u48 then
                u10.fireAnalyticsEvent(
                    ("%*LeftGroup"):format(u48),
                    {conversationId = u6.conversationId}
                )
            end

            if u6.conversationId then
                (u99(u8, u6.conversationId)):catch(function() -- Line: 189; upvalues: u6 (upval)
                    u6.showNetworkErrorToast()
                end)
            end
        end,
        v9
    )
    v8 = {pending_state_phone_verify = v5, pending_state_ineligible = v7}
    v9 = v8[modal_variant]

    if not u50 then
        if modal_variant ~= "none" and modal_variant ~= nil and not u131[modal_variant] then
            warn("Unsupported PendingStateModal variant: " .. modal_variant)
        end

        return nil
    end

    local createElement = React.createElement
    local v10 = {bodyText = getDeepValue2(v1, "modal_layout.body.text")}
    v10.acceptText = if not v4 then nil else if not v9 then nil else v4.text
    v10.denyText = if not v3 then nil else v3.text
    v10.layoutOrder = u6.layoutOrder
    v10.onAccepted = v9
    v10.onDenied = v6
    v10.onHeightChanged = u6.onHeightChanged

    return createElement(ConversationModal, v10)
end

return memo(PendingStateModalContainer)