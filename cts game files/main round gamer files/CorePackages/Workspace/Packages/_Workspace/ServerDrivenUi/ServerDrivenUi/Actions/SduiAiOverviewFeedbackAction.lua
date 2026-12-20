-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiAiOverviewFeedbackAction
-- Decompile time: 8.44 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Foundation = require(Parent.Foundation)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local UserSignals = require(Parent.UserSignals)
local ButtonVariant = Foundation.Enums.ButtonVariant
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local PostSendUserSignal = UserSignals.PostSendUserSignal
local UserSignalTypes = UserSignals.UserSignalTypes
local aiOverviewSentiment = DiscoveryAnalytics.Events.aiOverviewSentiment
local aiOverviewExplicitFeedback = DiscoveryAnalytics.Events.aiOverviewExplicitFeedback
local AiOverviewSentiment = DiscoveryAnalytics.Constants.AiOverviewSentiment
local u46 = {[AiOverviewSentiment.ThumbsUp] = true, [AiOverviewSentiment.ThumbsDown] = true}

local function reportInvalidParam(a1, a2, a3)
    -- Line: 43
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.AiOverviewFeedback, message = a2, propName = a3},
        a1.appPage
    )
end

local function sendUserSignal(a1, a2, a3, a4, a5, a6)
    -- Line: 51
    -- upvalues: PostSendUserSignal (val), HttpService (val), UserSignalTypes (val), SduiErrorType (val)
    -- upvalues: SduiActionType (val)
    -- types: a3: string, a4: string, a6: table
    local success, err = pcall(function()
        -- Line: 59
        -- upvalues: PostSendUserSignal (upval), a2 (val), HttpService (upval), a6 (val), a3 (val)
        -- upvalues: UserSignalTypes (upval), a4 (val), a5 (val), a1 (val), SduiErrorType (upval)
        -- upvalues: SduiActionType (upval)
        (PostSendUserSignal(
            a2,
            {stringValue = HttpService:JSONEncode(a6)},
            {
                id = a3,
                assetType = UserSignalTypes.AssetType.PowerSearch,
                signalOrigin = {topicId = "PowerSearch", productSurface = a4, subIds = {"PowerSearch"}},
            },
            UserSignalTypes.SignalValueType.String,
            a5
        )):catch(function(a1_2) -- Line: 70; upvalues: a1 (upval), SduiErrorType (upval), SduiActionType (upval)
            a1.dependencies.logger.reportError(
                SduiErrorType.ActionNetworkRequestFailed,
                {name = SduiActionType.AiOverviewFeedback, message = tostring(a1_2)},
                a1.appPage
            )
        end)
    end)

    if not success then
        a1.dependencies.logger.reportError(
            SduiErrorType.ActionNetworkRequestFailed,
            {name = SduiActionType.AiOverviewFeedback, message = tostring(err)},
            a1.appPage
        )
    end
end

return function(a1, a2, a3, a4)
    -- Line: 86
    -- upvalues: SduiErrorType (val), SduiActionType (val), u46 (val), findAnalyticsFieldInAncestors (val)
    -- upvalues: sendUserSignal (val), UserSignalTypes (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- upvalues: ButtonVariant (val), aiOverviewExplicitFeedback (val), aiOverviewSentiment (val)
    -- types: a4: userdata?
    local actionParams

    if (if not a1 then nil else a1.actionParams) == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.AiOverviewFeedback},
            a3.appPage
        )
        return
    end

    local sentiment = actionParams.sentiment

    if typeof(sentiment) == "string" and u46[sentiment] then
        local productSurface = actionParams.productSurface
        local u29 = if typeof(productSurface) ~= "string" then
            "Unknown"
        else
            if productSurface == "" then "Unknown" else productSurface
        local u37 = findAnalyticsFieldInAncestors("searchSessionId", a2) or ""
        local u42 = findAnalyticsFieldInAncestors("searchQuery", a2) or ""
        local v1 = findAnalyticsFieldInAncestors("universeIds", a2)
        local appPage = a3.appPage
        local networking = a3.dependencies.networking

        sendUserSignal(
            a3,
            networking,
            u37,
            u29,
            UserSignalTypes.SignalType.AiOverviewSentiment,
            {sentiment = sentiment, query = u42, universe_ids = v1}
        )

        a3.dependencies.dispatch(
            SetCentralOverlay(
                CentralOverlayType.TextFeedbackFormModal,
                {
                    showTermsOfUseDisclaimer = true,
                    dialogTitle = actionParams.dialogTitle or "",
                    dialogText = actionParams.dialogText,
                    placeholderText = actionParams.placeholderText,
                    buttonVariant = ButtonVariant.Emphasis,
                    onSubmit = function(a1)
                        -- Line: 135
                        -- upvalues: sendUserSignal (upval), a3 (val), networking (val), u37 (val), u29 (val)
                        -- upvalues: UserSignalTypes (upval), sentiment (val), u42 (val)
                        -- upvalues: aiOverviewExplicitFeedback (upval), appPage (val)
                        -- types: a1: string
                        sendUserSignal(
                            a3,
                            networking,
                            u37,
                            u29,
                            UserSignalTypes.SignalType.AiOverviewExplicitFeedback,
                            {sentiment = sentiment, feedback_text = a1, query = u42}
                        )

                        aiOverviewExplicitFeedback(
                            {
                                didSubmit = true,
                                sentiment = sentiment,
                                searchSessionId = u37,
                                query = u42,
                                feedbackText = a1,
                            },
                            appPage
                        )
                    end,
                    onClose = function(a1)
                        -- Line: 157
                        -- upvalues: sendUserSignal (upval), a3 (val), networking (val), u37 (val), u29 (val)
                        -- upvalues: UserSignalTypes (upval), sentiment (val), u42 (val)
                        -- upvalues: aiOverviewExplicitFeedback (upval), appPage (val)
                        -- types: a1: boolean?
                        if a1 then
                            return
                        end

                        sendUserSignal(
                            a3,
                            networking,
                            u37,
                            u29,
                            UserSignalTypes.SignalType.AiOverviewExplicitFeedback,
                            {feedback_text = "", sentiment = sentiment, query = u42}
                        )

                        aiOverviewExplicitFeedback(
                            {
                                didSubmit = false,
                                sentiment = sentiment,
                                searchSessionId = u37,
                                query = u42,
                            },
                            appPage
                        )
                    end,
                }
            )
        )

        aiOverviewSentiment(
            {sentiment = sentiment, searchSessionId = u37, query = u42, universeIds = v1},
            appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "sentiment",
            name = SduiActionType.AiOverviewFeedback,
            message = ("Invalid or missing sentiment: %*"):format((tostring(sentiment))),
        },
        a3.appPage
    )
end