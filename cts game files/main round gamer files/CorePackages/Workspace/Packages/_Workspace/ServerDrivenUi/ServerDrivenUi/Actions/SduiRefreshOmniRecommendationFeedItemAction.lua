-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiRefreshOmniRecommendationFeedItemAction
-- Decompile time: 17.07 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local refreshOmniRecommendationFeedItem = require(ServerDrivenUi.Actions.refreshOmniRecommendationFeedItem)
local refreshHomePageFeedItem = require(Parent.Home.refreshHomePageFeedItem)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagSduiRefreshFeedItemIsOmissionExpected = SharedFlags.FFlagSduiRefreshFeedItemIsOmissionExpected

local function reportInvalidActionParams(a1, a2, a3)
    -- Line: 19
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            name = SduiActionType.RefreshOmniRecommendationFeedItem,
            message = a2,
            propName = a3,
        },
        a1.appPage
    )
end

return function(a1, a2, a3)
    -- Line: 29
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagSduiRefreshFeedItemIsOmissionExpected (val)
    -- upvalues: FFlagLuaAppEnableSduiHomePage (val), refreshHomePageFeedItem (val)
    -- upvalues: refreshOmniRecommendationFeedItem (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParams",
                name = SduiActionType.RefreshOmniRecommendationFeedItem,
            },
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local topicId = actionParams.topicId

    if typeof(topicId) == "string" and topicId ~= "" then
        local feedItemKey = actionParams.feedItemKey

        if typeof(feedItemKey) == "string" and feedItemKey ~= "" then
            local requestIntent = actionParams.requestIntent

            if typeof(requestIntent) ~= "string" or requestIntent == "" then
                a3.dependencies.logger.reportError(
                    SduiErrorType.InvalidActionParams,
                    {
                        propName = "requestIntent",
                        name = SduiActionType.RefreshOmniRecommendationFeedItem,
                        message = ("Invalid requestIntent: %*"):format(requestIntent),
                    },
                    a3.appPage
                )
            end

            local v1 = nil
            local selectedOption = actionParams.selectedOption

            if selectedOption ~= nil then
                if typeof(selectedOption) ~= "string" then
                    a3.dependencies.logger.reportError(
                        SduiErrorType.InvalidActionParams,
                        {
                            propName = "selectedOption",
                            name = SduiActionType.RefreshOmniRecommendationFeedItem,
                            message = ("Invalid selectedOption: %*"):format(selectedOption),
                        },
                        a3.appPage
                    )
                elseif selectedOption ~= "" then
                    v1 = {selected_option = selectedOption}
                else
                    a3.dependencies.logger.reportError(
                        SduiErrorType.InvalidActionParams,
                        {
                            propName = "selectedOption",
                            name = SduiActionType.RefreshOmniRecommendationFeedItem,
                            message = ("Invalid selectedOption: %*"):format(selectedOption),
                        },
                        a3.appPage
                    )
                end
            end

            local v2 = nil

            if FFlagSduiRefreshFeedItemIsOmissionExpected then
                local isOmissionExpected = actionParams.isOmissionExpected

                if isOmissionExpected == nil or typeof(isOmissionExpected) == "boolean" then
                    v2 = isOmissionExpected
                else
                    a3.dependencies.logger.reportError(
                        SduiErrorType.InvalidActionParams,
                        {
                            propName = "isOmissionExpected",
                            name = SduiActionType.RefreshOmniRecommendationFeedItem,
                            message = ("Invalid isOmissionExpected: %*"):format(isOmissionExpected),
                        },
                        a3.appPage
                    )
                end
            end

            if FFlagLuaAppEnableSduiHomePage then
                return refreshHomePageFeedItem(
                    topicId,
                    feedItemKey,
                    requestIntent,
                    function(a1, a2) -- Line: 89; upvalues: a3 (val)
                        a3.dependencies.logger.reportError(a1, a2, a3.appPage)
                    end,
                    {
                        contextFeatures = v1,
                        isOmissionExpected = if not FFlagSduiRefreshFeedItemIsOmissionExpected then nil else v2,
                    }
                )
            end

            return refreshOmniRecommendationFeedItem(
                a3.dependencies.networking,
                a3.appPage,
                topicId,
                feedItemKey,
                requestIntent,
                function(a1, a2) -- Line: 103; upvalues: a3 (val)
                    a3.dependencies.logger.reportError(a1, a2, a3.appPage)
                end,
                {contextFeatures = v1}
            )
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "feedItemKey",
                name = SduiActionType.RefreshOmniRecommendationFeedItem,
                message = ("Invalid or missing feedItemKey: %*"):format(feedItemKey),
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "topicId",
            name = SduiActionType.RefreshOmniRecommendationFeedItem,
            message = ("Invalid or missing topicId: %*"):format(topicId),
        },
        a3.appPage
    )
end