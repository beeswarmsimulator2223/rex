-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionHeaderMenu
-- Decompile time: 5.98 ms

local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("CollectionViews").Parent
local React = require(Parent.React)
local AppBlox = require(Parent.AppBlox)

require(Parent.Foundation)

local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local FFlagLuaAppCollectionHeaderMenuFocusFix = (require(Parent.SharedFlags)).FFlagLuaAppCollectionHeaderMenuFocusFix
local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local u43 = {
    [Enum.KeyCode.ButtonB] = NavigateBack,
    [Enum.KeyCode.Escape] = NavigateBack,
}

local function useMenuKey() -- Line: 29; upvalues: React (val), HttpService (val)
    return (React.useState(function() -- Line: 30; upvalues: HttpService (upval)
        return (("collection-header-menu-%*"):format((HttpService:GenerateGUID(false))))
    end))
end

local function useMenuFocusNavigation(a1)
    -- Line: 37
    -- upvalues: FFlagLuaAppCollectionHeaderMenuFocusFix (val), React (val), Responsive (val), AppBlox (val)
    -- upvalues: ReactFocusNavigation (val), u43 (val), NavigateBack (val), InputHandlers (val), GuiService (val)
    -- types: a1: string
    local v1
    local u10 = nil
    local u11 = nil
    local u15 = nil

    if not FFlagLuaAppCollectionHeaderMenuFocusFix then
        local v2
        v2, v1 = React.useState(nil)
        u10 = v2
        u11 = v1
        u15 = Responsive.useLastInput()
    end

    local v3 = {a1}
    local u22 = React.useCallback(
        function() -- Line: 46; upvalues: AppBlox (upval), a1 (val)
            AppBlox.getOverflowMenuSignalStore().closeMenu(a1)
        end,
        v3
    )
    local v4 = {u22}

    React.useEffect(
        function() -- Line: 50; upvalues: u22 (val)
            return u22
        end,
        v4
    )

    v1 = ReactFocusNavigation.useEventMap(u43)
    local v5 = {u22}
    local u43_2 = ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function()
                -- Line: 55
                -- upvalues: NavigateBack (upval), InputHandlers (upval)
                -- upvalues: FFlagLuaAppCollectionHeaderMenuFocusFix (upval), u22 (val)
                local v1 = {}
                local v2 = NavigateBack
                v1[v2] = {
                    handler = InputHandlers.onRelease(
                        if not FFlagLuaAppCollectionHeaderMenuFocusFix then
                            u22
                        else
                            function(a1) -- Line: 59; upvalues: u22 (upval)
                                a1:cancel()
                                u22()
                            end
                    ),
                }

                return v1
            end,
            v5
        ),
        v1
    )

    if not FFlagLuaAppCollectionHeaderMenuFocusFix then
        local v6 = {u10, u15}
        React.useEffect(
            function() -- Line: 70; upvalues: u10 (ref), u15 (ref), Responsive (upval), GuiService (upval)
                if u10 and u15 == Responsive.Input.Directional then
                    GuiService:Select(u10)
                end
            end,
            v6
        )

        v6 = {u10, u22}
        React.useEffect(
            function() -- Line: 76; upvalues: u10 (ref), GuiService (upval), u22 (val)
                if not u10 then
                    return nil
                end

                local u2 = false

                local function onSelectionChanged()
                    -- Line: 81
                    -- upvalues: GuiService (upval), u10 (upval), u2 (ref), u22 (upval)
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u10) then
                        u2 = true
                        return
                    end

                    if u2 then
                        u22()
                    end
                end

                local SelectedCoreObject = GuiService.SelectedCoreObject

                if not SelectedCoreObject then
                    if u2 then
                        u22()
                    end
                elseif SelectedCoreObject:IsDescendantOf(u10) then
                    u2 = true
                elseif u2 then
                    u22()
                end

                local u24 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(onSelectionChanged)

                return function() -- Line: 91; upvalues: u24 (val)
                    u24:Disconnect()
                end
            end,
            v6
        )
    end

    return (React.useCallback(
        function(a1)
            -- Line: 97
            -- upvalues: u43_2 (val), FFlagLuaAppCollectionHeaderMenuFocusFix (upval), u11 (ref)
            -- types: a1: userdata?
            if type(u43_2) == "function" then
                u43_2(a1)
            end

            if not FFlagLuaAppCollectionHeaderMenuFocusFix then
                u11(a1)
            end
        end,
        {u43_2}
    ))
end

return React.memo(function(a1)
    -- Line: 107
    -- upvalues: React (val), HttpService (val), useMenuFocusNavigation (val), AppBlox (val)
    -- types: a1: table
    local v1 = React.useState(function() -- Line: 30; upvalues: HttpService (upval)
        return (("collection-header-menu-%*"):format((HttpService:GenerateGUID(false))))
    end)
    return React.createElement(
        AppBlox.OverflowMenu,
        {
            hasOverflowButton = true,
            shouldShowAnchor = true,
            buttonTag = "auto-xy",
            anchorPoint = a1.anchorPoint,
            menuKey = v1,
            menuItems = a1.menuItems,
            setFocusRef = useMenuFocusNavigation(v1),
        }
    )
end)