-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenGameFeedbackFormAction
-- Decompile time: 18.98 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local DataHydration = require(Parent.DataHydration)
local PlayerFeedback = require(Parent.PlayerFeedback)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Game = DataHydration.Game
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local PlayerFeedbackEvents = PlayerFeedback.Analytics.Events.PlayerFeedbackEvents
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope
local u32 = {[true] = "Upvote", [false] = "Downvote"}

return function(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: SduiErrorType (val), SduiActionType (val), Game (val), u32 (val), PlayerFeedbackEvents (val)
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val), getSduiClientPageScope (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenGameFeedbackForm},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if typeof(universeId) == "string" and universeId ~= "" then
        local rootPlaceId = actionParams.rootPlaceId

        if typeof(rootPlaceId) == "string" and rootPlaceId ~= "" then
            local v1 = Game.getUserVoteFeedbackMetadataStore(false).getUserVoteFeedbackMetadata(rootPlaceId).data(false)
            local v2 = Game.getVotesStore(false).getAndFetchUserVote(universeId).data(false)

            if v1 and v1.canSubmitReview and v2 then
                if v2.userVote ~= true and v2.userVote ~= false then
                    a3.dependencies.logger.reportError(
                        SduiErrorType.FailedToExecuteAction,
                        {
                            name = SduiActionType.OpenGameFeedbackForm,
                            message = ("Missing or invalid feedback hydration: hasMetadata=%*, canSubmitReview=%*, hasUserVoteData=%*, userVote=%*"):format(tostring(v1 ~= nil), tostring(v1 and v1.canSubmitReview), tostring(v2 ~= nil), (tostring(v2 and v2.userVote))),
                        },
                        a3.appPage
                    )
                    return
                end

                local v3 = u32[v2.userVote]
                local v4 = nil

                for i, j in v1.categories do
                    if j.type == v3 then
                        v4 = j
                        break
                    end
                end

                if v4 == nil then
                    a3.dependencies.logger.reportError(
                        SduiErrorType.FailedToExecuteAction,
                        {
                            name = SduiActionType.OpenGameFeedbackForm,
                            message = ("No matching vote category found for type: %*"):format((tostring(v3))),
                        },
                        a3.appPage
                    )
                    return
                end

                PlayerFeedbackEvents.ClickPlayerFeedbackPromptCta(a3.dependencies.eventIngest, rootPlaceId)

                local v5 = {
                    rootPlaceId = v1.rootPlaceId,
                    canSubmitReview = v1.canSubmitReview,
                    canSubmitComment = v1.canSubmitComment,
                    categoryType = v3,
                    category = v4,
                    comment = v1.comment,
                    metadata = v1.metadata,
                }
                local configKey = a3.configKey

                a3.dependencies.dispatch(
                    SetCentralOverlay(
                        CentralOverlayType.GamePlayerFeedbackForm,
                        {
                            universeId = universeId,
                            playerFeedbackMetadata = v5,
                            onSubmitted = function()
                                -- Line: 123
                                -- upvalues: Game (upval), rootPlaceId (val), configKey (val)
                                -- upvalues: getSduiClientPageScope (upval)
                                Game.getUserVoteFeedbackMetadataStore(false).clearItem(rootPlaceId)

                                if configKey then
                                    getSduiClientPageScope(configKey).set("showPlayerFeedback", false)
                                end
                            end,
                        }
                    )
                )

                return
            end

            a3.dependencies.logger.reportError(
                SduiErrorType.FailedToExecuteAction,
                {
                    name = SduiActionType.OpenGameFeedbackForm,
                    message = ("Missing or invalid feedback hydration: hasMetadata=%*, canSubmitReview=%*, hasUserVoteData=%*, userVote=%*"):format(tostring(v1 ~= nil), tostring(v1 and v1.canSubmitReview), tostring(v2 ~= nil), (tostring(v2 and v2.userVote))),
                },
                a3.appPage
            )

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "rootPlaceId",
                name = SduiActionType.OpenGameFeedbackForm,
                message = ("Invalid or missing rootPlaceId: %*"):format((tostring(rootPlaceId))),
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "universeId",
            name = SduiActionType.OpenGameFeedbackForm,
            message = ("Invalid or missing universeId: %*"):format((tostring(universeId))),
        },
        a3.appPage
    )
end