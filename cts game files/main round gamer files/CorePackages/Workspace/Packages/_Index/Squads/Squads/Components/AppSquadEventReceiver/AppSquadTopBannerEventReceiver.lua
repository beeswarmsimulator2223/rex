-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.AppSquadEventReceiver.AppSquadTopBannerEventReceiver
-- Decompile time: 14.84 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local AppTopBanner = require(Parent.AppTopBanner)
local AppTopBannerType = AppTopBanner.Enums.AppTopBannerType
local SetAppTopBanner = AppTopBanner.Actions.SetAppTopBanner
local GetAppTopBannerStore = AppTopBanner.GetAppTopBannerStore
local dependencies = require(Squads.dependencies)
local Cryo = dependencies.Cryo
local React = dependencies.React
local SharedFlags = dependencies.SharedFlags
local Hooks = require(Parent.SquadsCore.Hooks)
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadViewFlags = require(Parent.SquadsCore.SquadExternalContractProvider).SquadViewFlags
local SquadRootViewType = require(Parent.SquadsCore.Enums).SquadRootViewType
local encodeSquadMembers = require(Parent.SquadsCore.encodeSquadMembers)
local useCurrentSquadId = Hooks.useCurrentSquadId
local useCurrentSquadMembers = Hooks.useCurrentSquadMembers
local useCurrentSquadParentChannelId = Hooks.useCurrentSquadParentChannelId
local useDispatch = dependencies.Hooks.useDispatch
local useCanAccessParty = require(Squads.Hooks.useCanAccessParty)
local FFlagEnableSquadTopBannerWideMode = SharedFlags.FFlagEnableSquadTopBannerWideMode
local FFlagUseSignalsForAppTopBanner = SharedFlags.FFlagUseSignalsForAppTopBanner
local FFlagIntroduceTopBannerPartyStates = require(Squads.Flags.FFlagIntroduceTopBannerPartyStates)
local u67 = game:DefineFastFlag("FixSquadTopBannerMemo", false)

return function()
    -- Line: 35
    -- upvalues: useDispatch (val), React (val), SquadExternalContractContext (val), useCurrentSquadId (val)
    -- upvalues: useCurrentSquadParentChannelId (val), FFlagIntroduceTopBannerPartyStates (val)
    -- upvalues: useCurrentSquadMembers (val), u67 (val), Cryo (val), encodeSquadMembers (val), EventNames (val)
    -- upvalues: useCanAccessParty (val), FFlagEnableSquadTopBannerWideMode (val), SquadRootViewType (val)
    -- upvalues: FFlagUseSignalsForAppTopBanner (val), GetAppTopBannerStore (val), AppTopBannerType (val)
    -- upvalues: SetAppTopBanner (val), SquadViewFlags (val)
    local u38, v1, v2
    local u1 = useDispatch()
    local u5 = React.useContext(SquadExternalContractContext)
    local u7 = useCurrentSquadId()
    local u9 = useCurrentSquadParentChannelId()
    local u13 = if not FFlagIntroduceTopBannerPartyStates then nil else useCurrentSquadMembers()

    if not u67 then
        u38 = if not FFlagIntroduceTopBannerPartyStates then
            {}
        else
            if not u13 then
                {}
            else
                Cryo.List.map(
                    u13,
                    function(a1) -- Line: 54
                        return a1.userId
                    end
                )
    else
        v2 = {if not FFlagIntroduceTopBannerPartyStates then nil else u13}
        u38 = React.useMemo(
            function() -- Line: 45; upvalues: FFlagIntroduceTopBannerPartyStates (upval), u13 (val), Cryo (upval)
                if FFlagIntroduceTopBannerPartyStates and u13 then
                    return (Cryo.List.map(
                        u13,
                        function(a1) -- Line: 47
                            return a1.userId
                        end
                    ))
                end

                return {}
            end,
            v2
        )
    end

    local u45 = if not FFlagIntroduceTopBannerPartyStates then nil else React.useRef(os.clock())
    local useCallback = React.useCallback
    local v3 = {}
    local navigateIntoSquadLobby = u5.navigateIntoSquadLobby
    local fireSquadAnalytics = if not FFlagIntroduceTopBannerPartyStates then nil else u5.fireSquadAnalytics
    v3[1] = if not FFlagIntroduceTopBannerPartyStates then nil else u7
    v3[2] = u9
    v3[3] = u1
    v3[4] = navigateIntoSquadLobby
    v3[5] = fireSquadAnalytics
    v3[6] = if not FFlagIntroduceTopBannerPartyStates then nil else u13
    local u113 = useCallback(
        function()
            -- Line: 65
            -- upvalues: u5 (val), u9 (val), u1 (val), FFlagIntroduceTopBannerPartyStates (upval)
            -- upvalues: encodeSquadMembers (upval), u13 (val), EventNames (upval), u7 (val), u45 (val)
            if u5.navigateIntoSquadLobby and u9 then
                u1(
                    u5.navigateIntoSquadLobby(
                        {conversationId = u9},
                        true
                    )
                )
            end

            if FFlagIntroduceTopBannerPartyStates then
                local v1 = encodeSquadMembers(u13)
                u5.fireSquadAnalytics(
                    EventNames.SquadTopBannerClicked,
                    {
                        squadId = u7,
                        parentChannelId = u9,
                        squadMembers = v1,
                        timePassedSinceLastStateUpdatedInSec = os.clock() - u45.current,
                    }
                )
            end
        end,
        v3
    )
    v2 = u5.useGetConversationFromId(u9)
    local type = v2

    if type then
        type = v2.type
    end

    local participants = v2

    if participants then
        participants = v2.participants
    end

    local u127 = useCanAccessParty()
    local u131 = u5.useSquadRootView()

    if not FFlagEnableSquadTopBannerWideMode then
        local u188 = u5.useSquadViewFlags()
        v1 = {
            u7,
            if not FFlagIntroduceTopBannerPartyStates then nil else u38,
            u1,
            u113,
            u188,
            type,
            participants,
            u131,
        }

        React.useEffect(
            function()
                -- Line: 157
                -- upvalues: u7 (val), u188 (val), SquadViewFlags (upval), u131 (val), SquadRootViewType (upval)
                -- upvalues: u127 (val), FFlagIntroduceTopBannerPartyStates (upval), u45 (val)
                -- upvalues: FFlagUseSignalsForAppTopBanner (upval), GetAppTopBannerStore (upval)
                -- upvalues: AppTopBannerType (upval), u38 (ref), type (val), participants (val), u113 (val), u1 (val)
                -- upvalues: SetAppTopBanner (upval)
                local v1 = u7

                if v1 then
                    v1 = true

                    if bit32.band(u188, SquadViewFlags.SquadLobby) ~= 0 then
                        v1 = u131 == SquadRootViewType.None
                    end
                end

                if not u127 or not v1 then
                    if FFlagUseSignalsForAppTopBanner then
                        GetAppTopBannerStore(false).setAppTopBanner(false, AppTopBannerType.None, nil)
                        return
                    end

                    u1(SetAppTopBanner(false, AppTopBannerType.None, nil))

                    return
                end

                if FFlagIntroduceTopBannerPartyStates then
                    u45.current = os.clock()
                end

                if not FFlagUseSignalsForAppTopBanner then
                    local v2 = if not FFlagIntroduceTopBannerPartyStates then
                        nil
                    else
                        {
                            squadMemberList = u38,
                            parentChannelType = type,
                            parentChannelParticipants = participants,
                        }
                    u1(SetAppTopBanner(true, AppTopBannerType.ActiveSquad, v2, u113))

                    return
                end

                local setAppTopBanner = GetAppTopBannerStore(false).setAppTopBanner
                local v3 = if not FFlagIntroduceTopBannerPartyStates then
                    nil
                else
                    {
                        squadMemberList = u38,
                        parentChannelType = type,
                        parentChannelParticipants = participants,
                    }

                setAppTopBanner(true, AppTopBannerType.ActiveSquad, v3, u113)
            end,
            v1
        )
    else
        local u134 = u5.useSquadTopBannerDisabled()
        v1 = {
            u7,
            if not FFlagIntroduceTopBannerPartyStates then nil else u38,
            u1,
            u113,
            type,
            participants,
            u134,
            u131,
        }

        React.useEffect(
            function()
                -- Line: 99
                -- upvalues: u7 (val), u134 (val), u131 (val), SquadRootViewType (upval), u127 (val)
                -- upvalues: FFlagIntroduceTopBannerPartyStates (upval), u45 (val)
                -- upvalues: FFlagUseSignalsForAppTopBanner (upval), GetAppTopBannerStore (upval)
                -- upvalues: AppTopBannerType (upval), u38 (ref), type (val), participants (val), u113 (val), u1 (val)
                -- upvalues: SetAppTopBanner (upval)
                local v1 = u7 and (not u134 or u131 == SquadRootViewType.None)

                if not u127 or not v1 then
                    if FFlagUseSignalsForAppTopBanner then
                        GetAppTopBannerStore(false).setAppTopBanner(false, AppTopBannerType.None, nil)
                        return
                    end

                    u1(SetAppTopBanner(false, AppTopBannerType.None, nil))

                    return
                end

                if FFlagIntroduceTopBannerPartyStates then
                    u45.current = os.clock()
                end

                if not FFlagUseSignalsForAppTopBanner then
                    local v2 = if not FFlagIntroduceTopBannerPartyStates then
                        nil
                    else
                        {
                            squadMemberList = u38,
                            parentChannelType = type,
                            parentChannelParticipants = participants,
                        }
                    u1(SetAppTopBanner(true, AppTopBannerType.ActiveSquad, v2, u113))

                    return
                end

                local setAppTopBanner = GetAppTopBannerStore(false).setAppTopBanner
                local v3 = if not FFlagIntroduceTopBannerPartyStates then
                    nil
                else
                    {
                        squadMemberList = u38,
                        parentChannelType = type,
                        parentChannelParticipants = participants,
                    }

                setAppTopBanner(true, AppTopBannerType.ActiveSquad, v3, u113)
            end,
            v1
        )
    end

    return nil
end