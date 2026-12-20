-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobby
-- Decompile time: 52.10 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local UIBlox = require(Parent.UIBlox)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useVoiceStatus = require(Parent.CrossExperienceVoice).Hooks.useVoiceStatus
local Constants = require(Squads.Common.Constants)
local dependencies = require(Squads.dependencies)
local Logger = require(Squads.Logger)

require(Squads.Common.ModelTypes)

local SquadLobbyActionBar = require(script.Parent.SquadLobbyActionBar)
local SquadLobbyUserGrid = require(script.Parent.SquadLobbyUserGrid)
local SquadLobbyRegroupRow = require(script.Parent.SquadLobbyRegroupRow)
local SquadLobbyLuckyRecommendationRow = require(script.Parent.SquadLobbyLuckyRecommendationRow)
local SquadLobbyVoiceChatMenu = require(script.Parent.SquadLobbyVoiceChatMenu)
local SquadLobbyBanners = require(script.Parent.SquadLobbyBanners)
local SquadLobbyUserDropdownMenu = require(script.Parent.SquadLobbyUserDropdownMenu)
local SquadLobbyJoinDialogContainer = require(script.Parent.SquadLobbyJoinDialog.SquadLobbyJoinDialogContainer)
local SquadPartySheetActionEnum = require(Squads.Enums.SquadPartySheetActionEnum)
local SquadUserPartyStatus = require(Squads.Enums.SquadUserPartyStatus)
local Cryo = dependencies.Cryo
local Foundation = dependencies.Foundation
local LuauPolyfill = dependencies.LuauPolyfill
local NetworkingSquads = dependencies.NetworkingSquads
local React = dependencies.React
local Roact = dependencies.Roact
local SharedFlags = dependencies.SharedFlags
local Enums = require(Parent.SquadsCore.Enums)
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadPromptType = Enums.SquadPromptType
local SquadCoplayJoin = Enums.SquadCoplayJoin
local SquadViewFlags = require(Parent.SquadsCore.SquadExternalContractProvider).SquadViewFlags
local SquadLobbySessionProvider = require(Parent.SquadsCore.SquadSessionProvider).SquadLobbySessionProvider
local logInExpCoplayTelemetry = require(Parent.SquadsCore.logInExpCoplayTelemetry)
local createOrJoinSquad = require(Parent.SquadsCore.Thunks).createOrJoinSquad
local UserBlockingNetworking = dependencies.UserBlockingNetworking
local useCurrentSquadSelector = dependencies.Hooks.useCurrentSquadSelector
local useDispatch = dependencies.Hooks.useDispatch
local useEffectOnce = dependencies.Hooks.useEffectOnce
local useNavigation = dependencies.useNavigation
local usePrevious = dependencies.Hooks.usePrevious
local useSelector = dependencies.Hooks.useSelector
local useStore = dependencies.Hooks.useStore
local useSquadState = require(Parent.SquadsCore.Hooks).useSquadState
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local useSignalState = require(Parent.SignalsReact).useSignalState
local u171 = DataHydration.Presence.PresenceStore.get()
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useStyle = UIBlox.Core.Style.useStyle
local useTokens = Foundation.Hooks.useTokens
local clearInterval = LuauPolyfill.clearInterval
local setInterval = LuauPolyfill.setInterval
local u189 = game:DefineFastFlag("EnableSquadLobbyBanners", false)
local FFlagEnableSquadTopBannerWideMode = SharedFlags.FFlagEnableSquadTopBannerWideMode
local FFlagMakeCreateOrJoinSquadAThunks = SharedFlags.FFlagMakeCreateOrJoinSquadAThunks
local u197 = game:DefineFastInt("PartyInviteeNoResponseDurationSeconds", 3)
local u203 = game:DefineFastInt("PartyUserInvitedDurationSeconds", 10)
local SquadQuickStartExperimentation = dependencies.SocialExperiments.SquadQuickStartExperimentation
local SquadCoordinationExperienceJoinExperimentation = dependencies.SocialExperiments.SquadCoordinationExperienceJoinExperimentation
local SquadRegroupExperimentation = dependencies.SocialExperiments.SquadRegroupExperimentation
local LuckyRecommendationExperimentation = dependencies.SocialExperiments.LuckyRecommendationExperimentation
local FFlagEnablePartyQuickStartButton = SharedFlags.FFlagEnablePartyQuickStartButton
local FFlagEnablePartyVoiceChangersInLua = SharedFlags.FFlagEnablePartyVoiceChangersInLua
local FFlagEnableSquadRegroupExperimentation = SharedFlags.FFlagEnableSquadRegroupExperimentation
local FFlagEnableSquadRegroupExperimentationSmallScreenFix = SharedFlags.FFlagEnableSquadRegroupExperimentationSmallScreenFix
local FFlagEnableSquadRegroupServerCapacityCheck = SharedFlags.FFlagEnableSquadRegroupServerCapacityCheck
local FFlagAppChatShowOSAOnPageEntry = SharedFlags.FFlagAppChatShowOSAOnPageEntry
local FFlagSquadMemberJoinDialogAndOverflowMenu = require(Squads.Flags.FFlagSquadMemberJoinDialogAndOverflowMenu)

return function(a1)
    -- Line: 106
    -- upvalues: useTokens (val), useDispatch (val), useLocalUserId (val), useStyle (val), useSquadState (val)
    -- upvalues: useNavigation (val), React (val), SquadExternalContractContext (val), useVoiceStatus (val)
    -- upvalues: FFlagEnableSquadTopBannerWideMode (val), HttpService (val), RoactNavigation (val), SquadViewFlags (val)
    -- upvalues: useCurrentSquadSelector (val), useSelector (val), useStore (val), SquadQuickStartExperimentation (val)
    -- upvalues: FFlagEnablePartyQuickStartButton (val), SquadPromptType (val), FFlagMakeCreateOrJoinSquadAThunks (val)
    -- upvalues: createOrJoinSquad (val), NetworkingSquads (val), logInExpCoplayTelemetry (val), SquadCoplayJoin (val)
    -- upvalues: useEffectOnce (val), FFlagAppChatShowOSAOnPageEntry (val), Logger (val), Cryo (val)
    -- upvalues: SquadUserPartyStatus (val), u203 (val), u197 (val), setInterval (val), clearInterval (val)
    -- upvalues: usePrevious (val), UserBlockingNetworking (val), Constants (val), Signals (val), u171 (val)
    -- upvalues: useSignalState (val), FFlagEnableSquadRegroupServerCapacityCheck (val), Players (val)
    -- upvalues: SquadRegroupExperimentation (val), PresenceType (val), LuckyRecommendationExperimentation (val)
    -- upvalues: FFlagEnableSquadRegroupExperimentationSmallScreenFix (val), u189 (val), SquadLobbyBanners (val)
    -- upvalues: Foundation (val), SquadLobbyUserGrid (val), EventNames (val), SquadPartySheetActionEnum (val)
    -- upvalues: SquadLobbyRegroupRow (val), SquadLobbyActionBar (val), SquadLobbyLuckyRecommendationRow (val)
    -- upvalues: StateLayerAffordance (val), FFlagSquadsEnableFoundationTestIds (val), SquadLobbyVoiceChatMenu (val)
    -- upvalues: FFlagEnablePartyVoiceChangersInLua (val), FFlagSquadMemberJoinDialogAndOverflowMenu (val)
    -- upvalues: SquadLobbyJoinDialogContainer (val), SquadLobbyUserDropdownMenu (val)
    -- upvalues: SquadCoordinationExperienceJoinExperimentation (val), FFlagEnableSquadRegroupExperimentation (val)
    -- upvalues: Roact (val), SquadLobbySessionProvider (val)
    -- types: a1: table
    local u2 = useTokens()
    local u4 = useDispatch()
    local u9 = tonumber((useLocalUserId())) or 0
    local u11 = useStyle()
    local u13 = useSquadState()
    local u15 = useNavigation()
    local isWideMode = a1.isWideMode
    local u20 = React.useContext(SquadExternalContractContext)
    local u24, u25 = React.useState(0)
    local u27 = useVoiceStatus()

    if not FFlagEnableSquadTopBannerWideMode then
        local useEffect_3 = React.useEffect
        local v1 = {u20.updateSquadViewFlags, u15}

        useEffect_3(
            function() -- Line: 160; upvalues: u20 (val), SquadViewFlags (upval), u15 (val), RoactNavigation (upval)
                u20.updateSquadViewFlags(SquadViewFlags.SquadLobby, true)

                local u13 = u15

                if u13 then
                    u13 = u15.addListener(
                        RoactNavigation.Events.WillBlur,
                        function(a1) -- Line: 163; upvalues: u20 (upval), SquadViewFlags (upval)
                            if a1.state.routeName ~= "SquadInviteFriends"
                                and a1.state.routeName ~= "SquadLobby" then
                                u20.updateSquadViewFlags(SquadViewFlags.SquadLobby, false)
                                return
                            end

                            u20.updateSquadViewFlags(SquadViewFlags.SquadLobby, true)
                        end
                    )
                end

                return function() -- Line: 170; upvalues: u13 (ref), u20 (upval), SquadViewFlags (upval)
                    if u13 then
                        u13.remove()

                        u13 = nil
                    end

                    u20.updateSquadViewFlags(SquadViewFlags.SquadLobby, false)
                end
            end,
            v1
        )
    else
        local u35 = React.useRef(HttpService:GenerateGUID())
        local useEffect = React.useEffect
        local v2 = {u20.disableSquadTopBanner, u15, isWideMode}

        useEffect(
            function()
                -- Line: 121
                -- upvalues: isWideMode (val), u35 (val), u20 (val), u15 (val), RoactNavigation (upval)
                if isWideMode then
                    return function() -- Line: 147
                    end
                end

                local current = u35.current
                u20.disableSquadTopBanner(current, true)

                local u15_2 = u15

                if u15_2 then
                    u15_2 = u15.addListener(
                        RoactNavigation.Events.WillBlur,
                        function(a1) -- Line: 126; upvalues: u20 (upval), current (val)
                            if a1.state.routeName ~= "SquadInviteFriends"
                                and a1.state.routeName ~= "SquadLobby" then
                                u20.disableSquadTopBanner(current, false)
                                return
                            end

                            u20.disableSquadTopBanner(current, true)
                        end
                    )
                end

                return function() -- Line: 137; upvalues: u15_2 (ref), u20 (upval), current (val)
                    if u15_2 then
                        u15_2.remove()

                        u15_2 = nil
                    end

                    u20.disableSquadTopBanner(current, false)
                end
            end,
            v2
        )

        local useEffect_2 = React.useEffect
        v2 = {u20.updateSquadViewFlags}

        useEffect_2(
            function() -- Line: 150; upvalues: u20 (val), SquadViewFlags (upval)
                u20.updateSquadViewFlags(SquadViewFlags.SquadLobby, true)
                return function() -- Line: 152; upvalues: u20 (upval), SquadViewFlags (upval)
                    u20.updateSquadViewFlags(SquadViewFlags.SquadLobby, false)
                end
            end,
            v2
        )
    end

    local u60, u61 = React.useState(false)
    local u65, u66 = React.useState(Vector2.zero)
    local v3 = {u66}
    local u72 = React.useCallback(
        function(a1) -- Line: 182; upvalues: u66 (val)
            u66(a1.AbsoluteSize)
        end,
        v3
    )
    local u74 = useCurrentSquadSelector()
    local squadId = if not u74 then "" else u74.squadId
    local members = u74

    if members then
        members = u74.members
    end

    local u87 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 190
                if a1.Squad and a1.Squad.Squad and a1.Squad.Squad.currentSquad then
                    return a1.Squad.Squad.currentSquad.parentChannelId or ""
                end

                return ""
            end,
            {}
        ))
    )
    local u89 = useStore()
    local u96 = u15.getParam("conversationId") or ""
    local u102 = u20.useGetConversationFromId(u96)
    local participants = u102

    if participants then
        participants = u102.participants
    end

    local invitees = u74

    if invitees then
        invitees = u74.invitees
    end

    local squadCreateOrJoinAttemptId = nil
    local v4 = u15.getParam("extraParams") or {}
    local squadId_2 = v4.squadId

    if SquadQuickStartExperimentation.getPartyQuickStartChangesEnabled() and FFlagEnablePartyQuickStartButton then
        squadCreateOrJoinAttemptId = v4.squadCreateOrJoinAttemptId
    end

    local scheduledGroupUpId = v4.scheduledGroupUpId
    local useCallback_2 = React.useCallback
    local v5 = {a1.navigateAwayFromSquad, u89, u20.setSquadPrompt}
    local u150 = useCallback_2(
        function() -- Line: 214; upvalues: u20 (val), u89 (val), SquadPromptType (upval), a1 (val)
            u20.setSquadPrompt(
                u89,
                {
                    hideCancelButton = true,
                    promptType = SquadPromptType.Error,
                    onConfirm = function() -- Line: 218; upvalues: a1 (upval)
                        a1.navigateAwayFromSquad()
                    end,
                }
            )
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v6 = {}
    local navigateAwayFromSquad = if not FFlagMakeCreateOrJoinSquadAThunks then
        nil
    else
        a1.navigateAwayFromSquad
    local setSquadPrompt = if not FFlagMakeCreateOrJoinSquadAThunks then nil else u20.setSquadPrompt
    v6[1] = u4
    v6[2] = if not FFlagMakeCreateOrJoinSquadAThunks then nil else createOrJoinSquad
    v6[3] = navigateAwayFromSquad
    v6[4] = if FFlagMakeCreateOrJoinSquadAThunks then nil else u150
    v6[5] = setSquadPrompt
    v6[6] = u20.squadLocation
    v6[7] = u20.fireSquadAnalytics
    v6[8] = squadCreateOrJoinAttemptId
    v6[9] = scheduledGroupUpId
    local u222 = useCallback_3(
        function(a1_2)
            -- Line: 224
            -- upvalues: FFlagMakeCreateOrJoinSquadAThunks (upval), u4 (val), createOrJoinSquad (upval), u20 (val)
            -- upvalues: squadCreateOrJoinAttemptId (ref), a1 (val), scheduledGroupUpId (val), NetworkingSquads (upval)
            -- upvalues: logInExpCoplayTelemetry (upval), SquadCoplayJoin (upval), u150 (val)
            -- types: a1_2: string
            if FFlagMakeCreateOrJoinSquadAThunks then
                u4(createOrJoinSquad(a1_2, u20.setSquadPrompt, u20.fireSquadAnalytics, u20.squadLocation, squadCreateOrJoinAttemptId, a1.navigateAwayFromSquad, scheduledGroupUpId))
                return
            end

            ;((u4(
                (NetworkingSquads.CreateOrJoinSquad.API({
                    leaveExisting = true,
                    parentChannelId = a1_2,
                    squadLocation = u20.squadLocation,
                    partyAttemptId = squadCreateOrJoinAttemptId,
                }))
            )):andThen(function(a1)
                -- Line: 246
                -- upvalues: logInExpCoplayTelemetry (upval), u20 (upval), SquadCoplayJoin (upval)
                local groupUpId = a1.responseBody.groupUp.groupUpId
                local members = a1.responseBody.groupUp.members

                if groupUpId and members then
                    logInExpCoplayTelemetry(groupUpId, members, u20.squadLocation, SquadCoplayJoin.PartyJoin, u20.fireSquadAnalytics)
                end
            end)):catch(function(a1) -- Line: 261; upvalues: u150 (upval)
                u150()
            end)
        end,
        v6
    )
    local u240 = squadId_2

    if u240 then
        u240 = squadId_2 ~= squadId
    end

    local useEffect_4 = React.useEffect
    local v7 = {squadId_2, u20.setSquadPrompt, u222, u96, a1.navigateAwayFromSquad, u240}

    useEffect_4(
        function()
            -- Line: 280
            -- upvalues: u240 (val), u20 (val), u89 (val), SquadPromptType (upval), u222 (val), u96 (val), a1 (val)
            -- upvalues: u15 (val)
            if u240 then
                u20.setSquadPrompt(
                    u89,
                    {
                        promptType = SquadPromptType.JoinAnotherSquad,
                        onConfirm = function() -- Line: 284; upvalues: u222 (upval), u96 (upval)
                            u222(u96)
                        end,
                        onCancel = function() -- Line: 287; upvalues: a1 (upval)
                            a1.navigateAwayFromSquad()
                        end,
                    }
                )

                u15.setParams({})
            end
        end,
        v7
    )

    v7 = {u4, u20.createFriendConversation, u96, u102, u222, u150}
    useEffectOnce(
        function()
            -- Line: 306
            -- upvalues: u240 (val), FFlagAppChatShowOSAOnPageEntry (upval), u20 (val), u102 (val), a1 (val)
            -- upvalues: squadId (val), Logger (upval), u96 (val), u4 (val), u222 (val), u150 (val)
            if u240 then
                return
            end

            if FFlagAppChatShowOSAOnPageEntry
                and u20.shouldShowOSAForConversation
                and u20.shouldShowOSAForConversation(u102) then
                a1.navigateAwayFromSquad()
                return
            end

            if squadId == "" then
                if u102 and u102.source == "friends" then
                    Logger:debug("Channel does not exist for: {}. Creating a friend conversation.", u96)

                    ;((u4((u20.createFriendConversation(u96)))):andThen(function(a1)
                        -- Line: 330
                        -- upvalues: u222 (upval)
                        if a1 and a1.id then
                            u222(a1.id)
                        end
                    end)):catch(function(a1) -- Line: 335; upvalues: Logger (upval), u150 (upval)
                        Logger:debug("Error while trying to create a friend conversation: {}", a1)
                        u150()
                    end)

                    return
                end

                u222(u96)
            end
        end,
        v7
    )

    local u312, u313 = React.useState({})
    local v8 = {members}
    local u329 = React.useMemo(
        function() -- Line: 355; upvalues: members (val)
            local v1 = {}

            if members then
                for i, v in ipairs(members) do
                    v1[(tostring(v.userId))] = true
                end
            end

            return v1
        end,
        v8
    )
    local u346 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 376
            -- upvalues: Cryo (upval), u9 (val), SquadUserPartyStatus (upval), u203 (upval), u197 (upval)
            local Inactive, v1, v2, v3, v4, v5
            local v6 = {}
            local v7 = 0

            if not a2 then
                if a1 then
                    v5 = os.time()
                    v1, v4 = a2, a3

                    for i, v in ipairs(a1) do
                        Inactive = SquadUserPartyStatus.Inactive

                        if not v1[v] then
                            v2 = v4
                                and Cryo.List.findWhere(
                                    v4,
                                    function(a1) -- Line: 401; upvalues: v (val)
                                        return v == tostring(a1.userId)
                                    end
                                )

                            if not v2 then
                                table.insert(
                                    v6,
                                    {userId = tonumber(v), partyStatus = Inactive}
                                )
                            else
                                v3 = math.floor(v4[v2].invitedAtTimestampMs / 1000) or 0

                                if not (v5 < v3) then
                                    if v5 - v3 < u203 then
                                        Inactive = SquadUserPartyStatus.Invited
                                        v7 = v7 + 1
                                    elseif v5 - v3 < u197 + u203 then
                                        Inactive = SquadUserPartyStatus.NoResponse
                                        v7 = v7 + 1
                                    end

                                    table.insert(
                                        v6,
                                        {userId = tonumber(v), partyStatus = Inactive}
                                    )
                                end
                            end
                        else
                            Inactive = SquadUserPartyStatus.Active
                            table.insert(
                                v6,
                                {userId = tonumber(v), partyStatus = Inactive}
                            )
                        end
                    end
                end
            elseif #Cryo.Dictionary.keys(a2) == 0 then
                table.insert(
                    v6,
                    {userId = u9, partyStatus = SquadUserPartyStatus.Connecting}
                )
            elseif a1 then
                v5 = os.time()
                v1, v4 = a2, a3

                for i2, i3 in ipairs(a1) do
                    Inactive = SquadUserPartyStatus.Inactive

                    if not v1[i3] then
                        v2 = v4
                            and Cryo.List.findWhere(
                                v4,
                                function(a1) -- Line: 401; upvalues: i3 (val)
                                    return i3 == tostring(a1.userId)
                                end
                            )

                        if not v2 then
                            table.insert(
                                v6,
                                {userId = tonumber(i3), partyStatus = Inactive}
                            )
                        else
                            v3 = math.floor(v4[v2].invitedAtTimestampMs / 1000) or 0

                            if not (v5 < v3) then
                                if v5 - v3 < u203 then
                                    Inactive = SquadUserPartyStatus.Invited
                                    v7 = v7 + 1
                                elseif v5 - v3 < u197 + u203 then
                                    Inactive = SquadUserPartyStatus.NoResponse
                                    v7 = v7 + 1
                                end

                                table.insert(
                                    v6,
                                    {userId = tonumber(i3), partyStatus = Inactive}
                                )
                            end
                        end
                    else
                        Inactive = SquadUserPartyStatus.Active
                        table.insert(
                            v6,
                            {userId = tonumber(i3), partyStatus = Inactive}
                        )
                    end
                end
            end

            return {users = v6, numberOfUpdatesPending = v7}
        end,
        {}
    )
    local v9 = {u329, invitees, participants, u346}

    React.useEffect(
        function()
            -- Line: 445
            -- upvalues: u346 (val), participants (val), u329 (val), invitees (val), u313 (val), setInterval (upval)
            -- upvalues: clearInterval (upval)
            local v1 = u346(participants, u329, invitees)
            u313(v1.users)

            local u8 = nil
            u8 = setInterval(
                function()
                    -- Line: 451
                    -- upvalues: u346 (upval), participants (upval), u329 (upval), invitees (upval), u313 (upval)
                    -- upvalues: clearInterval (upval), u8 (ref)
                    local v1 = u346(participants, u329, invitees)
                    u313(v1.users)

                    if v1.numberOfUpdatesPending == 0 then
                        clearInterval(u8)
                    end
                end,
                1000
            )

            return function() -- Line: 460; upvalues: clearInterval (upval), u8 (ref)
                clearInterval(u8)
            end
        end,
        v9
    )

    local u376 = usePrevious(squadId) or ""
    local useEffect_6 = React.useEffect
    local v10 = {u15, u87, u96, squadId, a1.navigateAwayFromSquad}

    useEffect_6(
        function()
            -- Line: 467
            -- upvalues: u376 (val), squadId (val), a1 (val), u96 (val), u87 (val), RoactNavigation (upval)
            -- upvalues: isWideMode (val), u15 (val)
            if u376 ~= "" and squadId == "" then
                a1.navigateAwayFromSquad()
                return
            end

            if squadId ~= "" and u96 ~= "" and u87 ~= "" and u87 ~= u96 then
                local v1 = {
                    RoactNavigation.Actions.navigate({routeName = "ChatConversation", params = {conversationId = u87}}),
                    (RoactNavigation.Actions.navigate({routeName = "SquadLobby", params = {conversationId = u87}})),
                }

                if isWideMode then
                    u15.navigate(
                        "ChatLanding",
                        {conversationId = u87},
                        RoactNavigation.StackActions.reset({index = 2, actions = v1})
                    )
                    return
                end

                table.insert(
                    v1,
                    1,
                    (RoactNavigation.Actions.navigate({routeName = "ChatLanding"}))
                )

                u15.navigate(
                    "ChatLandingStack",
                    {conversationId = u87},
                    RoactNavigation.StackActions.reset({index = 3, actions = v1})
                )
            end
        end,
        v10
    )

    local u410 = usePrevious(members)
    local v11 = {members, u9, u410}

    React.useEffect(
        function()
            -- Line: 531
            -- upvalues: members (val), u410 (val), u9 (val), u4 (val), UserBlockingNetworking (upval)
            local v1 = {}

            if members then
                local v2

                for k, v in pairs(members) do
                    v2 = false

                    if u410 then
                        for k2, i in pairs(u410) do
                            if i.userId == v.userId then
                                v2 = true
                                break
                            end
                        end
                    end

                    if not v2 then
                        table.insert(v1, v.userId)

                        if u9 ~= v.userId then
                            u4(
                                UserBlockingNetworking.IsBlockedById.API({userId = v.userId, currentUserId = u9})
                            )
                        end
                    end
                end
            end
        end,
        v11
    )

    v11 = {u60, u61}
    local u447 = React.useCallback(
        function() -- Line: 559; upvalues: u61 (val), u60 (val)
            u61(not u60)
        end,
        v11
    )
    local u451 = Constants.SQUAD_LOBBY_ACTION_BAR_HEIGHT + 26 + 20
    local u454 = Constants.SQUAD_LOBBY_ACTION_BAR_HEIGHT + 20
    local u458, u459 = React.useState(nil)
    local u463, u464 = React.useState(false)
    local v12 = {u25, u2}
    local u495 = React.useCallback(
        function(a1) -- Line: 571; upvalues: u25 (val), u2 (val); types: a1: userdata
            if 0 < a1.Y then
                u25(a1.Y + u2.Gap.Medium)
                return
            end

            u25(0)
        end,
        v12
    )
    local v13 = {members}
    local u504 = useSignalState(
        (React.useMemo(
            function() -- Line: 579; upvalues: Signals (upval), members (val), u171 (upval)
                return Signals.createComputed(function(a1) -- Line: 580; upvalues: members (upval), u171 (upval)
                    local v1
                    local v2 = {}
                    local _ipairs = ipairs

                    for i, v in _ipairs(
                        members or {}
                    ) do
                        v1 = tostring(v.userId)
                        v2[v1] = (u171.GetPresenceByUserId(v1).data(a1))
                    end

                    return v2
                end)
            end,
            v13
        ))
    )
    local u510 = if not FFlagEnableSquadRegroupServerCapacityCheck then true else 1 < Players.MaxPlayers
    local useMemo_3 = React.useMemo
    local v14 = {u504, u9, a1.isInExperience, u74, u510}
    local u539 = useMemo_3(
        function()
            -- Line: 595
            -- upvalues: SquadRegroupExperimentation (upval), a1 (val), u510 (val), u74 (val), u504 (val), u9 (val)
            -- upvalues: PresenceType (upval)
            if SquadRegroupExperimentation.getSquadRegroupEnabled()
                and a1.isInExperience
                and u510
                and u74
                and u74.members then
                local v1 = #u74.members

                if v1 > 1
                    and u74.selfPermissions
                    and u74.selfPermissions.canSeeRegroupJoinButton then
                    v1 = u504[tostring(u9)]

                    if v1 == nil then
                        return false
                    end

                    for k, v in pairs(u504) do
                        if v ~= nil and k ~= tostring(u9) then
                            if v.userPresenceType == PresenceType.Online then
                                return true
                            end

                            if v.userPresenceType == PresenceType.InGame
                                and v1.gameId ~= ""
                                and v.gameId ~= ""
                                and v1.gameId ~= v.gameId then
                                return true
                            end
                        end
                    end

                    return false
                end
            end

            return false
        end,
        v14
    )
    local u555 = false

    if LuckyRecommendationExperimentation.getLuckyRecommendationEnabled() then
        v14 = false

        if members ~= nil then
            v14 = #members >= 2
        end

        u555 = not a1.isInExperience and v14
    end

    local u565 = u2.Size.Size_1000 + u2.Padding.Medium * 2
    local u569 = FFlagEnableSquadRegroupExperimentationSmallScreenFix and u539
    local u579 = if not u539 then
        if not u555 then 0 else u2.Gap.XXLarge + u565
    else
        if not u569 then
            u2.Gap.XXLarge + u565
        else
            if not u555 then 0 else u2.Gap.XXLarge + u565
    local v15 = {u495}
    local v16 = React.useMemo(
        function() -- Line: 660; upvalues: u189 (upval), React (upval), SquadLobbyBanners (upval), u495 (val)
            if u189 then
                return (React.createElement(
                    SquadLobbyBanners,
                    {onAbsoluteSizeChanged = u495}
                ))
            end

            return nil
        end,
        v15
    )
    local useCallback_7 = React.useCallback
    local v17 = {u87, a1.navigateToSquadInviteFriends}
    local u610 = useCallback_7(
        function() -- Line: 668; upvalues: a1 (val), u87 (val)
            a1.navigateToSquadInviteFriends(u87)
        end,
        v17
    )
    local useMemo_5 = React.useMemo

    function v17()
        -- Line: 673
        -- upvalues: React (upval), u24 (val), u579 (val), u11 (val), u72 (val), u569 (val), Foundation (upval)
        -- upvalues: SquadLobbyUserGrid (upval), u65 (val), u451 (val), u2 (val), u565 (val), u312 (val), a1 (val)
        -- upvalues: u20 (val), EventNames (upval), u87 (val), SquadPartySheetActionEnum (upval), u27 (val), u459 (val)
        -- upvalues: u464 (val), u610 (val), SquadLobbyRegroupRow (upval), u9 (val)
        return React.createElement(
            "ScrollingFrame",
            {
                Position = UDim2.fromOffset(0, u24),
                Size = UDim2.new(1, 0, 1, -(u24 + u579)),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                CanvasSize = UDim2.new(),
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ScrollBarImageColor3 = u11.Theme.UIEmphasis.Color,
                ScrollBarImageTransparency = u11.Theme.UIEmphasis.Transparency,
                ScrollBarThickness = 4,
                Selectable = false,
                ZIndex = 0,
                [React.Change.AbsoluteSize] = u72,
            },
            {
                FrameContents = if not u569 then
                    nil
                else
                    React.createElement(
                        Foundation.View,
                        {tag = "auto-y size-full-0 bg-surface-0 col align-x-center align-y-top"},
                        {
                            UserGridContainer = React.createElement(
                                Foundation.View,
                                {tag = "auto-y size-full-0 bg-surface-0", LayoutOrder = 1},
                                {
                                    SquadLobbyUserGrid = React.createElement(
                                        SquadLobbyUserGrid,
                                        {
                                            containerSize = u65
                                                - Vector2.new(0, u451 + u2.Gap.Medium + u565),
                                            paddingBottom = UDim.new(0, 0),
                                            users = u312,
                                            isInExperience = a1.isInExperience,
                                            onUserCardActivated = function(a1)
                                                -- Line: 703
                                                -- upvalues: u20 (upval), EventNames (upval), u87 (upval)
                                                -- upvalues: SquadPartySheetActionEnum (upval), u27 (upval)
                                                -- upvalues: u459 (upval), u464 (upval)
                                                -- types: a1: string
                                                u20.fireSquadAnalytics(
                                                    EventNames.PartySheetAction,
                                                    {parentChannelId = u87, actionType = SquadPartySheetActionEnum.UserCardClicked, voiceStatus = u27}
                                                )

                                                u459(a1)
                                                u464(true)
                                            end,
                                            navigateToHomePage = a1.navigateToHomePage,
                                            navigateToSquadInviteFriends = u610,
                                            openSquadVoiceAbuseReport = a1.openSquadVoiceAbuseReport,
                                        }
                                    ),
                                }
                            ),
                            RegroupRowSpacer = React.createElement(
                                Foundation.View,
                                {
                                    tag = "bg-surface-0",
                                    LayoutOrder = 2,
                                    Size = UDim2.new(1, 0, 0, u2.Gap.Medium),
                                }
                            ),
                            SquadLobbyRegroupRow = React.createElement(
                                Foundation.View,
                                {
                                    tag = "bg-surface-0",
                                    LayoutOrder = 3,
                                    Size = UDim2.new(1, 0, 0, u565),
                                },
                                {
                                    Row = React.createElement(
                                        SquadLobbyRegroupRow,
                                        {localUserId = u9}
                                    ),
                                }
                            ),
                            BottomPadding = React.createElement(
                                Foundation.View,
                                {
                                    tag = "bg-surface-0",
                                    LayoutOrder = 4,
                                    Size = UDim2.new(1, 0, 0, u451),
                                }
                            ),
                        }
                    ),
                SquadLobbyUserGrid = if not u569 then
                    React.createElement(
                        SquadLobbyUserGrid,
                        {
                            containerSize = u65 - Vector2.new(0, u451),
                            paddingBottom = UDim.new(0, u451),
                            users = u312,
                            isInExperience = a1.isInExperience,
                            onUserCardActivated = function(a1)
                                -- Line: 746
                                -- upvalues: u20 (upval), EventNames (upval), u87 (upval)
                                -- upvalues: SquadPartySheetActionEnum (upval), u27 (upval), u459 (upval), u464 (upval)
                                -- types: a1: string
                                u20.fireSquadAnalytics(
                                    EventNames.PartySheetAction,
                                    {
                                        parentChannelId = u87,
                                        actionType = SquadPartySheetActionEnum.UserCardClicked,
                                        voiceStatus = u27,
                                    }
                                )

                                u459(a1)
                                u464(true)
                            end,
                            navigateToHomePage = a1.navigateToHomePage,
                            navigateToSquadInviteFriends = u610,
                            openSquadVoiceAbuseReport = a1.openSquadVoiceAbuseReport,
                        }
                    )
                else
                    nil,
            }
        )
    end

    local v18 = {}
    local navigateToHomePage = a1.navigateToHomePage
    v18[1] = u459
    v18[2] = u464
    v18[3] = u65
    v18[4] = members
    v18[5] = u610
    v18[6] = u72
    v18[7] = navigateToHomePage
    v18[8] = u451
    v18[9] = u24
    v18[10] = if u539 then u579 else if not u555 then nil else u579
    v18[11] = u312
    v18[12] = u569
    v18[13] = if not u569 then nil else u565
    v18[14] = if not u569 then nil else u9
    v18[15] = u27
    v18[16] = a1.openSquadVoiceAbuseReport
    v15 = useMemo_5(v17, v18)
    local useMemo_6 = React.useMemo
    local v19 = {}
    local isInExperience = a1.isInExperience
    local navigateToChat = a1.navigateToChat
    local navigateToHomePage_2 = a1.navigateToHomePage
    local hasUnreadMessages = u102 and u102.hasUnreadMessages
    v19[1] = squadId
    v19[2] = isInExperience
    v19[3] = navigateToChat
    v19[4] = navigateToHomePage_2
    v19[5] = u13
    v19[6] = u447
    v19[7] = hasUnreadMessages
    v17 = useMemo_6(
        function()
            -- Line: 779
            -- upvalues: React (upval), SquadLobbyActionBar (upval), u13 (val), u102 (val), a1 (val), u447 (val)
            -- upvalues: squadId (val)
            local createElement = React.createElement
            local v1 = SquadLobbyActionBar
            local v2 = {squadState = u13, anchorPoint = Vector2.new(0.5, 1)}
            v2.hasUnreadMessages = if not u102 then
                false
            else
                if not u102.hasUnreadMessages then false else u102.hasUnreadMessages
            v2.navigateAwayFromSquad = a1.navigateAwayFromSquad
            v2.navigateToChat = a1.navigateToChat
            v2.navigateToHomePage = a1.navigateToHomePage
            v2.toggleVoiceChatMenu = u447
            v2.position = UDim2.new(0.5, 0, 1, -20)
            v2.squadId = squadId
            v2.isInExperience = a1.isInExperience

            return createElement(v1, v2)
        end,
        v19
    )
    local v20 = {u539, u9, u2, u565}
    v18 = React.useMemo(
        function()
            -- Line: 804
            -- upvalues: u569 (val), u539 (val), React (upval), Foundation (upval), Constants (upval), u2 (val)
            -- upvalues: u565 (val), SquadLobbyRegroupRow (upval), u9 (val)
            if not u569 and u539 then
                return React.createElement(
                    Foundation.View,
                    {
                        tag = "anchor-bottom-center auto-none gui-object-defaults",
                        Position = UDim2.new(0.5, 0, 1, -(20 + Constants.SQUAD_LOBBY_ACTION_BAR_HEIGHT + u2.Gap.XXLarge)),
                        Size = UDim2.new(1, 0, 0, u565),
                    },
                    {
                        Row = React.createElement(
                            SquadLobbyRegroupRow,
                            {localUserId = u9}
                        ),
                    }
                )
            end

            return nil
        end,
        v20
    )
    local v21 = {u555, u2, u565}
    v19 = React.useMemo(
        function()
            -- Line: 825
            -- upvalues: u555 (ref), React (upval), Foundation (upval), Constants (upval), u2 (val), u565 (val)
            -- upvalues: SquadLobbyLuckyRecommendationRow (upval)
            if not u555 then
                return nil
            end

            return React.createElement(
                Foundation.View,
                {
                    tag = "anchor-bottom-center auto-none gui-object-defaults",
                    Position = UDim2.new(0.5, 0, 1, -(20 + Constants.SQUAD_LOBBY_ACTION_BAR_HEIGHT + u2.Gap.XXLarge)),
                    Size = UDim2.new(1, 0, 0, u565),
                },
                {Row = React.createElement(SquadLobbyLuckyRecommendationRow)}
            )
        end,
        v21
    )
    local v22 = {u454, u60, u61, u2}
    v20 = React.useMemo(
        function()
            -- Line: 844
            -- upvalues: u60 (val), React (upval), Foundation (upval), StateLayerAffordance (upval), u61 (val)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval), u454 (val), u2 (val)
            -- upvalues: SquadLobbyVoiceChatMenu (upval), FFlagEnablePartyVoiceChangersInLua (upval), a1 (val)
            if not u60 then
                return nil
            end

            local createElement = React.createElement
            local View = Foundation.View
            local v1 = {
                Size = UDim2.new(1, 0, 1, 0),
                stateLayer = {affordance = StateLayerAffordance.None},
                onActivated = function() -- Line: 850; upvalues: u61 (upval)
                    u61(false)
                end,
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-lobby--voice-chat-menu-backdrop",
            }
            local v2 = {}
            local createElement_2 = React.createElement
            local ScrollView = Foundation.ScrollView
            local v3 = {
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0.5, 0, 0, 0),
                AnchorPoint = Vector2.new(0.5, 0),
                sizeConstraint = {MaxSize = Vector2.new(350, (1 / 0))},
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(1, 0, 1, 0),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                },
                layout = {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                },
            }
            local v4 = {
                FlexibleSpace = React.createElement(
                    Foundation.View,
                    {
                        LayoutOrder = 1,
                        Size = UDim2.new(1, 0, 0, u454),
                        flexItem = {FlexMode = Enum.UIFlexMode.Fill},
                        stateLayer = {affordance = StateLayerAffordance.None},
                        onActivated = function() -- Line: 877; upvalues: u61 (upval)
                            u61(false)
                        end,
                    }
                ),
            }
            local createElement_4 = React.createElement
            local View_3 = Foundation.View
            local v5 = {
                LayoutOrder = 2,
                ZIndex = 3,
                Size = UDim2.new(1, 0, 1, 0),
                flexItem = {ItemLineAlignment = Enum.ItemLineAlignment.Center},
                AutomaticSize = Enum.AutomaticSize.Y,
                padding = Vector2.new(u2.Padding.XLarge, u2.Padding.Medium),
                stateLayer = {affordance = StateLayerAffordance.None},
                onActivated = function() -- Line: 890
                end,
            }
            local v6 = {}
            local createElement_5 = React.createElement
            local v7 = {
                openSquadVoiceChangers = if not FFlagEnablePartyVoiceChangersInLua then nil else a1.openSquadVoiceChangers,
            }
            v6.SquadLobbyVoiceChatMenu = createElement_5(SquadLobbyVoiceChatMenu, v7)
            v4.Menu = createElement_4(View_3, v5, v6)
            v4.BottomPadding = React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 3,
                    Size = UDim2.new(1, 0, 0, u454),
                    stateLayer = {affordance = StateLayerAffordance.None},
                    onActivated = function() -- Line: 903; upvalues: u61 (upval)
                        u61(false)
                    end,
                }
            )
            v2[1] = createElement_2(ScrollView, v3, v4)

            return (createElement(View, v1, v2))
        end,
        v22
    )
    local useMemo_10 = React.useMemo
    local v23 = {}
    local isInExperience_2 = a1.isInExperience
    v23[1] = u87
    v23[2] = isInExperience_2
    v23[3] = FFlagSquadMemberJoinDialogAndOverflowMenu and isWideMode
    v23[4] = u463
    v23[5] = u464
    v23[6] = a1.openViewProfile
    v23[7] = u458
    v23[8] = u459
    v21 = useMemo_10(
        function()
            -- Line: 912
            -- upvalues: FFlagSquadMemberJoinDialogAndOverflowMenu (upval), u463 (val), u458 (val), React (upval)
            -- upvalues: SquadLobbyJoinDialogContainer (upval), a1 (val), isWideMode (val), u459 (val), u464 (val)
            -- upvalues: SquadLobbyUserDropdownMenu (upval), u87 (val)
            if FFlagSquadMemberJoinDialogAndOverflowMenu then
                if u463 and u458 then
                    return (React.createElement(
                        SquadLobbyJoinDialogContainer,
                        {
                            userId = u458,
                            isInExperience = a1.isInExperience,
                            isWideMode = isWideMode,
                            onClose = function() -- Line: 919; upvalues: u459 (upval), u464 (upval)
                                u459(nil)
                                u464(false)
                            end,
                            openViewProfile = a1.openViewProfile,
                        }
                    ))
                end

                return nil
            end

            if u463 and u458 then
                return (React.createElement(
                    SquadLobbyUserDropdownMenu,
                    {
                        userId = u458,
                        isInExperience = a1.isInExperience,
                        onDismiss = function() -- Line: 931; upvalues: u459 (upval), u464 (upval)
                            u459(nil)
                            u464(false)
                        end,
                        openViewProfile = function() -- Line: 935; upvalues: a1 (upval), u458 (upval)
                            a1.openViewProfile(u458)
                        end,
                        openSquadVoiceAbuseReport = a1.openSquadVoiceAbuseReport,
                        parentChannelId = u87,
                    }
                ))
            end

            return nil
        end,
        v23
    )

    React.useEffect(
        function()
            -- Line: 954
            -- upvalues: SquadCoordinationExperienceJoinExperimentation (upval)
            -- upvalues: FFlagEnableSquadRegroupExperimentation (upval), SquadRegroupExperimentation (upval)
            -- upvalues: LuckyRecommendationExperimentation (upval)
            SquadCoordinationExperienceJoinExperimentation.logExposure()

            if FFlagEnableSquadRegroupExperimentation then
                SquadRegroupExperimentation.logExposure()
            end

            LuckyRecommendationExperimentation.logExposure()
        end,
        {}
    )

    v22 = Roact.createFragment({
        SquadLobbyBanners = v16,
        SquadLobbyUsersScrollingFrame = v15,
        SquadLobbyRegroupRow = v18,
        SquadLobbyLuckyRecommendationRow = v19,
        SquadLobbyActionBar = v17,
        SquadLobbyVoiceChatMenu = v20,
        UserDropdownMenu = v21,
    })

    if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
        v22 = React.createElement(SquadLobbySessionProvider.Provider, nil, v22)
    end

    return v22
end