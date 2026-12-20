-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PublishSheet.PublishBottomSheet
-- Decompile time: 5.85 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local PublishConfigurationContentContainer = require(BuildExperience.Components.PublishConfigurationContent.PublishConfigurationContentContainer)
local PublishFooter = require(BuildExperience.Components.GameConfigurations.PublishFooter.PublishFooter)
local PublishLatestPreviewCard = require(BuildExperience.Components.GameConfigurations.PublishPreviewCard.PublishLatestPreviewCard)
local PublishPreviewCard = require(BuildExperience.Components.GameConfigurations.PublishPreviewCard.PublishPreviewCard)
local PublishStatus = require(BuildExperience.Chat.PublishStatus)
local useScrollPerformanceTracker = require(BuildExperience.Telemetry.useScrollPerformanceTracker)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceConfigurationRowTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceConfigurationRowTelemetry)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View

local function PublishPreview(a1)
    -- Line: 47
    -- upvalues: useLocalization (val), LocalizationStrings (val), PublishStatus (val), PublishLatestPreviewCard (val)
    -- upvalues: PublishPreviewCard (val), React (val)
    -- types: a1: table
    local loading = useLocalization({loading = LocalizationStrings.BUILD_MENU_LOADING}).loading
    local v1 = if not PublishStatus.usePublishStatus(a1.target).isPublishLatest then
        PublishPreviewCard
    else
        PublishLatestPreviewCard
    local target = a1.target

    return React.createElement(
        v1,
        {
            layoutOrder = 1,
            target = {
                universeId = target.universeId,
                placeId = target.placeId,
                experienceName = target.experienceName or loading,
                creatorName = target.creatorName,
                gameIcon = target.gameIcon,
            },
            isCreatorVerified = target.isCreatorVerified,
        }
    )
end

local function PublishSheetContent(a1)
    -- Line: 69
    -- upvalues: useScrollPerformanceTracker (val), React (val), Sheet (val)
    -- types: a1: table
    useScrollPerformanceTracker("LuaApp_Build_PublishSheet_Scroll", a1.scrollingFrameRef)
    return React.createElement(
        Sheet.Content,
        {scrollingFrameRef = a1.scrollingFrameRef},
        a1.children
    )
end

return function(a1)
    -- Line: 80
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), Sheet (val), Text (val)
    -- upvalues: PublishSheetContent (val), View (val), PublishPreview (val), PublishConfigurationContentContainer (val)
    -- upvalues: FFlagBuildExperienceConfigurationRowTelemetry (val), FFlagBuildCheckGamePermissions (val)
    -- upvalues: PublishFooter (val), FFlagBuildPublishSheetReturnOnBack (val)
    -- types: a1: table
    local publish = (useLocalization({publish = LocalizationStrings.BUILD_MENU_PUBLISH})).publish
    local v1 = a1.testId or "publish-bottom-sheet"

    return React.createElement(
        Sheet.Root,
        {
            defaultSnapPointIndex = 2,
            isOpen = a1.isOpen,
            snapPoints = {0.75, 1},
            onClose = a1.onClose,
            testId = v1,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "shrink auto-xy text-heading-small text-wrap text-align-x-left content-emphasis",
                            Text = publish,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                PublishSheetContent,
                {scrollingFrameRef = React.useRef(nil)},
                {
                    Body = React.createElement(
                        View,
                        {tag = "col gap-large size-full-0 auto-y"},
                        {
                            Preview = React.createElement(
                                PublishPreview,
                                {target = a1.target}
                            ),
                            Configuration = React.createElement(
                                PublishConfigurationContentContainer,
                                {
                                    layoutOrder = 2,
                                    universeId = a1.target.universeId,
                                    placeId = if not FFlagBuildExperienceConfigurationRowTelemetry then
                                        nil
                                    else
                                        a1.target.placeId,
                                    sessionId = if not FFlagBuildExperienceConfigurationRowTelemetry then
                                        nil
                                    else
                                        a1.target.sessionId,
                                    onOpenTitleDescriptionPage = a1.onOpenTitleDescriptionPage,
                                    onOpenMediaSelectionPage = a1.onOpenMediaSelectionPage,
                                    onOpenVersionTitleDescriptionPage = a1.onOpenVersionTitleDescriptionPage,
                                    onOpenVersionHistory = a1.onOpenVersionHistory,
                                    isNewGame = if not FFlagBuildCheckGamePermissions then
                                        nil
                                    else
                                        a1.target.isNewGameTarget,
                                }
                            ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                nil,
                {
                    Footer = React.createElement(
                        PublishFooter,
                        {
                            target = {
                                universeId = a1.target.universeId,
                                placeId = a1.target.placeId,
                                sessionId = a1.target.sessionId,
                                isNewGameTarget = if not FFlagBuildCheckGamePermissions then
                                    nil
                                else
                                    a1.target.isNewGameTarget,
                            },
                            testId = v1,
                            showPreviewButton = a1.showPreviewButton,
                            onPreview = if not FFlagBuildPublishSheetReturnOnBack then a1.onClose else nil,
                        }
                    ),
                }
            ),
        }
    )
end