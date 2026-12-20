-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.useOnPlayButtonCallback
-- Decompile time: 25.13 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local ApiPostPreparePurchase = require(GamePlayButton.ApiPostPreparePurchase)
local GamePlayButtonShareLinkAnalytics = require(GamePlayButton.GamePlayButtonShareLinkAnalytics)
local OpenCentralOverlayForPurchaseGame = require(GamePlayButton.OpenCentralOverlayForPurchaseGame)
local OpenCentralOverlayForUnifiedPurchasePrompt = require(GamePlayButton.OpenCentralOverlayForUnifiedPurchasePrompt)
local PlayButtonReferralSource = require(GamePlayButton.PlayButtonReferralSource)
local PlayButtonStates = require(GamePlayButton.PlayButtonStates)

require(GamePlayButton.PlayButtonTypes)

local usePlayButtonLaunchAfterSeventeenPlusUpsell = require(GamePlayButton.PlayButtonLaunchChecks.usePlayButtonLaunchAfterSeventeenPlusUpsell)
local usePlayButtonLaunchGame = require(GamePlayButton.PlayButtonLaunchChecks.usePlayButtonLaunchGame)
local usePlayButtonLaunchWithUxTreatment = require(GamePlayButton.PlayButtonLaunchChecks.usePlayButtonLaunchWithUxTreatment)
local useAgeVerificationOverlayCallback = require(GamePlayButton.PlayButtonLaunchChecks.useAgeVerificationOverlayCallback)
local usePrivatePlaytestLaunchWithUpsell = require(GamePlayButton.PlayButtonLaunchChecks.usePrivatePlaytestLaunchWithUpsell)
local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useRouteName = require(Parent.Navigation).useRouteName
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactAnalytics = RoactServiceTags.RoactAnalytics
local RoactNetworking = RoactServiceTags.RoactNetworking
local AppUpdateService = RoactServiceTags.AppUpdateService
local joinGamePlayButton = require(Parent.DiscoveryAnalytics).Points.joinGamePlayButton
local unlockPlayIntent = require(Parent.DiscoveryAnalytics).Events.unlockPlayIntent
local invalidPlayIntent = require(Parent.DiscoveryAnalytics).Events.invalidPlayIntent
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local HandleUpdate = require(Parent.RobloxAppUpdate).HandleUpdate
local launchPlaytestWithLoadingState = require(Parent.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState)
local useGameProductInfoSelector = require(Parent.GameProductInfoRodux).useGameProductInfoSelector
local GameHydrationReact = require(Parent.GameHydrationReact)
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local FetchGamePlayabilityAndProductInfo = require(Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local PurchasePromptLite = require(Parent.PurchasePromptLite)
local ProductPurchaseSurface = PurchasePromptLite.Enums.ProductPurchaseSurface
local getIsUserEligibleForUnifiedPurchaseFlow = PurchasePromptLite.getIsUserEligibleForUnifiedPurchaseFlow
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local GetFFlagLuaAppEnableVirtualEventPlaceId = require(Parent.SharedFlags).GetFFlagLuaAppEnableVirtualEventPlaceId
local FFlagShipUnifiedPurchaseFlowToPaidAccess = require(Parent.SharedFlags).FFlagShipUnifiedPurchaseFlowToPaidAccess
local CreateExperienceInvite = require(Parent.Squads.Thunks).CreateExperienceInvite
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadExperienceInviteType = require(Parent.SquadsCore.Enums).SquadExperienceInviteType
local SquadExperienceInviteSource = require(Parent.SquadsCore.Enums).SquadExperienceInviteSource

require(Parent.PlayabilityRodux)

local EngineFeature = game:GetEngineFeature("CanPerformBinaryUpdateEnabled")
local FFlagEnableSquadRegroupExperimentation = require(Parent.SharedFlags).FFlagEnableSquadRegroupExperimentation
local FFlagLuaAppPlayableUxTreatment = require(Parent.SharedFlags).FFlagLuaAppPlayableUxTreatment
local FFlagEnablePrivatePartyStartJoin = require(Parent.SharedFlags).FFlagEnablePrivatePartyStartJoin
local FFlagBuildExperienceSuggestedContentRating = require(Parent.SharedFlags).FFlagBuildExperienceSuggestedContentRating
local FFlagLuaAppPlayButtonLoadingDurationTelemetry = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingDurationTelemetry
local FFlagLuaAppLaunchWhenLoadingEdp = require(Parent.SharedFlags).FFlagLuaAppLaunchWhenLoadingEdp
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local FFlagLuaAppLaunchWhenLoadingForce = require(Parent.SharedFlags).FFlagLuaAppLaunchWhenLoadingForce
local FFlagLuaAppPlayButtonPrivatePT = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePT
local FFlagBuildExperienceUnreadService = require(Parent.SharedFlags).FFlagBuildExperienceUnreadService
local CreatorAgentChat = if not FFlagBuildExperienceUnreadService then
    nil
else
    require(Parent.DataHydration.CreatorAgentChat)
local FFlagLuaAppPrivatePlaytestEarlyTesting = require(Parent.SharedFlags).FFlagLuaAppPrivatePlaytestEarlyTesting
local FFlagLuaAppPrivatePlaytestWithoutBuildMode = require(Parent.SharedFlags).FFlagLuaAppPrivatePlaytestWithoutBuildMode
local FFlagLuaAppPlayButtonPrivatePTEnableSingleButton = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePTEnableSingleButton
local FFlagLuaAppPlayButtonPrivatePTEnableDualButton = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePTEnableDualButton
local FFlagLuaAppCloudClientPlayButtonOffer = require(Parent.SharedFlags).FFlagLuaAppCloudClientPlayButtonOffer
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local usePlayButtonLaunchWithCloudClientOffer = if not FFlagLuaAppCloudClientPlayButtonOffer then
    nil
else
    require(GamePlayButton.PlayButtonLaunchChecks.usePlayButtonLaunchWithCloudClientOffer)

local function acknowledgePlaytestLaunch(a1)
    -- Line: 94
    -- upvalues: CreatorAgentChat (val), FFlagBuildExperienceSuggestedContentRating (val)
    CreatorAgentChat.getUnreadStore(false).acknowledge({
        kind = "playtest",
        event = if not FFlagBuildExperienceSuggestedContentRating then nil else "launchPlaytest",
        universeId = tostring(a1),
    })
end

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 102
    -- upvalues: useRoactService (val), RoactAnalytics (val), AppUpdateService (val), AppEventIngestService (val)
    -- upvalues: useDispatch (val), useSelector (val), GameHydrationReact (val), useGameProductInfoSelector (val)
    -- upvalues: useRouteName (val), GetFFlagIsSquadEnabled (val), React (val), SquadExternalContractContext (val)
    -- upvalues: GetFFlagLuaAppEnableVirtualEventPlaceId (val), FFlagLuaAppPlayButtonPrivatePT (val)
    -- upvalues: usePlayButtonLaunchGame (val), FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- upvalues: FFlagLuaAppCloudClientPlayButtonOffer (val), usePlayButtonLaunchWithCloudClientOffer (val)
    -- upvalues: FFlagLuaAppPlayableUxTreatment (val), usePlayButtonLaunchWithUxTreatment (val)
    -- upvalues: usePlayButtonLaunchAfterSeventeenPlusUpsell (val), useAgeVerificationOverlayCallback (val)
    -- upvalues: HandleUpdate (val), EngineFeature (val), RoactNetworking (val), FFlagLuaAppLaunchWhenLoadingForce (val)
    -- upvalues: FFlagLuaAppLaunchWhenLoadingEdp (val), DiscoveryEventErrorLogger (val)
    -- upvalues: FFlagLuaAppPrivatePlaytestEarlyTesting (val), FFlagLuaAppPrivatePlaytestWithoutBuildMode (val)
    -- upvalues: launchPlaytestWithLoadingState (val), FFlagLuaAppPlayButtonPrivatePTEnableSingleButton (val)
    -- upvalues: usePrivatePlaytestLaunchWithUpsell (val), joinGamePlayButton (val), PlayButtonReferralSource (val)
    -- upvalues: GamePlayButtonShareLinkAnalytics (val), PlayButtonStates (val), FFlagBuildExperienceUnreadService (val)
    -- upvalues: CreatorAgentChat (val), FFlagBuildExperienceSuggestedContentRating (val), CloseCentralOverlay (val)
    -- upvalues: FetchGamePlayabilityAndProductInfo (val), OpenCentralOverlayForPurchaseGame (val)
    -- upvalues: FFlagShipUnifiedPurchaseFlowToPaidAccess (val), OpenCentralOverlayForUnifiedPurchasePrompt (val)
    -- upvalues: ProductPurchaseSurface (val), getIsUserEligibleForUnifiedPurchaseFlow (val)
    -- upvalues: FFlagLuaAppPlayButtonPrivatePTEnableDualButton (val), ApiPostPreparePurchase (val)
    -- upvalues: unlockPlayIntent (val), invalidPlayIntent (val), FFlagLuaAppPlayButtonLoadingDurationTelemetry (val)
    -- upvalues: CreateExperienceInvite (val), FFlagEnableSquadRegroupExperimentation (val)
    -- upvalues: SquadExperienceInviteSource (val), FFlagEnablePrivatePartyStartJoin (val)
    -- upvalues: SquadExperienceInviteType (val), FFlagEnableGameJoinEarlyAccess (val)
    -- types: a6: table?, a8: boolean?, a9: boolean?
    local name, rootPlaceId, v1
    local u11 = useRoactService(RoactAnalytics)
    local u14 = useRoactService(AppUpdateService)
    local u17 = useRoactService(AppEventIngestService)
    local u19 = useDispatch()
    local v2 = useSelector(function(a1_2) -- Line: 118; upvalues: a1 (val)
        return a1_2.GameDetails[a1]
    end)
    local v3 = GameHydrationReact.useGameInfo(a1)
    local u29 = useGameProductInfoSelector(a1)
    local u32 = useSelector(function(a1_2) -- Line: 123; upvalues: a1 (val)
        return a1_2.PlayabilityStatus[a1]
    end)
    local u36 = GameHydrationReact.useGameIcon(a1)
    local u38 = useRouteName()
    local u45 = if not GetFFlagIsSquadEnabled() then
        nil
    else
        React.useContext(SquadExternalContractContext)

    if v2 then
        rootPlaceId = v2.rootPlaceId

        if not rootPlaceId then
            if not v3 then
                rootPlaceId = nil
            else
                rootPlaceId = v3.rootPlaceId

                if not rootPlaceId then
                    rootPlaceId = nil
                end
            end
        end
    elseif not v3 then
        rootPlaceId = nil
    else
        rootPlaceId = v3.rootPlaceId

        if not rootPlaceId then
            rootPlaceId = nil
        end
    end

    local u61 = GetFFlagLuaAppEnableVirtualEventPlaceId() and not (a7 == "0") and a7 or rootPlaceId

    if v2 then
        name = v2.name

        if not name then
            if not v3 then
                name = nil
            else
                name = v3.name

                if not name then
                    name = nil
                end
            end
        end
    elseif not v3 then
        name = nil
    else
        name = v3.name

        if not name then
            name = nil
        end
    end

    local v4 = nil

    if FFlagLuaAppPlayButtonPrivatePT then
        local id = v2 and v2.creator and v2.creator.id
            or v3 and v3.creator and v3.creator.id or nil
        v4 = if id == nil then nil else tostring(id)
    end

    local v5 = usePlayButtonLaunchGame(a1, u61, rootPlaceId, a2, a3, a5, a6, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a9)
    local v6 = nil

    if FFlagLuaAppCloudClientPlayButtonOffer then
        v6 = usePlayButtonLaunchWithCloudClientOffer(a1, u61, rootPlaceId, u32, u38, v5)
    end

    local v7 = nil

    if FFlagLuaAppPlayableUxTreatment then
        v7 = usePlayButtonLaunchWithUxTreatment(u32, a1, if not FFlagLuaAppCloudClientPlayButtonOffer then v5 else v6, u38)
    end

    local u298 = usePlayButtonLaunchAfterSeventeenPlusUpsell(u32, a1, if not FFlagLuaAppPlayableUxTreatment then if not FFlagLuaAppCloudClientPlayButtonOffer then v5 else v6 else v7, u38)
    local u312 = useAgeVerificationOverlayCallback(a1, if not FFlagLuaAppCloudClientPlayButtonOffer then v5 else v6, u298)
    local v8 = {u11, u14, EngineFeature, a3, u312, u298, u19}
    local u387 = React.useCallback(
        function(a1, a2)
            -- Line: 205
            -- upvalues: u312 (val), u298 (val), HandleUpdate (upval), u19 (val), u14 (val), EngineFeature (upval)
            -- upvalues: u11 (val), a3 (val)
            -- types: a2: string?
            local v1 = if not game:GetEngineFeature("VoiceChatSupported") then
                function() -- Line: 212; upvalues: u298 (upval), a1 (val), a2 (val)
                    u298(a1, a2)
                end
            else
                function() -- Line: 208; upvalues: u312 (upval), a1 (val), a2 (val)
                    u312(a1, a2)
                end
            HandleUpdate(u19, u14, EngineFeature, u11, a3, v1)
        end,
        v8
    )
    local u390 = useRoactService(RoactNetworking)
    local u413 = FFlagLuaAppLaunchWhenLoadingForce

    if not u413 then
        u413 = FFlagLuaAppLaunchWhenLoadingEdp

        if u413 then
            u413 = a8 == true
        end
    end

    local u496 = nil

    if FFlagLuaAppPlayButtonPrivatePT then
        v1 = {u61, a5, a1, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a9}
        local v9 = React.useCallback(
            function(a1_2, a2)
                -- Line: 236
                -- upvalues: u61 (ref), DiscoveryEventErrorLogger (upval), a1 (val)
                -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (upval), a9 (val)
                -- upvalues: FFlagLuaAppPrivatePlaytestEarlyTesting (upval)
                -- upvalues: FFlagLuaAppPrivatePlaytestWithoutBuildMode (upval), launchPlaytestWithLoadingState (upval)
                -- upvalues: a5 (val)
                -- types: a1_2: function?, a2: string?
                local v1

                if (if u61 == nil then nil else tonumber(u61)) == nil then
                    DiscoveryEventErrorLogger.reportError("PlaytestLaunchMissingPlaceId", (("Cannot launch private Playtest without a valid placeId for universeId %*"):format(a1)))
                    return
                end

                local v2 = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a9 == true
                local v3 = if FFlagLuaAppPrivatePlaytestEarlyTesting then
                    launchPlaytestWithLoadingState(v1, a5, nil, nil, true, v2)
                else
                    if not FFlagLuaAppPrivatePlaytestWithoutBuildMode then
                        launchPlaytestWithLoadingState(v1, a5, true, nil, nil, v2)
                    else
                        launchPlaytestWithLoadingState(v1, a5, nil, nil, true, v2)

                if v3 and a1_2 ~= nil then
                    a1_2(a2)
                end
            end,
            v1
        )
        u496 = usePrivatePlaytestLaunchWithUpsell(u32, tostring(a1), if not FFlagLuaAppPlayButtonPrivatePTEnableSingleButton then v9 else u387, a3, u38, v4)
    end

    local useCallback_3 = React.useCallback

    local function v10(a1_2, a2_2, a3_2)
        -- Line: 295
        -- upvalues: joinGamePlayButton (upval), u11 (val), a2 (val), rootPlaceId (val), a3 (val)
        -- upvalues: PlayButtonReferralSource (upval), GamePlayButtonShareLinkAnalytics (upval)
        -- upvalues: GetFFlagLuaAppEnableVirtualEventPlaceId (upval), u61 (ref), a1 (val), PlayButtonStates (upval)
        -- upvalues: FFlagLuaAppPlayButtonPrivatePTEnableSingleButton (upval), u32 (val)
        -- upvalues: FFlagBuildExperienceUnreadService (upval), CreatorAgentChat (upval)
        -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), u496 (ref), u387 (val), u29 (val), u19 (val)
        -- upvalues: CloseCentralOverlay (upval), FetchGamePlayabilityAndProductInfo (upval), u390 (val)
        -- upvalues: OpenCentralOverlayForPurchaseGame (upval), name (val), u38 (val)
        -- upvalues: FFlagShipUnifiedPurchaseFlowToPaidAccess (upval)
        -- upvalues: OpenCentralOverlayForUnifiedPurchasePrompt (upval), u36 (val), ProductPurchaseSurface (upval)
        -- upvalues: getIsUserEligibleForUnifiedPurchaseFlow (upval)
        -- upvalues: FFlagLuaAppPlayButtonPrivatePTEnableDualButton (upval), ApiPostPreparePurchase (upval)
        -- upvalues: unlockPlayIntent (upval), u17 (val), invalidPlayIntent (upval)
        -- upvalues: FFlagLuaAppPlayButtonLoadingDurationTelemetry (upval), u413 (val), GetFFlagIsSquadEnabled (upval)
        -- upvalues: CreateExperienceInvite (upval), u45 (val), FFlagEnableSquadRegroupExperimentation (upval)
        -- upvalues: SquadExperienceInviteSource (upval), FFlagEnablePrivatePartyStartJoin (upval)
        -- upvalues: SquadExperienceInviteType (upval), FFlagEnableGameJoinEarlyAccess (upval)
        -- types: a3_2: table?
        local v1 = joinGamePlayButton
        local InfluxDb = u11.InfluxDb
        local v2 = "playButtonClicked"
        local v3 = {isUniversalApp = true, referralSource = a2, placeId = rootPlaceId}
        v3.buttonState = a1_2 and a1_2 or "Invalid"
        v3.ctx = a3

        v1(InfluxDb, v2, v3)

        if a2 == PlayButtonReferralSource.ExperienceDetailsLink then
            GamePlayButtonShareLinkAnalytics(
                u11,
                {
                    placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then rootPlaceId else u61,
                    playButtonState = a1_2,
                    universeId = a1,
                }
            )
        end

        if a1_2 ~= PlayButtonStates.Playable and a1_2 ~= PlayButtonStates.ActionNeeded then
            if a1_2 == PlayButtonStates.PaidAccess then
                local price, productId, sellerId, universeId

                if not u29 then
                    price = nil
                else
                    price = u29.price

                    if not price then
                        price = nil
                    end
                end

                if not u29 then
                    productId = nil
                else
                    productId = u29.productId

                    if not productId then
                        productId = nil
                    end
                end

                if not u29 then
                    sellerId = nil
                else
                    sellerId = u29.sellerId

                    if not sellerId then
                        sellerId = nil
                    end
                end

                if not u29 then
                    universeId = nil
                else
                    universeId = u29.universeId

                    if not universeId then
                        universeId = nil
                    end
                end

                local function onFlowComplete() -- Line: 335; upvalues: u19 (upval), CloseCentralOverlay (upval)
                    u19(CloseCentralOverlay())
                end

                local function onPurchaseSuccess()
                    -- Line: 338
                    -- upvalues: u19 (upval), FetchGamePlayabilityAndProductInfo (upval), u390 (upval), universeId (val)
                    u19(FetchGamePlayabilityAndProductInfo.Fetch(u390, universeId))
                end

                local function initiateLegacyPurchaseFlow()
                    -- Line: 341
                    -- upvalues: u19 (upval), OpenCentralOverlayForPurchaseGame (upval), universeId (val), name (upval)
                    -- upvalues: price (val), productId (val), sellerId (val), u38 (upval)
                    u19(
                        OpenCentralOverlayForPurchaseGame(
                            universeId,
                            name,
                            price,
                            productId,
                            sellerId,
                            {u38}
                        )
                    )
                end

                if FFlagShipUnifiedPurchaseFlowToPaidAccess then
                    u19(
                        OpenCentralOverlayForUnifiedPurchasePrompt({
                            productPayload = {
                                kind = "Experience",
                                universeId = universeId,
                                experienceName = name,
                                experienceIconUrl = u36,
                            },
                            purchaseCallbacks = {onFlowComplete = onFlowComplete, onPurchaseSuccess = onPurchaseSuccess},
                            purchaseAnalyticsMetadata = {surface = ProductPurchaseSurface.PaidAccess},
                        })
                    )
                    return
                end

                ;((getIsUserEligibleForUnifiedPurchaseFlow(u390)):andThen(function(a1)
                    -- Line: 372
                    -- upvalues: u19 (upval), OpenCentralOverlayForUnifiedPurchasePrompt (upval), universeId (val)
                    -- upvalues: name (upval), u36 (upval), onFlowComplete (val), onPurchaseSuccess (val)
                    -- upvalues: ProductPurchaseSurface (upval), OpenCentralOverlayForPurchaseGame (upval), price (val)
                    -- upvalues: productId (val), sellerId (val), u38 (upval)
                    if a1 then
                        u19(
                            OpenCentralOverlayForUnifiedPurchasePrompt({
                                productPayload = {
                                    kind = "Experience",
                                    universeId = universeId,
                                    experienceName = name,
                                    experienceIconUrl = u36,
                                },
                                purchaseCallbacks = {
                                    onFlowComplete = onFlowComplete,
                                    onPurchaseSuccess = onPurchaseSuccess,
                                },
                                purchaseAnalyticsMetadata = {surface = ProductPurchaseSurface.PaidAccess},
                            })
                        )
                        return
                    end

                    u19(
                        OpenCentralOverlayForPurchaseGame(
                            universeId,
                            name,
                            price,
                            productId,
                            sellerId,
                            {u38}
                        )
                    )
                end)):catch(function(a1)
                    -- Line: 393
                    -- upvalues: u19 (upval), OpenCentralOverlayForPurchaseGame (upval), universeId (val), name (upval)
                    -- upvalues: price (val), productId (val), sellerId (val), u38 (upval)
                    u19(
                        OpenCentralOverlayForPurchaseGame(
                            universeId,
                            name,
                            price,
                            productId,
                            sellerId,
                            {u38}
                        )
                    )
                end)

                return
            end

            if a1_2 == PlayButtonStates.DemoMode then
                u387(a2_2, "DemoPlayButtonClick")
                return
            end

            if FFlagLuaAppPlayButtonPrivatePTEnableDualButton and a1_2 == PlayButtonStates.Playtest then
                if FFlagBuildExperienceUnreadService then
                    CreatorAgentChat.getUnreadStore(false).acknowledge({
                        kind = "playtest",
                        event = if not FFlagBuildExperienceSuggestedContentRating then nil else "launchPlaytest",
                        universeId = tostring(a1),
                    })
                end

                u496(a2_2, "PlaytestPlayButtonClick")

                return
            end

            if a1_2 == PlayButtonStates.FiatPaidAccess then
                if rootPlaceId and u29 and u29.fiatBasePriceId then
                    u19(ApiPostPreparePurchase.Fetch(u390, rootPlaceId, a1, u29.fiatBasePriceId))

                    v1 = unlockPlayIntent
                    v2 = {upsellName = "FiatPurchase", universeId = a1}
                    v2.playabilityStatus = u32 and u32.playabilityStatus or nil
                    v2.pageName = u38

                    v1(u17, v2)

                    return
                end

                return
            end

            if a1_2 == PlayButtonStates.Loading then
                v1 = invalidPlayIntent
                v2 = {universeId = a1, playButtonState = a1_2}
                v2.playabilityStatus = u32 and u32.playabilityStatus or nil
                v2.pageName = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else u38

                v1(a3, v2)

                if u413 then
                    u387(a2_2)
                end

                return
            end

            if GetFFlagIsSquadEnabled() and a1_2 == PlayButtonStates.PlayableWithParty then
                if not rootPlaceId then
                    return
                end

                v1 = u19
                local Default = if not FFlagEnableSquadRegroupExperimentation then
                    nil
                else
                    SquadExperienceInviteSource.Default
                local PlayWithPartyInPrivatePartyServer = if not FFlagEnablePrivatePartyStartJoin then
                    nil
                else
                    if not a3_2 then
                        nil
                    else
                        if not a3_2.isPrivateParty then
                            nil
                        else
                            SquadExperienceInviteType.PlayWithPartyInPrivatePartyServer

                v1(CreateExperienceInvite(rootPlaceId, u45, Default, PlayWithPartyInPrivatePartyServer))

                return
            end

            if a1_2 == PlayButtonStates.WaitingForParty then
                v1 = invalidPlayIntent
                v2 = {universeId = a1, playButtonState = a1_2}
                v2.playabilityStatus = u32 and u32.playabilityStatus or nil
                v2.pageName = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else u38

                v1(a3, v2)

                return
            end

            if a1_2 == PlayButtonStates.UnplayableOther then
                invalidPlayIntent(
                    a3,
                    {
                        universeId = a1,
                        playButtonState = a1_2,
                        playabilityStatus = u32 and u32.playabilityStatus or nil,
                        pageName = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else u38,
                    }
                )
                return
            end

            if FFlagEnableGameJoinEarlyAccess and a1_2 == PlayButtonStates.EarlyAccessLocked then
                v1 = invalidPlayIntent
                v2 = {universeId = a1, playButtonState = a1_2}
                v2.playabilityStatus = u32 and u32.playabilityStatus or nil
                v2.pageName = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else u38

                v1(a3, v2)

                return
            end

            error((("invalid play button state %*!"):format(a1_2)))

            return
        end

        if FFlagLuaAppPlayButtonPrivatePTEnableSingleButton then
            local privatePlaytestInfo = u32 and u32.privatePlaytestInfo or nil

            if a1_2 == PlayButtonStates.ActionNeeded and privatePlaytestInfo ~= nil then
                if FFlagBuildExperienceUnreadService then
                    CreatorAgentChat.getUnreadStore(false).acknowledge({
                        kind = "playtest",
                        event = if not FFlagBuildExperienceSuggestedContentRating then nil else "launchPlaytest",
                        universeId = tostring(a1),
                    })
                end

                u496(a2_2, "PlaytestPlayButtonClick")

                return
            end

            if FFlagBuildExperienceUnreadService and privatePlaytestInfo ~= nil then
                CreatorAgentChat.getUnreadStore(false).acknowledge({
                    kind = "playtest",
                    event = if not FFlagBuildExperienceSuggestedContentRating then nil else "launchPlaytest",
                    universeId = tostring(a1),
                })
            end
        end

        u387(a2_2)
    end

    v1 = {}
    local v11 = EngineFeature
    local v12 = if GetFFlagLuaAppEnableVirtualEventPlaceId() then
        u61
    else
        if not FFlagLuaAppPlayButtonPrivatePT then nil else u61
    local v13 = if not GetFFlagIsSquadEnabled() then nil else u45
    v1[1] = u11
    v1[2] = u14
    v1[3] = v11
    v1[4] = a1
    v1[5] = v12
    v1[6] = rootPlaceId
    v1[7] = name
    v1[8] = a2
    v1[9] = a3
    v1[10] = u387
    v1[11] = u29
    v1[12] = u38
    v1[13] = if not FFlagLuaAppPlayButtonPrivatePT then nil else a5
    v1[14] = if not FFlagLuaAppPlayButtonPrivatePT then nil else u496
    v1[15] = v13
    v1[16] = u32
    v1[17] = u19
    v1[18] = u17
    v1[19] = u36
    v1[20] = u390
    v1[21] = if FFlagLuaAppLaunchWhenLoadingForce then
        u413
    else
        if not FFlagLuaAppLaunchWhenLoadingEdp then nil else u413

    return (useCallback_3(v10, v1))
end