-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiSetGameTileNotInterestedAction
-- Decompile time: 4.13 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local GameTile = require(Parent.GameTile)
local Localization = require(Parent.Localization)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SharedFlags = require(Parent.SharedFlags)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local activateGameNotInterested = GameTile.activateGameNotInterested
local getGameTileHiddenStore = GameTile.getGameTileHiddenStore
local localizeStrings = Localization.localizeStrings
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

local function reportInvalidParam(a1, a2, a3)
    -- Line: 21
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.SetGameTileNotInterested, message = a2, propName = a3},
        a1.appPage
    )
end

return function(a1, a2, a3)
    -- Line: 29
    -- upvalues: SduiErrorType (val), SduiActionType (val), localizeStrings (val)
    -- upvalues: FFlagLuaAppNotInterestedMobileSnackbar (val), activateGameNotInterested (val)
    -- upvalues: getGameTileHiddenStore (val)
    local actionParams

    if (if not a1 then nil else a1.actionParams) == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.SetGameTileNotInterested},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if typeof(universeId) == "string" and universeId ~= "" then
        local collectionId = actionParams.collectionId

        if typeof(collectionId) == "string" and collectionId ~= "" then
            local v1 = localizeStrings(
                a3.dependencies.localization,
                {
                    checkboxListTitle = "Feature.GameDetails.Message.HidingExperienceQuestion",
                    dialogText = "Feature.GameDetails.Message.HelpImproveExperience",
                    dialogTitle = "Feature.GameDetails.Label.ProvideFeedbackTitle",
                    dontLikeGame = "Feature.GameDetails.Label.DontLikeGame",
                    dontLikeImage = "Feature.GameDetails.Label.DontLikeImage",
                    inappropriateContent = "Feature.GameDetails.Label.InappropriateContent",
                    somethingElse = "Feature.GameDetails.Label.SomethingElse",
                    tooRepetitive = "Feature.GameDetails.Label.TooRepetitive",
                    suggestLessOften = if not FFlagLuaAppNotInterestedMobileSnackbar then
                        nil
                    else
                        "Feature.GameDetails.Message.SuggestLessOften",
                }
            )
            activateGameNotInterested({
                appPage = a3.appPage,
                collectionId = collectionId,
                dispatch = a3.dependencies.dispatch,
                isSponsored = if typeof(actionParams.isSponsored) ~= "boolean" then
                    nil
                else
                    actionParams.isSponsored,
                localizedStrings = v1,
                networking = a3.dependencies.networking,
                placeId = actionParams.placeId,
                setGameHidden = getGameTileHiddenStore(collectionId).setGameHidden,
                universeId = universeId,
            })

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing or invalid actionParam: collectionId",
                propName = "collectionId",
                name = SduiActionType.SetGameTileNotInterested,
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing or invalid actionParam: universeId",
            propName = "universeId",
            name = SduiActionType.SetGameTileNotInterested,
        },
        a3.appPage
    )
end