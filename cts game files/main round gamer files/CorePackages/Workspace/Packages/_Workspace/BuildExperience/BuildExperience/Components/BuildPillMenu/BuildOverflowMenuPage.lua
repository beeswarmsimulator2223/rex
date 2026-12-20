-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.BuildOverflowMenuPage
-- Decompile time: 10.60 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceConfigurationRowTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceConfigurationRowTelemetry)
local GameConfigurationContent = require(BuildExperience.Components.GameConfigurations.GameConfigurationContent.GameConfigurationContent)
local PublishConfigurationContentContainer = require(BuildExperience.Components.PublishConfigurationContent.PublishConfigurationContentContainer)
local OverflowMenuPageShell = require(script.Parent.OverflowMenuPageShell)
local PublishFooter = require(BuildExperience.Components.GameConfigurations.PublishFooter.PublishFooter)
local PublishLatestPreviewCard = require(BuildExperience.Components.GameConfigurations.PublishPreviewCard.PublishLatestPreviewCard)
local PublishPreviewCard = require(BuildExperience.Components.GameConfigurations.PublishPreviewCard.PublishPreviewCard)
local PublishStatus = require(BuildExperience.Chat.PublishStatus)
local View = Foundation.View
local u71 = {publish = "LuaApp_Build_Publish_Scroll", settings = "LuaApp_Build_Settings_Scroll"}

local function getPublishPreview(a1)
    -- Line: 61
    -- upvalues: PublishLatestPreviewCard (val), PublishPreviewCard (val)
    -- types: a1: boolean
    if a1 then
        return PublishLatestPreviewCard
    end

    return PublishPreviewCard
end

local function PublishPreview(a1)
    -- Line: 65
    -- upvalues: useLocalization (val), LocalizationStrings (val), PublishStatus (val), PublishLatestPreviewCard (val)
    -- upvalues: PublishPreviewCard (val), React (val)
    -- types: a1: table
    local v1 = useLocalization({loading = LocalizationStrings.BUILD_MENU_LOADING})
    local v2 = if not PublishStatus.usePublishStatus(a1.target).isPublishLatest then
        PublishPreviewCard
    else
        PublishLatestPreviewCard
    local target = a1.target
    local createElement = React.createElement
    local v3 = {layoutOrder = 1}
    local v4 = {universeId = target.universeId, placeId = target.placeId}
    local experienceName = target.experienceName or v1.loading
    v4.experienceName = experienceName
    v4.creatorName = target.creatorName
    v4.gameIcon = target.gameIcon
    v3.target = v4
    v3.isCreatorVerified = target.isCreatorVerified

    return createElement(v2, v3)
end

return function(a1)
    -- Line: 86
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), PublishPreview (val)
    -- upvalues: PublishConfigurationContentContainer (val), FFlagBuildExperienceConfigurationRowTelemetry (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), GameConfigurationContent (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), View (val), OverflowMenuPageShell (val), u71 (val)
    -- upvalues: PublishFooter (val)
    -- types: a1: table
    local v1 = useLocalization({
        loading = LocalizationStrings.BUILD_MENU_LOADING,
        publish = LocalizationStrings.BUILD_MENU_PUBLISH,
        settings = LocalizationStrings.BUILD_MENU_SETTINGS,
    })
    local testId = a1.testId or ("BuildOverflowMenuPage.%*"):format(a1.page)
    local experienceName = a1.target.experienceName or v1.loading
    local v2 = if a1.page ~= "publish" then
        nil
    else
        React.createElement(
            PublishPreview,
            {target = a1.target}
        )
    local v3 = if a1.page ~= "publish" then
        React.createElement(
            GameConfigurationContent,
            {
                universeId = a1.target.universeId,
                placeId = a1.target.placeId,
                sessionId = if not FFlagBuildExperienceConfigurationRowTelemetry then nil else a1.target.sessionId,
                experienceName = experienceName,
                onOpenAudiencePage = a1.onOpenAudiencePage,
                onOpenTitleDescriptionPage = a1.onOpenTitleDescriptionPage,
                onOpenMediaSelectionPage = a1.onOpenMediaSelectionPage,
                onOpenMonetizationPage = if not FFlagBuildExperienceMonetizationNativeUI then nil else a1.onOpenMonetizationPage,
                onOpenPlaytestPicker = a1.onOpenPlaytestPicker,
                onOpenPlaytestManagement = a1.onOpenPlaytestManagement,
                isNewGame = if not FFlagBuildCheckGamePermissions then nil else a1.target.isNewGameTarget,
            }
        )
    else
        React.createElement(
            PublishConfigurationContentContainer,
            {
                layoutOrder = 2,
                universeId = a1.target.universeId,
                placeId = if not FFlagBuildExperienceConfigurationRowTelemetry then nil else a1.target.placeId,
                sessionId = if not FFlagBuildExperienceConfigurationRowTelemetry then nil else a1.target.sessionId,
                onOpenTitleDescriptionPage = a1.onOpenTitleDescriptionPage,
                onOpenMediaSelectionPage = a1.onOpenMediaSelectionPage,
                onOpenVersionTitleDescriptionPage = a1.onOpenVersionTitleDescriptionPage,
                onOpenVersionHistory = a1.onOpenVersionHistory,
                isNewGame = if not FFlagBuildCheckGamePermissions then nil else a1.target.isNewGameTarget,
            }
        )
    local v4 = if not v2 then
        v3
    else
        React.createElement(
            View,
            {tag = "col gap-large size-full-0 auto-y"},
            {LeadingContent = v2, GameConfigurationContent = v3}
        )
    local createElement_5 = React.createElement
    local v5 = {}
    local publish = if a1.page ~= "publish" then v1.settings else v1.publish
    v5.title = publish
    v5.testId = testId
    v5.onClose = a1.onClose
    v5.content = v4
    v5.scrollPerformanceIntervalName = u71[a1.page]
    v5.footer = if a1.page ~= "publish" then
        nil
    else
        React.createElement(
            PublishFooter,
            {
                target = {
                    universeId = a1.target.universeId,
                    placeId = a1.target.placeId,
                    sessionId = a1.target.sessionId,
                    isNewGameTarget = if not FFlagBuildCheckGamePermissions then nil else a1.target.isNewGameTarget,
                },
                testId = testId,
                showPreviewButton = a1.showPreviewButton,
            }
        )

    return createElement_5(OverflowMenuPageShell, v5)
end