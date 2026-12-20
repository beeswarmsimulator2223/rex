-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.mountWorldTouchControls
-- Decompile time: 3.87 ms

local CoreGui = game:GetService("CoreGui")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ReactRoblox = require(Parent.ReactRoblox)
local FFlagBuildExperienceLibraryAppTheme = require(Parent.SharedFlags).FFlagBuildExperienceLibraryAppTheme
local LibraryThemeProvider = require(BuildExperience.Components.Library.LibraryThemeProvider)
local WorldTouchControlsContainer = require(BuildExperience.Components.WorldTouchControls.WorldTouchControlsContainer)

require(BuildExperience.WorldTouchControls.createWorldTouchInput)

return function(a1)
    -- Line: 19
    -- upvalues: CoreGui (val), ReactRoblox (val), ReactFocusNavigation (val), React (val), LibraryThemeProvider (val)
    -- upvalues: FFlagBuildExperienceLibraryAppTheme (val), FocusNavigationUtils (val)
    -- upvalues: WorldTouchControlsContainer (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "BuildExperienceWorldTouchControls"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = 8
    ScreenGui.Parent = CoreGui
    local v1 = ReactRoblox.createRoot(ScreenGui)

    v1:render(
        (React.createElement(
            LibraryThemeProvider,
            {
                displayOrder = 8,
                keepDark = if not FFlagBuildExperienceLibraryAppTheme then nil else true,
            },
            {
                FocusNavigation = React.createElement(
                    ReactFocusNavigation.FocusNavigationContext.Provider,
                    {
                        value = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui),
                    },
                    {
                        Registry = React.createElement(
                            FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider,
                            nil,
                            {
                                Controls = React.createElement(
                                    WorldTouchControlsContainer,
                                    {touchInput = a1, screen = ScreenGui}
                                ),
                            }
                        ),
                    }
                ),
            }
        ))
    )

    return v1
end