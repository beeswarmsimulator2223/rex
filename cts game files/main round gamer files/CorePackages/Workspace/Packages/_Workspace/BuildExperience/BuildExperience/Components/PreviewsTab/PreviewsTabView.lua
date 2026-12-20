-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PreviewsTab.PreviewsTabView
-- Decompile time: 9.03 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local React = require(Parent.React)
local BuildEmptyState = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local ExperienceResultsLoadingSkeleton = require(BuildExperience.Components.MyCreationsTab.ExperienceResultsLoadingSkeleton)
local FFlagBuildExperienceUnreadDotPolish = require(BuildExperience.Flags.FFlagBuildExperienceUnreadDotPolish)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local AttentionDotSlot = if not FFlagBuildExperienceUnreadDotPolish then
    nil
else
    require(BuildExperience.Components.AttentionDotSlot.AttentionDotSlot)
local List = Foundation.List
local StatusIndicator = Foundation.StatusIndicator
local View = Foundation.View
local RefreshScrollingFrame = (LuaSocialLibrariesDeps.SocialLibraries.config({})).Components.RefreshScrollingFrame
local DataStatus = DataHydration.DataStatus
local InputSize = Foundation.Enums.InputSize
local StatusIndicatorShape = Foundation.Enums.StatusIndicatorShape
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

return function(a1)
    -- Line: 53
    -- upvalues: DataStatus (val), FFlagBuildExperienceUnreadService (val), FFlagBuildExperienceUnreadDotPolish (val)
    -- upvalues: React (val), AttentionDotSlot (val), StatusIndicator (val), StatusIndicatorVariant (val)
    -- upvalues: StatusIndicatorShape (val), List (val), ExperienceResultsLoadingSkeleton (val)
    -- upvalues: RefreshScrollingFrame (val), View (val), BuildEmptyState (val), InputSize (val)
    -- types: a1: table
    local v1
    local v2 = false

    if #a1.rows == 0 then
        v2 = a1.listStatus == DataStatus.Ready
    end

    local v3 = {}

    if #a1.rows > 0 then
        local v4, v5
        local v6 = nil
        local v7 = nil
        v1 = a1

        for j, k in a1.rows, v6, v7 do
            v4 = if not FFlagBuildExperienceUnreadService or not k.hasUnseenAttention then
                nil
            else
                if not FFlagBuildExperienceUnreadDotPolish then
                    React.createElement(
                        StatusIndicator,
                        {
                            variant = StatusIndicatorVariant.Emphasis,
                            shape = StatusIndicatorShape.Circle,
                            testId = ("PreviewsTab.AttentionDot.%*"):format(k.universeId),
                        }
                    )
                else
                    React.createElement(
                        AttentionDotSlot,
                        {testId = ("PreviewsTab.AttentionDot.%*"):format(k.universeId)}
                    )
            v5 = ("U%*"):format(k.universeId)
            v3[v5] = (React.createElement(
                List.Item,
                {
                    LayoutOrder = j,
                    leading = {iconName = k.gameIcon},
                    title = k.title,
                    description = k.description,
                    trailing = v4,
                    testId = ("PreviewsTab.PreviewRow.%*"):format(k.universeId),
                    onActivated = k.onActivated,
                }
            ))
        end
    elseif a1.listStatus ~= DataStatus.NotReady then
        v1 = a1
    else
        local v8

        for i = 1, 2 do
            v8 = ("Loading%*"):format(i)
            v3[v8] = (React.createElement(
                ExperienceResultsLoadingSkeleton,
                {testIdPrefix = "PreviewsTab", LayoutOrder = i, index = i}
            ))
        end
    end

    if v1.listStatus == DataStatus.Failed then
        v3.Error = React.createElement(
            List.Item,
            {
                testId = "PreviewsTab.LoadError",
                LayoutOrder = #v1.rows + 1,
                title = v1.loadError,
            }
        )
    end

    if v1.failedLoadMore then
        v3.LoadMoreError = React.createElement(
            List.Item,
            {
                testId = "PreviewsTab.LoadMoreError",
                LayoutOrder = #v1.rows + 2,
                title = v1.loadError,
                onActivated = v1.retryLoadMore,
            }
        )
    end

    local isLoadingMore = v1.isLoadingMore

    return React.createElement(
        View,
        {tag = "col fill size-full", LayoutOrder = v1.LayoutOrder},
        {
            Filter = v1.filterHeader,
            Results = React.createElement(
                RefreshScrollingFrame,
                {
                    usesBuilderIcon = true,
                    refresh = v1.refresh,
                    onCanvasPositionChangedCallback = v1.loadMoreIfNeeded,
                    onCanvasSizeChangedCallback = v1.loadMoreIfNeeded,
                    createFooter = React.useCallback(
                        function()
                            -- Line: 107
                            -- upvalues: isLoadingMore (val), React (upval), ExperienceResultsLoadingSkeleton (upval)
                            if not isLoadingMore then
                                return nil
                            end

                            return React.createElement(
                                ExperienceResultsLoadingSkeleton,
                                {LayoutOrder = 1, index = 1, testIdPrefix = "PreviewsTab"}
                            )
                        end,
                        {isLoadingMore}
                    ),
                    scrollingElementProps = {
                        LayoutOrder = 1,
                        ZIndex = 1,
                        Size = UDim2.fromScale(1, 1),
                        BackgroundTransparency = 1,
                        ScrollBarThickness = 0,
                        CanvasSize = UDim2.new(1, 0, 1, 1),
                        AutomaticCanvasSize = Enum.AutomaticSize.XY,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        [React.Tag] = "fill",
                    },
                },
                {
                    ContentLayout = React.createElement(
                        View,
                        {
                            tag = "composition-layout-detail size-full-0 auto-y",
                            testId = "PreviewsTab.ContentLayout",
                        },
                        {
                            ContentBody = React.createElement(
                                View,
                                {tag = "composition-content-body col size-full-0 auto-y"},
                                if not v2 then
                                    {
                                        List = React.createElement(
                                            List.Root,
                                            {
                                                hasDivider = false,
                                                isContained = {isContained = false, hasMargin = false},
                                                size = InputSize.Large,
                                            },
                                            v3
                                        ),
                                    }
                                else
                                    {
                                        EmptyContent = React.createElement(
                                            View,
                                            {tag = "col size-full"},
                                            {
                                                EmptyState = React.createElement(
                                                    View,
                                                    {tag = "col align-x-center align-y-center fill size-full-0 padding-large", testId = "PreviewsTab.Empty"},
                                                    {Content = React.createElement(
                                                        BuildEmptyState,
                                                        {message = v1.emptyText}
                                                    )}
                                                ),
                                            }
                                        ),
                                    }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end