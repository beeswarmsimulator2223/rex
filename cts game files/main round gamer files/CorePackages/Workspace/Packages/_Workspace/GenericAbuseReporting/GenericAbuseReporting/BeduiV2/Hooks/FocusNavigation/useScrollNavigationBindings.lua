-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useScrollNavigationBindings
-- Decompile time: 5.04 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local scrollFrameUtils = require(script.Parent.scrollFrameUtils)
local useThumbstickScroll = require(script.Parent.useThumbstickScroll)
local u34 = {}
local u35 = {}
local u36 = {}
u36[Enum.KeyCode.PageUp] = FocusNavigationEventNameEnum.ScrollUp
u36[Enum.KeyCode.LeftBracket] = FocusNavigationEventNameEnum.ScrollUp
u36[Enum.KeyCode.PageDown] = FocusNavigationEventNameEnum.ScrollDown
u36[Enum.KeyCode.RightBracket] = FocusNavigationEventNameEnum.ScrollDown

local function scrollFocusedContainer(a1, a2)
    -- Line: 35
    -- upvalues: scrollFrameUtils (val), GuiService (val)
    -- types: a1: number, a2: userdata?
    if a2 == nil then
        return
    end

    scrollFrameUtils.scrollByIncrement(scrollFrameUtils.resolveScrollTarget(GuiService.SelectedCoreObject, a2), a1)
end

return function(a1)
    -- Line: 47
    -- upvalues: React (val), u36 (val), u34 (val), u35 (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: scrollFrameUtils (val), GuiService (val), ReactFocusNavigation (val), useThumbstickScroll (val)
    -- types: a1: table?
    local u4 = React.useRef(nil)
    local includeDiscreteScroll = if a1 == nil then
        true
    else
        if a1.includeDiscreteScroll ~= nil then a1.includeDiscreteScroll else true
    local v1 = {includeDiscreteScroll}
    local v2 = React.useMemo(
        function() -- Line: 53; upvalues: includeDiscreteScroll (val), u36 (upval), u34 (upval)
            if includeDiscreteScroll then
                return u36
            end

            return u34
        end,
        v1
    )
    local v3 = {includeDiscreteScroll}
    v3 = ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function()
                -- Line: 57
                -- upvalues: includeDiscreteScroll (val), u35 (upval), FocusNavigationEventNameEnum (upval)
                -- upvalues: InputHandlers (upval), scrollFrameUtils (upval), u4 (val), GuiService (upval)
                if not includeDiscreteScroll then
                    return u35
                end

                local v1 = {}
                v1[FocusNavigationEventNameEnum.ScrollDown] = {
                    handler = InputHandlers.onRelease(function(a1)
                        -- Line: 64
                        -- upvalues: scrollFrameUtils (upval), u4 (upval), GuiService (upval)
                        local SCROLL_INCREMENT = scrollFrameUtils.SCROLL_INCREMENT
                        local current = u4.current

                        if current == nil then
                            return
                        end

                        local v1 = scrollFrameUtils.resolveScrollTarget(GuiService.SelectedCoreObject, current)
                        scrollFrameUtils.scrollByIncrement(v1, SCROLL_INCREMENT)
                    end),
                }
                v1[FocusNavigationEventNameEnum.ScrollUp] = {
                    handler = InputHandlers.onRelease(function(a1)
                        -- Line: 69
                        -- upvalues: scrollFrameUtils (upval), u4 (upval), GuiService (upval)
                        local v1 = -scrollFrameUtils.SCROLL_INCREMENT
                        local current = u4.current

                        if current == nil then
                            return
                        end

                        local v2 = scrollFrameUtils.resolveScrollTarget(GuiService.SelectedCoreObject, current)
                        scrollFrameUtils.scrollByIncrement(v2, v1)
                    end),
                }

                return v1
            end,
            v3
        ),
        (ReactFocusNavigation.useEventMap(v2, u4))
    )

    useThumbstickScroll({enabled = true, containerRef = u4})

    return v3
end