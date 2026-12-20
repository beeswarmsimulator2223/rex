-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryAudioPlayer.LibraryAudioScrubInput
-- Decompile time: 1.98 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLibraryAudioScrubInput = require(script.Parent.useLibraryAudioScrubInput)
local View = Foundation.View

return function(a1)
    -- Line: 23
    -- upvalues: useLibraryAudioScrubInput (val), React (val), View (val)
    -- types: a1: table
    local v1, v2 = useLibraryAudioScrubInput({
        onScrubStarted = a1.onScrubStarted,
        onScrub = a1.onScrub,
        onScrubEnded = a1.onScrubEnded,
    })
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Slider = a1.children,
            ScrubInput = if not a1.isDisabled then
                React.createElement(
                    "TextButton",
                    {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        Position = UDim2.fromScale(0.5, 0.5),
                        Selectable = false,
                        Size = UDim2.new(1, 0, 1, 24),
                        Text = "",
                        ZIndex = 2,
                        ref = v1,
                        [React.Event.InputBegan] = v2,
                    }
                )
            else
                nil,
        }
    )
end