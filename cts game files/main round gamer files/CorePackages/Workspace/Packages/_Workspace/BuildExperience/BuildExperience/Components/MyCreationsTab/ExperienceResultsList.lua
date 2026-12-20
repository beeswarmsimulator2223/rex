-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsTab.ExperienceResultsList
-- Decompile time: 18.20 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)
require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)

local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceMyCreationsLongPressMenu = require(BuildExperience.Flags.FFlagBuildExperienceMyCreationsLongPressMenu)
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildExperienceUnreadDotPolish = require(BuildExperience.Flags.FFlagBuildExperienceUnreadDotPolish)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local AttentionDotSlot = if not FFlagBuildExperienceUnreadDotPolish then
    nil
else
    require(BuildExperience.Components.AttentionDotSlot.AttentionDotSlot)
local descriptionWithGroupIcon = require(BuildExperience.utils.descriptionWithGroupIcon)
local ExperienceResultsLoadingSkeleton = require(script.Parent.ExperienceResultsLoadingSkeleton)
local ExperienceRowActionsMenu = require(script.Parent.ExperienceRowActionsMenu)

require(script.Parent.useMyCreationsResults)

local u74 = CreatorAgentChat.FFlagBuildExperienceGameListLiveHeader and FFlagBuildExperienceStepList
local Badge = Foundation.Badge
local List = Foundation.List
local StatusIndicator = Foundation.StatusIndicator
local View = Foundation.View
local useMeasurableRef = Foundation.Hooks.useMeasurableRef
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeSize = Foundation.Enums.BadgeSize
local BadgeVariant = Foundation.Enums.BadgeVariant
local InputSize = Foundation.Enums.InputSize
local LineClamp = Foundation.Enums.LineClamp
local ListItemInputType = Foundation.Enums.ListItemInputType
local StatusIndicatorShape = Foundation.Enums.StatusIndicatorShape
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

local function useRowActionsMenu() -- Line: 89; upvalues: useMeasurableRef (val), React (val)
    local u3 = useMeasurableRef(Vector2.zero, Vector2.zero)
    local v1, u8 = React.useState(nil)
    local v2, u13 = React.useState(false)
    local v3 = {u3}

    return {
        rowActions = v1,
        anchor = u3.current,
        isOpen = v2,
        open = React.useCallback(
            function(a1, a2, a3)
                -- Line: 94
                -- upvalues: u3 (val), u8 (val), u13 (val)
                -- types: a2: userdata, a3: boolean
                u3.current:SetPosition(a2)
                u8({target = a1, isAtPointer = a3})
                u13(true)
            end,
            v3
        ),
        close = React.useCallback(
            function() -- Line: 102; upvalues: u13 (val)
                u13(false)
            end,
            {}
        ),
    }
end

local u107 = React.memo(function(a1)
    -- Line: 114
    -- upvalues: React (val), FFlagBuildExperienceUnreadService (val)
    -- upvalues: FFlagBuildExperienceMyCreationsLongPressMenu (val), View (val)
    -- upvalues: FFlagBuildExperienceUnreadDotPolish (val), AttentionDotSlot (val), StatusIndicator (val)
    -- upvalues: StatusIndicatorVariant (val), StatusIndicatorShape (val), Badge (val), BadgeShape (val)
    -- upvalues: BadgeSize (val), BadgeVariant (val), List (val), descriptionWithGroupIcon (val), u74 (val)
    -- upvalues: LineClamp (val), ListItemInputType (val)
    local v1
    local useMemo = React.useMemo
    local v2 = {a1.gameIcon}
    local v3 = useMemo(
        function() -- Line: 115; upvalues: a1 (val)
            return {iconName = a1.gameIcon}
        end,
        v2
    )
    local useCallback = React.useCallback
    local v4 = {
        a1.creatorName,
        a1.experienceName,
        a1.gameIcon,
        a1.hasUnseenAttention or false,
        a1.onOpenChat,
        a1.onRowOpened or false,
        a1.placeId,
        a1.sessionId,
        a1.universeId,
    }
    local v5 = useCallback(
        function() -- Line: 123; upvalues: a1 (val), FFlagBuildExperienceUnreadService (upval)
            a1.onOpenChat({
                universeId = a1.universeId,
                placeId = a1.placeId,
                sessionId = a1.sessionId,
                experienceName = a1.experienceName,
                creatorName = a1.creatorName,
                gameIcon = a1.gameIcon,
            })

            if FFlagBuildExperienceUnreadService and a1.hasUnseenAttention == true then
                a1.onRowOpened(a1.universeId)
            end
        end,
        v4
    )
    local onLongPress = a1.onLongPress
    v4 = nil

    if FFlagBuildExperienceMyCreationsLongPressMenu then
        local useCallback_2 = React.useCallback
        v1 = {
            onLongPress,
            a1.creatorName,
            a1.experienceName,
            a1.gameIcon,
            a1.placeId,
            a1.sessionId,
            a1.universeId,
        }
        v4 = useCallback_2(
            function(a1_2, a2)
                -- Line: 152
                -- upvalues: onLongPress (val), a1 (val)
                -- types: a1_2: userdata, a2: userdata
                if onLongPress == nil then
                    return
                end

                local v1 = {
                    universeId = a1.universeId,
                    placeId = a1.placeId,
                    sessionId = a1.sessionId,
                    experienceName = a1.experienceName,
                    creatorName = a1.creatorName,
                    gameIcon = a1.gameIcon,
                }

                if a2.UserInputType == Enum.UserInputType.MouseButton2 then
                    onLongPress(v1, Vector2.new(a2.Position.X, a2.Position.Y), true)
                    return
                end

                onLongPress(v1, a1_2.AbsolutePosition + Vector2.new(a1_2.AbsoluteSize.X, 0), false)
            end,
            v1
        )
    end

    local u43 = FFlagBuildExperienceUnreadService

    if u43 then
        u43 = a1.hasUnseenAttention == true
    end

    local useMemo_2 = React.useMemo
    local v6 = {a1.testIdPrefix, a1.universeId, a1.visibilityLabel, u43}
    local v7 = useMemo_2(
        function()
            -- Line: 184
            -- upvalues: a1 (val), u43 (val), React (upval), View (upval), FFlagBuildExperienceUnreadService (upval)
            -- upvalues: FFlagBuildExperienceUnreadDotPolish (upval), AttentionDotSlot (upval), StatusIndicator (upval)
            -- upvalues: StatusIndicatorVariant (upval), StatusIndicatorShape (upval), Badge (upval), BadgeShape (upval)
            -- upvalues: BadgeSize (upval), BadgeVariant (upval)
            local v1

            if a1.visibilityLabel == nil and not u43 then
                return nil
            end

            local createElement = React.createElement
            local v2 = View
            local v3 = {
                AttentionDot = if not u43 then
                    nil
                else
                    if not FFlagBuildExperienceUnreadDotPolish then
                        React.createElement(
                            StatusIndicator,
                            {
                                LayoutOrder = 2,
                                variant = StatusIndicatorVariant.Emphasis,
                                shape = StatusIndicatorShape.Circle,
                                testId = ("%*.AttentionDot.%*"):format(a1.testIdPrefix, a1.universeId),
                            }
                        )
                    else
                        React.createElement(
                            AttentionDotSlot,
                            {
                                LayoutOrder = 2,
                                testId = ("%*.AttentionDot.%*"):format(a1.testIdPrefix, a1.universeId),
                            }
                        ),
            }

            if a1.visibilityLabel == nil then
                v1 = nil
            else
                local createElement_4 = React.createElement
                local v4 = {
                    LayoutOrder = if not FFlagBuildExperienceUnreadService then nil else 1,
                    text = a1.visibilityLabel,
                    shape = BadgeShape.Box,
                    size = BadgeSize.Small,
                    variant = BadgeVariant.Neutral,
                    testId = ("%*.VisibilityBadge.%*"):format(a1.testIdPrefix, a1.universeId),
                }
                v1 = createElement_4(Badge, v4)
            end

            v3.VisibilityBadge = v1

            return createElement(
                v2,
                {
                    tag = if not FFlagBuildExperienceUnreadService then
                        "row align-y-center auto-xy"
                    else
                        {["row align-y-center auto-xy"] = true, ["gap-large"] = u43},
                },
                v3
            )
        end,
        v6
    )
    v1 = false

    if v4 ~= nil then
        v1 = onLongPress ~= nil
    end

    return React.createElement(
        List.Item,
        {
            LayoutOrder = a1.LayoutOrder,
            leading = v3,
            title = a1.experienceName,
            description = descriptionWithGroupIcon(a1.description, a1.isGroupGame, a1.creatorName),
            lineClamp = if not u74 then nil else {description = LineClamp.OneLine},
            testId = ("%*.ExperienceRow.%*"):format(a1.testIdPrefix, a1.universeId),
            onActivated = v5,
            onSecondaryActivated = if not v1 then nil else v4,
            input = if not v1 then nil else ListItemInputType.None,
            trailing = v7,
        }
    )
end)

local function rowHasPublishAttention(a1, a2) -- Line: 242; types: a1: table, a2: table?
    if a2 == nil then
        return false
    end

    for i, j in a1 do
        if j.universeId == a2.target.universeId then
            return j.hasPublishAttention == true
        end
    end

    return false
end

return React.memo(function(a1)
    -- Line: 254
    -- upvalues: FFlagBuildExperienceMyCreationsLongPressMenu (val), useRowActionsMenu (val), React (val), u107 (val)
    -- upvalues: ExperienceResultsLoadingSkeleton (val), List (val), ExperienceRowActionsMenu (val)
    -- upvalues: FFlagBuildExperienceSuggestedContentRating (val), InputSize (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local v5 = a1.testIdPrefix or "MyCreationsTab"
    local v6 = a1.firstResultLayoutOrder or 1
    local v7 = table.clone(
        a1.leadingItems or {}
    )
    local onOpenConfigurationPage = a1.onOpenConfigurationPage
    local v8 = nil

    if FFlagBuildExperienceMyCreationsLongPressMenu then
        local v9 = useRowActionsMenu()

        if onOpenConfigurationPage ~= nil then
            v8 = v9
        end
    end

    local rowActions = if v8 == nil then nil else v8.rowActions

    if not a1.hasDisplayedResult then
        if a1.listStatus == "NotReady" then
            for i = 1, 2 do
                v2 = ("Loading%*"):format(i)
                v7[v2] = (React.createElement(
                    ExperienceResultsLoadingSkeleton,
                    {LayoutOrder = i + v6 - 1, index = i, testIdPrefix = v5}
                ))
            end
        elseif a1.hasPendingSummary then
            for j = 1, 2 do
                v2 = ("Loading%*"):format(j)
                v7[v2] = (React.createElement(
                    ExperienceResultsLoadingSkeleton,
                    {LayoutOrder = j + v6 - 1, index = j, testIdPrefix = v5}
                ))
            end
        elseif a1.listStatus == "Failed" then
            v7.Error = React.createElement(
                List.Item,
                {LayoutOrder = v6, title = a1.loadError}
            )
        end

        v1 = a1
    elseif a1.hasDisplayedItems then
        local v10
        v3 = nil
        v4 = nil
        v1 = a1

        for m, i5 in a1.items, v3, v4 do
            v10 = "U" .. i5.universeId
            v7[v10] = (React.createElement(
                u107,
                {
                    LayoutOrder = m + v6 - 1,
                    sessionId = i5.sessionId,
                    universeId = i5.universeId,
                    placeId = i5.placeId,
                    experienceName = i5.experienceName,
                    creatorName = i5.creatorName,
                    description = i5.description,
                    visibilityLabel = i5.visibilityLabel,
                    gameIcon = i5.gameIcon,
                    isGroupGame = i5.isGroupGame,
                    hasUnseenAttention = i5.hasUnseenAttention,
                    onOpenChat = v1.onOpenChat,
                    onRowOpened = v1.onRowOpened,
                    onLongPress = if v8 == nil then nil else v8.open,
                    testIdPrefix = v5,
                }
            ))
        end
    else
        if a1.listStatus == "NotReady" then
            for k = 1, 2 do
                v2 = ("Loading%*"):format(k)
                v7[v2] = (React.createElement(
                    ExperienceResultsLoadingSkeleton,
                    {LayoutOrder = k + v6 - 1, index = k, testIdPrefix = v5}
                ))
            end
        elseif a1.hasPendingSummary then
            for n = 1, 2 do
                v2 = ("Loading%*"):format(n)
                v7[v2] = (React.createElement(
                    ExperienceResultsLoadingSkeleton,
                    {LayoutOrder = n + v6 - 1, index = n, testIdPrefix = v5}
                ))
            end
        elseif a1.listStatus == "Failed" then
            v7.Error = React.createElement(
                List.Item,
                {LayoutOrder = v6, title = a1.loadError}
            )
        end

        v1 = a1
    end

    if v1.failedLoadMore then
        v7.LoadMoreError = React.createElement(
            List.Item,
            {
                LayoutOrder = #v1.items + v6,
                title = v1.loadError,
                testId = ("%*.LoadMoreError"):format(v5),
                onActivated = v1.retryLoadMore,
            }
        )
    end

    if v8 ~= nil then
        local createElement_5 = React.createElement
        v3 = ExperienceRowActionsMenu
        v4 = {target = if rowActions == nil then nil else rowActions.target}
        v4.anchor = if rowActions == nil then nil else v8.anchor
        v4.isAtPointer = if rowActions == nil then nil else rowActions.isAtPointer

        if not FFlagBuildExperienceSuggestedContentRating then
            v2 = nil
        else
            local items_2 = v1.items

            if rowActions ~= nil then
                for i6, i7 in items_2 do
                    if i7.universeId == rowActions.target.universeId then
                        v4.hasPublishAttention = i7.hasPublishAttention == true
                        v4.isOpen = v8.isOpen
                        v4.onClose = v8.close
                        v4.onOpenConfigurationPage = onOpenConfigurationPage
                        v7.RowActionsMenu = createElement_5(v3, v4)

                        return React.createElement(
                            List.Root,
                            {
                                hasDivider = false,
                                isContained = {isContained = false, hasMargin = false},
                                size = InputSize.Large,
                            },
                            v7
                        )
                    end
                end
            end

            v2 = false
        end

        v4.hasPublishAttention = v2
        v4.isOpen = v8.isOpen
        v4.onClose = v8.close
        v4.onOpenConfigurationPage = onOpenConfigurationPage
        v7.RowActionsMenu = createElement_5(v3, v4)
    end

    return React.createElement(
        List.Root,
        {
            hasDivider = false,
            isContained = {isContained = false, hasMargin = false},
            size = InputSize.Large,
        },
        v7
    )
end)