-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.ReportMenuFocusRoot
-- Decompile time: 1.87 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local React = require(Parent.React)
local restoreSelectionIfStranded = (require(Parent.ChatUIPrimitives)).Hooks.restoreSelectionIfStranded

return function(a1)
    -- Line: 25
    -- upvalues: Parent (val), React (val), restoreSelectionIfStranded (val), GuiService (val)
    -- types: a1: table
    local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
    local useFocusRoot = FocusNavigationUtils.useFocusRoot
    local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
    local u10 = React.useRef(nil)
    local u14 = React.useRef(a1.isOpen)
    local useEffect = React.useEffect
    local v1 = {a1.isOpen}

    useEffect(
        function()
            -- Line: 35
            -- upvalues: u14 (val), a1 (val), restoreSelectionIfStranded (upval), GuiService (upval), u10 (val)
            if u14.current and not a1.isOpen then
                restoreSelectionIfStranded(GuiService, u10.current)
            end

            u14.current = a1.isOpen

            return nil
        end,
        v1
    )

    return a1.render({
        triggerRef = u10,
        containerRef = useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
            isFocusable = a1.isOpen,
        }),
    })
end