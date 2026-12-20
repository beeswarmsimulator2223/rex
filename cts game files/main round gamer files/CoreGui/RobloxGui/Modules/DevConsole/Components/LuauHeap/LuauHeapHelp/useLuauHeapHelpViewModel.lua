-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapHelp.useLuauHeapHelpViewModel
-- Decompile time: 7.66 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local Packages = CorePackages.Packages
local React = require(Packages.React)
local Foundation = require(Packages.Foundation)
local ReactFocusNavigation = require(Packages.ReactFocusNavigation)
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local InputHandlers = require(Packages.InputHandlers)

require(script.Parent.LuauHeapHelpView)

local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local u35 = {
    [Enum.KeyCode.Escape] = NavigateBack,
    [Enum.KeyCode.ButtonB] = NavigateBack,
}

return function(a1)
    -- Line: 26
    -- upvalues: React (val), Foundation (val), FocusNavigationUtils (val), ReactFocusNavigation (val)
    -- upvalues: NavigateBack (val), InputHandlers (val), u35 (val), ContextActionService (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local u9 = React.useRef(nil)
    local v1 = Foundation.Hooks.useTokens()
    local u16 = FocusNavigationUtils.useLastInputMode()
    local u19 = ReactFocusNavigation.useFocusGuiObject()
    local u24 = React.useCallback(
        function() -- Line: 33; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )
    local u28 = React.useRef(false)
    local v2 = {u4, u16, u19}

    React.useEffect(
        function() -- Line: 38; upvalues: u28 (val), u4 (val), u16 (val), u9 (val), u19 (val)
            if u28.current and not u4 and u16 == "Focus" and u9.current then
                u19(u9.current)
            end

            u28.current = u4
        end,
        v2
    )

    local v3 = React.useCallback(
        function() -- Line: 45; upvalues: u5 (val)
            u5(function(a1) -- Line: 46
                return not a1
            end)
        end,
        {}
    )
    local v4 = {u24}
    local u59, v5 = ReactFocusNavigation.useDefaultFocusBehavior(
        (FocusNavigationUtils.useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
            isFocusable = u4,
            eventMap = u35,
            eventHandlers = React.useMemo(
                function() -- Line: 51; upvalues: NavigateBack (upval), InputHandlers (upval), u24 (val)
                    local v1 = {}
                    local v2 = NavigateBack
                    v1[v2] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 54; upvalues: u24 (upval)
                            u24()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v4
            ),
        }))
    )
    local u64, u65 = React.useState(nil)
    local v6 = {u59}
    local v7 = React.useCallback(
        function(a1) -- Line: 73; upvalues: u59 (val), u65 (val); types: a1: userdata?
            if type(u59) == "function" then
                u59(a1)
            end

            u65(a1)
        end,
        v6
    )
    local v8 = {u4, u16, u64, u19}

    React.useEffect(
        function() -- Line: 80; upvalues: u4 (val), u16 (val), u64 (val), u19 (val)
            if u4 and u16 == "Focus" and u64 then
                u19(u64)
            end
        end,
        v8
    )

    v8 = {u4, u24}
    React.useEffect(
        function() -- Line: 86; upvalues: u4 (val), ContextActionService (upval), u24 (val)
            if not u4 then
                return
            end

            local v1 = ContextActionService
            local Value = Enum.ContextActionPriority.High.Value
            local Escape = Enum.KeyCode.Escape
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreActionAtPriority(
                "LuauHeapHelpBack",
                function(a1, a2) -- Line: 92; upvalues: u24 (upval)
                    if a2 == Enum.UserInputState.End then
                        u24()
                    end

                    return Enum.ContextActionResult.Sink
                end,
                false,
                Value,
                Escape,
                ButtonB
            )

            return function() -- Line: 98; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("LuauHeapHelpBack")
            end
        end,
        v8
    )

    local v9 = math.min(v1.Size.Size_2400 * 4, a1.viewportSize.X)
    v6 = math.max(1, v9 - v1.Padding.Medium * 2)
    local BodySmall = v1.Typography.BodySmall
    local v10 = Foundation.Hooks.useTextSize(a1.text, BodySmall, Vector2.new(v6, (1 / 0)))
    local FontSize = if not v10 then
        BodySmall.FontSize
    else
        math.ceil(v10.Y * BodySmall.LineHeight)
    local LabelSmall = v1.Typography.LabelSmall
    local v11 = Foundation.Hooks.useTextSize(a1.title, LabelSmall, Vector2.new(math.max(1, v6 - v1.Size.Size_600 - v1.Gap.Small), (1 / 0)))
    local v12 = math.max(v1.Size.Size_600, if not v11 then LabelSmall.FontSize else math.ceil(v11.Y * LabelSmall.LineHeight))

    return {
        title = a1.title,
        text = a1.text,
        isOpen = u4,
        onToggle = v3,
        onClose = u24,
        anchorRef = u9,
        focusRef = v5,
        scrollRef = v7,
        showClose = u16 ~= "Focus",
        width = v9,
        contentHeight = FontSize,
        textHeight = math.min(FontSize, (math.max(0, a1.viewportSize.Y - v1.Padding.Medium * 2 - v12 - v1.Gap.Small))),
    }
end