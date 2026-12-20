-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryPregameSkeleton
-- Decompile time: 5.70 ms

local LocalizationService = game:GetService("LocalizationService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local RobloxAppLocales = require(Parent.RobloxAppLocales)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local BuildExperienceCompositionStyleSheet = require(BuildExperience.Components.BuildExperienceCompositionStyleSheet)
local LibraryBrowserView = require(script.Parent.LibraryBrowser.LibraryBrowserView)
local LibraryExperienceView = require(script.Parent.LibraryExperienceView)
local LibraryThemeProvider = require(script.Parent.LibraryThemeProvider)
local useLibraryStrings = require(script.Parent.useLibraryStrings)

local function noop() -- Line: 25
end

local function useSlideIn() -- Line: 29; upvalues: Foundation (val), UserGameSettings (val), React (val), Motion (val)
    local u3 = Foundation.Hooks.useTokens()
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
        or UserGameSettings.ReducedMotion
    local u12 = not reducedMotion
    local v1, u17 = React.useState(u12)
    local v2, u27 = Motion.useMotion({offset = if not u12 then 0 else 1})
    local v3 = {u12, u27, u3}

    React.useEffect(
        function() -- Line: 35; upvalues: u12 (val), Motion (upval), u3 (val), u27 (val), u17 (val)
            if not u12 then
                return nil
            end

            local u2 = false
            local v1 = Motion.transition({duration = u3.Time.Time_400, easingStyle = u3.Ease.StandardOut})

            u27(
                Motion.createState(
                    {offset = 0},
                    {default = v1}
                ),
                {
                    onAnimationComplete = function() -- Line: 44; upvalues: u2 (ref), u17 (upval)
                        if not u2 then
                            u17(false)
                        end
                    end,
                }
            )

            return function() -- Line: 50; upvalues: u2 (ref)
                u2 = true
            end
        end,
        v3
    )

    if not u12 then
        return nil, false
    end

    return (v2.offset:map(function(a1) -- Line: 57; types: a1: number
        return UDim2.fromScale(a1, 0)
    end)), v1
end

local function LibraryPregameContent(a1)
    -- Line: 62
    -- upvalues: useLibraryStrings (val), noop (val), React (val), LibraryExperienceView (val), LibraryBrowserView (val)
    -- upvalues: FFlagBuildExperienceLibrary (val), useSlideIn (val), Foundation (val)
    -- types: a1: table
    local v1 = useLibraryStrings()
    local v2 = {
        status = "Loading",
        categories = {},
        strings = v1,
        worldCutout = {title = v1.world, onActivated = noop, onRectChanged = noop},
    }
    local v3 = React.createElement(
        LibraryExperienceView,
        {
            isOpen = true,
            assetLabel = v1.title,
            worldLabel = v1.world,
            title = v1.title,
            searchPlaceholder = v1.searchPlaceholder,
            onShowLibrary = noop,
            onShowWorld = noop,
            onLeave = a1.onCancel,
        },
        {Browser = React.createElement(LibraryBrowserView, v2)}
    )

    if not FFlagBuildExperienceLibrary then
        return v3
    end

    local v4, v5 = useSlideIn()

    return React.createElement(
        Foundation.View,
        {
            tag = "size-full",
            testId = "Library.Pregame.Page",
            Position = v4,
            ClipsDescendants = v5,
            backgroundStyle = {Transparency = 1},
        },
        {Experience = v3}
    )
end

return function(a1)
    -- Line: 104
    -- upvalues: React (val), RobloxAppLocales (val), LocalizationService (val), Localization (val)
    -- upvalues: LibraryThemeProvider (val), BuildExperienceCompositionStyleSheet (val), LibraryPregameContent (val)
    -- types: a1: table
    return React.createElement(
        "ScreenGui",
        {
            ResetOnSpawn = false,
            ClipToDeviceSafeArea = false,
            DisplayOrder = a1.displayOrder,
            ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        {
            Localization = React.createElement(
                Localization.LocalizationProvider,
                {
                    localization = React.useMemo(
                        function() -- Line: 105; upvalues: RobloxAppLocales (upval), LocalizationService (upval)
                            return RobloxAppLocales.Localization.new(LocalizationService.RobloxLocaleId)
                        end,
                        {}
                    ),
                },
                {
                    Theme = React.createElement(
                        LibraryThemeProvider,
                        {displayOrder = a1.displayOrder},
                        {
                            CompositionStyleSheet = React.createElement(BuildExperienceCompositionStyleSheet),
                            Content = React.createElement(LibraryPregameContent, a1),
                        }
                    ),
                }
            ),
        }
    )
end