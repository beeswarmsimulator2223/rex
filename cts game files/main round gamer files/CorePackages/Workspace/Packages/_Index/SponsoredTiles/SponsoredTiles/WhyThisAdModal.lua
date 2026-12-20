-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.WhyThisAdModal
-- Decompile time: 11.30 ms

local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local CentralOverlay = require(Parent.CentralOverlay)
local Foundation = require(Parent.Foundation)
local GameDetailRodux = require(Parent.GameDetailRodux)
local Http = require(Parent.Http)
local Loggers = require(Parent.Loggers)
local Localization = require(Parent.Localization)
local NavigationRodux = require(Parent.NavigationRodux)
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactUtils = require(Parent.RoactUtils)
local AppPage = RobloxAppEnums.AppPage
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local Dialog = Foundation.Dialog
local View = Foundation.View
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useLocalization = Localization.Hooks.useLocalization
local useRoactService = RobloxAppHooks.useRoactService
local flaggedMutedError = Loggers.flaggedMutedError
local RoactNetworking = RoactServiceTags.RoactNetworking
local ApiFetchGameDetails = GameDetailRodux.GameDetails.ApiFetchGameDetails
local RetrievalStatus = Http.Enum.RetrievalStatus
local SponsoredUserCohort = require(SponsoredTiles.Enums.SponsoredUserCohort)
local OmniRecommendationsContentType = require(Parent.DiscoveryTypes).OmniRecommendationsContentType
local FStringLuaAppAdPreferencesUrl = require(Parent.SharedFlags).FStringLuaAppAdPreferencesUrl
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning

local function useCreatorName(a1)
    -- Line: 49
    -- upvalues: useDispatch (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), useSelector (val), ApiFetchGameDetails (val), React (val)
    -- upvalues: RetrievalStatus (val)
    -- types: a1: string
    local u2 = useDispatch()
    local u5 = useRoactService(RoactNetworking)

    if not FFlagLuaAppEnableNxMRoduxApportioning then
        local u42 = useSelector(function(a1_2) -- Line: 74; upvalues: a1 (val), ApiFetchGameDetails (upval)
            return a1 and ApiFetchGameDetails.GetFetchingStatus(a1_2, a1) or nil
        end)
        local u45 = useSelector(function(a1_2) -- Line: 78; upvalues: a1 (val)
            return a1 and a1_2.GameDetails[a1] or nil
        end)
        local v1 = {a1, u45, u42, u2, u5}

        React.useEffect(
            function()
                -- Line: 82
                -- upvalues: a1 (val), u45 (val), u42 (val), RetrievalStatus (upval), u2 (val)
                -- upvalues: ApiFetchGameDetails (upval), u5 (val)
                if a1 and not u45 and u42 ~= RetrievalStatus.Fetching then
                    u2(
                        ApiFetchGameDetails.Fetch(
                            u5,
                            {a1}
                        )
                    )
                end
            end,
            v1
        )

        return u45 and u45.creator and u45.creator.name or nil, u42
    end

    local u9 = false

    if a1 ~= nil then
        u9 = a1 ~= ""
    end

    local u14 = useSelector(function(a1_2) -- Line: 56; upvalues: u9 (val), ApiFetchGameDetails (upval), a1 (val)
        return u9 and ApiFetchGameDetails.GetFetchingStatus(a1_2, a1) or nil
    end)
    local u17 = useSelector(function(a1_2) -- Line: 60; upvalues: u9 (val), a1 (val)
        return u9 and a1_2.GameDetails[a1] or nil
    end)
    local v2 = {u9, a1, u17, u14, u2, u5}

    React.useEffect(
        function()
            -- Line: 64
            -- upvalues: u9 (val), u17 (val), u14 (val), RetrievalStatus (upval), u2 (val), ApiFetchGameDetails (upval)
            -- upvalues: u5 (val), a1 (val)
            if u9 and not u17 and u14 ~= RetrievalStatus.Fetching then
                u2(
                    ApiFetchGameDetails.Fetch(
                        u5,
                        {a1}
                    )
                )
            end
        end,
        v2
    )

    return u17 and u17.creator and u17.creator.name or nil, u14
end

local function getSponsoredDisclosureTranslationKey(a1)
    -- Line: 92
    -- upvalues: SponsoredUserCohort (val)
    -- types: a1: string?
    if a1 == SponsoredUserCohort.UnderEighteen then
        return "Feature.GameDetails.Message.SponsoredDisclosure.U18"
    end

    if a1 == SponsoredUserCohort.EighteenPlusPersonalized then
        return "Feature.GameDetails.Message.SponsoredDisclosure.O18PersonalizedNoLink"
    end

    if a1 == SponsoredUserCohort.EighteenPlusNonPersonalized then
        return "Feature.GameDetails.Message.SponsoredDisclosure.O18NonPersonalizedNoLink"
    end

    return "Feature.GameDetails.Message.SponsoredDisclosure.U18"
end

local function getSponsoredDisclosureNoUniverseTranslationKey(a1)
    -- Line: 104
    -- upvalues: SponsoredUserCohort (val)
    -- types: a1: string?
    if a1 == SponsoredUserCohort.UnderEighteen then
        return "Feature.GameDetails.Message.SponsoredDisclosureNoUniverse.U18"
    end

    if a1 == SponsoredUserCohort.EighteenPlusPersonalized then
        return "Feature.GameDetails.Message.SponsoredDisclosureNoUniverse.O18PersonalizedNoLink"
    end

    if a1 == SponsoredUserCohort.EighteenPlusNonPersonalized then
        return "Feature.GameDetails.Message.SponsoredDisclosureNoUniverse.O18NonPersonalNoLink"
    end

    return "Feature.GameDetails.Message.SponsoredDisclosureNoUniverse.U18"
end

local function resolveSponsoredDisclosure(a1, a2, a3, a4, a5, a6)
    -- Line: 123
    -- upvalues: flaggedMutedError (val), SponsoredUserCohort (val)
    -- types: a1: string?, a2: boolean, a3: boolean, a4: string?, a5: string?, a6: table
    local v1 = false

    if a1 ~= nil then
        v1 = a1 ~= ""
    end

    if not v1 then
        flaggedMutedError("WhyThisAdDisclosureError", "Missing payerName in WhyThisAdModal")
        return a6.sponsoredDisclosureError, false
    end

    local v2 = true

    if a5 ~= SponsoredUserCohort.EighteenPlusPersonalized then
        v2 = a5 == SponsoredUserCohort.EighteenPlusNonPersonalized
    end

    if a2 then
        if a3 then
            flaggedMutedError("WhyThisAdDisclosureError", "Unexpected universeId for AdLink in WhyThisAdModal")
        end

        return a6.sponsoredDisclosureNoUniverse, v2
    end

    if not a3 then
        flaggedMutedError("WhyThisAdDisclosureError", "Missing universeId in WhyThisAdModal")
        return a6.sponsoredDisclosureError, v2
    end

    if a4 then
        return a6.sponsoredDisclosure, v2
    end

    flaggedMutedError("WhyThisAdDisclosureError", "Missing creatorName in WhyThisAdModal")

    return a6.sponsoredDisclosureError, v2
end

return function(a1)
    -- Line: 161
    -- upvalues: useDispatch (val), useCreatorName (val), useLocalization (val), SponsoredUserCohort (val)
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), React (val), CloseCentralOverlay (val), AppPage (val)
    -- upvalues: FStringLuaAppAdPreferencesUrl (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), RetrievalStatus (val), OmniRecommendationsContentType (val)
    -- upvalues: resolveSponsoredDisclosure (val), flaggedMutedError (val), Dialog (val), View (val), Button (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1, v2 = useCreatorName(a1.universeId)
    local v3 = {
        sponsoredDisclosureError = "Feature.GameDetails.Message.SponsoredDisclosure.Error",
        whyThisAd = "Feature.GameDetails.Label.WhyThisAd",
        adPreferences = "Feature.GameDetails.Message.AdPreferences",
    }
    local v4 = {}
    local sponsoredUserCohort = a1.sponsoredUserCohort
    v4[1] = if sponsoredUserCohort ~= SponsoredUserCohort.UnderEighteen then
        if sponsoredUserCohort ~= SponsoredUserCohort.EighteenPlusPersonalized then
            if sponsoredUserCohort ~= SponsoredUserCohort.EighteenPlusNonPersonalized then
                "Feature.GameDetails.Message.SponsoredDisclosure.U18"
            else
                "Feature.GameDetails.Message.SponsoredDisclosure.O18NonPersonalizedNoLink"
        else
            "Feature.GameDetails.Message.SponsoredDisclosure.O18PersonalizedNoLink"
    else
        "Feature.GameDetails.Message.SponsoredDisclosure.U18"
    v4.CreatorName = v1
    v4.PayerName = a1.payerName
    v3.sponsoredDisclosure = v4

    if not FFlagLuaAppEnableNxMRoduxApportioning then
        v4 = nil
    else
        v4 = {}
        local sponsoredUserCohort_2 = a1.sponsoredUserCohort
        v4[1] = if sponsoredUserCohort_2 ~= SponsoredUserCohort.UnderEighteen then
            if sponsoredUserCohort_2 ~= SponsoredUserCohort.EighteenPlusPersonalized then
                if sponsoredUserCohort_2 ~= SponsoredUserCohort.EighteenPlusNonPersonalized then
                    "Feature.GameDetails.Message.SponsoredDisclosureNoUniverse.U18"
                else
                    "Feature.GameDetails.Message.SponsoredDisclosureNoUniverse.O18NonPersonalNoLink"
            else
                "Feature.GameDetails.Message.SponsoredDisclosureNoUniverse.O18PersonalizedNoLink"
        else
            "Feature.GameDetails.Message.SponsoredDisclosureNoUniverse.U18"
        v4.PayerName = a1.payerName
    end

    v3.sponsoredDisclosureNoUniverse = v4
    local u51 = useLocalization(v3)
    local v5 = {u2}
    v3 = React.useCallback(
        function() -- Line: 182; upvalues: u2 (val), CloseCentralOverlay (upval)
            u2(CloseCentralOverlay())
        end,
        v5
    )
    local useCallback_2 = React.useCallback
    local v6 = {u2, u51.adPreferences}
    v4 = useCallback_2(
        function()
            -- Line: 186
            -- upvalues: u2 (val), CloseCentralOverlay (upval), AppPage (upval), FStringLuaAppAdPreferencesUrl (upval)
            -- upvalues: u51 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
            u2(CloseCentralOverlay())

            local v1 = {
                name = AppPage.GenericWebPage,
                detail = FStringLuaAppAdPreferencesUrl,
                extraProps = {title = u51.adPreferences},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u2(NavigateDown(v1))
        end,
        v6
    )

    if v2 ~= RetrievalStatus.NotStarted and v2 ~= RetrievalStatus.Fetching then
        local sponsoredDisclosure, v7
        v5 = nil

        if FFlagLuaAppEnableNxMRoduxApportioning then
            v7 = a1.contentType == OmniRecommendationsContentType.AdLink
            local v8 = false

            if a1.universeId ~= nil then
                v8 = a1.universeId ~= ""
            end

            local v9, v10 = resolveSponsoredDisclosure(a1.payerName, v7, v8, v1, a1.sponsoredUserCohort, u51)
            sponsoredDisclosure = v9
            v5 = v10
        elseif not v1 or not a1.payerName then
            flaggedMutedError("WhyThisAdDisclosureError", "Missing creatorName or payerName in WhyThisAdModal")

            sponsoredDisclosure = u51.sponsoredDisclosureError
        else
            sponsoredDisclosure = u51.sponsoredDisclosure
            v7 = true

            if a1.sponsoredUserCohort ~= SponsoredUserCohort.EighteenPlusPersonalized then
                v7 = a1.sponsoredUserCohort == SponsoredUserCohort.EighteenPlusNonPersonalized
            end

            v5 = v7
        end

        return React.createElement(
            Dialog.Root,
            {hasBackdrop = true, onClose = v3},
            {
                DialogTitle = React.createElement(
                    Dialog.Title,
                    {text = u51.whyThisAd}
                ),
                DialogContent = React.createElement(
                    Dialog.Content,
                    {LayoutOrder = 1},
                    {
                        ContentView = React.createElement(
                            View,
                            {tag = "col auto-xy gap-small"},
                            {
                                DialogText = React.createElement(
                                    Dialog.Text,
                                    {LayoutOrder = 1, Text = sponsoredDisclosure}
                                ),
                                AdPreferences = if not v5 then
                                    nil
                                else
                                    React.createElement(
                                        Button,
                                        {
                                            LayoutOrder = 2,
                                            text = u51.adPreferences,
                                            variant = ButtonVariant.Text,
                                            onActivated = v4,
                                        }
                                    ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return nil
end