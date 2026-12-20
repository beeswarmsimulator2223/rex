-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useDefaultAppEventHandlers
-- Decompile time: 8.27 ms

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
local useRegistryEntry = (require(FocusNavigationUtils.FocusNavigableSurfaceRegistry)).useRegistryEntry

local function getScrollableAncestor(a1) -- Line: 22; types: a1: userdata?
    if a1 == nil then
        return nil
    end

    if a1:IsA("ScrollingFrame") then
        return a1
    end

    return a1:FindFirstAncestorWhichIsA("ScrollingFrame")
end

local function scrollTo(a1, a2) -- Line: 33; types: a1: userdata?, a2: number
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

function useDefaultAppEventHandlers()
    -- Line: 52
    -- upvalues: useNavigation (val), useRegistryEntry (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: useFocusRegistryEntry (val), useDescendantHasFocus (val), useSelector (val), ReactFocusNavigation (val)
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), canGoBack (val)
    -- upvalues: FFlagFixDoubleBackNav (val)
    local u1 = useNavigation()
    local u5 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.SearchBar)
    local u9 = useFocusRegistryEntry(FocusNavigableSurfaceIdentifierEnum.SearchBar)
    local u13 = useFocusRegistryEntry(FocusNavigableSurfaceIdentifierEnum.NavBar)
    local u20 = useDescendantHasFocus((useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.NavBar)))
    local u23 = useSelector(function(a1) -- Line: 59
        return a1.TabBarVisible
    end)
    local v1 = ReactFocusNavigation.useFocusedGuiObject()
    local u36 = if v1 ~= nil then
        if not v1:IsA("ScrollingFrame") then v1:FindFirstAncestorWhichIsA("ScrollingFrame") else v1
    else
        nil
    local u39 = u36 ~= nil

    return (React.useMemo(
        function()
            -- Line: 67
            -- upvalues: u20 (val), FocusNavigationEventNameEnum (upval), InputHandlers (upval), canGoBack (upval)
            -- upvalues: u1 (val), u23 (val), u13 (val), FFlagFixDoubleBackNav (upval), u9 (val), u5 (val), u39 (val)
            -- upvalues: u36 (val)
            local v1 = {}

            if not u20 then
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1)
                        -- Line: 72
                        -- upvalues: canGoBack (upval), u1 (upval), u23 (upval), u13 (upval)
                        -- upvalues: FFlagFixDoubleBackNav (upval)
                        if canGoBack(u1) then
                            u1.goBack(false)

                            if FFlagFixDoubleBackNav then
                                a1.cancelled = true
                            end

                            return
                        end

                        if not u23 then
                            return
                        end

                        u13()

                        if FFlagFixDoubleBackNav then
                            a1.cancelled = true
                        end
                    end),
                }
            end

            if u9 and u5 ~= nil then
                v1[FocusNavigationEventNameEnum.Search] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 89; upvalues: u9 (upval), u5 (upval)
                        u9()

                        if u5 ~= nil then
                            local TextBox = if not u5:IsA("TextBox") then
                                u5:FindFirstChildWhichIsA("TextBox", true)
                            else
                                u5

                            if TextBox then
                                TextBox:CaptureFocus()
                            end
                        end
                    end),
                }
            end

            if u39 then
                v1[FocusNavigationEventNameEnum.ScrollDown] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 106; upvalues: u36 (upval)
                        local v1 = u36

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
                    handler = InputHandlers.onRelease(function(a1) -- Line: 111; upvalues: u36 (upval)
                        local v1 = u36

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
        {u1, u5, u9, u13, u20, u23, u39}
    ))
end

return useDefaultAppEventHandlers