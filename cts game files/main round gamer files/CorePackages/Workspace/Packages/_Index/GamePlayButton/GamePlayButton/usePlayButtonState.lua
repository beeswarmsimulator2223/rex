-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.usePlayButtonState
-- Decompile time: 19.68 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local PlayButtonStates = require(GamePlayButton.PlayButtonStates)
local FetchGamePlayButtonData = require(GamePlayButton.FetchGamePlayButtonData)
local ApiPostPreparePurchase = require(GamePlayButton.ApiPostPreparePurchase)
local PlaytestUnlockUpsell = require(GamePlayButton.PlaytestUnlockUpsell)
local Parent = GamePlayButton.Parent
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local React = require(Parent.React)

require(Parent.PlayabilityRodux)

local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local FetchGamePlayabilityAndProductInfo = require(Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local GamesProductInfoReducer = (require(Parent.GameProductInfoRodux)).GamesProductInfoReducer
local useCurrentSquadSelector = require(Parent.RoduxSquads).Hooks.useCurrentSquadSelector
local useIsExperienceInvitePending = require(Parent.Squads.useIsExperienceInvitePending)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useRouteName = require(Parent.Navigation).useRouteName
local sendPlayButtonLoadingDuration = require(Parent.DiscoveryAnalytics).Events.sendPlayButtonLoadingDuration
local FFlagLuaAppParentUpsellPolicy = require(Parent.SharedFlags).FFlagLuaAppParentUpsellPolicy
local FFlagLuaAppEnablePlayableStateWhenLoading = require(Parent.SharedFlags).FFlagLuaAppEnablePlayableStateWhenLoading
local FFlagLuaAppSupportDisablePlayableWhenLoading = require(Parent.SharedFlags).FFlagLuaAppSupportDisablePlayableWhenLoading
local FFlagLuaAppDisablePlayableWhenLoadingForce = require(Parent.SharedFlags).FFlagLuaAppDisablePlayableWhenLoadingForce
local FFlagLuaAppPlayButtonAmpAgeCheckFlow = require(Parent.SharedFlags).FFlagLuaAppPlayButtonAmpAgeCheckFlow
local FFlagLuaAppParentApprovedExperiences = require(Parent.SharedFlags).FFlagLuaAppParentApprovedExperiences
local FFlagLuaAppPlayButtonLoadingDurationTelemetry = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingDurationTelemetry
local FFlagLuaAppPlayButtonPrivatePTEnableSingleButton = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePTEnableSingleButton
local FFlagLuaAppPlayButtonPrivatePTEnableDualButton = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePTEnableDualButton
local u121 = game:DefineFastFlag("LuaAppPlaytestSingleBlocksPlayable", false)
local FFlagLuaAppEnableFlexibleFeatureTileVariants = (require(Parent.SharedFlags)).FFlagLuaAppEnableFlexibleFeatureTileVariants

local function selectPlayButtonState(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 58
    -- upvalues: RetrievalStatus (val), FFlagLuaAppPlayButtonPrivatePTEnableSingleButton (val)
    -- upvalues: PlaytestUnlockUpsell (val), u121 (val), PlayButtonStates (val), PlayabilityStatusEnum (val)
    -- upvalues: FFlagLuaAppPlayButtonAmpAgeCheckFlow (val), FFlagLuaAppParentUpsellPolicy (val)
    -- upvalues: FFlagLuaAppParentApprovedExperiences (val), FFlagEnableGameJoinEarlyAccess (val)
    -- upvalues: GetFFlagIsSquadEnabled (val)
    -- types: a5: boolean?, a7: boolean?, a8: boolean?
    local Playable, v1, v2
    local dispatch = 0

    while true do
        if dispatch < 32 then
            if dispatch < 16 then
                if dispatch < 8 then
                    if dispatch < 4 then
                        if dispatch < 2 then
                            dispatch = if dispatch < 1 then
                                if a1 ~= RetrievalStatus.Done then 53 else 1
                            else
                                if a2 == nil then 53 else 2
                        elseif dispatch < 3 then
                            dispatch = if not FFlagLuaAppPlayButtonPrivatePTEnableSingleButton then 9 else 3
                        else
                            v2 = false
                            dispatch = if a2.privatePlaytestInfo == nil then 10 else 4
                        end
                    elseif dispatch < 6 then
                        if dispatch < 5 then
                            v2 = not a2.privatePlaytestInfo.isPlayable
                            dispatch = if not v2 then 10 else 5
                        else
                            dispatch = if PlaytestUnlockUpsell.getType(a2.privatePlaytestInfo.playabilityStatus)
                                ~= nil then
                                7
                            else
                                6
                        end
                    else
                        v2 = not (dispatch < 7)
                        dispatch = 8
                    end
                elseif dispatch < 12 then
                    if not (dispatch < 10) then
                        dispatch = if dispatch < 11 then
                            if a2.isPlayable ~= true then 14 else 11
                        else
                            if not u121 then 13 else 12
                    else
                        if not (dispatch < 9) then
                            v2 = nil
                        end

                        dispatch = 10
                    end
                elseif not (dispatch < 14) then
                    dispatch = if dispatch < 15 then
                        if not FFlagLuaAppPlayButtonPrivatePTEnableSingleButton then 17 else 15
                    else
                        if not v2 then 17 else 16
                elseif dispatch < 13 then
                    dispatch = if v2 then 14 else 13
                else
                    Playable = PlayButtonStates.Playable
                    dispatch = 54
                end
            elseif dispatch < 24 then
                if dispatch < 20 then
                    if not (dispatch < 18) then
                        dispatch = if dispatch < 19 then
                            if a3 == nil then 21 else 19
                        else
                            if a3.isForSale ~= true then 21 else 20
                    elseif dispatch < 17 then
                        Playable = PlayButtonStates.ActionNeeded
                        dispatch = 54
                    else
                        dispatch = if a2.playabilityStatus
                            ~= PlayabilityStatusEnum.PurchaseRequired then
                            21
                        else
                            18
                    end
                elseif not (dispatch < 22) then
                    dispatch = if dispatch < 23 then
                        if a3 == nil then 25 else 23
                    else
                        if a3.isForSale ~= true then 25 else 24
                elseif dispatch < 21 then
                    Playable = PlayButtonStates.PaidAccess
                    dispatch = 54
                else
                    dispatch = if a2.playabilityStatus
                        ~= PlayabilityStatusEnum.FiatPurchaseRequired then
                        25
                    else
                        22
                end
            elseif dispatch < 28 then
                if not (dispatch < 26) then
                    dispatch = if dispatch < 27 then
                        if a2.playabilityStatus
                            == PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser then
                            35
                        else
                            27
                    else
                        if not FFlagLuaAppParentUpsellPolicy then 29 else 28
                elseif dispatch < 25 then
                    Playable = PlayButtonStates.FiatPaidAccess
                    dispatch = 54
                else
                    dispatch = if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then 36 else 26
                end
            elseif not (dispatch < 30) then
                dispatch = if dispatch < 31 then
                    if not v1 then 34 else 31
                else
                    if a2.playabilityStatus
                        == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
                        35
                    else
                        32
            else
                v1 = if dispatch < 29 then a7 else true
                dispatch = 30
            end
        elseif dispatch < 48 then
            if dispatch < 40 then
                if dispatch < 36 then
                    if dispatch < 34 then
                        dispatch = if dispatch < 33 then
                            if not FFlagLuaAppParentApprovedExperiences then 34 else 33
                        else
                            if a2.playabilityStatus
                                == PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval then
                                35
                            else
                                34
                    elseif dispatch < 35 then
                        dispatch = if a2.playabilityStatus
                            ~= PlayabilityStatusEnum.ContextualPlayabilityAgeCheckRequired then
                            36
                        else
                            35
                    else
                        Playable = PlayButtonStates.ActionNeeded
                        dispatch = 54
                    end
                elseif dispatch < 38 then
                    dispatch = if dispatch < 37 then
                        if FFlagLuaAppPlayButtonAmpAgeCheckFlow then 39 else 37
                    else
                        if a2.playabilityStatus
                            ~= PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser then
                            39
                        else
                            38
                elseif dispatch < 39 then
                    Playable = PlayButtonStates.ActionNeeded
                    dispatch = 54
                else
                    dispatch = if FFlagLuaAppPlayButtonAmpAgeCheckFlow then 48 else 40
                end
            elseif dispatch < 44 then
                if dispatch < 42 then
                    if dispatch < 41 then
                        dispatch = if not FFlagLuaAppParentUpsellPolicy then 42 else 41
                    else
                        v1 = a7
                        dispatch = 43
                    end
                elseif dispatch < 43 then
                    v1 = true
                    dispatch = 43
                else
                    dispatch = if not v1 then 48 else 44
                end
            elseif dispatch < 46 then
                dispatch = if dispatch < 45 then
                    if a2.playabilityStatus
                        == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
                        47
                    else
                        45
                else
                    if not FFlagLuaAppParentApprovedExperiences then 48 else 46
            elseif dispatch < 47 then
                dispatch = if a2.playabilityStatus
                    ~= PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval then
                    48
                else
                    47
            else
                Playable = PlayButtonStates.ActionNeeded
                dispatch = 54
            end
        elseif dispatch < 56 then
            if dispatch < 52 then
                if dispatch < 50 then
                    dispatch = if dispatch < 49 then
                        if not FFlagEnableGameJoinEarlyAccess then 52 else 49
                    else
                        if not a8 then 52 else 50
                elseif dispatch < 51 then
                    dispatch = if a2.playabilityStatus
                        ~= PlayabilityStatusEnum.PlusSubscriptionRequired then
                        52
                    else
                        51
                else
                    Playable = PlayButtonStates.EarlyAccessLocked
                    dispatch = 54
                end
            elseif not (dispatch < 54) then
                dispatch = if dispatch < 55 then
                    if not GetFFlagIsSquadEnabled() then 64 else 55
                else
                    if Playable ~= PlayButtonStates.Playable then 64 else 56
            else
                Playable = if dispatch < 53 then
                    PlayButtonStates.UnplayableOther
                else
                    PlayButtonStates.Playable
                dispatch = 54
            end
        elseif dispatch < 60 then
            dispatch = if not (dispatch < 58) then
                if dispatch < 59 then
                    if not a6 then 61 else 59
                else
                    if not a6.maxPlayers then 61 else 60
            else
                if dispatch < 57 then
                    if not a4 then 64 else 57
                else
                    if not (#a4.members > 1) then 64 else 58
        elseif dispatch < 62 then
            dispatch = if dispatch < 61 then
                if not (1 < a6.maxPlayers) then 64 else 61
            else
                if not a5 then 63 else 62
        elseif dispatch < 63 then
            return PlayButtonStates.WaitingForParty
        else
            if not (dispatch < 64) then
                return Playable
            end

            Playable = PlayButtonStates.PlayableWithParty
            dispatch = 64
        end
    end
end

local function selectSecondaryPlayButtonState(a1, a2)
    -- Line: 161
    -- upvalues: FFlagLuaAppPlayButtonPrivatePTEnableDualButton (val), PlaytestUnlockUpsell (val)
    -- upvalues: PlayButtonStates (val), PlayabilityStatusEnum (val)
    -- types: a1: string
    local v1

    if a2 == nil then
        return nil
    end

    if FFlagLuaAppPlayButtonPrivatePTEnableDualButton and a2.privatePlaytestInfo ~= nil then
        local privatePlaytestInfo = a2.privatePlaytestInfo
        local v2 = PlaytestUnlockUpsell.getType(privatePlaytestInfo.playabilityStatus)

        if a1 == PlayButtonStates.ActionNeeded then
            return nil
        end

        if not privatePlaytestInfo.isPlayable and v2 == nil then
            v1 = true

            if a1 ~= PlayButtonStates.PaidAccess then
                v1 = true

                if a1 ~= PlayButtonStates.FiatPaidAccess then
                    if a2.playabilityStatus ~= PlayabilityStatusEnum.FiatPurchaseDeviceRestricted then
                        v1 = false

                        if a2.playabilityStatus
                            == PlayabilityStatusEnum.ContextualPlayabilityRegionalAvailability then
                            v1 = a1 == PlayButtonStates.UnplayableOther
                        end
                    else
                        v1 = true

                        if a1 ~= PlayButtonStates.UnplayableOther then
                            v1 = false

                            if a2.playabilityStatus
                                == PlayabilityStatusEnum.ContextualPlayabilityRegionalAvailability then
                                v1 = a1 == PlayButtonStates.UnplayableOther
                            end
                        end
                    end
                end
            end

            if v1 and a2.demoModeAvailable then
                return PlayButtonStates.DemoMode
            end

            return nil
        end

        return PlayButtonStates.Playtest
    end

    v1 = true

    if a1 ~= PlayButtonStates.PaidAccess then
        v1 = true

        if a1 ~= PlayButtonStates.FiatPaidAccess then
            if a2.playabilityStatus ~= PlayabilityStatusEnum.FiatPurchaseDeviceRestricted then
                v1 = false

                if a2.playabilityStatus == PlayabilityStatusEnum.ContextualPlayabilityRegionalAvailability then
                    v1 = a1 == PlayButtonStates.UnplayableOther
                end
            else
                v1 = true

                if a1 ~= PlayButtonStates.UnplayableOther then
                    v1 = false

                    if a2.playabilityStatus
                        == PlayabilityStatusEnum.ContextualPlayabilityRegionalAvailability then
                        v1 = a1 == PlayButtonStates.UnplayableOther
                    end
                end
            end
        end
    end

    if v1 and a2.demoModeAvailable then
        return PlayButtonStates.DemoMode
    end

    return nil
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 197
    -- upvalues: useDispatch (val), React (val), FFlagLuaAppEnableFlexibleFeatureTileVariants (val)
    -- upvalues: FetchGamePlayButtonData (val), FFlagLuaAppParentUpsellPolicy (val), useAppPolicy (val)
    -- upvalues: FFlagLuaAppSupportDisablePlayableWhenLoading (val), FFlagLuaAppDisablePlayableWhenLoadingForce (val)
    -- upvalues: GetFFlagIsSquadEnabled (val), useCurrentSquadSelector (val), useIsExperienceInvitePending (val)
    -- upvalues: useSelector (val), FFlagEnableGameJoinEarlyAccess (val), GamePlayButton (val)
    -- upvalues: FFlagLuaAppEnablePlayableStateWhenLoading (val), PlayButtonStates (val), ApiPostPreparePurchase (val)
    -- upvalues: RetrievalStatus (val), FetchGamePlayabilityAndProductInfo (val), GamesProductInfoReducer (val)
    -- upvalues: selectPlayButtonState (val), FFlagLuaAppPlayButtonLoadingDurationTelemetry (val), useRouteName (val)
    -- upvalues: sendPlayButtonLoadingDuration (val), selectSecondaryPlayButtonState (val)
    -- types: a3: number?, a4: boolean?, a5: boolean?, a6: string?, a7: boolean?
    local u8 = useDispatch()
    local v1 = {a2, a3}

    React.useEffect(
        function()
            -- Line: 208
            -- upvalues: FFlagLuaAppEnableFlexibleFeatureTileVariants (upval), a2 (val), a3 (val), u8 (val)
            -- upvalues: FetchGamePlayButtonData (upval), a1 (val)
            if FFlagLuaAppEnableFlexibleFeatureTileVariants and a2 == "" then
                return
            end

            local u2 = nil

            if a3 == nil or not (a3 > 0) then
                u8(FetchGamePlayButtonData.Fetch(a1, a2))
            else
                u2 = task.delay(
                    a3,
                    function()
                        -- Line: 216
                        -- upvalues: u2 (ref), u8 (upval), FetchGamePlayButtonData (upval), a1 (upval), a2 (upval)
                        u2 = nil
                        u8(FetchGamePlayButtonData.Fetch(a1, a2))
                    end
                )
            end

            return function() -- Line: 224; upvalues: u2 (ref)
                if u2 ~= nil then
                    task.cancel(u2)
                end
            end
        end,
        v1
    )

    local u21 = nil

    if FFlagLuaAppParentUpsellPolicy then
        u21 = useAppPolicy(function(a1) -- Line: 233
            return a1.getShouldShowVpcPlayButtonUpsells()
        end)
    end

    local u28 = nil

    if FFlagLuaAppSupportDisablePlayableWhenLoading then
        v1 = useAppPolicy(function(a1) -- Line: 240
            return a1.getDisablePlayableWhenLoading()
        end)
        u28 = FFlagLuaAppDisablePlayableWhenLoadingForce or v1
    end

    local u33 = if not GetFFlagIsSquadEnabled() then nil else useCurrentSquadSelector()
    local u38 = if not GetFFlagIsSquadEnabled() then nil else useIsExperienceInvitePending()
    local u45 = useSelector(function(a1) -- Line: 249; upvalues: a2 (val)
        return a1.PlayabilityStatus and a1.PlayabilityStatus[a2] or nil
    end)
    local v2 = nil

    if FFlagEnableGameJoinEarlyAccess then
        v2 = require(GamePlayButton.EarlyAccess.useGameJoinEarlyAccess)(a2, u45)
        local u61 = false

        if v2 ~= nil then
            u61 = v2.isPendingUnlock == true
        end

        local unlockRefetchTick = if v2 == nil then 0 else v2.unlockRefetchTick
        local u69 = false

        if v2 ~= nil then
            u69 = v2.gainedSubscription == true
        end

        local v3 = {u61, unlockRefetchTick, u69, a2}
        React.useEffect(
            function()
                -- Line: 263
                -- upvalues: u61 (val), u69 (val), u8 (val), FetchGamePlayButtonData (upval), a1 (val), a2 (val)
                if u61 or u69 then
                    u8(FetchGamePlayButtonData.Fetch(a1, a2, true))
                end
            end,
            v3
        )
    end

    local u151 = useSelector(function(a1)
        -- Line: 270
        -- upvalues: FetchGamePlayButtonData (upval), a2 (val), FFlagLuaAppEnablePlayableStateWhenLoading (upval)
        -- upvalues: a4 (val), FFlagLuaAppSupportDisablePlayableWhenLoading (upval), u28 (ref)
        -- upvalues: GetFFlagIsSquadEnabled (upval), u33 (val), u38 (val), PlayButtonStates (upval)
        -- upvalues: ApiPostPreparePurchase (upval), RetrievalStatus (upval), FetchGamePlayabilityAndProductInfo (upval)
        -- upvalues: GamesProductInfoReducer (upval), selectPlayButtonState (upval), u45 (val)
        -- upvalues: FFlagLuaAppParentUpsellPolicy (upval), u21 (ref), FFlagEnableGameJoinEarlyAccess (upval), a7 (val)
        if not FetchGamePlayButtonData.IsLoading(a1, a2) then
            if (ApiPostPreparePurchase.GetFetchingStatus(a1, a2)) == RetrievalStatus.Fetching then
                return PlayButtonStates.Loading
            end

            local v1 = FetchGamePlayabilityAndProductInfo.GetFetchingStatus(a1, a2)
            local v2 = a1[GamesProductInfoReducer.key]
                and a1[GamesProductInfoReducer.key][a2]
                or nil

            if GetFFlagIsSquadEnabled() then
                return (selectPlayButtonState(v1, u45, v2, u33, u38, a1.GameDetails[a2], if not FFlagLuaAppParentUpsellPolicy then nil else u21, if not FFlagEnableGameJoinEarlyAccess then nil else a7))
            end

            return (selectPlayButtonState(v1, u45, v2, nil, nil, nil, if not FFlagLuaAppParentUpsellPolicy then nil else u21, if not FFlagEnableGameJoinEarlyAccess then nil else a7))
        end

        if not FFlagLuaAppEnablePlayableStateWhenLoading or not a4 then
            return PlayButtonStates.Loading
        end

        if FFlagLuaAppSupportDisablePlayableWhenLoading and u28 then
            return PlayButtonStates.Loading
        end

        if GetFFlagIsSquadEnabled() and u33 and #u33.members > 1 then
            if u38 then
                return PlayButtonStates.WaitingForParty
            end

            return PlayButtonStates.PlayableWithParty
        end

        return PlayButtonStates.Playable
    end)

    if FFlagLuaAppPlayButtonLoadingDurationTelemetry then
        local u154 = useRouteName()
        local u158 = React.useRef(nil)
        local u162 = React.useRef(nil)
        local u166 = React.useRef(nil)
        local u170 = React.useRef(nil)
        local u174 = React.useRef(u151)
        u174.current = u151
        local u178 = React.useRef(u45)
        u178.current = u45
        local u183 = React.useCallback(
            function(a1)
                -- Line: 348
                -- upvalues: u158 (val), u162 (val), u166 (val), sendPlayButtonLoadingDuration (upval), u174 (val)
                -- upvalues: u178 (val), u170 (val)
                -- types: a1: string
                local current = u158.current
                local current_2 = u162.current
                local current_3 = u166.current

                if current and current_2 then
                    u158.current = nil
                    u162.current = nil
                    local v1 = sendPlayButtonLoadingDuration
                    local v2 = {universeId = current_2}
                    v2.durationMs = math.floor(((os.clock()) - current) * 1000)
                    v2.endReason = a1
                    v2.endPlayButtonState = u174.current
                    v2.endPlayabilityStatus = u178.current and u178.current.playabilityStatus
                        or nil
                    v2.pageName = u170.current

                    v1(v2, current_3)

                    u166.current = nil
                    u170.current = nil
                end
            end,
            {}
        )
        local v4 = {u151, u183, a2, a5, a6, u154}

        React.useEffect(
            function()
                -- Line: 375
                -- upvalues: u151 (val), PlayButtonStates (upval), a5 (val), u158 (val), u162 (val), a2 (val)
                -- upvalues: u166 (val), a6 (val), u170 (val), u154 (val), u183 (val)
                if u151 ~= PlayButtonStates.Loading then
                    u183("stateChanged")
                    return
                end

                if not a5 then
                    return
                end

                if not u158.current then
                    u158.current = os.clock()
                    u162.current = a2
                    u166.current = a6
                    u170.current = u154

                    return
                end

                if u162.current == a2 then
                    return
                end

                u183("universeChanged")

                u158.current = os.clock()
                u162.current = a2
                u166.current = a6
                u170.current = u154
            end,
            v4
        )

        v4 = {u183}
        React.useEffect(
            function() -- Line: 407; upvalues: u183 (val)
                return function() -- Line: 408; upvalues: u183 (upval)
                    u183("unmounted")
                end
            end,
            v4
        )
    end

    return {
        playButtonState = u151,
        secondaryPlayButtonState = selectSecondaryPlayButtonState(u151, u45),
        playabilityStatus = u45,
        earlyAccess = v2,
    }
end