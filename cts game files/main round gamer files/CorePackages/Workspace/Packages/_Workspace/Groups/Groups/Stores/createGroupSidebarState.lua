-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Stores.createGroupSidebarState
-- Decompile time: 11.24 ms

local HttpService = game:GetService("HttpService")
local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local Signals = require(Parent.Signals)
local foldSearchText = require(Groups.Common.foldSearchText)

return function(a1, a2, a3, a4)
    -- Line: 28
    -- upvalues: Groups (val), Signals (val), HttpService (val), foldSearchText (val)
    -- types: a1: string?, a2: table?, a3: string?, a4: string?
    local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)

    local function overview(a1) -- Line: 36; types: a1: string?
        if a1 then
            return {section = "overview", groupId = a1}
        end

        return nil
    end

    local u16, u17 = Signals.createSignal(
        if not a1 then nil else {section = "overview", groupId = a1}
    )
    local v1, u23 = Signals.createSignal("")
    local v2, v3 = Signals.createSignal(false)
    local u32, u33 = Signals.createSignal("")
    local u43, u44 = Signals.createSignal(
        if not a2 then {} else table.clone(a2)
    )
    local v4, v5 = Signals.createSignal(Vector2.zero)
    local u53, u54 = Signals.createSignal({})
    local v6, u61 = Signals.createSignal(a3)
    local u62 = {}
    local u63 = nil
    local u68 = HttpService:GenerateGUID(false)
    local u69 = nil
    local u70 = false
    local u71 = {}
    local u72 = false
    local v7, v8 = Signals.createSignal(false)

    local function applyQuery(a1) -- Line: 79; upvalues: u32 (val), u33 (val); types: a1: string
        if a1 ~= u32(false) then
            u33(a1)
        end
    end

    return {
        activeDestination = u16,
        selectedGroupId = function(a1) -- Line: 41; upvalues: u16 (val)
            local v1 = u16(a1)

            if v1 then
                return v1.groupId
            end

            return nil
        end,
        selectGroup = function(a1) -- Line: 88; upvalues: u17 (val); types: a1: string?
            u17(
                if not a1 then nil else {section = "overview", groupId = a1}
            )
        end,
        searchText = v1,
        searchVisible = v2,
        setSearchVisible = v3,
        query = u32,
        expanded = u43,
        hasEntryExpansion = a2 ~= nil,
        scrollPosition = v4,
        setScrollPosition = v5,
        revealTarget = v6,
        reveal = function(a1) -- Line: 102; upvalues: u61 (val); types: a1: string
            u61(a1)
        end,
        clearReveal = function() -- Line: 105; upvalues: u61 (val)
            u61(nil)
        end,
        setSectionFrame = function(a1, a2) -- Line: 109; upvalues: u62 (val); types: a1: string, a2: userdata?
            u62[a1] = a2
        end,
        getSectionFrame = function(a1) -- Line: 112; upvalues: u62 (val); types: a1: string
            return u62[a1]
        end,
        isVisiting = function(a1, a2) -- Line: 115; upvalues: u53 (val); types: a1: string
            return u53(a2)[a1] == true
        end,
        setVisitingGroups = function(a1) -- Line: 118; upvalues: u54 (val); types: a1: table
            local v1 = {}

            for i, j in a1 do
                v1[j] = true
            end

            u54(v1)
        end,
        sectionRefreshCount = sidebarChangeCounts.getRefreshCount,
        refreshSections = sidebarChangeCounts.markRefreshed,
        missedRefresh = sidebarChangeCounts.missedRefresh,
        countForLoad = sidebarChangeCounts.countForLoad,
        markLoaded = sidebarChangeCounts.markLoaded,
        setExpanded = function(a1, a2) -- Line: 136; upvalues: u43 (val), u44 (val); types: a1: string, a2: boolean
            local v1 = table.clone(u43(false))
            v1[a1] = a2

            u44(v1)
        end,
        setSearchText = function(a1)
            -- Line: 141
            -- upvalues: u63 (ref), u61 (val), u23 (val), u32 (val), u33 (val), foldSearchText (upval)
            -- types: a1: string
            if u63 then
                task.cancel(u63)

                u63 = nil
            end

            u61(nil)
            u23(a1)

            if a1 ~= "" then
                u63 = task.delay(
                    0.4,
                    function()
                        -- Line: 148
                        -- upvalues: u63 (upval), foldSearchText (upval), a1 (val), u32 (upval), u33 (upval)
                        u63 = nil
                        local v1 = foldSearchText(a1)

                        if v1 ~= u32(false) then
                            u33(v1)
                        end
                    end
                )
                return
            end

            if u32(false) == "" then
                return
            end

            u33("")
        end,
        pageActive = v7,
        setPageActive = v8,
        sessionId = function() -- Line: 157; upvalues: u68 (ref)
            return u68
        end,
        startSession = function() -- Line: 161; upvalues: u69 (ref), u70 (ref), u68 (ref), HttpService (upval), u72 (ref), a4 (val)
            if u69 ~= nil then
                return nil
            end

            if u70 then
                u68 = HttpService:GenerateGUID(false)
            end

            u70 = true
            u69 = os.clock()
            u72 = false

            return {sessionId = u68, enterFrom = a4}
        end,
        exposePage = function() -- Line: 174; upvalues: u69 (ref), u72 (ref)
            if u69 ~= nil and not u72 then
                u72 = true
                return true
            end

            return false
        end,
        endSession = function() -- Line: 182; upvalues: u69 (ref), u68 (ref)
            local v1 = u69

            if v1 == nil then
                return nil
            end

            u69 = nil

            return {
                sessionId = u68,
                sessionDuration = math.round(((os.clock()) - v1) * 1000),
            }
        end,
        registerRowImpression = function(a1, a2) -- Line: 192; upvalues: u71 (val); types: a1: string, a2: string
            u71[a1] = a2
            return function() -- Line: 194; upvalues: u71 (upval), a1 (val), a2 (val)
                if u71[a1] == a2 then
                    u71[a1] = nil
                end
            end
        end,
        rowImpressionId = function(a1) -- Line: 200; upvalues: u71 (val); types: a1: string
            return u71[a1]
        end,
        dispose = function() -- Line: 70; upvalues: u63 (ref)
            if u63 then
                task.cancel(u63)

                u63 = nil
            end
        end,
    }
end