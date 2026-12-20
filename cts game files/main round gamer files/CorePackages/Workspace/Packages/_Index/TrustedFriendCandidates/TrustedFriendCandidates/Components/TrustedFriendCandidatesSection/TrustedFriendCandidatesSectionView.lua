-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Components.TrustedFriendCandidatesSection.TrustedFriendCandidatesSectionView
-- Decompile time: 2.44 ms

local Parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UserList = require(Parent.UserList)

require(Parent.AppCommonLib)

local ScreenSizeImpressionsTracker = (require(Parent.Impressions)).ScreenSizeImpressionsTracker
local UserListLayoutAdaptor = UserList.UserListLayoutAdaptor
local LayoutMode = UserList.Enums.LayoutMode

return function(a1)
    -- Line: 36
    -- upvalues: React (val), Foundation (val), UserListLayoutAdaptor (val), LayoutMode (val)
    -- upvalues: ScreenSizeImpressionsTracker (val)
    -- types: a1: table
    if not a1.isVisible then
        return nil
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "col size-full-0 auto-y padding-top-xlarge",
            testId = "TrustedFriendCandidatesSectionView",
            LayoutOrder = a1.layoutOrder,
            ref = a1.containerRef,
            onAbsolutePositionChanged = a1.onLayoutChanged,
            onAbsoluteSizeChanged = a1.onLayoutChanged,
        },
        {
            UserList = React.createElement(
                UserListLayoutAdaptor,
                {
                    isScrollEnabled = false,
                    layoutMode = LayoutMode.Vertical,
                    header = {title = a1.title},
                    entities = a1.entities,
                    hasMore = a1.hasMore,
                    onLoadMore = a1.onLoadMore,
                    renderRow = a1.renderRow,
                    onRowSelectedOverride = a1.onRowSelected,
                }
            ),
            ImpressionsTracker = React.createElement(
                ScreenSizeImpressionsTracker,
                {
                    parentRef = a1.containerRef,
                    pageContext = a1.impressions.pageContext,
                    dataUpdatedTimestamp = a1.impressions.dataUpdatedTimestamp,
                    impressionsTag = a1.impressions.impressionsTag,
                    sendImpressions = a1.impressions.sendImpressions,
                    scrollViewPositionChangedSignal = a1.impressions.scrollViewPositionChangedSignal,
                }
            ),
        }
    )
end