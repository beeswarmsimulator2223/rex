-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useGroupSidebarSection
-- Decompile time: 11.39 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.SduiCoreSystem)

local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local DataHydration = require(Parent.DataHydration)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local useOnChange = require(Groups.Hooks.useOnChange)
local constants = require(Groups.Common.constants)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig).getGroupSduiPageConfig
local fetchGroupSduiPage = require(Groups.Common.fetchGroupSduiPage)
local groupSidebarActions = require(Groups.Navigation.groupSidebarActions)

local function isFresh(a1) -- Line: 29; upvalues: constants (val); types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = os.clock() - a1 < constants.SIDEBAR_STALE_TIME_SEC
    end

    return v1
end

local function noRefreshes() -- Line: 33
    return 0
end

return function(a1, a2)
    -- Line: 43
    -- upvalues: useGroupsWrapperContext (val), React (val), GroupSidebarContext (val), getGroupSduiPageConfig (val)
    -- upvalues: SduiSharedUtilities (val), SignalsReact (val), fetchGroupSduiPage (val), constants (val)
    -- upvalues: groupSidebarActions (val), noRefreshes (val), useOnChange (val), DataHydration (val)
    -- types: a2: string
    local u3 = useGroupsWrapperContext()
    local u7 = React.useContext(GroupSidebarContext)
    local configKey = a1.configKey
    local useMemo = React.useMemo
    local v1 = {u3.userId, a2}
    local u15 = useMemo(
        function() -- Line: 47; upvalues: getGroupSduiPageConfig (upval), u3 (val), a2 (val)
            return getGroupSduiPageConfig("sidebarSection", u3.userId, a2)
        end,
        v1
    )
    local configKey_2 = if not u15 then "" else u15.configKey
    local v2 = {configKey, a2}
    local u26 = React.useCallback(
        function(a1) -- Line: 52; upvalues: configKey (val), SduiSharedUtilities (upval), a2 (val)
            if not configKey then
                return nil
            end

            local v1 = SduiSharedUtilities.getSduiApiStore()
            v1.getData(configKey).data(a1)

            local v2 = v1.getInputData(configKey, "groupSidebarSection", a1)

            if v2 and v2.group_id == a2 then
                return v1.getRootConfig(configKey, a1, (("%*_groupSidebarSection"):format(configKey)))
            end

            return nil
        end,
        v2
    )
    local v3 = SignalsReact.useSignalState(u26)
    local v4 = {configKey_2}
    local v5 = SignalsReact.useSignalState(
        (React.useCallback(
            function(a1) -- Line: 66; upvalues: SduiSharedUtilities (upval), configKey_2 (val)
                return SduiSharedUtilities.getSduiApiStore().getRootConfig(configKey_2, a1, nil)
            end,
            v4
        ))
    )
    local v6 = {configKey, u26}
    local u48 = React.useCallback(
        function(a1) -- Line: 71; upvalues: configKey (val), u26 (val), SduiSharedUtilities (upval)
            if configKey and u26(a1) ~= nil then
                return SduiSharedUtilities.getSduiApiStore().getDataUpdatedTimestamp(configKey, a1, (("%*_groupSidebarSection"):format(configKey)))
            end

            return nil
        end,
        v6
    )
    local v7 = {u48, configKey_2}
    v6 = SignalsReact.useSignalState(
        (React.useCallback(
            function(a1) -- Line: 78; upvalues: u48 (val), SduiSharedUtilities (upval), configKey_2 (val)
                local v1 = u48(a1)
                local v2 = SduiSharedUtilities.getSduiApiStore().getDataUpdatedTimestamp(configKey_2, a1, nil)
                local v3 = false

                if v1 ~= nil then
                    v3 = true

                    if v2 ~= nil then
                        v3 = v2 < v1
                    end
                end

                return v3
            end,
            v7
        ))
    )
    local u63 = React.useRef(0)
    local v8 = {configKey_2}
    local v9 = SignalsReact.useSignalState(
        (React.useCallback(
            function(a1) -- Line: 86; upvalues: SduiSharedUtilities (upval), configKey_2 (val)
                return SduiSharedUtilities.getSduiApiStore().getData(configKey_2).status(a1)
            end,
            v8
        ))
    )
    local v10 = {u15, u7}
    local u82 = React.useCallback(
        function(a1)
            -- Line: 94
            -- upvalues: u15 (val), SduiSharedUtilities (upval), u7 (val), fetchGroupSduiPage (upval), constants (upval)
            -- types: a1: boolean
            if u15 then
                local v1 = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(u15.surfaceKey)
                v1.start(if not a1 then "mount" else "refresh")

                local u20 = if not u7 then nil else u7.countForLoad(u15.configKey)
                local v2 = fetchGroupSduiPage(u15, v1, a1, constants.SIDEBAR_STALE_TIME_SEC)

                if not a1 then
                    v2:andThen(
                        v1.logComponentReady,
                        function() -- Line: 103
                        end
                    )
                else
                    v2:finally(v1.logRefreshComplete)
                end

                if u7 then
                    v2:andThen(
                        function() -- Line: 106; upvalues: u7 (upval), u15 (upval), u20 (val)
                            u7.markLoaded(u15.configKey, u20)
                        end,
                        function() -- Line: 108
                        end
                    )
                end
            end
        end,
        v10
    )
    local v11 = {u15, u82, u26, configKey, u7}

    React.useEffect(
        function()
            -- Line: 112
            -- upvalues: u15 (val), u63 (val), u7 (val), SduiSharedUtilities (upval), configKey (val), u26 (val)
            -- upvalues: constants (upval), u82 (val)
            if not u15 then
                return
            end

            u63.current = os.clock()
            local v1 = false

            if u7 ~= nil then
                v1 = u7.missedRefresh(u15.configKey)
            end

            local v2 = SduiSharedUtilities.getSduiApiStore()
            local v3 = if not configKey then
                nil
            else
                v2.getDataUpdatedTimestamp(configKey, false, (("%*_groupSidebarSection"):format(configKey)))

            if not v1 and u26(false) ~= nil then
                local v4 = false

                if v3 ~= nil then
                    v4 = os.clock() - v3 < constants.SIDEBAR_STALE_TIME_SEC
                end

                if v4 then
                    if u7 then
                        u7.markLoaded(u15.configKey, u7.sectionRefreshCount(false))
                    end

                    return
                end
            end

            u82(v1)
        end,
        v11
    )

    v11 = {u15, configKey}
    React.useEffect(
        function() -- Line: 134; upvalues: u15 (val), configKey (val), groupSidebarActions (upval)
            if u15 and configKey then
                return groupSidebarActions.link(u15.configKey, configKey)
            end

            return function() -- Line: 138
            end
        end,
        v11
    )

    local u106 = SignalsReact.useSignalState(if not u7 then noRefreshes else u7.sectionRefreshCount)
    useOnChange(
        u106,
        function() -- Line: 144; upvalues: u48 (val), u63 (val), u82 (val), u7 (val), u15 (val), u106 (val)
            local v1 = u48(false)
            local v2 = false

            if v1 ~= nil then
                v2 = u63.current < v1
            end

            u63.current = os.clock()

            if not v2 then
                u82(true)
                return
            end

            if u7 and u15 then
                u7.markLoaded(u15.configKey, u106)
            end
        end
    )

    local v12 = {u82}
    v10 = React.useCallback(
        function() -- Line: 155; upvalues: u82 (val)
            u82(true)
        end,
        v12
    )
    local root = if not v6 then v5 or v3 else not v3 and v5 or v3
    v12 = React.useRef(nil)

    if root then
        v12.current = {groupId = a2, root = root}
    elseif v9 ~= DataHydration.DataHydrationTypes.DataStatus.Ready
        and v12.current
        and v12.current.groupId == a2 then
        root = v12.current.root
    end

    return {root = root, status = v9, retry = v10}
end