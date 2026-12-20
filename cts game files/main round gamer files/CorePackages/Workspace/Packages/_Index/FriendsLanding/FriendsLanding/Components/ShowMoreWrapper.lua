-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.ShowMoreWrapper
-- Decompile time: 9.32 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local llama = dependencies.llama
local Roact = dependencies.Roact
local memoize = dependencies.memoize
local Dictionary = llama.Dictionary
local FriendsLandingPage = require(FriendsLanding.Components.FriendsLandingPage)
local limitFriends = require(script.helpers.limitFriends)
local updateFriendsWithWidth = require(script.helpers.updateFriendsWithWidth)
local loadFriendGroup = require(script.helpers.loadFriendGroup)
local friendsPerRow = require(script.helpers.friendsPerRow)
local friendsPerLoadGroup = require(script.helpers.friendsPerLoadGroup)
local ShowMoreButton = require(FriendsLanding.Components.ShowMoreButton)
local ButtonClickEvents = require(FriendsLanding.FriendsLandingAnalytics.ButtonClickEvents)
local filterStates = require(FriendsLanding.Friends.filterStates)
local ShowMoreSectionTypeEnum = require(FriendsLanding.Enums.ShowMoreSectionTypeEnum)
local React = dependencies.React
local GridMetrics = dependencies.UIBlox.App.Grid.GridMetrics
local useDesignTokens = require(Parent.Style).useDesignTokens
local useUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local UiMode = require(Parent.RobloxAppEnums).UiMode
local u79 = Roact.PureComponent:extend("ShowMoreWrapper")
u79.defaultProps = {
    itemSize = 175,
    visibleRows = 6,
    spacingIfEmpty = 48,
    listComponent = FriendsLandingPage,
    friends = {},
    filter = filterStates.All,
    sectionType = ShowMoreSectionTypeEnum.Friends,
}

function u79.init(a1)
    -- Line: 49
    -- upvalues: Dictionary (val), filterStates (val), updateFriendsWithWidth (val), friendsPerLoadGroup (val)
    -- upvalues: ButtonClickEvents (val), friendsPerRow (val), loadFriendGroup (val), memoize (val), limitFriends (val)
    -- upvalues: Roact (val), ShowMoreButton (val)
    a1.state = {
        width = 100,
        filterFriendCounts = Dictionary.map(
            filterStates,
            function() -- Line: 52; upvalues: a1 (val)
                return a1.props.visibleRows
            end
        ),
    }

    function a1.updateWidth(a1_2) -- Line: 58; upvalues: a1 (val), updateFriendsWithWidth (upval)
        a1:setState((updateFriendsWithWidth(a1_2.AbsoluteSize.X)))

        if a1.props.onWidthUpdated then
            a1.props.onWidthUpdated(a1_2.AbsoluteSize.X)
        end
    end

    function a1.reset() -- Line: 66; upvalues: a1 (val), Dictionary (upval), friendsPerLoadGroup (upval)
        a1:setState(function(a1_2, a2)
            -- Line: 67
            -- upvalues: Dictionary (upval), a1 (upval), friendsPerLoadGroup (upval)
            local v1 = {}
            local join = Dictionary.join
            local filterFriendCounts = a1.state.filterFriendCounts
            local v2 = {}
            v2[a1.props.filter] = (friendsPerLoadGroup(a1_2, a2))
            v1.filterFriendCounts = join(filterFriendCounts, v2)

            return v1
        end)
    end

    function a1.showMore()
        -- Line: 77
        -- upvalues: a1 (val), ButtonClickEvents (upval), friendsPerRow (upval), Dictionary (upval)
        -- upvalues: loadFriendGroup (upval)
        if a1.props.analytics then
            a1.props.analytics:buttonClick(
                ButtonClickEvents.LoadMoreUsers,
                {sectionType = a1.props.sectionType}
            )
        end

        if a1.props.fireOnShowMore then
            a1.props.fireOnShowMore(a1.props.sectionType)
        end

        if a1.props.handleShowMore then
            a1.props.handleShowMore(
                friendsPerRow(
                    Dictionary.join(
                        {width = a1.state.width},
                        a1.props
                    )
                )
            )
            return
        end

        a1:setState(function(a1, a2) -- Line: 95; upvalues: Dictionary (upval), loadFriendGroup (upval)
            return Dictionary.join(
                loadFriendGroup(a1, a2),
                {selectedItemIndex = a1.filterFriendCounts[a2.filter] + 1}
            )
        end)
    end

    a1.limitFriends = memoize(limitFriends)
    a1.renderShowMore = memoize(function(a1_2, a2, a3)
        -- Line: 108
        -- upvalues: Roact (upval), ShowMoreButton (upval), a1 (val)
        return function(a1_3)
            -- Line: 109
            -- upvalues: a3 (val), a2 (val), a1_2 (val), Roact (upval), ShowMoreButton (upval), a1 (upval)
            local v1 = a3 and a3(a2)

            if not (a2 < a1_2) and not v1 then
                return Roact.createElement(
                    "Frame",
                    {
                        Name = "showMoreSpacing",
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(0, a1.props.spacingIfEmpty),
                        LayoutOrder = a1_3,
                    }
                )
            end

            return Roact.createElement(
                ShowMoreButton,
                {
                    layoutOrder = a1_3,
                    onSizeChange = a1.updateWidth,
                    onActivated = a1.showMore,
                }
            )
        end
    end)

    function a1.checkAndResetIfNeeded(a1_2) -- Line: 130; upvalues: a1 (val)
        if #a1.props.friends ~= #a1_2.friends
            or a1_2.visibleRows ~= a1.props.visibleRows then
            a1.reset()
        end
    end
end

function u79.didUpdate(a1, a2) -- Line: 137
    a1.checkAndResetIfNeeded(a2)
end

function u79.render(a1) -- Line: 141; upvalues: Roact (val), Dictionary (val)
    local v1 = a1.state.filterFriendCounts[a1.props.filter]
    return Roact.createElement(
        a1.props.listComponent,
        Dictionary.join(
            a1.props,
            {
                friends = a1.limitFriends(v1, a1.props.friends),
                showMore = a1.showMore,
                totalFilteredFriends = #a1.props.friends,
                renderShowMore = a1.renderShowMore(#a1.props.friends, v1, a1.props.overrideRenderShowMore),
                resetShowMore = a1.reset,
                totalInactiveFriends = a1.props.totalInactiveFriends,
                selectedItemIndex = a1.state.selectedItemIndex,
            }
        )
    )
end

return function(a1)
    -- Line: 159
    -- upvalues: useDesignTokens (val), useUiModeInfo (val), UiMode (val), React (val), GridMetrics (val), u79 (val)
    -- upvalues: llama (val)
    local u34
    local v1 = useDesignTokens()
    local u9 = useUiModeInfo().uiMode == UiMode.TenFoot
    local GridViewItemMetrics = v1.LuaApps.FriendsLanding.FriendsLandingPage.GridViewItemMetrics
    local GridHorizontalSpacing = v1.LuaApps.FriendsLanding.FriendsLandingPage.GridHorizontalSpacing
    local GridVerticalSpacing = v1.LuaApps.FriendsLanding.FriendsLandingPage.GridVerticalSpacing
    local v2 = {u9, GridViewItemMetrics}
    local u30 = React.useMemo(
        function() -- Line: 168; upvalues: u9 (val), GridMetrics (upval), GridViewItemMetrics (val)
            if u9 then
                return GridMetrics.makeCustomMetricsGetter(GridViewItemMetrics)
            end

            return nil
        end,
        v2
    )
    u34, v2 = React.useState(100)

    return React.createElement(
        u79,
        llama.Dictionary.join(
            {
                onWidthUpdated = if not u9 then nil else v2,
                itemSize = React.useMemo(
                    function() -- Line: 177; upvalues: u9 (val), u30 (val), GridHorizontalSpacing (val), u34 (val)
                        if u9 and u30 and GridHorizontalSpacing then
                            return u30(u34, GridHorizontalSpacing).itemWidth
                        end

                        return nil
                    end,
                    {u9, u30, u34, GridHorizontalSpacing}
                ),
                getItemMetrics = u30,
                gridHorizontalSpacing = GridHorizontalSpacing,
                gridVerticalSpacing = GridVerticalSpacing,
            },
            a1
        )
    )
end