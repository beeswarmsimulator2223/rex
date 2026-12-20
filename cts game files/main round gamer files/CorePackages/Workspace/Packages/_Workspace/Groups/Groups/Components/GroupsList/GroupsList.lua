-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupsList.GroupsList
-- Decompile time: 9.51 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local Text = Foundation.Text
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local TextKeys = require(Groups.Common.TextKeys)

require(Groups.Common.Types)

local GroupsListToolbar = require(script.Parent.GroupsListToolbar)
local GroupsListSection = require(script.Parent.GroupsListSection)
local GroupsListHeader = require(script.Parent.GroupsListHeader)
local GroupListItemSkeleton = require(script.Parent.GroupListItemSkeleton)
local u52 = table.freeze({})

local function renderSkeletons() -- Line: 33; upvalues: React (val), GroupListItemSkeleton (val)
    local v1
    local v2 = {}

    for i = 1, 3 do
        v1 = ("Skeleton_%*"):format(i)
        v2[v1] = (React.createElement(
            GroupListItemSkeleton,
            {layoutOrder = i}
        ))
    end

    return v2
end

return function(a1)
    -- Line: 43
    -- upvalues: useLocalization (val), TextKeys (val), u52 (val), React (val), View (val), renderSkeletons (val)
    -- upvalues: ScrollView (val), ScrollBarVisibility (val), GroupsListSection (val), GroupsListHeader (val)
    -- upvalues: GroupsListToolbar (val), Text (val)
    -- types: a1: table
    local u13 = useLocalization({
        primaryHeading = TextKeys.HeadingPrimary,
        myGroupsHeading = TextKeys.HeadingMyGroups,
        loadFailure = TextKeys.MessageLoadGroupListError,
        notInGroups = TextKeys.MessageNotInAnyGroups,
        noResults = TextKeys.MessageNoGroupsFound,
    })
    local groupsList = a1.groupsList

    if not groupsList then
        groupsList = u52
    end

    local u19, v1 = React.useState("")
    local u24 = React.useRef(nil)
    local v2 = {groupsList}
    local u31 = React.useMemo(
        function() -- Line: 56; upvalues: groupsList (val)
            for i, v in ipairs(groupsList) do
                if v.isPrimary then
                    return v
                end
            end

            return nil
        end,
        v2
    )
    local v3 = {groupsList, u31}
    local v4 = React.useMemo(
        function() -- Line: 65; upvalues: u31 (val), groupsList (val)
            if not u31 then
                return groupsList
            end

            local v1 = {}

            for i, v in ipairs(groupsList) do
                if v ~= u31 then
                    table.insert(v1, v)
                end
            end

            return v1
        end,
        v3
    )
    local v5 = {u31}
    v2 = React.useMemo(
        function() -- Line: 79; upvalues: u31 (val)
            if u31 then
                return {u31}
            end

            return {}
        end,
        v5
    )
    local v6 = {u19}

    React.useEffect(
        function() -- Line: 86; upvalues: u19 (val), u24 (val)
            if u19 ~= "" and u24.current then
                u24.current.CanvasPosition = Vector2.new(0, 0)
            end
        end,
        v6
    )

    local u52_2 = u19 ~= ""
    local v7 = {groupsList, u19}
    v5 = React.useMemo(
        function() -- Line: 94; upvalues: u52_2 (val), u19 (val), groupsList (val)
            if not u52_2 then
                return nil
            end

            local v1 = string.lower(u19)
            local v2 = {}

            for i, v in ipairs(groupsList) do
                if string.find(string.lower(v.name or ""), v1, 1, true) then
                    v2[v.id] = true
                end
            end

            return v2
        end,
        v7
    )
    local u69 = u52_2

    if u69 then
        u69 = false

        if v5 ~= nil then
            u69 = next(v5) == nil
        end
    end

    local useMemo_5 = React.useMemo
    local v8 = {a1.isLoading, a1.groupsList, a1.loadFailure, u13, groupsList, u69}
    v7 = useMemo_5(
        function() -- Line: 111; upvalues: a1 (val), u13 (val), groupsList (val), u69 (val)
            if not a1.isLoading and a1.groupsList then
                if a1.loadFailure then
                    return u13.loadFailure
                end

                if #groupsList == 0 then
                    return u13.notInGroups
                end

                if u69 then
                    return u13.noResults
                end

                return nil
            end

            return nil
        end,
        v8
    )
    local isLoading = a1.isLoading and #groupsList == 0
    v8 = true

    if not (#v2 > 0) then
        v8 = #v4 > 0
    end

    local v9 = if isLoading then
        React.createElement(
            View,
            {
                tag = "col padding-small gap-small",
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            (renderSkeletons())
        )
    else
        if not v8 then
            nil
        else
            React.createElement(
                ScrollView,
                {
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.new(1, 0, 0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        scrollBarVisibility = ScrollBarVisibility.Auto,
                        VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
                    },
                    scrollingFrameRef = u24,
                    Size = UDim2.new(1, 0, 1, 0),
                },
                {
                    ListWrapper = React.createElement(
                        View,
                        {
                            tag = "col gap-xlarge",
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        },
                        {
                            PrimarySection = React.createElement(
                                GroupsListSection,
                                {
                                    layoutOrder = 1,
                                    slot = "primary",
                                    showRank = true,
                                    showMemberCount = true,
                                    heading = u13.primaryHeading,
                                    groups = v2,
                                    visibleIds = if not u52_2 then nil else v5,
                                }
                            ),
                            OtherGroupsSection = React.createElement(
                                GroupsListSection,
                                {
                                    layoutOrder = 2,
                                    slot = "joined",
                                    showRank = true,
                                    showMemberCount = true,
                                    heading = if not (#v2 > 0) then nil else u13.myGroupsHeading,
                                    groups = v4,
                                    visibleIds = if not u52_2 then nil else v5,
                                }
                            ),
                        }
                    ),
                }
            )
    local createElement_6 = React.createElement
    local v10 = {tag = "col gap-xlarge", LayoutOrder = a1.layoutOrder, Size = UDim2.new(1, 0, 1, 0)}
    local v11 = {
        Header = React.createElement(
            GroupsListHeader,
            {layoutOrder = 1}
        ),
    }
    v11.Toolbar = React.createElement(
        GroupsListToolbar,
        {layoutOrder = 2, canCreateGroup = a1.canCreateGroup, onSearchTextChanged = v1}
    )
    local v12 = v7
        and React.createElement(
            Text,
            {LayoutOrder = 3, tag = "content-muted text-align-x-left text-body-medium", Text = v7}
        )
        or nil
    v11.Disclaimer = v12
    v12 = v9
        and React.createElement(
            View,
            {LayoutOrder = 4, tag = "fill", Size = UDim2.new(1, 0, 1, 0)},
            {ListContent = v9}
        )
        or nil
    v11.List = v12

    return createElement_6(View, v10, v11)
end