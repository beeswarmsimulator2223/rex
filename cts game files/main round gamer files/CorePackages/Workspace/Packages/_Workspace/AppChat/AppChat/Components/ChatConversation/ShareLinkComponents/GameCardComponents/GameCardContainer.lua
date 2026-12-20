-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.GameCardContainer
-- Decompile time: 23.12 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local EventIngestService = game:GetService("EventIngestService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry

require(AppChat.types)

local Constants = require(AppChat.Constants)
local constructGameThumbnailUrl = require(AppChat.Utils.constructGameThumbnailUrl)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local EventStream = require(Parent.Analytics).AnalyticsReporters.EventStream
local memo = React.memo
local useCallback = React.useCallback
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useIsExternalNavigationAvailable = require(AppChat.Hooks.useIsExternalNavigationAvailable)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useMemo = React.useMemo
local useSignalState = require(Parent.SignalsReact).useSignalState
local Logger = require(Parent.Loggers).Logger
local u75 = Logger.new(Logger, "GameCardContainer")
local withLocalization = require(Parent.Localization).withLocalization
local GameParams = require(Parent.ExperienceService).GameParams
local EventIngest = require(Parent.Analytics).AnalyticsReporters.EventIngest
local ApiFetchGameDetails = require(Parent.GameDetailRodux).GameDetails.ApiFetchGameDetails
local ApiFetchPlayabilityStatus = require(Parent.PlayabilityRodux).PlayabilityStatus.ApiFetchPlayabilityStatus
local ReportAnEvent = require(script.Parent.ReportAnEvent)
local AppSessionService = require(Parent.RoactServiceTags).AppSessionService
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local RoactServices = require(Parent.RoactServices).RoactServices
local RoactAnalyticsCommonGameEvents = require(Parent.RoactServiceTags).RoactAnalyticsCommonGameEvents
local GameCardGroupable = require(script.Parent.GameCardGroupable)
local GameAssetCard = require(script.Parent.GameAssetCard)

require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

local DataHydration = require(Parent.DataHydration)
local RoundedVariant = require(AppChat.Enums.RoundedVariant)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local ChatConversationTelemetryEvents = require(script.Parent.Parent.Parent.ChatConversationTelemetryEvents)
local AppGame = RoactServices.AppGame
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local SetGamePlaySession = require(Parent.RobloxAppSessionization).SetGamePlaySession
local HttpRequest = require(Parent.HttpRequest)
local v1 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 66; upvalues: u75 (val), HttpRequest (val)
        u75:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
        return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then nil else game:DefineFastInt("GameCardContainerHttpRetryCount", 4),
})
local EnumScreens = require(AppChat.EnumScreens)
local u194 = game:DefineFastFlag("AppChatShutdownBeforeLaunch", false)
local FFlagAppChatEarlyTestingLinks = require(AppChat.Flags.FFlagAppChatEarlyTestingLinks)
local u199 = {networkImpl = v1}
u199.eventStream = EventStream.new(RbxAnalyticsService)
u199.eventIngest = EventIngest.new(EventIngestService)

function u199.onDetailsOpened() -- Line: 115
end

function u199.onPlayButtonActivated(a1)
    -- Line: 117
    -- upvalues: SetGamePlaySession (val), SessionType (val), ReportAnEvent (val), Cryo (val)
    -- upvalues: FFlagAppChatEarlyTestingLinks (val), GameParams (val), u194 (val), ExperienceService (val)
    local placeId = a1.placeId
    local senderUserId = a1.senderUserId

    SetGamePlaySession(a1.sessionService, SessionType.StructuralIdentifier.GamePlayFromChat, true)
    ReportAnEvent(a1, "clickBtnFromLinkCardInChat", "touch")

    if placeId then
        local function v1(a1_2)
            -- Line: 126
            -- upvalues: a1 (ref), Cryo (upval), ReportAnEvent (upval)
            -- types: a1_2: string?
            a1 = Cryo.Dictionary.join(
                a1,
                {joinAttemptId = a1_2}
            )
            ReportAnEvent(a1, "gamePlayIntent", "PlayGameFromLinkCard")
        end

        local v2 = if not FFlagAppChatEarlyTestingLinks or not a1.isEarlyTesting then
            GameParams.fromParams({userId = senderUserId, placeId = placeId})
        else
            GameParams.fromParams({isEarlyTesting = true, placeId = placeId})

        if u194 then
            game:Shutdown()
        end

        ExperienceService:LaunchExperience(v2, "PlayGameFromLinkCard", v1)
    end
end

function u199.openDetails(a1) -- Line: 150; upvalues: ReportAnEvent (val)
    local universeId = a1.universeId
    local placeId = a1.placeId

    ReportAnEvent(a1, "clickLinkCardInChat", "touch")
    a1.onDetailsOpened()
    a1.openGameDetailsPage(universeId, "LuaChatAssetCard")

    local analytics = a1.analytics and a1.analytics.reportOpenGameDetailFromChat

    if analytics then
        analytics(placeId, a1.conversationId, universeId, "GameDetailFromLinkCard")
    end
end

local function getGameDetails(a1, a2) -- Line: 167
    return a1.GameDetails[a2] or {}
end

local function getGamePlayabilityStatus(a1, a2) -- Line: 171
    return a1.PlayabilityStatus[a2] or {}
end

function GameCardContainer(a1)
    -- Line: 175
    -- upvalues: Cryo (val), u199 (val), useSelector (val), useCallback (val), constructGameThumbnailUrl (val)
    -- upvalues: Constants (val), useIsExternalNavigationAvailable (val), EnumScreens (val), useDispatch (val)
    -- upvalues: ApiFetchGameDetails (val), ApiFetchPlayabilityStatus (val), DataHydration (val), Signals (val)
    -- upvalues: useMemo (val), useSignalState (val), useTelemetry (val), ChatConversationTelemetryLayer (val)
    -- upvalues: useEffect (val), ChatConversationTelemetryEvents (val), React (val), GameAssetCard (val)
    -- upvalues: FFlagAppChatEarlyTestingLinks (val), RoundedVariant (val), GameCardGroupable (val)
    -- upvalues: withLocalization (val)
    local u6 = Cryo.Dictionary.join(u199, a1)

    if not u6.universeId then
        assert("universeId does not exist", "universeId does not exist")
    end

    local v1 = {u6.universeId}
    local u19 = useSelector(
        useCallback(
            function(a1) -- Line: 181; upvalues: u6 (val)
                return a1.GameDetails[u6.universeId] or {}
            end,
            v1
        )
    )
    local v2 = {u6.universeId}
    local u26 = useSelector(
        useCallback(
            function(a1) -- Line: 185; upvalues: u6 (val)
                return a1.PlayabilityStatus[u6.universeId] or {}
            end,
            v2
        )
    )
    local u35 = constructGameThumbnailUrl(u6.placeId, Constants.GameCard.THUMBNAIL_WIDTH, Constants.GameCard.THUMBNAIL_HEIGHT)
    local u42 = ("rbxthumb://type=GameIcon&id=%*&w=%*&h=%*"):format(u6.universeId, 150, 150)
    local u47 = useIsExternalNavigationAvailable({EnumScreens.GameDetail})
    local placeId = u6.placeId

    if not placeId then
        placeId = u19.rootPlaceId
    end

    local name = u19.name
    local u53 = u19.description or ""
    local u55 = u19.price or 0
    local u57 = useDispatch()

    local function u58(a1, a2)
        -- Line: 207
        -- upvalues: u57 (val), ApiFetchGameDetails (upval), ApiFetchPlayabilityStatus (upval)
        u57(
            ApiFetchGameDetails.Fetch(
                a1,
                {a2}
            )
        )

        u57(
            ApiFetchPlayabilityStatus.Fetch(
                a1,
                {a2}
            )
        )
    end

    local u63 = DataHydration.Game.getVotesStore(false)
    local u67 = Signals.createSignal(nil)
    local NotReady = Signals.createSignal("NotReady")
    local v3 = {u63, u6.universeId}
    local v4 = useMemo(
        function() -- Line: 217; upvalues: u6 (val), u67 (val), NotReady (val), u63 (val)
            if not u6.universeId then
                return {data = u67, status = NotReady}
            end

            return u63.getAndFetchVotes({u6.universeId})[u6.universeId]
                or {data = u67, status = NotReady}
        end,
        v3
    )
    local u81 = useSignalState(v4.data)
    local u84 = useSignalState(v4.status)
    local v5 = {u81}
    local u89 = useMemo(
        function() -- Line: 237; upvalues: u81 (val)
            if u81 and u81.upVotes and u81.downVotes then
                local v1 = u81.upVotes + u81.downVotes

                if v1 > 0 then
                    return (tostring((math.floor(u81.upVotes / v1 * 100)))) .. "%"
                end
            end

            return "--"
        end,
        v5
    )
    local u93 = useTelemetry(ChatConversationTelemetryLayer.Context)
    local v6 = {u6.universeId, u6.networkImpl}

    useEffect(
        function() -- Line: 249; upvalues: u6 (val), u58 (val)
            local universeId = u6.universeId

            if not universeId then
                return
            end

            u58(u6.networkImpl, universeId)
        end,
        v6
    )

    v6 = {u93, u6.openDetails, u6.universeId, placeId}
    local u108 = useCallback(
        function() -- Line: 259; upvalues: u93 (val), ChatConversationTelemetryEvents (upval), u6 (val), placeId (val)
            u93.emit(
                ChatConversationTelemetryEvents.GameCardThumbnailClicked,
                {universeId = u6.universeId, placeId = placeId}
            )

            u6.openDetails(u6)
        end,
        v6
    )
    local v7 = {u93, u6.onPlayButtonActivated, u6.universeId, placeId, u6.isEarlyTesting}
    local u117 = useCallback(
        function() -- Line: 267; upvalues: u93 (val), ChatConversationTelemetryEvents (upval), u6 (val), placeId (val)
            u93.emit(
                ChatConversationTelemetryEvents.GameCardPlayButtonClicked,
                {universeId = u6.universeId, placeId = placeId}
            )

            u6.onPlayButtonActivated(u6)
        end,
        v7
    )
    local v8 = {u93, u6.openDetails, u6.universeId, placeId}
    local u125 = useCallback(
        function() -- Line: 275; upvalues: u93 (val), ChatConversationTelemetryEvents (upval), u6 (val), placeId (val)
            u93.emit(
                ChatConversationTelemetryEvents.GameCardMetadataClicked,
                {universeId = u6.universeId, placeId = placeId}
            )

            u6.openDetails(u6)
        end,
        v8
    )

    local function renderCard(a1)
        -- Line: 284
        -- upvalues: u108 (val), u117 (val), u125 (val), React (upval), GameAssetCard (upval)
        -- upvalues: FFlagAppChatEarlyTestingLinks (upval), RoundedVariant (upval), GameCardGroupable (upval)
        local v1 = not a1.universeId

        if not v1 then
            v1 = not a1.gameName

            if not v1 then
                v1 = not a1.gameThumbnail

                if not v1 then
                    v1 = true

                    if a1.votesStatus ~= "NotReady" then
                        v1 = not a1.gamePlayerCount
                    end
                end
            end
        end

        local v2 = if not a1.openDetails then nil else u108
        local v3 = if not a1.onPlayButtonActivated then nil else u117
        local v4 = if not a1.openDetails then nil else u125

        if a1.groupShape then
            return React.createElement(
                GameAssetCard,
                {
                    gameName = a1.gameName,
                    gameThumbnail = a1.gameThumbnail,
                    gameRating = a1.gameRating,
                    gamePlayerCount = a1.gamePlayerCount,
                    isLoading = v1,
                    onPlayButtonActivated = v3,
                    playButtonLabel = a1.playButtonLabel,
                    onThumbnailActivated = v2,
                    onMetadataActivated = v4,
                    groupShape = a1.groupShape,
                    mediaRef = a1.mediaRef,
                    LayoutOrder = a1.layoutOrder,
                }
            )
        end

        local v5 = false

        if a1.isPlayButtonEnabled and a1.playabilityStatus then
            v5 = a1.playabilityStatus.isPlayable == true
        end

        if FFlagAppChatEarlyTestingLinks and a1.isPlayButtonEnabled and a1.isEarlyTesting then
            v5 = true
        end

        return React.createElement(
            GameCardGroupable,
            {
                thumbnailAspectRatio = 1.7777777777777777,
                gameName = a1.gameName,
                gameDescription = a1.gameDescription,
                gameThumbnail = a1.gameThumbnail,
                gameRating = a1.gameRating,
                gamePlayerCount = a1.gamePlayerCount,
                thumbnailRoundedVariant = if not a1.isStartOfGroup then
                    if not a1.isIncoming then
                        RoundedVariant.TopLeft
                    else
                        RoundedVariant.TopRight
                else
                    RoundedVariant.Top,
                shouldShowPlayButton = v5,
                onPlayButtonActivated = v3,
                playButtonLabel = a1.playButtonLabel,
                onThumbnailActivated = v2,
                onMetadataActivated = v4,
                isRepliedTo = a1.isRepliedTo,
                isIncoming = a1.isIncoming,
                isPending = a1.isPending,
                isLoading = v1,
                LayoutOrder = a1.layoutOrder,
            }
        )
    end

    return withLocalization({
        purchaseGameText = "Feature.GameDetails.Heading.PurchaseGame",
        viewDetailsText = "Feature.Chat.Action.ViewAssetDetails",
        playText = "Common.VisitGame.Label.Play",
        noDescriptionText = "Feature.Chat.Label.NoDescriptionYet",
        previewText = "Feature.ExperienceDetails.PlayButtonText.Playtest",
    })(function(a1)
        -- Line: 354
        -- upvalues: Cryo (upval), u6 (val), u19 (val), u26 (val), u42 (val), placeId (val), name (val), u53 (val)
        -- upvalues: u55 (val), u47 (val), EnumScreens (upval), u58 (val), u35 (val), u89 (val), u84 (val)
        -- upvalues: FFlagAppChatEarlyTestingLinks (upval), renderCard (val)
        local join = Cryo.Dictionary.join
        local v1 = {
            isPlayButtonEnabled = true,
            details = u19,
            playabilityStatus = u26,
            gameIcon = u42,
            placeId = placeId,
            gameName = name,
            gameDescription = u53,
            gamePrice = u55,
            viewDetailsEnabled = u47[EnumScreens.GameDetail],
            fetchGameData = u58,
            gameThumbnail = u35,
            gameRating = u89,
            gamePlayerCount = u19.playing or 0,
            votesStatus = u84,
        }
        v1.playButtonLabel = if not FFlagAppChatEarlyTestingLinks then
            nil
        else
            if not u6.isEarlyTesting then nil else a1.previewText

        return renderCard((join(u6, v1)))
    end)
end

return RoactServices.connect({game = AppGame, sessionService = AppSessionService, analytics = RoactAnalyticsCommonGameEvents})(memo(GameCardContainer))