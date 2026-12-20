-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PublishSheet.PublishBottomSheetContainer
-- Decompile time: 1.39 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration)

local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local PublishBottomSheet = require(script.Parent.PublishBottomSheet)
local GameInfoUtils = require(BuildExperience.utils.GameInfoUtils)

local function getEnrichedTarget(a1, a2, a3)
    -- Line: 39
    -- upvalues: GameInfoUtils (val)
    -- types: a1: table, a3: string
    local v1 = if not GameInfoUtils.isGameInfoReady(a2) then nil else a2
    local creator = if not v1 then nil else v1.creator
    local v2 = {universeId = a1.universeId}
    local placeId = a1.placeId or (if not v1 then nil else tonumber(v1.rootPlaceId))
    v2.placeId = placeId
    v2.sessionId = a1.sessionId
    v2.experienceName = GameInfoUtils.getGameInfoName(a2)
    v2.creatorName = if not creator then
        a3
    else
        if creator.name == "" then a3 else creator.name
    v2.gameIcon = a1.gameIcon
    v2.isCreatorVerified = if not creator then false else creator.hasVerifiedBadge == true
    v2.isNewGameTarget = a1.isNewGameTarget

    return v2
end

return function(a1)
    -- Line: 55
    -- upvalues: useLocalization (val), LocalizationStrings (val), getEnrichedTarget (val), React (val)
    -- upvalues: PublishBottomSheet (val)
    -- types: a1: table
    return React.createElement(
        PublishBottomSheet,
        {
            isOpen = a1.isOpen,
            target = getEnrichedTarget(
                a1.target,
                a1.gameInfo,
                (useLocalization({loading = LocalizationStrings.BUILD_MENU_LOADING})).loading
            ),
            onClose = a1.onClose,
            onOpenTitleDescriptionPage = a1.onOpenTitleDescriptionPage,
            onOpenMediaSelectionPage = a1.onOpenMediaSelectionPage,
            onOpenVersionTitleDescriptionPage = a1.onOpenVersionTitleDescriptionPage,
            onOpenVersionHistory = a1.onOpenVersionHistory,
            showPreviewButton = a1.showPreviewButton,
            testId = a1.testId,
        }
    )
end