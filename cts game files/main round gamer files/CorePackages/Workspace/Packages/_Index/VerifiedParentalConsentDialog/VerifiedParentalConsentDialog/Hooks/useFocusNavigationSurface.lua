-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VerifiedParentalConsentDialog.VerifiedParentalConsentDialog.Hooks.useFocusNavigationSurface
-- Decompile time: 10.06 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("VerifiedParentalConsentDialog").Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceRegistry = FocusNavigationUtils.FocusNavigableSurfaceRegistry
local useRegisterFocusNavigableSurface = FocusNavigableSurfaceRegistry.useRegisterFocusNavigableSurface
local useDeRegisterFocusNavigableSurface = FocusNavigableSurfaceRegistry.useDeRegisterFocusNavigableSurface
local useLastInputMethod = FocusNavigationUtils.useLastInputMethod
local useAutoFocus = FocusNavigationUtils.useAutoFocus
local useDescendantHasFocus = FocusNavigationUtils.useDescendantHasFocus

return function(a1)
    -- Line: 22
    -- upvalues: React (val), useRegisterFocusNavigableSurface (val), useDeRegisterFocusNavigableSurface (val)
    -- upvalues: useAutoFocus (val), useDescendantHasFocus (val), useLastInputMethod (val), GuiService (val)
    -- types: a1: table
    local u4, v1 = React.useState(nil)
    local u7 = useRegisterFocusNavigableSurface()
    local u9 = useDeRegisterFocusNavigableSurface()
    local u14 = useAutoFocus(
        {u4},
        0.1
    )
    local v2 = useDescendantHasFocus(u4)
    local v3 = useLastInputMethod()
    local v4 = true

    if v3 ~= "Gamepad" then
        v4 = v3 == "Keyboard"
    end

    local useEffect = React.useEffect
    local v5 = {u4, a1.focusNavigableSurfaceIdentifier, a1.selectionGroupName}

    useEffect(
        function() -- Line: 31; upvalues: u4 (val), u7 (val), a1 (val), GuiService (upval), u9 (val)
            if not u4 then
                u9(a1.focusNavigableSurfaceIdentifier, u4)
                GuiService:RemoveSelectionGroup(a1.selectionGroupName)

                GuiService.SelectedCoreObject = nil
            else
                u7(a1.focusNavigableSurfaceIdentifier, u4)

                local v1 = u4
                GuiService:AddSelectionParent(a1.selectionGroupName, v1)
            end

            return function() -- Line: 42; upvalues: u9 (upval), a1 (upval), u4 (upval), GuiService (upval)
                u9(a1.focusNavigableSurfaceIdentifier, u4)
                GuiService:RemoveSelectionGroup(a1.selectionGroupName)

                GuiService.SelectedCoreObject = nil
            end
        end,
        v5
    )

    local u39 = v4

    if u39 then
        u39 = u4

        if u39 then
            u39 = not v2
        end
    end

    local v6 = {u39, u14}
    React.useEffect(
        function() -- Line: 52; upvalues: u39 (val), u14 (val)
            local u4 = nil

            if u39 then
                u4 = u14()
            end

            return function() -- Line: 57; upvalues: u4 (ref)
                if u4 then
                    u4.cancel()
                end
            end
        end,
        v6
    )

    return v1
end