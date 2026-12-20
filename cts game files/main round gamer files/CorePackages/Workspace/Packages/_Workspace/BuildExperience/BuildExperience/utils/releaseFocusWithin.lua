-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.releaseFocusWithin
-- Decompile time: 0.58 ms

local UserInputService = game:GetService("UserInputService")
return function(a1, a2) -- Line: 7; upvalues: UserInputService (val); types: a1: userdata?, a2: table?
    local FocusedTextBox = (a2 or UserInputService):GetFocusedTextBox()

    if a1 ~= nil and FocusedTextBox ~= nil and FocusedTextBox:IsDescendantOf(a1) then
        FocusedTextBox:ReleaseFocus()
        return true
    end

    return false
end