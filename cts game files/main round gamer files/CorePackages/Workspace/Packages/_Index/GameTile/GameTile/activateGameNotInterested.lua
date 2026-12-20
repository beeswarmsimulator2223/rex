-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.activateGameNotInterested
-- Decompile time: 16.83 ms

local HttpService = game:GetService("HttpService")
local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local CentralOverlay = require(Parent.CentralOverlay)
local Display = require(Parent.Display)
local Foundation = require(Parent.Foundation)
local Loggers = require(Parent.Loggers)
local LoggingProtocol = require(Parent.LoggingProtocol)
local Responsive = require(Parent.Responsive)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppToastsRodux = require(Parent.RobloxAppToastsRodux)
local SharedFlags = require(Parent.SharedFlags)
local UserSignals = require(Parent.UserSignals)
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local CircleMinus = Foundation.Enums.IconName.CircleMinus
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local default = LoggingProtocol.default
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local PostSendUserSignal = UserSignals.PostSendUserSignal
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SetNetworkingErrorToast = RobloxAppToastsRodux.Thunks.SetNetworkingErrorToast
local UserSignalTypes = UserSignals.UserSignalTypes
local flaggedMutedError = Loggers.flaggedMutedError
local mutedError = Loggers.mutedError
local getGameTileHiddenStore = require(GameTile.HiddenGameTile.getGameTileHiddenStore)
local NotInterestedUserSignalTelemetryEventConfigs = require(GameTile.NotInterestedUserSignalTelemetryEventConfigs)
local sendNotInterestedFeedbackFormAnalytics = require(GameTile.sendNotInterestedFeedbackFormAnalytics)
local FFlagLuaAppMakeDisclaimerOptInForFeedbackForm = SharedFlags.FFlagLuaAppMakeDisclaimerOptInForFeedbackForm
local FFlagLuaAppNotInterestedFeedbackFormTelemetry = SharedFlags.FFlagLuaAppNotInterestedFeedbackFormTelemetry
local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton
local FFlagLuaAppNotInterestedFeedbackShuffleOptions = SharedFlags.FFlagLuaAppNotInterestedFeedbackShuffleOptions
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

local function shuffleCheckboxItems(a1) -- Line: 72; types: a1: table
    local v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a1, v6, v7 do
        table.insert(if not j.triggersOtherTextbox then v4 else v5, j)
    end

    local v8 = Random.new()

    for k = #v4, 2, -1 do
        v1 = v8:NextInteger(1, k)
        v2 = v4[v1]
        v3 = v4[k]
        v4[k] = v2
        v4[v1] = v3
    end

    table.move(v5, 1, #v5, #v4 + 1, v4)

    return v4
end

local function sendFeedbackFormAnalytics(a1, a2, a3, a4)
    -- Line: 87
    -- upvalues: FFlagLuaAppNotInterestedFeedbackFormTelemetry (val), sendNotInterestedFeedbackFormAnalytics (val)
    -- types: a1: string, a2: string, a3: string, a4: string
    if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
        return
    end

    sendNotInterestedFeedbackFormAnalytics(
        {universeId = a2, sortId = a3, actionType = a4},
        a1
    )
end

local function onFeedbackFormClosed(a1, a2, a3, a4)
    -- Line: 98
    -- upvalues: FFlagLuaAppNotInterestedFeedbackFormTelemetry (val), sendNotInterestedFeedbackFormAnalytics (val)
    -- types: a1: boolean?, a2: string, a3: string, a4: string
    if a1 or not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
        return
    end

    sendNotInterestedFeedbackFormAnalytics(
        {actionType = "NotInterestedFeedbackFormClosedWithoutSubmit", universeId = a3, sortId = a4},
        a2
    )
end

local function onFeedbackFormSubmitted(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 110
    -- upvalues: UserSignalTypes (val), flaggedMutedError (val), OpenDynamicAbuseReport (val), AbuseVector (val)
    -- upvalues: CloseCentralOverlay (val), PostSendUserSignal (val), HttpService (val)
    -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (val), getGameTileHiddenStore (val)
    -- upvalues: SetNetworkingErrorToast (val), default (val), NotInterestedUserSignalTelemetryEventConfigs (val)
    -- upvalues: mutedError (val), FFlagLuaAppNotInterestedFeedbackFormTelemetry (val)
    -- upvalues: sendNotInterestedFeedbackFormAnalytics (val)
    -- types: a1: table, a2: string, a3: table, a4: string, a5: string, a6: function, a8: string?, a9: boolean?
    -- types: a10: string, a11: function?
    local v1
    local SponsoredGame = if not a9 then
        UserSignalTypes.AssetType.Game
    else
        UserSignalTypes.AssetType.SponsoredGame
    local u17 = {}
    local v2 = false

    for i, j in a3 do
        v1 = a1[j.id] or false
        table.insert(
            u17,
            {id = j.id, selected = v1}
        )

        if j.id == UserSignalTypes.NotInterestedFeedbackItem.InappropriateContent and v1 then
            v2 = true
        end
    end

    if v2 then
        if a8 == nil then
            flaggedMutedError("NotInterestedReportPlaceIdMissing", "Place report opened without a place id")
        elseif a8 ~= "" then
            a6(
                OpenDynamicAbuseReport({
                    abuseVector = AbuseVector.Place,
                    targetId = a8,
                    onClose = function() -- Line: 146; upvalues: a6 (val), CloseCentralOverlay (upval)
                        a6(CloseCentralOverlay())
                    end,
                })
            )
        else
            flaggedMutedError("NotInterestedReportPlaceIdMissing", "Place report opened without a place id")
        end
    end

    local success, err = pcall(function()
        -- Line: 153
        -- upvalues: PostSendUserSignal (upval), a7 (val), HttpService (upval), UserSignalTypes (upval), a2 (val)
        -- upvalues: u17 (val), a10 (val), SponsoredGame (val), a4 (val), a5 (val)
        -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (upval), a11 (val), getGameTileHiddenStore (upval)
        -- upvalues: a6 (val), SetNetworkingErrorToast (upval), default (upval)
        -- upvalues: NotInterestedUserSignalTelemetryEventConfigs (upval)
        local v1 = PostSendUserSignal(
            a7,
            {
                stringValue = HttpService:JSONEncode({
                    formId = UserSignalTypes.NotInterestedFeedbackFormId.NotInterestedFeedback1,
                    titleId = UserSignalTypes.NotInterestedFeedbackFormTitleId.WhyHideExperience,
                    textResponse = a2,
                    items = u17,
                }),
            },
            {
                id = a10,
                assetType = SponsoredGame,
                signalOrigin = {productSurface = a4, topicId = a5, subIds = {a5}},
            },
            UserSignalTypes.SignalValueType.String,
            UserSignalTypes.SignalType.NotInterestedFeedback
        )

        if FFlagLuaAppNotInterestedTileFeedbackButton and a11 then
            v1 = v1:andThen(function()
                -- Line: 174
                -- upvalues: getGameTileHiddenStore (upval), a5 (upval), a10 (upval), a11 (upval)
                local v1 = getGameTileHiddenStore(a5)

                if (v1.getFeedbackOpeners(false))[a10] == a11 then
                    v1.setGameFeedbackOpener(a10, nil)
                end
            end)
        end

        v1:catch(function(a1)
            -- Line: 181
            -- upvalues: a6 (upval), SetNetworkingErrorToast (upval), default (upval)
            -- upvalues: NotInterestedUserSignalTelemetryEventConfigs (upval)
            a6(SetNetworkingErrorToast(a1))
            default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed, 1)
        end)
    end)

    if not success then
        mutedError(err)
    end

    if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
        return
    end

    sendNotInterestedFeedbackFormAnalytics(
        {actionType = "NotInterestedFeedbackFormSubmitted", universeId = a10, sortId = a5},
        a4
    )
end

return function(a1)
    -- Line: 196
    -- upvalues: default (val), NotInterestedUserSignalTelemetryEventConfigs (val), SetNetworkingErrorToast (val)
    -- upvalues: UserSignalTypes (val), FFlagLuaAppNotInterestedFeedbackShuffleOptions (val), shuffleCheckboxItems (val)
    -- upvalues: onFeedbackFormSubmitted (val), FFlagLuaAppNotInterestedTileFeedbackButton (val)
    -- upvalues: FFlagLuaAppNotInterestedFeedbackFormTelemetry (val), sendNotInterestedFeedbackFormAnalytics (val)
    -- upvalues: FFlagLuaAppMakeDisclaimerOptInForFeedbackForm (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- upvalues: getGameTileHiddenStore (val), CircleMinus (val), FFlagLuaAppNotInterestedMobileSnackbar (val)
    -- upvalues: Display (val), Responsive (val), Foundation (val), CloseCentralOverlay (val), PostSendUserSignal (val)
    -- upvalues: mutedError (val)
    -- types: a1: table
    local appPage = a1.appPage

    if not appPage then
        default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedMissingAppPage, 1)
        a1.dispatch(SetNetworkingErrorToast())

        return false
    end

    local collectionId = a1.collectionId
    local dispatch = a1.dispatch
    local networking = a1.networking
    local placeId = a1.placeId
    local universeId = a1.universeId
    local SponsoredGame = if not a1.isSponsored then
        UserSignalTypes.AssetType.Game
    else
        UserSignalTypes.AssetType.SponsoredGame
    local localizedStrings = a1.localizedStrings
    local u58 = {}
    local v1 = {
        id = UserSignalTypes.NotInterestedFeedbackItem.TooRepetitive,
        text = localizedStrings.tooRepetitive,
    }
    local v2 = {
        id = UserSignalTypes.NotInterestedFeedbackItem.DontLikeGame,
        text = localizedStrings.dontLikeGame,
    }
    local v3 = {
        id = UserSignalTypes.NotInterestedFeedbackItem.DontLikeImage,
        text = localizedStrings.dontLikeImage,
    }
    local v4 = {
        id = UserSignalTypes.NotInterestedFeedbackItem.InappropriateContent,
        text = localizedStrings.inappropriateContent,
    }
    local v5 = {
        triggersOtherTextbox = true,
        id = UserSignalTypes.NotInterestedFeedbackItem.SomethingElse,
        text = localizedStrings.somethingElse,
    }
    u58[1] = v1
    u58[2] = v2
    u58[3] = v3
    u58[4] = v4
    u58[5] = v5

    if FFlagLuaAppNotInterestedFeedbackShuffleOptions then
        u58 = shuffleCheckboxItems(u58)
    end

    a1.setGameHidden(universeId, true)

    local u66 = nil
    local u67 = {
        dialogTitle = localizedStrings.dialogTitle,
        dialogText = localizedStrings.dialogText,
        checkboxListTitle = localizedStrings.checkboxListTitle,
        checkboxItems = u58,
    }

    function u67.onSubmit(a1_2, a2)
        -- Line: 251
        -- upvalues: onFeedbackFormSubmitted (upval), u58 (ref), appPage (val), collectionId (val), dispatch (val)
        -- upvalues: networking (val), placeId (val), a1 (val), universeId (val)
        -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (upval), u66 (ref)
        onFeedbackFormSubmitted(a1_2, a2, u58, appPage, collectionId, dispatch, networking, placeId, a1.isSponsored, universeId, if not FFlagLuaAppNotInterestedTileFeedbackButton then nil else u66)
    end

    u67.onClose = if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
        nil
    else
        function(a1)
            -- Line: 267
            -- upvalues: appPage (val), universeId (val), collectionId (val)
            -- upvalues: FFlagLuaAppNotInterestedFeedbackFormTelemetry (upval)
            -- upvalues: sendNotInterestedFeedbackFormAnalytics (upval)
            if a1 or not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
                return
            end

            sendNotInterestedFeedbackFormAnalytics(
                {
                    actionType = "NotInterestedFeedbackFormClosedWithoutSubmit",
                    universeId = universeId,
                    sortId = collectionId,
                },
                appPage
            )
        end
    u67.showTermsOfUseDisclaimer = if not FFlagLuaAppMakeDisclaimerOptInForFeedbackForm then nil else false
    local u102 = if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
        nil
    else
        function()
            -- Line: 274
            -- upvalues: appPage (val), universeId (val), collectionId (val)
            -- upvalues: FFlagLuaAppNotInterestedFeedbackFormTelemetry (upval)
            -- upvalues: sendNotInterestedFeedbackFormAnalytics (upval)
            if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
                return
            end

            sendNotInterestedFeedbackFormAnalytics(
                {
                    actionType = "NotInterestedFeedbackFormOpened",
                    universeId = universeId,
                    sortId = collectionId,
                },
                appPage
            )
        end

    if not FFlagLuaAppNotInterestedTileFeedbackButton then
        dispatch(
            SetCentralOverlay(
                CentralOverlayType.ProvideFeedbackToast,
                {feedbackFormProps = u67, toastIcon = CircleMinus, onToastActivated = u102}
            )
        )
    else
        function u66()
            -- Line: 279
            -- upvalues: FFlagLuaAppNotInterestedFeedbackFormTelemetry (upval), u102 (val), dispatch (val)
            -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), u67 (val)
            if FFlagLuaAppNotInterestedFeedbackFormTelemetry and u102 then
                task.spawn(u102)
            end

            dispatch(SetCentralOverlay(CentralOverlayType.CheckboxFeedbackFormModal, u67))
        end

        getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, u66)
    end

    local u168 = nil

    if FFlagLuaAppNotInterestedMobileSnackbar
        and localizedStrings.suggestLessOften
        and Responsive.getIsCompactTouch(Display.GetDisplayStore(false).getViewportSize(false), (Responsive.GetInputModeStore(false).getPreferredInputType(false))) then
        local u153 = {
            hideToastButton = true,
            feedbackFormProps = u67,
            toastIcon = Foundation.Enums.IconName.CircleCheck,
            toastTitle = localizedStrings.suggestLessOften,
        }
        dispatch(SetCentralOverlay(CentralOverlayType.ProvideFeedbackToast, u153))

        function u168() -- Line: 306; upvalues: dispatch (val), u153 (val), CloseCentralOverlay (upval)
            dispatch(function(a1) -- Line: 307; upvalues: u153 (upval), CloseCentralOverlay (upval)
                if a1:getState().CentralOverlay.Arguments == u153 then
                    a1:dispatch((CloseCentralOverlay()))
                end
            end)
        end
    end

    local success, err = pcall(function()
        -- Line: 317
        -- upvalues: PostSendUserSignal (upval), networking (val), universeId (val), SponsoredGame (val), appPage (val)
        -- upvalues: collectionId (val), UserSignalTypes (upval), a1 (val)
        -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (upval), getGameTileHiddenStore (upval)
        -- upvalues: FFlagLuaAppNotInterestedMobileSnackbar (upval), u168 (ref), dispatch (val)
        -- upvalues: SetNetworkingErrorToast (upval), default (upval)
        -- upvalues: NotInterestedUserSignalTelemetryEventConfigs (upval)
        (PostSendUserSignal(
            networking,
            {boolValue = true},
            {
                id = universeId,
                assetType = SponsoredGame,
                signalOrigin = {productSurface = appPage, topicId = collectionId, subIds = {collectionId}},
            },
            UserSignalTypes.SignalValueType.Bool,
            UserSignalTypes.SignalType.NotInterested
        )):catch(function(a1_2)
            -- Line: 329
            -- upvalues: a1 (upval), universeId (upval), FFlagLuaAppNotInterestedTileFeedbackButton (upval)
            -- upvalues: getGameTileHiddenStore (upval), collectionId (upval)
            -- upvalues: FFlagLuaAppNotInterestedMobileSnackbar (upval), u168 (upval), dispatch (upval)
            -- upvalues: SetNetworkingErrorToast (upval), default (upval)
            -- upvalues: NotInterestedUserSignalTelemetryEventConfigs (upval)
            a1.setGameHidden(universeId, false)

            if FFlagLuaAppNotInterestedTileFeedbackButton then
                getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, nil)
            end

            if FFlagLuaAppNotInterestedMobileSnackbar and u168 then
                u168()
            end

            dispatch(SetNetworkingErrorToast(a1_2))
            default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed, 1)
        end)
    end)

    if not success then
        a1.setGameHidden(universeId, false)

        if FFlagLuaAppNotInterestedTileFeedbackButton then
            getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, nil)
        end

        if FFlagLuaAppNotInterestedMobileSnackbar and u168 then
            u168()
        end

        mutedError(err)
    end

    return true
end