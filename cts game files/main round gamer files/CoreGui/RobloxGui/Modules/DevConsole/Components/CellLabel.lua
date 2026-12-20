-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.CellLabel
-- Decompile time: 1.47 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local MainWindow = Constants.DefaultFontSize.MainWindow
local Text = Constants.Color.Text
local MainWindow_2 = Constants.Font.MainWindow
local MainWindowBold = Constants.Font.MainWindowBold

return function(a1)
    -- Line: 22
    -- upvalues: Roact (val), MainWindow (val), Text (val), MainWindowBold (val), MainWindow_2 (val)
    -- types: a1: table
    local text = a1.text
    local size = a1.size
    local pos = a1.pos
    local bold = a1.bold
    local layoutOrder = a1.layoutOrder
    local richText = a1.richText
    local textWrapped = if a1.textWrapped == nil then true else a1.textWrapped
    local textTruncate = if a1.textTruncate == nil then nil else a1.textTruncate
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Text = text,
        TextSize = MainWindow,
        TextColor3 = Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = textWrapped,
        TextTruncate = textTruncate,
    }
    v1.Font = bold and MainWindowBold or MainWindow_2
    v1.Size = size
    v1.Position = pos
    v1.LayoutOrder = layoutOrder
    v1.RichText = richText
    v1.AutomaticSize = a1.automaticSize

    return createElement("TextLabel", v1)
end