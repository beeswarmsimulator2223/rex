-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.OSA.GroupOSADialog
-- Decompile time: 37.85 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local DateTime = require(Parent.Time).DateTime
local Constants = require(AppChat.Constants)
local Conversation = require(AppChat.Models.Conversation)
local u30 = (require(AppChat.Logger)):new(script.Name)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local ReceivedConversation = require(AppChat.Conversations.Actions.ReceivedConversation)
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local useRecordModalSequenceResponseForConversation = require(AppChat.Hooks.useRecordModalSequenceResponseForConversation)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local BadgeVariant = Foundation.Enums.BadgeVariant
local Orientation = Foundation.Enums.Orientation
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local u86 = {}
u86[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u86[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local Responsive = require(Parent.Responsive)
local useLastInput = Responsive.useLastInput
local UserRow = require(Parent.UserList).UserRow
local UserProfiles = require(Parent.UserProfiles)
local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
local getCombinedNameFromId = UserProfiles.Selectors.getCombinedNameFromId
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local useEffect = React.useEffect
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local AppChatNetworking = require(Parent.AppChatNetworking)
local API = AppChatNetworking.rodux.GetConversationDetails.API
local API_2 = AppChatNetworking.rodux.RemoveUserFromConversation.API
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local AppTelemetryLayer = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local ConversationListOverlayTelemetry = require(AppChat.Components.OSA.ConversationListOverlayTelemetry)
local ModalTelemetry = require(AppChat.Components.ModalTelemetry)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local shouldShowU13ChatOptInForConversation = require(AppChat.Utils.shouldShowU13ChatOptInForConversation)
local FFlagAppChatEnableU13ChatOptIn = require(Parent.SharedFlags).FFlagAppChatEnableU13ChatOptIn
local FFlagFriendsChatEnableConversationConsent = require(Parent.SharedFlags).FFlagFriendsChatEnableConversationConsent
local FFlagAppChatUseUserProfileHydration = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local useProfileName = require(AppChat.Hooks.useProfileName)
local DataStatus = require(Parent.DataHydration).DataStatus
local u200 = game:DefineFastString("AppChatGroupOsaViewDetailsUrl", "https://en.help.roblox.com/hc/en-us/articles/360000432483-Party-chat-In-App")
local InlineRichText = require(Parent.InlineRichText)
local Renderer = InlineRichText.Renderer
local LinkBehavior = InlineRichText.Enums.LinkBehavior
local useAppPolicy = require(AppChat.Hooks.useAppPolicy)
local u215 = 0 < game.PlaceId
local u216 = {title = ""}
local ConversationListOverlay = Constants.ModalSequence.ConversationListOverlay
local OsaContextCard = Constants.OptInVariant.OsaContextCard
local Accept = Constants.ModalAction.Accept
local u224 = {disablePortal = false, hasBackdrop = true, dialogSize = DialogSize.Medium}

function u224.onClose() -- Line: 123
end

function u224.onJoin() -- Line: 124
end

function u224.onDecline() -- Line: 125
end

local function resolveModalVariant(a1, a2)
    -- Line: 128
    -- upvalues: shouldShowU13ChatOptInForConversation (val), Constants (val), OsaContextCard (val)
    if a1 then
        return a1
    end

    if shouldShowU13ChatOptInForConversation(a2) then
        return Constants.OptInVariant.ChatOptInInfoCard
    end

    return OsaContextCard
end

return function(a1)
    -- Line: 142
    -- upvalues: Cryo (val), u224 (val), FFlagAppChatEnableU13ChatOptIn (val), OsaContextCard (val), useDispatch (val)
    -- upvalues: useStore (val), useLocalUserId (val), useTokens (val), useAppPolicy (val), React (val), u215 (val)
    -- upvalues: LinkBehavior (val), useEffect (val), useTelemetry (val), AppTelemetryLayer (val)
    -- upvalues: ConversationListOverlayTelemetry (val), SquadExternalContractContext (val)
    -- upvalues: useGetConversationFromId (val), u216 (val), shouldShowU13ChatOptInForConversation (val)
    -- upvalues: Constants (val), FFlagFriendsChatEnableConversationConsent (val), API (val), u30 (val)
    -- upvalues: GetConversationStore (val), ReceivedConversation (val), ConversationRoduxSeed (val), useSelector (val)
    -- upvalues: getDeepValue2 (val), AppChatNetworking (val), FFlagAppChatUseUserProfileHydration (val)
    -- upvalues: useProfileName (val), useUserProfilesFetch (val), UserProfiles (val), DateTime (val), DataStatus (val)
    -- upvalues: getCombinedNameFromId (val), Conversation (val), useLocalization (val), u200 (val), UserRow (val)
    -- upvalues: Foundation (val), BadgeVariant (val), ModalTelemetry (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u86 (val)
    -- upvalues: useDefaultFocusBehavior (val), useLastInput (val), Responsive (val), SquadPromptType (val)
    -- upvalues: useRecordModalSequenceResponseForConversation (val), Accept (val), ConversationListOverlay (val)
    -- upvalues: API_2 (val), Skeleton (val), Radius (val), Dialog (val), Renderer (val), Orientation (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local loading, v1
    local u6 = Cryo.Dictionary.union(u224, a1)
    local modalVariant = if not FFlagAppChatEnableU13ChatOptIn then OsaContextCard else u6.modalVariant
    local u11 = useDispatch()
    local u13 = useStore()
    local u15 = useLocalUserId()
    local u17 = useTokens()
    local u20 = useAppPolicy(function(a1) -- Line: 153
        return a1.getWebViewSupport()
    end)
    local v2 = {u20}
    local u26 = React.useMemo(
        function() -- Line: 156; upvalues: u20 (val), u215 (upval), LinkBehavior (upval)
            return {
                evaluateLinkBehavior = function(a1, a2) -- Line: 158; upvalues: u20 (upval), u215 (upval), LinkBehavior (upval)
                    if u20 and not u215 then
                        return LinkBehavior.Webview
                    end

                    return LinkBehavior.Hide
                end,
            }
        end,
        v2
    )
    local u30_2, u31 = React.useState(false)

    useEffect(
        function() -- Line: 169; upvalues: u31 (val)
            return function() -- Line: 170; upvalues: u31 (upval)
                u31(false)
            end
        end,
        {}
    )

    local u39 = useTelemetry(AppTelemetryLayer.Context)
    local v3 = {u39, u6.impressionId, u6.conversationId, modalVariant}

    useEffect(
        function()
            -- Line: 176
            -- upvalues: u39 (val), ConversationListOverlayTelemetry (upval), modalVariant (ref), u6 (val)
            u39.emit(
                ConversationListOverlayTelemetry.Events.ModalRendered,
                {
                    modalVariant = modalVariant,
                    conversationId = u6.conversationId,
                    impressionId = u6.impressionId,
                }
            )
        end,
        v3
    )

    local u53 = React.useContext(SquadExternalContractContext)
    local u56 = useGetConversationFromId(u6.conversationId)
    local u58 = u56

    if not u58 then
        u58 = u216
    end

    if FFlagAppChatEnableU13ChatOptIn then
        local v4 = modalVariant

        if v4 then
            modalVariant = v4
        elseif not shouldShowU13ChatOptInForConversation(u58) then
            modalVariant = OsaContextCard
        else
            modalVariant = Constants.OptInVariant
            modalVariant = modalVariant.ChatOptInInfoCard
        end
    end

    local v5 = {u11, u6.conversationId, u56, u6.onClose}
    useEffect(
        function()
            -- Line: 191
            -- upvalues: u6 (val), u56 (val), FFlagFriendsChatEnableConversationConsent (upval), u11 (val), API (upval)
            -- upvalues: u30 (upval), GetConversationStore (upval), ReceivedConversation (upval)
            -- upvalues: ConversationRoduxSeed (upval)
            if u6.conversationId and not u56 then
                if not FFlagFriendsChatEnableConversationConsent then
                    (u11((API(u6.conversationId)))):catch(function(a1) -- Line: 196; upvalues: u30 (upval), u6 (upval)
                        u30:warning("Error fetching conversation in GroupOSADialog: " .. (tostring(a1)))
                        u6.onClose()
                    end)
                    return
                end

                local u21 = GetConversationStore(false).getConversation(u6.conversationId, false)

                if u21 then
                    u11(ReceivedConversation(ConversationRoduxSeed.normalizeStoreConversationForRodux(u21)))
                end

                if not ConversationRoduxSeed.isFriendsPlaceholderConversationId(u6.conversationId) then
                    (u11((API(u6.conversationId)))):catch(function(a1)
                        -- Line: 217
                        -- upvalues: u30 (upval), u21 (val), u6 (upval)
                        u30:warning("Error fetching conversation in GroupOSADialog: " .. (tostring(a1)))

                        if u21 == nil then
                            u6.onClose()
                        end
                    end)
                end
            end
        end,
        v5
    )

    local source = u58.source
    local u91 = useSelector(function(a1) -- Line: 229; upvalues: getDeepValue2 (upval), u6 (val)
        return getDeepValue2(a1, (("ChatAppReducer.ParticipantMetadata.%*"):format(u6.conversationId or "")))
    end)
    local v6 = {u11, u6.conversationId, source}

    useEffect(
        function() -- Line: 233; upvalues: source (val), u6 (val), u11 (val), AppChatNetworking (upval), u30 (upval)
            if source == "channels" and u6.conversationId ~= nil then
                (u11(
                    (AppChatNetworking.rodux.GetConversationsParticipantsMetadata.API({u6.conversationId}))
                )):catch(function() -- Line: 239; upvalues: u30 (upval)
                    u30:warning("Error in GroupOSADialog -> GetConversationsParticipantsMetadata")
                end)
            end
        end,
        v6
    )

    v6 = {u91}
    local u104 = React.useMemo(
        function() -- Line: 244; upvalues: u91 (ref)
            if not u91 then
                return nil
            end

            for i, j in u91 do
                if j.isInviter then
                    return i
                end
            end

            return nil
        end,
        v6
    )
    local v7 = nil
    v6 = nil

    if not FFlagAppChatUseUserProfileHydration then
        v7 = useUserProfilesFetch({
            userIds = if not u104 then {} else {u104},
            query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
        })
    else
        v6 = useProfileName(u104)
    end

    local v8 = {u58, u15}
    local u137 = React.useMemo(
        function() -- Line: 268; upvalues: u58 (val), Cryo (upval), u15 (val)
            if u58 and u58.participants then
                return Cryo.List.filter(
                    u58.participants,
                    function(a1) -- Line: 272; upvalues: u15 (upval)
                        return (tostring(a1)) ~= u15
                    end
                )
            end

            return {}
        end,
        v8
    )
    local useMemo_4 = React.useMemo
    local v9 = {u58, u6.conversationId}
    local v10 = useMemo_4(
        function() -- Line: 278; upvalues: u58 (val), DateTime (upval), u30 (upval), u6 (val)
            if u58.createdAt then
                return DateTime.fromIsoDate(u58.createdAt):Format("MMM DD, YYYY")
            end

            u30:warning("Conversation createdAt not found for conversationId: " .. (tostring(u6.conversationId)))

            return " - "
        end,
        v9
    )
    local data = if not v7 then nil else v7.data
    local combinedName = if not FFlagAppChatUseUserProfileHydration then nil else v6.combinedName

    if not FFlagAppChatUseUserProfileHydration then
        loading = if not v7 then false else v7.loading
    else
        loading = false

        if v6.status == DataStatus.NotReady then
            loading = combinedName == nil
        end
    end

    local v11 = {u104, data, combinedName}
    local v12 = React.useMemo(
        function()
            -- Line: 292
            -- upvalues: FFlagAppChatUseUserProfileHydration (upval), combinedName (val), u104 (val), data (val)
            -- upvalues: getCombinedNameFromId (upval)
            if FFlagAppChatUseUserProfileHydration then
                return combinedName
            end

            if u104 and data then
                return getCombinedNameFromId(data, u104)
            end

            return nil
        end,
        v11
    )
    local v13 = u58.conversationType == Conversation.Type.MULTI_USER_CONVERSATION
    local u218 = useLocalization({
        titleText = "Feature.Chat.Heading.YouWereInvitedToGroup",
        joinButtonText = "Feature.Chat.Action.GroupOSAJoin",
        declineButtonText = "Feature.Chat.Action.GroupOSADoNotJoin",
        blockedText = "Feature.Chat.Label.Blocked",
        inviterTitleText = {"Feature.Chat.Heading.UserInvitedYouToJoinAGroup", combinedName = v12 or ""},
        inviterTitleTextOneToOne = {"Feature.Chat.Heading.UserInvitedYouToJoin", combinedName = v12 or ""},
        subtitleText = {"Feature.Chat.Description.ConversationInviteGroupCreatedOn", creation_date = v10},
        footerText = {"Feature.Chat.Description.OSAGroupDescriptionWithLinker", osaViewDetailsUrl = u200},
    })
    local useMemo_6 = React.useMemo
    local v14 = {u137, u91, u218.blockedText, u6.onViewUserProfile, u6.onClose}
    local u245 = useMemo_6(
        function()
            -- Line: 328
            -- upvalues: u137 (val), u91 (ref), u30 (upval), React (upval), UserRow (upval), u6 (val)
            -- upvalues: Foundation (upval), u218 (val), BadgeVariant (upval)
            local View, createElement, createElement_2, isBlocked, v1, v2, v3, v4, v5, v6
            local v7 = {}
            local v8 = nil
            local v9 = nil

            for i, j in u137, v8, v9 do
                local u14 = tostring(j)
                v5 = u91 and u91[u14]

                if not v5 then
                    u30:debug("Metadata not found for participant: " .. u14)
                end

                isBlocked = v5 and v5.isBlocked
                createElement = React.createElement
                v2 = {
                    layoutMode = "wide",
                    entityId = u14,
                    onActivated = if u6.onViewUserProfile == nil then
                        nil
                    else
                        function() -- Line: 346; upvalues: u6 (upval), u14 (val)
                            u6.onClose()

                            u6.onViewUserProfile(
                                u14,
                                {}
                            )
                        end,
                }
                v6 = createElement(UserRow, v2)
                v1 = "Participant_" .. u14
                createElement_2 = React.createElement
                View = Foundation.View
                v3 = {Row = v6}
                v4 = isBlocked
                    and React.createElement(
                        Foundation.View,
                        {tag = "position-center-right anchor-center-right auto-xy", ZIndex = 2},
                        {
                            BadgeContent = React.createElement(
                                Foundation.Badge,
                                {text = u218.blockedText, variant = BadgeVariant.Warning}
                            ),
                        }
                    )
                    or nil
                v3.Badge = v4
                v7[v1] = (createElement_2(
                    View,
                    {tag = "size-full-0 auto-y", LayoutOrder = i},
                    v3
                ))
            end

            return v7
        end,
        v14
    )
    local useCallback = React.useCallback
    local v15 = {u6.onClose, u39, u6.impressionId, u6.conversationId, modalVariant}
    local u272 = useCallback(
        function()
            -- Line: 380
            -- upvalues: u39 (val), ConversationListOverlayTelemetry (upval), modalVariant (ref), ModalTelemetry (upval)
            -- upvalues: u6 (val)
            u39.emit(
                ConversationListOverlayTelemetry.Events.ModalAction,
                {
                    modalVariant = modalVariant,
                    action = ModalTelemetry.Enums.ModalActions.Dismiss,
                    conversationId = u6.conversationId,
                    impressionId = u6.impressionId,
                }
            )

            u6.onClose()
        end,
        v15
    )
    local v16 = {u272}
    v16, v1 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 390
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u272 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 393; upvalues: u272 (upval)
                            u272()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v16
            ),
            eventMap = u86,
        }))
    )
    local v17 = useLastInput() == Responsive.Input.Directional
    local useCallback_2 = React.useCallback
    local v18 = {u53.setSquadPrompt, u13}
    local u322 = useCallback_2(
        function() -- Line: 415; upvalues: u53 (val), u13 (val), SquadPromptType (upval)
            u53.setSquadPrompt(
                u13,
                {hideCancelButton = true, promptType = SquadPromptType.Error}
            )
        end,
        v18
    )
    local u326 = useRecordModalSequenceResponseForConversation(u6.conversationId)
    local useCallback_3 = React.useCallback
    local v19 = {
        u6.onJoin,
        u6.onClose,
        u322,
        u326,
        u11,
        u6.conversationId,
        modalVariant,
        u39,
        u6.impressionId,
        u30_2,
    }
    v18 = useCallback_3(
        function()
            -- Line: 424
            -- upvalues: u30_2 (val), u31 (val), modalVariant (ref), ModalTelemetry (upval), u6 (val), u39 (val)
            -- upvalues: ConversationListOverlayTelemetry (upval), u326 (val), Accept (upval)
            -- upvalues: ConversationListOverlay (upval), Cryo (upval), u30 (upval), u322 (val)
            if u30_2 then
                return
            end

            u31(true)

            local u4 = {modalVariant = modalVariant}
            u4.action = ModalTelemetry.Enums.ModalActions.PrimaryCta
            u4.conversationId = u6.conversationId
            u4.impressionId = u6.impressionId

            u39.emit(ConversationListOverlayTelemetry.Events.ModalAction, u4)

            ;((u326(Accept, ConversationListOverlay, nil, modalVariant)):andThen(function()
                -- Line: 438
                -- upvalues: u39 (upval), ConversationListOverlayTelemetry (upval), Cryo (upval), u4 (val)
                -- upvalues: ModalTelemetry (upval), u6 (upval)
                u39.emit(
                    ConversationListOverlayTelemetry.Events.ModalActionResult,
                    Cryo.Dictionary.union(
                        u4,
                        {
                            actionResult = ModalTelemetry.Enums.ModalActionResults.Success,
                        }
                    )
                )

                u6.onJoin()
            end)):catch(function(a1)
                -- Line: 447
                -- upvalues: u39 (upval), ConversationListOverlayTelemetry (upval), Cryo (upval), u4 (val)
                -- upvalues: ModalTelemetry (upval), u30 (upval), u322 (upval), u6 (upval)
                u39.emit(
                    ConversationListOverlayTelemetry.Events.ModalActionResult,
                    Cryo.Dictionary.union(
                        u4,
                        {
                            actionResult = ModalTelemetry.Enums.ModalActionResults.Failure,
                        }
                    )
                )

                u30:warning((("Error in GroupOSADialog Join-> RecordModalSequenceResponse: %*"):format((tostring(a1)))))
                u322()
                u6.onClose()
            end)
        end,
        v19
    )
    local useCallback_4 = React.useCallback
    local v20 = {
        u6.onDecline,
        u6.onClose,
        u322,
        u11,
        u6.conversationId,
        modalVariant,
        u58,
        u15,
        u39,
        u6.impressionId,
        u30_2,
        u15,
    }
    local v21 = useCallback_4(
        function()
            -- Line: 473
            -- upvalues: u30_2 (val), u31 (val), modalVariant (ref), ModalTelemetry (upval), u6 (val), u39 (val)
            -- upvalues: ConversationListOverlayTelemetry (upval), u58 (val), Conversation (upval), u11 (val)
            -- upvalues: API_2 (upval), u15 (val), Cryo (upval), u30 (upval), u322 (val)
            if u30_2 then
                return
            end

            u31(true)

            local u4 = {modalVariant = modalVariant}
            u4.action = ModalTelemetry.Enums.ModalActions.SecondaryCta
            u4.conversationId = u6.conversationId
            u4.impressionId = u6.impressionId

            u39.emit(ConversationListOverlayTelemetry.Events.ModalAction, u4)

            if u6.conversationId then
                if u58.conversationType == Conversation.Type.MULTI_USER_CONVERSATION then
                    ((u11((API_2(u6.conversationId, u15)))):andThen(function()
                        -- Line: 490
                        -- upvalues: u39 (upval), ConversationListOverlayTelemetry (upval), Cryo (upval), u4 (val)
                        -- upvalues: ModalTelemetry (upval), u6 (upval)
                        u39.emit(
                            ConversationListOverlayTelemetry.Events.ModalActionResult,
                            Cryo.Dictionary.union(
                                u4,
                                {
                                    actionResult = ModalTelemetry.Enums.ModalActionResults.Success,
                                }
                            )
                        )

                        u6.onDecline()
                    end)):catch(function(a1)
                        -- Line: 499
                        -- upvalues: u39 (upval), ConversationListOverlayTelemetry (upval), Cryo (upval), u4 (val)
                        -- upvalues: ModalTelemetry (upval), u30 (upval), u322 (upval), u6 (upval)
                        u39.emit(
                            ConversationListOverlayTelemetry.Events.ModalActionResult,
                            Cryo.Dictionary.union(
                                u4,
                                {
                                    actionResult = ModalTelemetry.Enums.ModalActionResults.Failure,
                                }
                            )
                        )

                        u30:warning((("Error in GroupOSADialog Decline -> RemoveUserFromConversation: %*"):format((tostring(a1)))))
                        u322()
                        u6.onClose()
                    end)
                    return
                end

                u39.emit(
                    ConversationListOverlayTelemetry.Events.ModalActionResult,
                    Cryo.Dictionary.union(
                        u4,
                        {
                            actionResult = ModalTelemetry.Enums.ModalActionResults.Success,
                        }
                    )
                )

                u6.onDecline()
            end
        end,
        v20
    )
    v20 = false

    if u58.source == "channels" then
        v20 = u91 == nil
    end

    local v22 = false

    if u104 ~= nil then
        v22 = loading
    end

    local v23 = not u56 or v20 or v22
    local inviterTitleText = if not v12 then
        u218.titleText
    else
        if not v13 then u218.inviterTitleTextOneToOne else u218.inviterTitleText
    local v24 = {u17}
    local v25 = React.useMemo(
        function()
            -- Line: 553
            -- upvalues: React (upval), Foundation (upval), Skeleton (upval), u17 (val), Radius (upval)
            return React.createElement(
                Foundation.View,
                {tag = "col gap-medium size-full-0 auto-y margin-top-small"},
                {
                    Heading = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.new(0.6, 0, 0, u17.Size.Size_1100),
                            radius = Radius.Medium,
                        }
                    ),
                    Row1 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.new(1, 0, 0, u17.Size.Size_1200),
                            radius = Radius.Medium,
                        }
                    ),
                    Row2 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 3,
                            Size = UDim2.new(1, 0, 0, u17.Size.Size_1200),
                            radius = Radius.Medium,
                        }
                    ),
                    Row3 = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 4,
                            Size = UDim2.new(1, 0, 0, u17.Size.Size_1200),
                            radius = Radius.Medium,
                        }
                    ),
                    Footer = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 5,
                            Size = UDim2.new(1, 0, 0, u17.Size.Size_800),
                            radius = Radius.Medium,
                        }
                    ),
                }
            )
        end,
        v24
    )
    local useMemo_9 = React.useMemo
    local v26 = {
        u218.subtitleText,
        u218.footerText,
        u245,
        u17.Color.Content.Default,
        u17.Typography.BodyMedium,
        u26,
    }
    local v27 = useMemo_9(
        function()
            -- Line: 586
            -- upvalues: React (upval), Foundation (upval), Dialog (upval), u218 (val), u245 (val), Renderer (upval)
            -- upvalues: u17 (val), u26 (val)
            return React.createElement(
                Foundation.View,
                {tag = "col gap-medium size-full-0 auto-y"},
                {
                    DialogContentHeader = React.createElement(
                        Dialog.Text,
                        {LayoutOrder = 1, Text = u218.subtitleText}
                    ),
                    GroupMemberList = React.createElement(
                        Foundation.View,
                        {tag = "col size-full-0 auto-y", LayoutOrder = 2},
                        u245
                    ),
                    DialogContentFooter = React.createElement(
                        Renderer,
                        {
                            text = u218.footerText,
                            textStyle = u17.Color.Content.Default,
                            fontStyle = u17.Typography.BodyMedium,
                            linkerOptions = u26,
                            wrapperProps = {tag = "size-full-0 auto-y", LayoutOrder = 3},
                        }
                    ),
                }
            )
        end,
        v26
    )
    local createElement = React.createElement
    local Root = Dialog.Root
    local v28 = {
        ref = v1,
        size = u6.dialogSize,
        onClose = if not v17 then u272 else nil,
        hasBackdrop = u6.hasBackdrop,
        disablePortal = u6.disablePortal,
    }
    local v29 = {
        DialogTitle = not v23
            and React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = inviterTitleText}
            ),
    }
    local v30 = if not v23 then v27 else v25
    v29.DialogContent = React.createElement(
        Dialog.Content,
        {LayoutOrder = 2},
        v30
    )
    local v31 = not v23

    if v31 then
        v31 = React.createElement(
            Dialog.Actions,
            {
                LayoutOrder = 3,
                orientation = Orientation.Vertical,
                actions = {
                    {
                        text = u218.joinButtonText,
                        variant = ButtonVariant.Emphasis,
                        ref = v16,
                        onActivated = v18,
                        isDisabled = u30_2,
                    },
                    {
                        text = u218.declineButtonText,
                        variant = ButtonVariant.Standard,
                        onActivated = v21,
                        isDisabled = u30_2,
                    },
                },
            }
        )
    end

    v29.DialogActions = v31

    return (createElement(Root, v28, v29))
end