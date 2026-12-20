-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Hooks.useAgeCheckUpsellState
-- Decompile time: 12.97 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local GameDetailRodux = require(Parent.GameDetailRodux)
local React = require(Parent.React)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local SignalsReact = require(Parent.SignalsReact)
local NetworkingGames = require(SocialExperienceJoin.Networking.NetworkingGames)
local JoinCardCacheStore = require(SocialExperienceJoin.Stores.JoinCardCacheStore)
local PlayabilityStatusEnum = (require(Parent.DiscoveryTypes)).PlayabilityStatusEnum
local FetchUserSettingsAndOptions = GameDetailRodux.FetchUserSettingsAndOptions
local ApiFetchAgeRecommendations = GameDetailRodux.AgeRecommendations.ApiFetchAgeRecommendations
local RoactNetworking = RoactServiceTags.RoactNetworking
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useRoactService = RobloxAppHooks.useRoactService
local useSignalState = SignalsReact.useSignalState
local FFlagLuaAppPlayButtonAmpAgeCheckFlow = require(Parent.SharedFlags).FFlagLuaAppPlayButtonAmpAgeCheckFlow
local FFlagLuaAppPlayButtonWizardCloseDelay = require(Parent.SharedFlags).FFlagLuaAppPlayButtonWizardCloseDelay
local FIntLuaAppPlayButtonWizardCloseDelayMs = require(Parent.SharedFlags).FIntLuaAppPlayButtonWizardCloseDelayMs
local FStringLuaAppPlayButtonAgeCheckAmpFeatureName = require(Parent.SharedFlags).FStringLuaAppPlayButtonAgeCheckAmpFeatureName
local FStringLuaAppPlayButtonAgeCheckAmpNameSpace = require(Parent.SharedFlags).FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local AmpUpsell = require(Parent.AmpUpsell)
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local delayedAmpWizardCompletionCallbackOverride = require(Parent.GamePlayButton).delayedAmpWizardCompletionCallbackOverride
local v1 = game:DefineFastString("LuaAppUpsellMaturityRatingToSettingMapping", "mild=NinePlus,moderate=ThirteenPlus,restricted=SeventeenPlus,unrated=ThirteenPlus")
local u84 = {}
local u88 = (function(a1) -- Line: 55; types: a1: string
    local v1
    local v2 = {}

    if a1 == "" then
        return v2
    end

    for i, j in string.split(a1, ",") do
        v1 = string.split(j, "=")

        if #v1 == 2 and v1[1] ~= "" and v1[2] ~= "" then
            v2[v1[1]] = v1[2]
        end
    end

    return v2
end)(v1)

local function parentalControlsRequiresAgeCheck(a1, a2) -- Line: 71; upvalues: u88 (val); types: a2: string?
    if a1 and a2 then
        local contentAgeRestriction = a1.contentAgeRestriction

        if contentAgeRestriction and contentAgeRestriction.options then
            local v1 = u88[a2]

            if not v1 then
                return false
            end

            for i, j in contentAgeRestriction.options do
                if j and j.option and j.option.optionValue == v1 then
                    return j.requirement == "ContentAgeRestrictionVerification"
                end
            end

            return false
        end

        return false
    end

    return false
end

return function(a1, a2)
    -- Line: 110
    -- upvalues: useDispatch (val), useRoactService (val), RoactNetworking (val), React (val), JoinCardCacheStore (val)
    -- upvalues: useSignalState (val), useSelector (val), NetworkingGames (val), PlayabilityStatusEnum (val)
    -- upvalues: ApiFetchAgeRecommendations (val), FetchUserSettingsAndOptions (val), u84 (val)
    -- upvalues: parentalControlsRequiresAgeCheck (val), FFlagLuaAppPlayButtonAmpAgeCheckFlow (val)
    -- upvalues: AccessResponseEnum (val), OpenAmpWizardContainer (val)
    -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (val), FStringLuaAppPlayButtonAgeCheckAmpNameSpace (val)
    -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (val), delayedAmpWizardCompletionCallbackOverride (val)
    -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (val)
    -- types: a1: string, a2: function?
    local u3 = useDispatch()
    local u6 = useRoactService(RoactNetworking)
    local u10, u11 = React.useState(false)
    local v1, u16 = React.useState(false)
    local u19 = JoinCardCacheStore.get()
    local v2 = useSignalState(u19.getPlayabilityEntries)
    local v3 = useSignalState(u19.getUserSettings)
    local u27 = if a1 == "" then nil else v2[a1]
    local u35 = React.useRef(u27 ~= nil)
    local v4 = useSelector(function(a1_2) -- Line: 127; upvalues: a1 (val)
        local AgeRecommendations = a1_2.AgeRecommendations and a1_2.AgeRecommendations[a1]

        if AgeRecommendations
            and AgeRecommendations.summary
            and AgeRecommendations.summary.ageRecommendation then
            return AgeRecommendations.summary.ageRecommendation.contentMaturity
        end

        return nil
    end)
    local v5 = {u3, a1, u19}

    React.useEffect(
        function()
            -- Line: 135
            -- upvalues: a1 (val), u11 (val), u16 (val), u19 (val), u3 (val), NetworkingGames (upval)
            if a1 == "" then
                u11(true)
                u16(false)

                return
            end

            if (u19.getPlayabilityEntries(false))[a1] ~= nil then
                u11(true)
                u16(u19.getUserSettings(false) ~= nil)

                return
            end

            u16(false)
            u11(false)

            ;(((u3(
                (NetworkingGames.GetExperiencesPlayabilityStatus.API({a1}))
            )):andThen(function(a1_2) -- Line: 155; upvalues: u19 (upval), a1 (upval)
                local responseBody = a1_2.responseBody and a1_2.responseBody[1]

                if responseBody then
                    u19.setPlayabilityEntry(a1, responseBody)
                end
            end)):catch(function() -- Line: 161
            end)):finally(function() -- Line: 162; upvalues: u11 (upval)
                u11(true)
            end)
        end,
        v5
    )

    v5 = {u3, u6, a1, u27}
    React.useEffect(
        function()
            -- Line: 167
            -- upvalues: a1 (val), u27 (val), PlayabilityStatusEnum (upval), u3 (val)
            -- upvalues: ApiFetchAgeRecommendations (upval), u6 (val), u16 (val)
            if a1 == ""
                or (u27 and u27.playabilityStatus)
                    ~= PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
                return
            end

            ;(u3(ApiFetchAgeRecommendations.Fetch(u6, a1)):catch(function() -- Line: 176
            end)):finally(function() -- Line: 176; upvalues: u16 (upval)
                u16(true)
            end)
        end,
        v5
    )

    v5 = {u6, a1, u27, u19}
    React.useEffect(
        function()
            -- Line: 181
            -- upvalues: a1 (val), u27 (val), PlayabilityStatusEnum (upval), u19 (val)
            -- upvalues: FetchUserSettingsAndOptions (upval), u6 (val), u84 (upval)
            if a1 == ""
                or (u27 and u27.playabilityStatus)
                    ~= PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls
                or u19.getUserSettings(false) ~= nil then
                return
            end

            ;((FetchUserSettingsAndOptions(u6)):andThen(function(a1) -- Line: 192; upvalues: u19 (upval)
                u19.setUserSettings(a1)
            end)):catch(function() -- Line: 194; upvalues: u19 (upval), u84 (upval)
                u19.setUserSettings(u84)
            end)
        end,
        v5
    )

    local v6 = false

    if u27 ~= nil then
        v6 = false

        if u27.playabilityStatus
            == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
            v6 = parentalControlsRequiresAgeCheck(v3, v4)
        end
    end

    local u102 = false

    if u27 ~= nil then
        u102 = true

        if u27.playabilityStatus ~= PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser then
            if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then
                u102 = v6
            else
                u102 = true

                if u27.playabilityStatus ~= PlayabilityStatusEnum.ContextualPlayabilityAgeCheckRequired then
                    u102 = v6
                end
            end
        end
    end

    local v7 = {u3, u6, a1, u19}
    local u123 = React.useCallback(
        function()
            -- Line: 211
            -- upvalues: a1 (val), u3 (val), NetworkingGames (upval), u19 (val), FetchUserSettingsAndOptions (upval)
            -- upvalues: u6 (val), u84 (upval)
            if a1 == "" then
                return
            end

            ;((u3(
                (NetworkingGames.GetExperiencesPlayabilityStatus.API({a1}))
            )):andThen(function(a1_2) -- Line: 216; upvalues: u19 (upval), a1 (upval)
                local responseBody = a1_2.responseBody and a1_2.responseBody[1]

                if responseBody then
                    u19.setPlayabilityEntry(a1, responseBody)
                end
            end)):catch(function() -- Line: 222; upvalues: u19 (upval), a1 (upval)
                u19.clearPlayabilityEntry(a1)
            end)

            ;((FetchUserSettingsAndOptions(u6)):andThen(function(a1) -- Line: 225; upvalues: u19 (upval)
                u19.setUserSettings(a1)
            end)):catch(function() -- Line: 227; upvalues: u19 (upval), u84 (upval)
                u19.setUserSettings(u84)
            end)
        end,
        v7
    )
    local v8 = {u3, u123, a2}
    local u136 = React.useCallback(
        function()
            -- Line: 232
            -- upvalues: AccessResponseEnum (upval), u123 (val), a2 (val), u3 (val), OpenAmpWizardContainer (upval)
            -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (upval)
            -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (upval)
            -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (upval)
            -- upvalues: delayedAmpWizardCompletionCallbackOverride (upval)
            -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (upval)
            local function onAmpWizardCompletion(a1, a2_2)
                -- Line: 233
                -- upvalues: AccessResponseEnum (upval), u123 (upval), a2 (upval)
                -- types: a1: string?
                if (if a1 ~= AccessResponseEnum.Granted then
                    if a1 ~= AccessResponseEnum.Error then "Cancelled" else "Error"
                else
                    "Success")
                    == "Success" then
                    u123()
                end

                if a2 then
                    local v1
                    a2(v1)
                end
            end

            local v1 = if not FFlagLuaAppPlayButtonWizardCloseDelay then
                nil
            else
                delayedAmpWizardCompletionCallbackOverride(onAmpWizardCompletion, FIntLuaAppPlayButtonWizardCloseDelayMs)

            u3(OpenAmpWizardContainer(FStringLuaAppPlayButtonAgeCheckAmpFeatureName, onAmpWizardCompletion, nil, "joinCardAgeCheckRequired", nil, FStringLuaAppPlayButtonAgeCheckAmpNameSpace, nil, nil, v1))
        end,
        v8
    )
    local u157 = false

    if u27 ~= nil then
        u157 = false

        if u27.playabilityStatus
            == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
            u157 = true

            if v3 ~= nil then
                u157 = false

                if v4 == nil then
                    u157 = not v1
                end
            end
        end
    end

    local playabilityStatus = if not u27 then nil else u27.playabilityStatus

    return React.useMemo(
        function()
            -- Line: 275
            -- upvalues: playabilityStatus (val), u10 (val), u157 (val), u102 (val), u35 (val), u136 (val), u123 (val)
            return {
                cachedPlayabilityStatus = playabilityStatus,
                playabilityChecked = u10,
                pendingParentalControlsResolution = u157,
                ageCheckRequired = u102,
                playabilityFromCache = u35.current,
                joinAgeCheckUpsellFlow = u136,
                refetchPlayability = u123,
            }
        end,
        {playabilityStatus, u10, u157, u102, u136, u123}
    )
end