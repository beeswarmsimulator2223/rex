-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupSidebarPage.useGroupSidebarPageViewModel
-- Decompile time: 30.26 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Navigation = require(Parent.Navigation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local Display = require(Parent.Display)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagDataHydrationStaleTime = require(Parent.SharedFlags).FFlagDataHydrationStaleTime
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local constants = require(Groups.Common.constants)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useIsCompactTouch = require(Groups.Hooks.useIsCompactTouch)
local useOnChange = require(Groups.Hooks.useOnChange)
local useGroupSidebarAnalytics = require(Groups.Hooks.useGroupSidebarAnalytics)
local useGroupSidebarPageAnalytics = require(script.Parent.useGroupSidebarPageAnalytics)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local groupSidebarActions = require(Groups.Navigation.groupSidebarActions)
local groupDestinations = require(Groups.Navigation.groupDestinations)
local getGroupTabUrl = require(Groups.Common.getGroupTabUrl)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local getGroupSduiPageConfig_2 = getGroupSduiPageConfig.getGroupSduiPageConfig
local getSidebarEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(Groups.Common.TextKeys)
local getGroupPostsUrl = require(Groups.Common.getGroupPostsUrl)
local GroupsRoutes = require(Groups.Navigation.GroupsRoutes)
local getSidebarWidth = require(script.Parent.getSidebarWidth)

require(Groups.Stores.createGroupSidebarState)

local function requestFor(a1, a2, a3)
    -- Line: 45
    -- upvalues: getGroupSduiPageConfig (val), SduiSharedUtilities (val), getSidebarEntryIdentifier (val)
    -- types: a3: string?
    local v1 = if not getGroupSduiPageConfig.isValidGroupId(a3) then nil else a3
    local groupId = if not a1.groupId then
        v1
    else
        if not a2.isVisiting(a1.groupId, false) then v1 else a1.groupId
    local v2 = (SduiSharedUtilities.getSduiApiStore()).getInputData(a1.configKey, getSidebarEntryIdentifier(a1.configKey, false), false)

    if v2 and groupId then
        local initially_expanded_group_id = v2.initially_expanded_group_id

        if initially_expanded_group_id
            and initially_expanded_group_id ~= groupId
            and not a2.hasEntryExpansion
            and (a2.expanded(false))[("group:%*"):format(initially_expanded_group_id)] == nil then
            a2.setExpanded(("group:%*"):format(initially_expanded_group_id), true)
        end
    end

    if groupId ~= nil and groupId ~= a1.groupId then
        local v3 = table.clone(a1)
        v3.groupId = groupId

        return v3
    end

    return a1
end

local u126 = Signals.createComputed(function(a1) -- Line: 67; upvalues: getSidebarWidth (val), Display (val)
    return getSidebarWidth(Display.GetDisplayStore(a1).getViewportSize(a1).X)
end)
local u129 = Signals.createSignal(0)

require(script.Parent.GroupSidebarPageView)

return function()
    -- Line: 75
    -- upvalues: useGroupsWrapperContext (val), Navigation (val), React (val), GroupSidebarContext (val)
    -- upvalues: useLocalization (val), TextKeys (val), useGroupSidebarAnalytics (val), useIsCompactTouch (val)
    -- upvalues: SignalsReact (val), u126 (val), FFlagEnableGroupOverviewPane (val), getGroupSduiPageConfig_2 (val)
    -- upvalues: SduiSharedUtilities (val), Signals (val), getSidebarEntryIdentifier (val), requestFor (val)
    -- upvalues: sidebarChangeCounts (val), FFlagDataHydrationStaleTime (val), constants (val)
    -- upvalues: useGroupSidebarPageAnalytics (val), FFlagEnableGroupHeader (val), getGroupPostsUrl (val)
    -- upvalues: groupDestinations (val), FFlagEnableGroupSidebarSdui (val), getGroupTabUrl (val), GroupsRoutes (val)
    -- upvalues: ReactUtils (val), groupSidebarActions (val), u129 (val), useOnChange (val)
    -- upvalues: getGroupSduiPageConfig (val)
    local u1 = useGroupsWrapperContext()
    local u4 = Navigation.useNavigation()
    local v1 = Navigation.useRouteName()
    local u11 = React.useContext(GroupSidebarContext)

    assert(u11, "Community sidebar requires its page provider")

    local v2 = useLocalization({title = TextKeys.HeadingGroups, create = TextKeys.ActionCreateGroup})
    local u24 = useGroupSidebarAnalytics()
    local u26 = useIsCompactTouch()
    local v3 = SignalsReact.useSignalState(u126)
    local u32 = FFlagEnableGroupOverviewPane

    if u32 then
        u32 = not u26
    end

    local u35 = if not u32 then "compactTouch" else "expanded"
    local useMemo = React.useMemo
    local v4 = {u1.userId, u1.groupId, u35}
    local u46 = useMemo(
        function() -- Line: 90; upvalues: getGroupSduiPageConfig_2 (upval), u1 (val), u35 (val)
            return getGroupSduiPageConfig_2("sidebar", u1.userId, u1.groupId, u35)
                or getGroupSduiPageConfig_2("sidebar", u1.userId, nil, u35)
        end,
        v4
    )

    assert(u46, "Invalid initial community selection")

    local v5 = {u46}
    local u56 = React.useMemo(
        function() -- Line: 96; upvalues: SduiSharedUtilities (upval), u46 (val)
            local v1 = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(u46.surfaceKey)
            v1.start("mount")

            return v1
        end,
        v5
    )

    SduiSharedUtilities.usePageScopeRef(u46.configKey)

    local u66 = SignalsReact.useSignalState(u11.selectedGroupId)
    local v6 = {u46}
    local u76 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 103
                -- upvalues: Signals (upval), SduiSharedUtilities (upval), u46 (val), getSidebarEntryIdentifier (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 104
                    -- upvalues: SduiSharedUtilities (upval), u46 (upval), getSidebarEntryIdentifier (upval)
                    local v1 = SduiSharedUtilities.getSduiApiStore()
                    v1.getData(u46.configKey).data(a1)

                    return v1.getInputData(u46.configKey, getSidebarEntryIdentifier(u46.configKey, a1), a1)
                end)
            end,
            v6
        ))
    )
    local selected_group_id = u76 and u76.selected_group_id
    local v7 = {u76}
    local u85 = React.useMemo(
        function() -- Line: 113; upvalues: u76 (val)
            local v1 = {}

            for i, j in if not u76 then {} else if not u76.visiting_groups then {} else u76.visiting_groups do
                table.insert(v1, j.group_id)
            end

            return v1
        end,
        v7
    )

    local function isListed(a1) -- Line: 121; upvalues: u85 (val), u76 (val); types: a1: string?
        if a1 == nil then
            return false
        end

        if table.find(u85, a1) then
            return true
        end

        for i, j in if not u76 then {} else u76.groups do
            if j.group_id == a1 then
                return true
            end
        end

        return false
    end

    local v8 = {u11, u85}

    React.useEffect(
        function() -- Line: 135; upvalues: u11 (val), u85 (val)
            u11.setVisitingGroups(u85)
        end,
        v8
    )

    local u98 = React.useRef(nil)
    local useEffect_2 = React.useEffect
    local v9 = {u46, u56, u11, u1.expandedBranch, u1.groupId}

    useEffect_2(
        function()
            -- Line: 146
            -- upvalues: SduiSharedUtilities (upval), u46 (val), getSidebarEntryIdentifier (upval), u11 (val), u1 (val)
            -- upvalues: requestFor (upval), sidebarChangeCounts (upval), u56 (val), FFlagDataHydrationStaleTime (upval)
            -- upvalues: constants (upval), u98 (val)
            local v1 = (SduiSharedUtilities.getSduiApiStore()).getInputData(u46.configKey, getSidebarEntryIdentifier(u46.configKey, false), false)
            local groupId = u11.selectedGroupId(false)
                or (if not u1.expandedBranch then
                    v1 and v1.selected_group_id
                else
                    u1.groupId)
            local v2 = requestFor(u46, u11, groupId)
            local u33 = sidebarChangeCounts.isOutdated(u46.configKey)
            local u34 = false
            local v3 = u33 or not FFlagDataHydrationStaleTime

            ;(sidebarChangeCounts.fetchCounted(v2, u56, v3, if not FFlagDataHydrationStaleTime then nil else constants.SIDEBAR_STALE_TIME_SEC)):finally(function()
                -- Line: 161
                -- upvalues: u34 (ref), u33 (val), u11 (upval)
                u34 = true

                if u33 then
                    u11.refreshSections()
                end
            end)

            u98.current = if not u34 then v1 else nil
        end,
        v9
    )

    local groupId = if not u1.expandedBranch then selected_group_id else u1.groupId
    local v10 = {u76, u66, groupId, u32, u11}

    React.useEffect(
        function()
            -- Line: 174
            -- upvalues: u76 (val), u66 (val), isListed (val), u98 (val), u11 (val), u32 (val), groupId (val)
            if u76 and u66 and not isListed(u66) then
                if u76 == u98.current then
                    return
                end

                u11.selectGroup(nil)

                return
            end

            if u32 and not u66 and isListed(groupId) then
                u11.selectGroup(groupId)
            end
        end,
        v10
    )

    useGroupSidebarPageAnalytics(u76 ~= nil)

    local useCallback = React.useCallback
    v10 = {u1.navigateTo.previousView, u4}
    v8 = useCallback(
        function() -- Line: 188; upvalues: u1 (val), u4 (val)
            if u1.navigateTo.previousView then
                u1.navigateTo.previousView()
                return
            end

            u4.goBack()
        end,
        v10
    )
    local u162 = if not FFlagEnableGroupHeader then nil else React.useRef(false)
    local useCallback_2 = React.useCallback
    local v11 = {}
    local groupDetails = u1.navigateTo.groupDetails
    local webView = u1.navigateTo.webView
    local groupId_2 = if not FFlagEnableGroupHeader then nil else u1.groupId
    v11[1] = u11
    v11[2] = u26
    v11[3] = u4
    v11[4] = groupDetails
    v11[5] = webView
    v11[6] = groupId_2
    v11[7] = u76
    v11[8] = u24
    local u215 = ReactUtils.useEventCallback(
        (useCallback_2(
            function(a1, a2, a3, a4)
                -- Line: 200
                -- upvalues: isListed (val), u24 (val), u1 (val), getGroupPostsUrl (upval), u11 (val)
                -- upvalues: groupDestinations (upval), FFlagEnableGroupSidebarSdui (upval), getGroupTabUrl (upval)
                -- upvalues: FFlagEnableGroupHeader (upval), u162 (val), u26 (val), FFlagEnableGroupOverviewPane (upval)
                -- upvalues: u4 (val), GroupsRoutes (upval)
                -- types: a1: string?, a2: string?, a3: string?, a4: string?
                if a1 and isListed(a1) then
                    if a4 then
                        u24.categoryClicked(a1, a4)
                        u1.navigateTo.webView(getGroupPostsUrl(a1, a4))

                        return
                    end

                    if not a3 then
                        u24.communityClicked(a1)
                    end

                    local v1 = ("group:%*"):format(a1)

                    if not a3 and u11.expanded(false)[v1] ~= true then
                        u11.setExpanded(v1, true)
                    end

                    local v2 = if not a3 then nil else groupDestinations[a3]

                    if v2 then
                        u24.sectionClicked(a1, v2.tabKey)

                        if v2.webTab or not FFlagEnableGroupSidebarSdui then
                            u1.navigateTo.webView(getGroupTabUrl(a1, v2.webTab))
                        end

                        return
                    end

                    if FFlagEnableGroupHeader and a1 ~= u1.groupId then
                        u162.current = true
                    end

                    u11.selectGroup(a1)

                    if u26 and FFlagEnableGroupOverviewPane then
                        u4.navigate(
                            GroupsRoutes.GroupOverviewPane,
                            {groupId = a1, source = a2}
                        )
                        return
                    end

                    if not FFlagEnableGroupOverviewPane then
                        u1.navigateTo.groupDetails(a1)
                    end
                end
            end,
            v11
        ))
    )
    local useEffect_4 = React.useEffect
    local v12 = {u46.configKey, u215}

    useEffect_4(
        function() -- Line: 254; upvalues: groupSidebarActions (upval), u46 (val), u215 (val)
            return groupSidebarActions.register(u46.configKey, u215)
        end,
        v12
    )

    local u230 = ReactUtils.useEventCallback(u24.exploreClicked)
    local v13 = ReactUtils.useEventCallback(function() -- Line: 261; upvalues: u24 (val), u1 (val)
        u24.createClicked()
        u1.navigateTo.createGroup()
    end)
    local useEffect_5 = React.useEffect
    local v14 = {u46.configKey, u230}

    useEffect_5(
        function() -- Line: 265; upvalues: groupSidebarActions (upval), u46 (val), u230 (val)
            return groupSidebarActions.registerExplore(u46.configKey, u230)
        end,
        v14
    )

    local u246 = React.useRef(nil)
    local v15 = {u46, u11}
    local u254 = React.useCallback(
        function()
            -- Line: 283
            -- upvalues: requestFor (upval), u46 (val), u11 (val), sidebarChangeCounts (upval), u246 (val)
            local v1 = requestFor(u46, u11, u11.selectedGroupId(false))
            local v2, u12 = sidebarChangeCounts.fetchRefresh(v1)

            v2:finally(function()
                -- Line: 286
                -- upvalues: u11 (upval), u12 (val), u246 (upval), sidebarChangeCounts (upval), u46 (upval)
                u11.refreshSections()

                if u12 then
                    task.defer(function()
                        -- Line: 289
                        -- upvalues: u246 (upval), sidebarChangeCounts (upval), u46 (upval)
                        local current = u246.current

                        if current and sidebarChangeCounts.isOutdated(u46.configKey) then
                            current()
                        end
                    end)
                end
            end)
        end,
        v15
    )
    local v16 = {u254}

    React.useEffect(
        function() -- Line: 298; upvalues: u246 (val), u254 (val)
            u246.current = u254
            return function() -- Line: 300; upvalues: u246 (upval)
                u246.current = nil
            end
        end,
        v16
    )

    useOnChange(SignalsReact.useSignalState(u1.getReturnCount or u129), u254)
    useOnChange(SignalsReact.useSignalState(sidebarChangeCounts.readMembershipChangeCount), u254)

    local groupId_3 = if not isListed(u66) then selected_group_id else u66

    if FFlagEnableGroupHeader
        and groupId_3 == nil
        and u76
        and getGroupSduiPageConfig.isValidGroupId(u1.groupId)
        and not u1.expandedBranch
        and not u66 then
        groupId_3 = u1.groupId
    end

    local groupOverviewPaneSource = nil

    if FFlagEnableGroupHeader then
        groupOverviewPaneSource = if u162.current then
            "communitySidebar"
        else
            if groupId_3 ~= u1.groupId then
                "communitySidebar"
            else
                if not u1.groupOverviewPaneSource then
                    "communitySidebar"
                else
                    u1.groupOverviewPaneSource
    end

    local v17 = {
        configKey = u46.configKey,
        pageTimer = u56,
        routeName = v1,
        showOverview = u32,
        isCompactTouch = u26,
        sidebarWidth = v3,
        selectedId = groupId_3,
        enterFrom = groupOverviewPaneSource,
        refresh = u254,
        onClose = v8,
        title = v2.title,
        createLabel = v2.create,
    }
    v17.canCreate = if not u76 then
        true
    else
        if u76.can_create_group == nil then true else u76.can_create_group
    v17.onCreate = v13

    return v17
end