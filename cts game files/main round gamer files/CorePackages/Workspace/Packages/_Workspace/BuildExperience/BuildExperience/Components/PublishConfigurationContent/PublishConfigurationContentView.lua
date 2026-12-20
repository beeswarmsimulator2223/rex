-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PublishConfigurationContent.PublishConfigurationContentView
-- Decompile time: 5.03 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local SuggestedContentRatingCardContainer = if not FFlagBuildExperienceSuggestedContentRating then
    nil
else
    require(BuildExperience.Components.SuggestedContentRatingCard.SuggestedContentRatingCardContainer)
local BuildMaturityBanner = require(BuildExperience.Components.GameConfigurations.BuildMaturityBanner.BuildMaturityBanner)
local GameConfigurationList = require(BuildExperience.Components.GameConfigurations.GameConfigurationList.GameConfigurationList)
local View = Foundation.View
local IconName = Foundation.Enums.IconName

return function(a1)
    -- Line: 40
    -- upvalues: useLocalization (val), FFlagBuildExperienceSuggestedContentRating (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), IconName (val), React (val), View (val)
    -- upvalues: GameConfigurationList (val), SuggestedContentRatingCardContainer (val), BuildMaturityBanner (val)
    -- types: a1: table
    local v1 = a1.testId or "game-configuration-content"
    local v2 = {}
    local PUBLISH_SUGGESTED_RATING_CONTENT_BODY = if not FFlagBuildExperienceSuggestedContentRating then
        LocalizationStrings.PUBLISH_CONTENT_BODY
    else
        LocalizationStrings.PUBLISH_SUGGESTED_RATING_CONTENT_BODY
    v2.contentBody = PUBLISH_SUGGESTED_RATING_CONTENT_BODY
    v2.contentMaturity = LocalizationStrings.PUBLISH_CONTENT_MATURITY
    v2.contentTitle = LocalizationStrings.PUBLISH_CONTENT_TITLE
    v2.gameDetails = LocalizationStrings.GAME_CONFIGURATION_GAME_DETAILS
    v2.gameDetailsBody = LocalizationStrings.GAME_CONFIGURATION_GAME_DETAILS_BODY
    v2.iconAndThumbnails = LocalizationStrings.GAME_CONFIGURATION_ICON_AND_THUMBNAILS
    v2.titleAndDescription = LocalizationStrings.GAME_CONFIGURATION_TITLE_AND_DESCRIPTION
    v2.versionInformationBody = LocalizationStrings.PUBLISH_VERSION_INFORMATION_BODY
    v2.versionInformationTitle = LocalizationStrings.PUBLISH_VERSION_INFORMATION_TITLE
    v2.versionHistory = LocalizationStrings.VERSION_HISTORY_TITLE
    v2.versionTitleDescription = LocalizationStrings.PUBLISH_VERSION_TITLE_DESCRIPTION
    local v3 = useLocalization(v2)
    local contentBody = v3.contentBody
    local contentMaturity = v3.contentMaturity
    local contentTitle = v3.contentTitle
    local gameDetails = v3.gameDetails
    local gameDetailsBody = v3.gameDetailsBody
    local iconAndThumbnails = v3.iconAndThumbnails
    local titleAndDescription = v3.titleAndDescription
    local versionInformationBody = v3.versionInformationBody
    local versionInformationTitle = v3.versionInformationTitle
    local versionHistory = v3.versionHistory
    local versionTitleDescription = v3.versionTitleDescription
    local isEditDisabled = FFlagBuildCheckGamePermissions and a1.isEditDisabled
    local isIconAndThumbnailsDisabled = FFlagBuildCheckGamePermissions and a1.isIconAndThumbnailsDisabled
    local v4 = {
        {
            id = "icon-thumbnails",
            title = iconAndThumbnails,
            onActivated = a1.onOpenIconAndThumbnails,
            isDisabled = isEditDisabled or isIconAndThumbnailsDisabled,
        },
        {
            id = "title-description",
            title = titleAndDescription,
            onActivated = a1.onOpenTitleDescriptionPage,
            isDisabled = isEditDisabled,
        },
    }
    local v5 = {
        {
            id = "content-rating",
            title = contentMaturity,
            description = a1.contentMaturityText,
            trailingIcon = IconName.ArrowUpRightFromSquare,
            onActivated = a1.onOpenContentMaturity,
            isDisabled = isEditDisabled,
        },
    }
    local v6 = {}

    table.insert(
        v6,
        {
            id = "version-title-description",
            title = versionTitleDescription,
            onActivated = a1.onOpenVersionTitleDescriptionPage,
        }
    )

    table.insert(
        v6,
        {
            id = "version-history",
            title = versionHistory,
            onActivated = a1.onOpenVersionHistory,
            isDisabled = isEditDisabled,
        }
    )

    local createElement = React.createElement
    local v7 = {tag = "col gap-large size-full-0 auto-y", LayoutOrder = a1.layoutOrder, testId = v1}
    local v8 = {
        VersionInformation = React.createElement(
            GameConfigurationList,
            {
                layoutOrder = 1,
                title = versionInformationTitle,
                body = versionInformationBody,
                rows = v6,
                onRowActivated = a1.onRowActivated,
                testId = ("%*-version-information"):format(v1),
            }
        ),
    }
    v8.GameDetails = React.createElement(
        GameConfigurationList,
        {
            layoutOrder = 2,
            title = gameDetails,
            body = gameDetailsBody,
            rows = v4,
            onRowActivated = a1.onRowActivated,
            testId = ("%*-game-details"):format(v1),
        }
    )
    local createElement_4 = React.createElement
    local v9 = {
        LayoutOrder = 3,
        tag = "col gap-medium size-full-0 auto-y",
        testId = ("%*-content-section"):format(v1),
    }
    local v10 = {}
    local createElement_5 = React.createElement
    local v11 = {layoutOrder = 1, title = contentTitle, body = contentBody, rows = v5}
    v11.beforeRows = if not FFlagBuildExperienceSuggestedContentRating
        or a1.suggestedRatingUniverseId == nil or isEditDisabled then
        nil
    else
        React.createElement(
            SuggestedContentRatingCardContainer,
            {layoutOrder = 2, universeId = a1.suggestedRatingUniverseId}
        )
    v11.onRowActivated = a1.onRowActivated
    v11.testId = ("%*-content"):format(v1)
    v10.Configuration = createElement_5(GameConfigurationList, v11)
    v10.BuildMaturityBanner = if a1.buildMaturityBannerText == nil then
        nil
    else
        React.createElement(
            BuildMaturityBanner,
            {text = a1.buildMaturityBannerText}
        )
    v8.Content = createElement_4(View, v9, v10)

    return createElement(View, v7, v8)
end