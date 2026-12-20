-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.SplitL3SessionHelper
-- Decompile time: 13.77 ms

local SplitPane = script:FindFirstAncestor("SplitPane")
local Parent = SplitPane.Parent
local AppSplitView = require(Parent.AppSplitView)
local NavigationRodux = require(Parent.NavigationRodux)
local SessionType = (require(Parent.RobloxAppSessionization)).SessionType
local Signals = require(Parent.Signals)
local SessionType_2 = require(SplitPane.SessionType)
local SplitL3Store = require(SplitPane.Stores.SplitL3Store)
local SplitPaneStore = require(SplitPane.Stores.SplitPaneStore)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SplitPaneSlot = AppSplitView.Enums.SplitPaneSlot
local TempRnSwitchNavigatorName = NavigationRodux.Constants.TempRnSwitchNavigatorName

local function routeHasSupportAboveContent(a1, a2) -- Line: 19; upvalues: SplitPaneSlot (val); types: a2: table?
    local v1

    if a2 == nil then
        return false
    end

    local v2 = false
    local v3, v4 = a1, a2

    for i = #a1, 1, -1 do
        v1 = v4[v3[i].name]

        if v1 == SplitPaneSlot.Support then
            v2 = true
        elseif v2 and v1 == SplitPaneSlot.Content then
            return true
        end
    end

    return false
end

local u40 = nil

local function getLevel2RouteAndExclusions(a1, a2)
    -- Line: 64
    -- upvalues: routeHasSupportAboveContent (val), u40 (ref), SplitPaneSlot (val)
    -- types: a2: table
    local v1

    if not routeHasSupportAboveContent(a1, a2) then
        u40 = nil
        return a1, nil
    end

    local v2 = {}
    local v3 = {}
    local v4 = false
    local v5 = u40 == nil
    local v6 = u40 or {}
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        v1 = a2[j.name]

        if v1 == SplitPaneSlot.Support then
            v4 = true
            v3[j.name] = true

            if not v5 and v6[j.name] == nil then
                v5 = true
            end
        elseif v1 == SplitPaneSlot.Content then
            table.insert(v2, j)
        elseif v4 then
            v3[j.name] = true

            if not v5 and v6[j.name] == nil then
                v5 = true
            end
        else
            table.insert(v2, j)
        end
    end

    if not v5 then
        for k in v6 do
            if v3[k] == nil then
                v5 = true
                break
            end
        end
    end

    if v5 then
        u40 = v3
    end

    return v2, u40
end

local function isAppPageName(a1) -- Line: 110; upvalues: AppPage (val); types: a1: string?
    if a1 == nil then
        return false
    end

    return AppPage[a1] ~= nil
end

local function resolveL3Page(a1, a2) -- Line: 117; upvalues: SplitPaneSlot (val), AppPage (val); types: a2: table
    local name, v1, v2
    local v3 = nil
    local v4, v5 = a1, a2

    for i = #a1, 1, -1 do
        v1 = v4[i]
        v2 = v5[v1.name]

        if v2 ~= SplitPaneSlot.Content then
            if v2 == SplitPaneSlot.Support then
                if v3 ~= nil then
                    return v3, v1
                end

                return v1, v1
            end

            if v3 == nil then
                name = v1.name

                if not (if name ~= nil then AppPage[name] ~= nil else false) then
                    v3 = v1
                end
            end
        end
    end

    return nil, nil
end

local function getSplitSubPaneTagFromRoute(a1, a2)
    -- Line: 138
    -- upvalues: resolveL3Page (val), SessionType_2 (val)
    -- types: a2: table
    local v1 = resolveL3Page(a1, a2)

    if v1 == nil then
        return nil
    end

    return SessionType_2.Tag.SplitSubPane[v1.name] or v1.name
end

local function getSplitSubPaneDetailFromRoute(a1, a2) -- Line: 146; upvalues: resolveL3Page (val); types: a2: table
    local v1, v2 = resolveL3Page(a1, a2)

    if v1 == nil then
        return nil
    end

    if v1.detail ~= nil then
        return v1.detail
    end

    if v2 ~= nil then
        return v2.detail
    end

    return nil
end

local function getIsSplitL3Enabled(a1) -- Line: 160; upvalues: SplitPaneStore (val)
    return SplitPaneStore.getStore().getIsBreakpointEnabled(a1)
end

local function resolveEligibilityMap(a1, a2) -- Line: 164; types: a2: function?
    local v1, v2
    local v3 = {}
    local v4, v5 = a1, a2

    for i = #a1, 1, -1 do
        v1 = v4[i]

        if v5 ~= nil then
            v2 = v5(v1.name)

            if v2 ~= nil then
                v3[v1.name] = v2
            end
        end
    end

    return v3
end

return {
    createGetL2Exclusions = function(a1)
        -- Line: 178
        -- upvalues: TempRnSwitchNavigatorName (val), SplitPaneStore (val), resolveEligibilityMap (val)
        -- upvalues: getLevel2RouteAndExclusions (val)
        local u2 = if a1 ~= nil then
            function(a1_2) -- Line: 39; upvalues: a1 (val), TempRnSwitchNavigatorName (upval); types: a1_2: string
                local u1 = {state = {routeName = a1_2}}
                local success, err = pcall(function() -- Line: 41; upvalues: a1 (upval), u1 (val)
                    return a1.getScreenOptions(
                        u1,
                        {}
                    )
                end)

                if success and err ~= nil and err.splitPaneEligibility ~= nil then
                    return err.splitPaneEligibility
                end

                local u15 = if not a1.childRouters then
                    nil
                else
                    a1.childRouters[TempRnSwitchNavigatorName]

                if u15 ~= nil then
                    local success_2, err_2 = pcall(function() -- Line: 51; upvalues: u15 (val), u1 (val)
                        return u15.getScreenOptions(
                            u1,
                            {}
                        )
                    end)
                    local v1 = err_2

                    if success_2 and v1 ~= nil and v1.splitPaneEligibility ~= nil then
                        return v1.splitPaneEligibility
                    end
                end

                return nil
            end
        else
            nil
        return function(a1, a2)
            -- Line: 180
            -- upvalues: SplitPaneStore (upval), resolveEligibilityMap (upval), u2 (val)
            -- upvalues: getLevel2RouteAndExclusions (upval)
            if SplitPaneStore.getStore().getIsBreakpointEnabled(a1) and a2 ~= nil then
                local v1
                local v2 = resolveEligibilityMap(a2, u2)
                _, v1 = getLevel2RouteAndExclusions(a2, v2)

                return v1
            end

            return nil
        end
    end,
    createResolveEligibility = function(a1) -- Line: 35; upvalues: TempRnSwitchNavigatorName (val)
        if a1 == nil then
            return nil
        end

        return function(a1_2)
            -- Line: 39
            -- upvalues: a1 (val), TempRnSwitchNavigatorName (upval)
            -- types: a1_2: string
            local u1 = {state = {routeName = a1_2}}
            local success, err = pcall(function() -- Line: 41; upvalues: a1 (upval), u1 (val)
                return a1.getScreenOptions(
                    u1,
                    {}
                )
            end)

            if success and err ~= nil and err.splitPaneEligibility ~= nil then
                return err.splitPaneEligibility
            end

            local u15 = if not a1.childRouters then
                nil
            else
                a1.childRouters[TempRnSwitchNavigatorName]

            if u15 ~= nil then
                local success_2, err_2 = pcall(function() -- Line: 51; upvalues: u15 (val), u1 (val)
                    return u15.getScreenOptions(
                        u1,
                        {}
                    )
                end)
                local v1 = err_2

                if success_2 and v1 ~= nil and v1.splitPaneEligibility ~= nil then
                    return v1.splitPaneEligibility
                end
            end

            return nil
        end
    end,
    subscribeToRouteSignal = function(a1, a2)
        -- Line: 191
        -- upvalues: SplitL3Store (val), resolveEligibilityMap (val), routeHasSupportAboveContent (val)
        -- upvalues: resolveL3Page (val), SessionType_2 (val), getIsSplitL3Enabled (val), Signals (val)
        -- upvalues: SplitPaneStore (val)
        -- types: a1: function, a2: function?
        local u2 = nil
        local u5 = SplitL3Store.getStore()

        local function handleRouteChange(a1, a2_2)
            -- Line: 197
            -- upvalues: a2 (val), u5 (val), resolveEligibilityMap (upval), routeHasSupportAboveContent (upval)
            -- upvalues: resolveL3Page (upval), SessionType_2 (upval)
            -- types: a2_2: boolean
            if a2_2 and a2 ~= nil then
                local detail, name, v1
                local v2 = resolveEligibilityMap(a1, a2)
                local v3 = routeHasSupportAboveContent(a1, v2)
                local setPendingSplitSubPaneTag = u5.setPendingSplitSubPaneTag

                if not v3 then
                    name = nil
                else
                    v1 = resolveL3Page(a1, v2)
                    name = if v1 ~= nil then
                        SessionType_2.Tag.SplitSubPane[v1.name] or v1.name
                    else
                        nil
                end

                setPendingSplitSubPaneTag(name)

                local setPendingSplitSubPaneDetail = u5.setPendingSplitSubPaneDetail

                if not v3 then
                    detail = nil
                else
                    local v4
                    v1, v4 = resolveL3Page(a1, v2)
                    detail = if v1 ~= nil then
                        if v1.detail == nil then
                            if v4 == nil then nil else v4.detail
                        else
                            v1.detail
                    else
                        nil
                end

                setPendingSplitSubPaneDetail(detail)

                return
            end

            u5.setPendingSplitSubPaneTag(nil)
            u5.setPendingSplitSubPaneDetail(nil)
        end

        local u9 = a1(function(a1)
            -- Line: 208
            -- upvalues: u2 (ref), handleRouteChange (val), getIsSplitL3Enabled (upval)
            u2 = a1
            handleRouteChange(a1, getIsSplitL3Enabled(false))
        end)
        local u13 = Signals.createEffect(function(a1)
            -- Line: 212
            -- upvalues: SplitPaneStore (upval), u2 (ref), handleRouteChange (val)
            local v1 = SplitPaneStore.getStore().getIsBreakpointEnabled(a1)

            if u2 ~= nil then
                handleRouteChange(u2, v1)
            end
        end)

        return function() -- Line: 218; upvalues: u9 (val), u13 (val)
            if u9 ~= nil and u9.disconnect ~= nil then
                u9:disconnect()
            end

            u13()
        end
    end,
    onSessionsUpdated = function() -- Line: 226; upvalues: SplitPaneStore (val), SplitL3Store (val)
        if not SplitPaneStore.getStore().getIsBreakpointEnabled(false) then
            return
        end

        local v1 = SplitL3Store.getStore()
        v1.setSplitL2SessionVersion(v1.getSplitL2SessionVersion(false) + 1)
    end,
    applySplitSubPaneSession = function(a1, a2, ...)
        -- Line: 234
        -- upvalues: SplitPaneStore (val), SplitL3Store (val), SessionType (val), SessionType_2 (val)
        -- types: a2: string?
        local v1
        local u19 = 0 < (select("#", ...))
        local u11 = if not u19 then nil else ...

        if SplitPaneStore.getStore().getIsBreakpointEnabled(false) then
            v1 = a2
        else
            v1 = nil
            u19 = true
            u11 = nil
        end

        local u23 = SplitL3Store.getStore()
        local v2 = u23.getSplitL3AppliedDetail(false)
        local Level2b = SessionType.StructuralIdentifier.Level2b
        local SplitSubPane = SessionType_2.StructuralIdentifier.SplitSubPane
        local v3 = a1:SessionExists(SplitSubPane)
        local SessionTag = if not v3 then nil else a1:GetSessionTag(SplitSubPane)

        local function writeAppliedDetail() -- Line: 249; upvalues: u19 (ref), u23 (val), u11 (ref)
            if u19 then
                u23.setSplitL3AppliedDetail(u11)
                return
            end

            u23.setSplitL3AppliedDetail(nil)
        end

        if v1 == nil then
            if v3 then
                a1:RemoveSession(SplitSubPane)
            end

            u23.setSplitL3AppliedDetail(nil)

            return
        end

        if not a1:SessionExists(Level2b) then
            return
        end

        local v4 = u19 and v2 ~= u11

        if not a1:SessionExists(SplitSubPane) then
            a1:SetSession(Level2b, SplitSubPane, v1)

            if not u19 then
                u23.setSplitL3AppliedDetail(nil)
            else
                u23.setSplitL3AppliedDetail(u11)
            end
        elseif SessionTag ~= v1 or v4 then
            a1:ReplaceSession(SplitSubPane, v1)

            if not u19 then
                u23.setSplitL3AppliedDetail(nil)
            else
                u23.setSplitL3AppliedDetail(u11)
            end
        end
    end,
}