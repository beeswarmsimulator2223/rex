-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.HelpReactView
-- Decompile time: 2.08 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local CoreGuiCommon = require(Parent.CoreGuiCommon)
local HelpPageContainer = require(Parent_2.Components.HelpPageContainer)
local KeybindContextProvider = require(Parent_2.Context.KeybindContextProvider)
local FFlagHelpPageGamepadScroll = require(Parent_2.Flags.FFlagHelpPageGamepadScroll)
local useGamepadStickScroll = CoreGuiCommon.Hooks.useGamepadStickScroll

return function(a1)
    -- Line: 19
    -- upvalues: FFlagHelpPageGamepadScroll (val), React (val), useGamepadStickScroll (val)
    -- upvalues: KeybindContextProvider (val), HelpPageContainer (val)
    -- types: a1: table
    if FFlagHelpPageGamepadScroll then
        useGamepadStickScroll({
            actionName = "RbxHelpPageGamepadStickScroll",
            enabled = true,
            scrollingFrameRef = React.useRef(a1.scrollingFrame),
        })
    end

    return React.createElement(
        KeybindContextProvider,
        nil,
        {HelpPageContainer = React.createElement(HelpPageContainer)}
    )
end