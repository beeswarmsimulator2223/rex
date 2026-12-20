-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useDefaultFocusNavigationBindings
-- Decompile time: 7.86 ms

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local InputHandlers = require(Parent.InputHandlers)
local useNavigation = require(Parent.Navigation).useNavigation
local FFlagFixDoubleBackNav = require(Parent.SharedFlags).FFlagFixDoubleBackNav
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local canGoBack = (require(Parent.Navigation)).canGoBack
local FocusNavigationEventNameEnum = require(FocusNavigationUtils.FocusNavigationEventNameEnum)
local useFocusRegistryEntry = require(FocusNavigationUtils.FocusNavigableSurfaceRegistry).useFocusRegistryEntry
local FocusNavigableSurfaceIdentifierEnum = require(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum)
local useDescendantHasFocus = require(FocusNavigationUtils.useDescendantHasFocus)
local useRegistryEntry = require(FocusNavigationUtils.FocusNavigableSurfaceRegistry).useRegistryEntry
local FocusNavigationDefaultEventMap = require(FocusNavigationUtils.FocusNavigationDefaultEventMap)

local function getScrollableAncestor(a1) -- Line: 24; types: a1: userdata?
    if a1 == nil then
        return nil
    end

    if a1:IsA("ScrollingFrame") then
        return a1
    end

    return a1:FindFirstAncestorWhichIsA("ScrollingFrame")
end

local function scrollTo(a1, a2) -- Line: 35; types: a1: userdata?, a2: number
    if a1 ~= nil then
        local v1 = a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y

        if a2 > 0 then
            local Y = a1.CanvasPosition.Y

            if v1 - 350 <= Y then
                a1.CanvasPosition = Vector2.new(0, v1)
                return
            end
        end

        if a2 < 0 and a1.CanvasPosition.Y <= 350 then
            a1.CanvasPosition = Vector2.new(0, 0)
            return
        end

        a1.CanvasPosition = a1.CanvasPosition + Vector2.new(0, a2)
    end
end

function useDefaultFocusNavigationBindings(a1)
    -- Line: 54
    -- upvalues: useNavigation (val), useRegistryEntry (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: useFocusRegistryEntry (val), useDescendantHasFocus (val), useSelector (val), ReactFocusNavigation (val)
    -- upvalues: FocusNavigationDefaultEventMap (val), React (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), canGoBack (val), FFlagFixDoubleBackNav (val)
    local u2 = useNavigation()
    local u6 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.SearchBar)
    local u10 = useFocusRegistryEntry(FocusNavigableSurfaceIdentifierEnum.SearchBar)
    local u14 = useFocusRegistryEntry(FocusNavigableSurfaceIdentifierEnum.NavBar)
    local u21 = useDescendantHasFocus((useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.NavBar)))
    local u24 = useSelector(function(a1) -- Line: 61
        return a1.TabBarVisible
    end)
    local v1 = ReactFocusNavigation.useFocusedGuiObject()
    local u37 = if v1 ~= nil then
        if not v1:IsA("ScrollingFrame") then v1:FindFirstAncestorWhichIsA("ScrollingFrame") else v1
    else
        nil
    local u40 = u37 ~= nil

    return (ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function()
                -- Line: 71
                -- upvalues: u21 (val), FocusNavigationEventNameEnum (upval), InputHandlers (upval), canGoBack (upval)
                -- upvalues: u2 (val), u24 (val), u14 (val), FFlagFixDoubleBackNav (upval), u10 (val), u6 (val)
                -- upvalues: u40 (val), u37 (val)
                local v1 = {}

                if not u21 then
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1)
                            -- Line: 75
                            -- upvalues: canGoBack (upval), u2 (upval), u24 (upval), u14 (upval)
                            -- upvalues: FFlagFixDoubleBackNav (upval)
                            if canGoBack(u2) then
                                u2.goBack(false)

                                if FFlagFixDoubleBackNav then
                                    a1.cancelled = true
                                end

                                return
                            end

                            if not u24 then
                                return
                            end

                            u14()

                            if FFlagFixDoubleBackNav then
                                a1.cancelled = true
                            end
                        end),
                    }
                end

                if u10 and u6 ~= nil then
                    v1[FocusNavigationEventNameEnum.Search] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 92; upvalues: u10 (upval), u6 (upval)
                            u10()

                            if u6 ~= nil then
                                local TextBox = if not u6:IsA("TextBox") then
                                    u6:FindFirstChildWhichIsA("TextBox", true)
                                else
                                    u6

                                if TextBox then
                                    TextBox:CaptureFocus()
                                end
                            end
                        end),
                    }
                end

                if u40 then
                    v1[FocusNavigationEventNameEnum.ScrollDown] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 109; upvalues: u37 (upval)
                            local v1 = u37

                            if v1 ~= nil then
                                local v2 = v1.AbsoluteCanvasSize.Y - v1.AbsoluteWindowSize.Y
                                local Y = v1.CanvasPosition.Y

                                if v2 - 350 <= Y then
                                    v1.CanvasPosition = Vector2.new(0, v2)
                                    return
                                end

                                v1.CanvasPosition = v1.CanvasPosition + Vector2.new(0, 300)
                            end
                        end),
                    }
                    v1[FocusNavigationEventNameEnum.ScrollUp] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 114; upvalues: u37 (upval)
                            local v1 = u37

                            if v1 ~= nil then
                                local v2 = v1.AbsoluteCanvasSize.Y - v1.AbsoluteWindowSize.Y

                                if v1.CanvasPosition.Y <= 350 then
                                    v1.CanvasPosition = Vector2.new(0, 0)
                                    return
                                end

                                v1.CanvasPosition = v1.CanvasPosition + Vector2.new(0, -300)
                            end
                        end),
                    }
                end

                return v1
            end,
            {u2, u6, u10, u14, u21, u24, u40}
        ),
        (ReactFocusNavigation.useEventMap(FocusNavigationDefaultEventMap, a1))
    ))
end

return useDefaultFocusNavigationBindings