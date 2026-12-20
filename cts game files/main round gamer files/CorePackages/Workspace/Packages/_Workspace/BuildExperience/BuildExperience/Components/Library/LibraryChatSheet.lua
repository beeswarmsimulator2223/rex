-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryChatSheet
-- Decompile time: 5.14 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ChatSheetView = require(BuildExperience.Components.ChatSheet.ChatSheetView)

require(BuildExperience.Components.ChatSheet.useChatSheetViewModel)

local GetLibraryStore = require(BuildExperience.Stores.GetLibraryStore)
local FFlagBuildExperienceLibraryAppTheme = require(Parent.SharedFlags).FFlagBuildExperienceLibraryAppTheme
local getLaunchFoundationTheme = if not FFlagBuildExperienceLibraryAppTheme then
    nil
else
    require(script.Parent.getLaunchFoundationTheme)
local LibraryChatSheetOverlay = require(script.Parent.LibraryChatSheetOverlay)
local useLibraryChatSheetViewModel = require(script.Parent.useLibraryChatSheetViewModel)
local u55 = {["Color.Common.Backdrop"] = "Color.None"}

local function onBoundsChanged(a1, a2) -- Line: 21; upvalues: GetLibraryStore (val); types: a1: number?, a2: number?
    local v1 = GetLibraryStore()
    v1.setWorldChatTop(a1)
    v1.setWorldChatLeft(a2)
end

local u62 = Signals.createComputed(function(a1) -- Line: 27; upvalues: GetLibraryStore (val)
    local v1 = GetLibraryStore().getWorldViewportRect(a1)

    if v1 ~= nil then
        return v1.Min.Y
    end

    return nil
end)

local function ViewportTopOverlay(a1)
    -- Line: 34
    -- upvalues: SignalsReact (val), u62 (val), React (val), LibraryChatSheetOverlay (val)
    local v1 = SignalsReact.useSignalState(u62)
    local v2 = table.clone(a1)
    v2.top = v1

    return React.createElement(LibraryChatSheetOverlay, v2)
end

return function(a1)
    -- Line: 41
    -- upvalues: RoactUtils (val), Foundation (val), useLibraryChatSheetViewModel (val)
    -- upvalues: FFlagBuildExperienceLibraryAppTheme (val), getLaunchFoundationTheme (val), React (val), u55 (val)
    -- upvalues: ViewportTopOverlay (val), onBoundsChanged (val), ChatSheetView (val)
    local v1 = RoactUtils.Hooks.useSelectedTheme()
    local v2 = Foundation.Hooks.useOverlay()
    local v3 = if v2 == nil then nil else v2:FindFirstAncestorWhichIsA("ScreenGui")
    local u17 = useLibraryChatSheetViewModel(a1)
    local v4 = if not FFlagBuildExperienceLibraryAppTheme then nil else getLaunchFoundationTheme(v1)
    local createElement = React.createElement
    local FoundationProvider = Foundation.FoundationProvider
    local v5 = {}
    local colorMode = if v4 == nil then
        if v1 ~= "light" then
            Foundation.Enums.ColorMode.Dark
        else
            Foundation.Enums.ColorMode.Light
    else
        v4.colorMode
    v5.colorMode = colorMode
    v5.themeName = if v4 == nil then nil else v4.themeName
    v5.overlayGui = {DisplayOrder = if v3 == nil then nil else v3.DisplayOrder}
    v5.tokenOverrides = u55

    return createElement(
        FoundationProvider,
        v5,
        {
            Overlay = React.createElement(
                ViewportTopOverlay,
                {
                    isOpen = u17.isOpen,
                    snapPoints = u17.snapPoints,
                    onBoundsChanged = onBoundsChanged,
                    renderSheet = function(a1, a2, a3) -- Line: 60; upvalues: u17 (val), React (upval), ChatSheetView (upval)
                        local v1 = table.clone(u17)
                        v1.snapPoints = a1
                        v1.onFramesChanged = a2
                        v1.onSnapPointChanged = a3

                        return React.createElement(ChatSheetView, v1)
                    end,
                }
            ),
        }
    )
end