-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ExpressionTray.ExpressionTrayFocusRoot
-- Decompile time: 2.70 ms

local GuiService = game:GetService("GuiService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local restoreSelectionIfStranded = require(ChatUIPrimitives.Hooks.restoreSelectionIfStranded)
local FFlagExpChatMemoizeExpressionTrayFocusRootRender = require(ChatUIPrimitives.Flags.FFlagExpChatMemoizeExpressionTrayFocusRootRender)
local FFlagExpChatExpressionTrayRestoreGatedByInputMode = require(ChatUIPrimitives.Flags.FFlagExpChatExpressionTrayRestoreGatedByInputMode)

return function(a1)
    -- Line: 33
    -- upvalues: Parent (val), React (val), FFlagExpChatExpressionTrayRestoreGatedByInputMode (val)
    -- upvalues: restoreSelectionIfStranded (val), GuiService (val), useDefaultFocusBehavior (val)
    -- upvalues: FFlagExpChatMemoizeExpressionTrayFocusRootRender (val)
    -- types: a1: table
    local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
    local useFocusRoot = FocusNavigationUtils.useFocusRoot
    local useLastInputMode = FocusNavigationUtils.useLastInputMode
    local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
    local u11 = React.useRef(nil)
    local u13 = useLastInputMode()
    local u17 = React.useRef(false)
    local useEffect = React.useEffect
    local v1 = {a1.isOpen, u13}

    useEffect(
        function()
            -- Line: 46
            -- upvalues: u17 (val), a1 (val), FFlagExpChatExpressionTrayRestoreGatedByInputMode (upval), u13 (val)
            -- upvalues: restoreSelectionIfStranded (upval), GuiService (upval), u11 (val)
            if u17.current and not a1.isOpen then
                if not FFlagExpChatExpressionTrayRestoreGatedByInputMode or u13 == "Focus" then
                    restoreSelectionIfStranded(GuiService, u11.current)
                end
            end

            u17.current = a1.isOpen

            return nil
        end,
        v1
    )

    local u32, u33 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
            isFocusable = a1.isOpen,
        }))
    )

    if not FFlagExpChatMemoizeExpressionTrayFocusRootRender then
        return a1.render({entryButtonRef = u11, defaultFocusRef = u32, containerRef = u33})
    end

    local render = a1.render

    return React.useMemo(
        function() -- Line: 68; upvalues: render (val), u11 (val), u32 (val), u33 (val)
            return render({entryButtonRef = u11, defaultFocusRef = u32, containerRef = u33})
        end,
        {render, u32, u33}
    )
end