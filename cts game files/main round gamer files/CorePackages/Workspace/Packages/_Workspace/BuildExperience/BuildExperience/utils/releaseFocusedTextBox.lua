-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.releaseFocusedTextBox
-- Decompile time: 0.33 ms

local UserInputService = game:GetService("UserInputService")
return function() -- Line: 3; upvalues: UserInputService (val)
    local FocusedTextBox = UserInputService:GetFocusedTextBox()

    if FocusedTextBox ~= nil then
        FocusedTextBox:ReleaseFocus()
    end
end