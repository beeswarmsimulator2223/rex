-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.CellCheckbox
-- Decompile time: 1.15 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local Checkbox = require(script.Parent.Checkbox)
local MainWindow = Constants.DefaultFontSize.MainWindow
local Text = Constants.Color.Text
local MainWindow_2 = Constants.Font.MainWindow
local MainWindowBold = Constants.Font.MainWindowBold
local CheckboxHeight = Constants.UtilityBarFormatting.CheckboxHeight
local CheckboxInnerPadding = Constants.UtilityBarFormatting.CheckboxInnerPadding

return function(a1) -- Line: 23; upvalues: Roact (val), Checkbox (val), CheckboxHeight (val); types: a1: table
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = a1.size,
            Position = a1.pos,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Checkbox = Roact.createElement(
                Checkbox,
                {
                    Name = a1.name,
                    IsSelected = a1.isSelected,
                    Size = UDim2.new(0, CheckboxHeight, 0, CheckboxHeight),
                    Position = UDim2.new(0, 0, 0.5, -CheckboxHeight / 2),
                    OnSelectedStateChanged = a1.OnCheckboxClicked,
                }
            ),
        }
    )
end