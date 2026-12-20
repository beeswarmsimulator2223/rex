-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Hooks.useInterventionFocusRoot
-- Decompile time: 6.06 ms

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local useMemo = (require(Parent.React)).useMemo
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local useFocusedGuiObject = (require(Parent.ReactFocusNavigation)).useFocusedGuiObject
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local u22 = {}
u22[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u22[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
u22[Enum.KeyCode.PageUp] = FocusNavigationEventNameEnum.ScrollUp
u22[Enum.KeyCode.LeftBracket] = FocusNavigationEventNameEnum.ScrollUp
u22[Enum.KeyCode.PageDown] = FocusNavigationEventNameEnum.ScrollDown
u22[Enum.KeyCode.RightBracket] = FocusNavigationEventNameEnum.ScrollDown

local function getScrollableAncestor(a1) -- Line: 31; types: a1: userdata?
    if a1 == nil then
        return nil
    end

    if a1:IsA("ScrollingFrame") then
        return a1
    end

    return a1:FindFirstAncestorWhichIsA("ScrollingFrame")
end

local function scrollTo(a1, a2) -- Line: 44; types: a1: userdata?, a2: number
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

return function(a1)
    -- Line: 73
    -- upvalues: useFocusedGuiObject (val), useMemo (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: useFocusRoot (val), u22 (val)
    -- types: a1: table
    local v1 = useFocusedGuiObject()
    local u12 = if v1 ~= nil then
        if not v1:IsA("ScrollingFrame") then v1:FindFirstAncestorWhichIsA("ScrollingFrame") else v1
    else
        nil

    return useFocusRoot({
        surfaceIdentifier = a1.surfaceIdentifier,
        isAutoFocusRoot = if a1.isAutoFocusRoot ~= nil then a1.isAutoFocusRoot else true,
        eventMap = u22,
        eventHandlers = useMemo(
            function() -- Line: 77; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u12 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onPress(function(a1) -- Line: 80
                        a1:cancel()
                    end),
                }

                if u12 then
                    v1[FocusNavigationEventNameEnum.ScrollDown] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 88; upvalues: u12 (upval)
                            local v1 = u12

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
                        handler = InputHandlers.onRelease(function(a1) -- Line: 93; upvalues: u12 (upval)
                            local v1 = u12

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
            {u12}
        ),
    })
end