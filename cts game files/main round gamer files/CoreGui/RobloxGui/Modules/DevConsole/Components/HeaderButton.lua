-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.HeaderButton
-- Decompile time: 1.50 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local MainWindowHeader = Constants.Font.MainWindowHeader
local MainWindowHeader_2 = Constants.DefaultFontSize.MainWindowHeader
local Text = Constants.Color.Text

return function(a1)
    -- Line: 18
    -- upvalues: Roact (val), MainWindowHeader_2 (val), Text (val), MainWindowHeader (val)
    -- types: a1: table
    local text = a1.text
    local size = a1.size
    local pos = a1.pos
    local sortfunction = a1.sortfunction
    local createElement = Roact.createElement
    local v1 = {
        Text = text,
        TextSize = MainWindowHeader_2,
        TextColor3 = Text,
        Font = MainWindowHeader,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = size,
        Position = pos,
        BackgroundTransparency = 1,
    }

    v1[Roact.Event.Activated] = function() -- Line: 35; upvalues: sortfunction (val), text (val)
        if sortfunction then
            sortfunction(text)
        end
    end

    return createElement("TextButton", v1)
end