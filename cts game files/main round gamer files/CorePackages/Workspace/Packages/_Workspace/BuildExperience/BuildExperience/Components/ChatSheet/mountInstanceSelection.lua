-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.mountInstanceSelection
-- Decompile time: 3.32 ms

local CoreGui = game:GetService("CoreGui")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local UserInputService = game:GetService("UserInputService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local BuildExperienceCompositionStyleSheet = require(BuildExperience.Components.BuildExperienceCompositionStyleSheet)
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local InstanceSelectionShell = require(script.Parent.InstanceSelectionShell)

local function isTouchInput() -- Line: 16; upvalues: UserInputService (val)
    return UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

return function()
    -- Line: 20
    -- upvalues: ExperienceStateCaptureService (val), CoreGui (val), ReactRoblox (val), React (val), Foundation (val)
    -- upvalues: BuildExperienceCompositionStyleSheet (val), InstanceSelectionShell (val), isTouchInput (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), UserInputService (val)
    local ExperienceStateCaptureSelectionMode = Enum.ExperienceStateCaptureSelectionMode

    if ExperienceStateCaptureSelectionMode ~= nil then
        ExperienceStateCaptureService.SelectionMode = ExperienceStateCaptureSelectionMode.SafetyHighlightMode
    end

    if game:GetEngineFeature("ExperienceStateCaptureHiddenSelection") then
        ExperienceStateCaptureService.HiddenSelectionEnabled = true
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "BuildExperienceInstanceSelection"
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.DisplayOrder = 9
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = CoreGui
    local v1 = ReactRoblox.createRoot(ScreenGui)

    v1:render(
        (React.createElement(
            Foundation.FoundationProvider,
            {colorMode = Foundation.Enums.ColorMode.Dark},
            {
                CompositionStyleSheet = React.createElement(BuildExperienceCompositionStyleSheet),
                Shell = React.createElement(
                    InstanceSelectionShell,
                    {
                        itemSelected = ExperienceStateCaptureService.ItemSelectedInCaptureMode,
                        isTouchInput = isTouchInput,
                        touchStarted = if not FFlagBuildExperienceInGameShellComposer then
                            nil
                        else
                            UserInputService.TouchStarted,
                        touchEnded = if not FFlagBuildExperienceInGameShellComposer then
                            nil
                        else
                            UserInputService.TouchEnded,
                    }
                ),
            }
        ))
    )

    return v1
end