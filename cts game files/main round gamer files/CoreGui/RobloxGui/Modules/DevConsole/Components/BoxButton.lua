-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.BoxButton
-- Decompile time: 1.82 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local MainWindowHeader = Constants.Font.MainWindowHeader
local MainWindowHeader_2 = Constants.DefaultFontSize.MainWindowHeader
local Text = Constants.Color.Text
local UnselectedGray = Constants.Color.UnselectedGray
local InactiveBox = Constants.Color.InactiveBox

return function(a1)
    -- Line: 20
    -- upvalues: React (val), Roact (val), MainWindowHeader_2 (val), Text (val), MainWindowHeader (val)
    -- upvalues: UnselectedGray (val), InactiveBox (val)
    -- types: a1: table
    local text = a1.text
    local size = a1.size
    local pos = a1.pos
    local onClicked = a1.onClicked
    local enabled_2 = if typeof(a1.enabled) ~= "boolean" then true else a1.enabled

    return Roact.createElement(
        "TextButton",
        {
            Text = text,
            TextSize = MainWindowHeader_2,
            TextColor3 = Text,
            Font = MainWindowHeader,
            Size = size,
            Position = pos,
            AutoButtonColor = enabled_2,
            BackgroundColor3 = if not enabled_2 then InactiveBox else UnselectedGray,
            Active = enabled_2,
            BackgroundTransparency = 0,
            [Roact.Event.Activated] = React.useCallback(
                function() -- Line: 28; upvalues: a1 (val)
                    a1.onClicked(a1.text)
                end,
                {a1.onClicked, a1.text}
            ),
        }
    )
end