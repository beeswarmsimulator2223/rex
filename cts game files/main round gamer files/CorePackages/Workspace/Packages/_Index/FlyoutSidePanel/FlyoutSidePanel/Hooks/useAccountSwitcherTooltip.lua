-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useAccountSwitcherTooltip
-- Decompile time: 5.73 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useDrawerVisible = require(Parent.Drawer).Hooks.useDrawerVisible
local AppStorageJsonCacheUtils = require(Parent.AppCommonLib).Utils.AppStorageJsonCacheUtils
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local u34 = game:DefineFastInt("FlyoutAccountSwitcherTooltipMaxShows", 1)

local function readShowCount(a1, a2, a3) -- Line: 16; types: a2: boolean?, a3: userdata
    local v1 = a1:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", a2)

    if typeof(v1) == "number" then
        return v1
    end

    local success, err = pcall(function() -- Line: 21; upvalues: a3 (val)
        return a3:GetItem("FlyoutSidePanelAccountSwitcherTooltipSeen")
    end)

    if success and err == "" then
        return 0
    end

    return nil
end

local function writeShowCount(a1, a2, a3) -- Line: 30; upvalues: HttpService (val); types: a1: userdata, a3: number
    if pcall(function() -- Line: 31; upvalues: a1 (val), HttpService (upval), a3 (val)
        a1:SetItem("FlyoutSidePanelAccountSwitcherTooltipSeen", (HttpService:JSONEncode(a3)))
        a1:Flush()
    end) then
        a2:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", true)
    end
end

return function(a1, a2, a3, a4)
    -- Line: 40
    -- upvalues: AppStorageService (val), React (val), AppStorageJsonCacheUtils (val), useDrawerVisible (val), u34 (val)
    -- upvalues: HttpService (val)
    -- types: a1: table, a2: boolean, a4: table?
    local u5 = if a3 ~= nil then a3 else AppStorageService
    local v1 = {a3, u5}
    local u14 = React.useMemo(
        function() -- Line: 47; upvalues: a3 (val), AppStorageJsonCacheUtils (upval), u5 (val)
            if a3 == nil then
                return AppStorageJsonCacheUtils.default
            end

            return AppStorageJsonCacheUtils.new(u5)
        end,
        v1
    )
    local u16 = useDrawerVisible()
    local u20, u21 = React.useState(function() -- Line: 54; upvalues: u14 (val), u5 (val)
        local u1 = u5
        local v1 = u14:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", nil)

        if typeof(v1) == "number" then
            return v1
        end

        local success, err = pcall(function() -- Line: 21; upvalues: u1 (val)
            return u1:GetItem("FlyoutSidePanelAccountSwitcherTooltipSeen")
        end)

        if success and err == "" then
            return 0
        end

        return nil
    end)
    local v2, u26 = React.useState(false)
    local v3, u31 = React.useState(false)
    local v4 = {a1, u16, a2}

    React.useEffect(
        function() -- Line: 60; upvalues: u31 (val), a1 (val)
            u31(a1.current ~= nil)
        end,
        v4
    )

    local u49 = a2

    if u49 then
        u49 = u16

        if u49 then
            u49 = v3

            if u49 then
                u49 = not v2

                if u49 then
                    u49 = false

                    if u20 ~= nil then
                        u49 = u20 < u34
                    end
                end
            end
        end
    end

    local v5 = {u49, u20, u5, u14}
    React.useEffect(
        function() -- Line: 71; upvalues: u49 (val), u20 (val), u5 (val), u14 (val), HttpService (upval)
            if u49 and u20 ~= nil then
                local u2 = u5
                local u5_2 = u20 + 1

                if pcall(function() -- Line: 31; upvalues: u2 (val), HttpService (upval), u5_2 (val)
                    u2:SetItem("FlyoutSidePanelAccountSwitcherTooltipSeen", (HttpService:JSONEncode(u5_2)))
                    u2:Flush()
                end) then
                    u14:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", true)
                end
            end
        end,
        v5
    )

    v5 = {u16, u14, u5}
    React.useEffect(
        function() -- Line: 77; upvalues: u16 (val), u26 (val), u21 (val), u14 (val), u5 (val)
            if not u16 then
                local v1
                u26(false)

                local u6 = u5
                local v2 = u14:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", true)

                if typeof(v2) ~= "number" then
                    local success, err = pcall(function() -- Line: 21; upvalues: u6 (val)
                        return u6:GetItem("FlyoutSidePanelAccountSwitcherTooltipSeen")
                    end)
                    v1 = if not success then nil else if err ~= "" then nil else 0
                else
                    v1 = v2
                end

                u21(v1)
            end
        end,
        v5
    )

    local v6 = React.useCallback(
        function() -- Line: 84; upvalues: u26 (val)
            u26(true)
        end,
        {}
    )
    local v7 = {u5, u14}
    v4 = React.useCallback(
        function() -- Line: 88; upvalues: u26 (val), u5 (val), u14 (val), u34 (upval), HttpService (upval)
            u26(true)

            local u3 = u5
            local u5_2 = u34

            if pcall(function() -- Line: 31; upvalues: u3 (val), HttpService (upval), u5_2 (val)
                u3:SetItem("FlyoutSidePanelAccountSwitcherTooltipSeen", (HttpService:JSONEncode(u5_2)))
                u3:Flush()
            end) then
                u14:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", true)
            end
        end,
        v7
    )

    if a4 ~= nil then
        a4.current = v4
    end

    return u49, v4, v6
end