-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Hooks.useSurveyFocusRefs
-- Decompile time: 7.28 ms

local Parent = script:FindFirstAncestor("OnPlatformSurveys").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local u23 = game:DefineFastFlag("InlineSurveyFocusRoot", false)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local useFocusedGuiObject = ReactFocusNavigation.useFocusedGuiObject
local u29 = {}
u29[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u29[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
u29[Enum.KeyCode.PageUp] = FocusNavigationEventNameEnum.ScrollUp
u29[Enum.KeyCode.LeftBracket] = FocusNavigationEventNameEnum.ScrollUp
u29[Enum.KeyCode.PageDown] = FocusNavigationEventNameEnum.ScrollDown
u29[Enum.KeyCode.RightBracket] = FocusNavigationEventNameEnum.ScrollDown

local function getScrollableAncestor(a1) -- Line: 38; types: a1: userdata?
    if a1 == nil then
        return nil
    end

    if a1:IsA("ScrollingFrame") then
        return a1
    end

    return a1:FindFirstAncestorWhichIsA("ScrollingFrame")
end

local function scrollTo(a1, a2) -- Line: 48; types: a1: userdata, a2: number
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

local function mergeRefs(a1, a2) -- Line: 61
    return function(a1_2) -- Line: 62; upvalues: a1 (val), a2 (val)
        if type(a1) == "function" then
            a1(a1_2)
        elseif a1 ~= nil then
            a1.current = a1_2
        end

        if type(a2) == "function" then
            a2(a1_2)
            return
        end

        if a2 ~= nil then
            a2.current = a1_2
        end
    end
end

return function(a1, a2)
    -- Line: 77
    -- upvalues: useDefaultFocusBehavior (val), u23 (val), useFocusedGuiObject (val), React (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val), u29 (val)
    -- upvalues: useAppFocusRoot (val)
    -- types: a2: function
    local u44
    local u3 = useDefaultFocusBehavior()

    if not u23 then
        local v1 = {isAutoFocusRoot = true, surfaceIdentifier = a1}
        local v2 = {}
        v2[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(a2)}
        v1.customEventHandlers = v2
        u44 = useAppFocusRoot(v1)
    else
        local v3 = useFocusedGuiObject()
        local u17 = if v3 ~= nil then
            if not v3:IsA("ScrollingFrame") then v3:FindFirstAncestorWhichIsA("ScrollingFrame") else v3
        else
            nil
        local v4 = {u17, a2}
        u44 = useFocusRoot({
            isAutoFocusRoot = true,
            surfaceIdentifier = a1,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 85
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), a2 (val), u17 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(a2)}

                    if u17 then
                        v1[FocusNavigationEventNameEnum.ScrollUp] = {
                            handler = InputHandlers.onRelease(function() -- Line: 94; upvalues: u17 (upval)
                                local v1 = u17
                                local v2 = v1.AbsoluteCanvasSize.Y - v1.AbsoluteWindowSize.Y

                                if v1.CanvasPosition.Y <= 350 then
                                    v1.CanvasPosition = Vector2.new(0, 0)
                                    return
                                end

                                v1.CanvasPosition = v1.CanvasPosition + Vector2.new(0, -300)
                            end),
                        }
                        v1[FocusNavigationEventNameEnum.ScrollDown] = {
                            handler = InputHandlers.onRelease(function() -- Line: 99; upvalues: u17 (upval)
                                local v1 = u17
                                local v2 = v1.AbsoluteCanvasSize.Y - v1.AbsoluteWindowSize.Y
                                local Y = v1.CanvasPosition.Y

                                if v2 - 350 <= Y then
                                    v1.CanvasPosition = Vector2.new(0, v2)
                                    return
                                end

                                v1.CanvasPosition = v1.CanvasPosition + Vector2.new(0, 300)
                            end),
                        }
                    end

                    return v1
                end,
                v4
            ),
            eventMap = u29,
        })
    end

    return (React.useMemo(
        function() -- Line: 126; upvalues: u44 (ref), u3 (val)
            local u0 = u44
            local u1 = u3

            return function(a1) -- Line: 62; upvalues: u0 (val), u1 (val)
                if type(u0) == "function" then
                    u0(a1)
                elseif u0 ~= nil then
                    u0.current = a1
                end

                if type(u1) == "function" then
                    u1(a1)
                    return
                end

                if u1 ~= nil then
                    u1.current = a1
                end
            end
        end,
        {u44, u3}
    ))
end