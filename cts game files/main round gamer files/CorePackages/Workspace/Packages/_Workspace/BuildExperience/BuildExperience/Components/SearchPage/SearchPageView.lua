-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SearchPage.SearchPageView
-- Decompile time: 6.47 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local React = require(Parent.React)
local SearchBarContainer = require(BuildExperience.Components.SearchBar.SearchBarContainer)
local SearchEmptyState = require(BuildExperience.Components.SearchEmptyState.SearchEmptyState)
local RefreshScrollingFrame = (LuaSocialLibrariesDeps.SocialLibraries.config({})).Components.RefreshScrollingFrame
local HeaderBar = Foundation.HeaderBar
local IconButton = Foundation.IconButton
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 38
    -- upvalues: React (val), SearchEmptyState (val), View (val), IconButton (val), IconName (val), InputSize (val)
    -- upvalues: ButtonVariant (val), SearchBarContainer (val), HeaderBar (val), RefreshScrollingFrame (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "col size-full", testId = "SearchPage"},
        {
            Header = React.createElement(
                HeaderBar.Root,
                {LayoutOrder = 1, testId = "SearchPage.Header"},
                {
                    Content = React.createElement(
                        HeaderBar.Content,
                        nil,
                        {
                            Layout = React.createElement(
                                View,
                                {
                                    tag = "composition-layout-detail size-full",
                                    testId = "SearchPage.SearchBarLayout",
                                },
                                {
                                    ContentBody = React.createElement(
                                        View,
                                        {
                                            tag = "composition-content-body row align-y-center gap-small size-full",
                                            testId = "SearchPage.SearchBarContentBody",
                                        },
                                        {
                                            Back = React.createElement(
                                                IconButton,
                                                {
                                                    LayoutOrder = 1,
                                                    isCircular = true,
                                                    testId = "SearchPage.Back",
                                                    icon = IconName.ChevronLargeLeft,
                                                    onActivated = a1.onBack,
                                                    size = InputSize.Large,
                                                    variant = ButtonVariant.Utility,
                                                }
                                            ),
                                            Search = React.createElement(
                                                View,
                                                {LayoutOrder = 2, tag = "fill auto-y"},
                                                {SearchBar = React.createElement(SearchBarContainer, a1.searchBarProps)}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
            Results = React.createElement(
                RefreshScrollingFrame,
                {
                    usesBuilderIcon = true,
                    createFooter = a1.createFooter,
                    onCanvasPositionChangedCallback = a1.onCanvasPositionChangedCallback,
                    onCanvasSizeChangedCallback = a1.onCanvasSizeChangedCallback,
                    ref = a1.scrollingFrameRef,
                    refresh = a1.refresh,
                    scrollingElementProps = a1.scrollingElementProps,
                },
                {
                    ContentLayout = React.createElement(
                        View,
                        {
                            tag = "composition-layout-detail size-full-0 auto-y",
                            testId = "SearchPage.ContentLayout",
                        },
                        {
                            ContentBody = React.createElement(
                                View,
                                {
                                    tag = "composition-content-body col size-full-0 auto-y",
                                    testId = "SearchPage.ContentBody",
                                },
                                if not a1.showEmptyState then
                                    {
                                        Content = React.createElement(
                                            View,
                                            {
                                                tag = "col size-full-0 auto-y",
                                                testId = "SearchPage.Content",
                                            },
                                            a1.children
                                        ),
                                    }
                                else
                                    {
                                        EmptyState = React.createElement(
                                            SearchEmptyState,
                                            {testId = "SearchPage.EmptyState"}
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