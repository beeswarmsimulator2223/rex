-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.releaseAnyFocus
-- Decompile time: 1.30 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")

return function() -- Line: 4; upvalues: UserInputService (val), GuiService (val)
    local FocusedTextBox = UserInputService:GetFocusedTextBox()

    if FocusedTextBox then
        FocusedTextBox:ReleaseFocus()
    end

    if GuiService.SelectedObject ~= nil then
        GuiService.SelectedObject = nil
    end
end