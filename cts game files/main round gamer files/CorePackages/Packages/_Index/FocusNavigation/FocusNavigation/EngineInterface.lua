-- Script path: game:GetService("CorePackages").Packages._Index.FocusNavigation.FocusNavigation.EngineInterface
-- Decompile time: 3.00 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Parent_2 = script.Parent.Parent
local mockableWarn = require(Parent_2.FocusNavigationUtils).mockableWarn

require(script.Parent.types)

local success_2, err_2 = pcall(function() -- Line: 13; upvalues: GuiService (val)
    return GuiService:GetPropertyChangedSignal("SelectedCoreObject")
end)
local success, err = pcall(function() -- Line: 17
    return game:GetService("CoreGui")
end)
local v1 = {
    Connect = function() -- Line: 23
        error("Could not access SelectedCoreObject signal; you may not have the correct permissions")
    end,
}

return {
    CoreGui = {
        getSelection = function() -- Line: 30; upvalues: GuiService (val)
            return GuiService.SelectedCoreObject
        end,
        setSelection = function(a1) -- Line: 33; upvalues: success (val), err (val), mockableWarn (val), GuiService (val)
            if _G.__DEV__ and success and a1 ~= nil and not a1:IsDescendantOf(err) then
                mockableWarn(string.format("Attempting to focus non-CoreGui descendant '%s' from a CoreGui FocusNavigationService instance. Consider creating this FocusNavigationService with `FocusNavigation.EnginInterface.PlayerGui` instead", a1:GetFullName()))
            end

            if a1 and not a1.Selectable then
                GuiService:Select(a1)
                return
            end

            GuiService.SelectedCoreObject = a1
        end,
        SelectionChanged = if not success_2 then v1 else err_2,
        InputBegan = UserInputService.InputBegan,
        InputChanged = UserInputService.InputChanged,
        InputEnded = UserInputService.InputEnded,
        LastInputTypeChanged = UserInputService.LastInputTypeChanged,
    },
    PlayerGui = {
        getSelection = function() -- Line: 60; upvalues: GuiService (val)
            return GuiService.SelectedObject
        end,
        setSelection = function(a1) -- Line: 63; upvalues: success (val), err (val), mockableWarn (val), GuiService (val)
            if _G.__DEV__ and success and a1 ~= nil and a1:IsDescendantOf(err) then
                mockableWarn(string.format("Attempting to focus CoreGui descendant '%s' from a non-CoreGui FocusNavigationService instance.Consider creating this FocusNavigationService with `FocusNavigation.EnginInterface.CoreGui` instead", a1:GetFullName()))
            end

            if a1 and not a1.Selectable then
                GuiService:Select(a1)
                return
            end

            GuiService.SelectedObject = a1
        end,
        SelectionChanged = GuiService:GetPropertyChangedSignal("SelectedObject"),
        InputBegan = UserInputService.InputBegan,
        InputChanged = UserInputService.InputChanged,
        InputEnded = UserInputService.InputEnded,
        LastInputTypeChanged = UserInputService.LastInputTypeChanged,
    },
}