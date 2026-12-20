-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadRegroupPromptEventReceiver
-- Decompile time: 21.04 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent

require(Parent.RoduxSquads)

local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local getRbxthumbWithTypeSizeAndOptions = require(Parent.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = require(Parent.UserLib).Utils.Constants
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local Constants_2 = require(SquadsCore.Common.Constants)
local Cryo = require(Parent.Cryo)
local SquadRegroupExperimentation = require(Parent.SocialExperiments).SquadRegroupExperimentation
local SquadExperienceInviteSource = require(SquadsCore.Enums.SquadExperienceInviteSource)
local SquadToastActionsAndStates = require(SquadsCore.Enums.SquadToastActionsAndStates)
local EventNames = require(SquadsCore.Analytics.EventNames)
local SquadRegroupEntryPoint = require(SquadsCore.Enums.SquadRegroupEntryPoint)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local RegroupPromptNotificationState = require(SquadsCore.Utils.RegroupPromptNotificationState)
local Logger = require(SquadsCore.Logger)
local serializeTable = require(SquadsCore.Utils.serializeTable)
local setRegroupPromptShown = require(SquadsCore.Thunks.setRegroupPromptShown)
local GetSquadExperienceInviteStore = require(SquadsCore.Stores.GetSquadExperienceInviteStore)
local GuiService = game:GetService("GuiService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local u115 = game:DefineFastInt("SquadRegroupPromptDebounceTimeMs", 20000)
local FFlagUseSignalsForSquadExperienceInvite = require(Parent.SharedFlags).FFlagUseSignalsForSquadExperienceInvite
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u132 = DataHydration.Presence.PresenceStore.get()
local normalizePresenceRawData = DataHydration.Presence.normalizePresenceRawData
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 48
    -- upvalues: React (val), SquadExternalContractContext (val), useLocalization (val), useDispatch (val)
    -- upvalues: useLocalUserId (val), Cryo (val), Signals (val), u132 (val), useSignalState (val)
    -- upvalues: FFlagUseSignalsForSquadExperienceInvite (val), useSelector (val), u115 (val), Dash (val)
    -- upvalues: GetSquadExperienceInviteStore (val), PresenceType (val), SquadRegroupExperimentation (val)
    -- upvalues: GuiService (val), EventNames (val), RbxAnalyticsService (val), SquadToastActionsAndStates (val)
    -- upvalues: SquadRegroupEntryPoint (val), RegroupPromptNotificationState (val), Logger (val), serializeTable (val)
    -- upvalues: SquadExperienceInviteSource (val), setRegroupPromptShown (val), RealtimeDelivery (val)
    -- upvalues: Constants_2 (val), normalizePresenceRawData (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    local v1
    local u4 = React.useContext(SquadExternalContractContext)
    local u7 = useLocalization({
        RegroupPromptTitle = "Notifications.SquadRegroupPrompt.ToastLabel.ContinuePlayingTogether",
        RegroupPromptBody = "Notifications.SquadRegroupPrompt.ToastLabel.JoinANewServer",
        Dismiss = "Notifications.SquadRegroupPrompt.ToastAction.Dismiss",
        Join = "Notifications.SquadRegroupPrompt.ToastAction.Join",
    })
    local u9 = useDispatch()
    local u14 = tonumber((useLocalUserId())) or 0
    local u18 = React.useRef(false)
    local useMemo = React.useMemo
    local v2 = {a1.currentSquadMembers}
    local u24 = useMemo(
        function() -- Line: 62; upvalues: Cryo (upval), a1 (val)
            return Cryo.List.map(
                a1.currentSquadMembers,
                function(a1) -- Line: 63
                    return a1.userId
                end
            )
        end,
        v2
    )
    local useMemo_2 = React.useMemo
    local v3 = {a1.currentSquadMembers}
    local u30 = useMemo_2(
        function() -- Line: 68; upvalues: a1 (val)
            local v1 = {}

            for i, v in ipairs(a1.currentSquadMembers) do
                v1[(tostring(v.userId))] = true
            end

            return v1
        end,
        v3
    )
    local v4 = {u24}
    local u39 = useSignalState(
        (React.useMemo(
            function() -- Line: 78; upvalues: Signals (upval), u24 (val), u132 (upval)
                return Signals.createComputed(function(a1) -- Line: 79; upvalues: u24 (upval), u132 (upval)
                    local v1
                    local v2 = {}

                    for i, v in ipairs(u24) do
                        v1 = tostring(v)
                        v2[v1] = (u132.GetPresenceByUserId(v1).data(a1))
                    end

                    return v2
                end)
            end,
            v4
        ))
    )
    local v5 = {u9, u24, u14}
    local u47 = React.useCallback(
        function() -- Line: 93; upvalues: u24 (val), u132 (upval)
            for i, v in ipairs(u24) do
                u132.RefreshPresenceByUserId((tostring(v)))
            end
        end,
        v5
    )
    local u51 = React.useRef(true)

    React.useEffect(
        function() -- Line: 100; upvalues: u51 (val), u47 (val)
            u51.current = true
            u47()

            return function() -- Line: 104; upvalues: u51 (upval)
                u51.current = false
            end
        end,
        {}
    )

    v5 = React.useCallback(
        function(a1) -- Line: 109
            if a1.Squad and a1.Squad.Squad then
                return a1.Squad.Squad.currentExperienceInvite
            end

            return nil
        end,
        {}
    )
    local v6 = if not FFlagUseSignalsForSquadExperienceInvite then useSelector(v5) else nil
    local u70 = React.useRef(nil)
    u70.current = v6
    local v7 = u115 / 1000
    local u77 = React.useRef(nil)

    if u77.current == nil then
        u77.current = Dash.debounce(
            function(a1, a2, a3, a4)
                -- Line: 124
                -- upvalues: u51 (val), u18 (val), FFlagUseSignalsForSquadExperienceInvite (upval)
                -- upvalues: GetSquadExperienceInviteStore (upval), u70 (val), PresenceType (upval)
                -- upvalues: SquadRegroupExperimentation (upval), GuiService (upval), u7 (val), u4 (val)
                -- upvalues: EventNames (upval), RbxAnalyticsService (upval), SquadToastActionsAndStates (upval)
                -- upvalues: SquadRegroupEntryPoint (upval), RegroupPromptNotificationState (upval), Logger (upval)
                -- upvalues: serializeTable (upval), u9 (val), SquadExperienceInviteSource (upval)
                -- upvalues: setRegroupPromptShown (upval)
                -- types: a1: table, a4: string
                if u51.current
                    and not u18.current
                    and not (if not FFlagUseSignalsForSquadExperienceInvite then
                        u70.current ~= nil
                    else
                        GetSquadExperienceInviteStore(false).getHasCurrentExperienceInvite(false)) then
                    local u67, v1
                    local u57 = a1[tostring(a2)]

                    if u57 == nil then
                        return
                    end

                    for k, v in pairs(a1) do
                        v1 = v

                        if v1 then
                            v1 = true

                            if v.userPresenceType ~= PresenceType.Online then
                                v1 = false

                                if v.userPresenceType == PresenceType.InGame then
                                    v1 = false

                                    if u57.gameId ~= "" then
                                        v1 = false

                                        if v.gameId ~= "" then
                                            v1 = u57.gameId ~= v.gameId
                                        end
                                    end
                                end
                            end
                        end

                        if v1 then
                            SquadRegroupExperimentation.logExposure()

                            if not SquadRegroupExperimentation.getSquadRegroupEnabled() then
                                return
                            end

                            u67 = nil
                            u67 = GuiService:SendNotification({
                                Title = u7.RegroupPromptTitle,
                                Text = u7.RegroupPromptBody,
                                Icon = v2,
                                Buttons = {
                                    {
                                        Text = u7.Dismiss,
                                        ButtonType = Enum.NotificationButtonType.Secondary,
                                        OnActivated = function()
                                            -- Line: 174
                                            -- upvalues: u4 (upval), EventNames (upval), a3 (val), a2 (val), u57 (val)
                                            -- upvalues: RbxAnalyticsService (upval), SquadToastActionsAndStates (upval)
                                            -- upvalues: SquadRegroupEntryPoint (upval)
                                            -- upvalues: RegroupPromptNotificationState (upval), u67 (ref), u18 (upval)
                                            u4.fireSquadAnalytics(
                                                EventNames.SquadRegroupPromptClicked,
                                                {
                                                    clientTimestamp = os.time(),
                                                    squadId = a3,
                                                    initiatorId = a2,
                                                    gameInstanceId = u57.gameId,
                                                    rootPlaceId = u57.rootPlaceId,
                                                    placeId = u57.placeId,
                                                    universeId = u57.universeId,
                                                    playSessionId = RbxAnalyticsService:GetPlaySessionId(),
                                                    button = SquadToastActionsAndStates.RegroupDismiss,
                                                    entryPoint = SquadRegroupEntryPoint.ToastPrompt,
                                                }
                                            )

                                            RegroupPromptNotificationState.dismissNotification(u67)

                                            u18.current = false
                                        end,
                                    },
                                    {
                                        Text = u7.Join,
                                        ButtonType = Enum.NotificationButtonType.Primary,
                                        OnActivated = function()
                                            -- Line: 194
                                            -- upvalues: u57 (val), u4 (upval), Logger (upval), serializeTable (upval)
                                            -- upvalues: u9 (upval), SquadExperienceInviteSource (upval)
                                            -- upvalues: EventNames (upval), a3 (val), a2 (val)
                                            -- upvalues: RbxAnalyticsService (upval), SquadToastActionsAndStates (upval)
                                            -- upvalues: SquadRegroupEntryPoint (upval)
                                            -- upvalues: RegroupPromptNotificationState (upval), u67 (ref), u18 (upval)
                                            local rootPlaceId = u57.rootPlaceId

                                            if u4.createExperienceInvite == nil then
                                                Logger:warning("SquadRegroupEventReceiver: Join clicked but createExperienceInvite was not supplied in the external contract")
                                            elseif rootPlaceId == nil then
                                                Logger:warning("SquadRegroupEventReceiver: Join clicked but rootPlaceId is missing from local presence. localPresence={}", (serializeTable(u57)))
                                            elseif rootPlaceId ~= "" then
                                                ((u9((u4.createExperienceInvite(tostring(rootPlaceId), SquadExperienceInviteSource.Regroup)))):andThen(function(a1)
                                                    -- Line: 212
                                                    -- upvalues: u4 (upval), EventNames (upval), a3 (upval), a2 (upval)
                                                    -- upvalues: u57 (upval), RbxAnalyticsService (upval)
                                                    -- upvalues: SquadToastActionsAndStates (upval)
                                                    -- upvalues: SquadRegroupEntryPoint (upval)
                                                    u4.fireSquadAnalytics(
                                                        EventNames.SquadRegroupPromptClicked,
                                                        {
                                                            clientTimestamp = os.time(),
                                                            squadId = a3,
                                                            initiatorId = a2,
                                                            gameInstanceId = u57.gameId,
                                                            rootPlaceId = u57.rootPlaceId,
                                                            placeId = u57.placeId,
                                                            universeId = u57.universeId,
                                                            playSessionId = RbxAnalyticsService:GetPlaySessionId(),
                                                            experienceInviteId = a1,
                                                            button = SquadToastActionsAndStates.RegroupJoin,
                                                            entryPoint = SquadRegroupEntryPoint.ToastPrompt,
                                                        }
                                                    )
                                                end)):catch(function(a1)
                                                    -- Line: 230
                                                    -- upvalues: Logger (upval), serializeTable (upval)
                                                    Logger:warning("SquadRegroupEventReceiver: createExperienceInvite failed. err={}", (serializeTable(a1)))
                                                end)
                                            else
                                                Logger:warning("SquadRegroupEventReceiver: Join clicked but rootPlaceId is missing from local presence. localPresence={}", (serializeTable(u57)))
                                            end

                                            RegroupPromptNotificationState.dismissNotification(u67)

                                            u18.current = false
                                        end,
                                    },
                                },
                            })
                            u18.current = true

                            RegroupPromptNotificationState.setActive(u67, a3)

                            u4.fireSquadAnalytics(
                                EventNames.SquadRegroupPromptShown,
                                {
                                    clientTimestamp = os.time(),
                                    squadId = a3,
                                    initiatorId = a2,
                                    gameInstanceId = u57.gameId,
                                    rootPlaceId = u57.rootPlaceId,
                                    placeId = u57.placeId,
                                    universeId = u57.universeId,
                                    playSessionId = RbxAnalyticsService:GetPlaySessionId(),
                                    entryPoint = SquadRegroupEntryPoint.ToastPrompt,
                                }
                            )

                            if a3 then
                                u9(setRegroupPromptShown(a3))
                            end

                            return
                        end
                    end
                end
            end,
            v7,
            {leading = false, trailing = true}
        )
    end

    local useRealtimeNamespace = RealtimeDelivery.useRealtimeNamespace
    local PRESENCE_BULK_RTN_NAMESPACE = Constants_2.PRESENCE_BULK_RTN_NAMESPACE
    local v8 = {u9, a1.currentSquadId, u30}

    useRealtimeNamespace(
        PRESENCE_BULK_RTN_NAMESPACE,
        function(a1) -- Line: 274; upvalues: u30 (val), u132 (upval), normalizePresenceRawData (upval)
            local PresenceReport, UserId, v1

            if type(a1) ~= "table" then
                return
            end

            for i, v in ipairs(a1) do
                UserId = v and v.UserId

                if UserId ~= nil then
                    v1 = tostring(UserId)

                    if u30[v1] then
                        PresenceReport = v and v.PresenceReport

                        if PresenceReport ~= nil then
                            u132.UpdateUserPresence(
                                v1,
                                normalizePresenceRawData(PresenceReport),
                                {isUpdatedRealtime = true}
                            )
                        end
                    end
                end
            end
        end,
        v8
    )

    v8 = {u47}
    RealtimeDelivery.useRealtimeConnectionStateChanged(
        Constants_2.PRESENCE_BULK_RTN_NAMESPACE,
        function(a1, a2) -- Line: 299; upvalues: Logger (upval), u47 (val)
            if a1 == Enum.ConnectionState.Connected and a2 then
                Logger:info("Connection re-established, fetching squad presences.")
                u47()
            end
        end,
        v8
    )

    local useEffect_2 = React.useEffect
    local v9 = {u39, u14, a1.currentSquadId}

    useEffect_2(
        function()
            -- Line: 308
            -- upvalues: u18 (val), u39 (val), u14 (val), getRbxthumbWithTypeSizeAndOptions (upval), Constants (upval)
            -- upvalues: u77 (val), a1 (val)
            if not u18.current then
                local v1 = u39[tostring(u14)]
                local universeId = v1 and not (v1.universeId == "") and v1.universeId
                    or v1 and not (v1.gameId == "") and v1.gameId or nil

                u77.current(u39, u14, a1.currentSquadId, if universeId == nil then nil else getRbxthumbWithTypeSizeAndOptions(tostring(universeId), Constants.RbxthumbTypes.GameIcon, 128, false))
            end
        end,
        v9
    )

    return nil
end