-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleLogRow
-- Decompile time: 0.78 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local Constants = require(script.Parent.Parent.Parent.Constants)

return function(a1)
    -- Line: 14
    -- upvalues: ShouldShowVoiceDebugRoleViews (val), Roact (val), Constants (val)
    -- types: a1: table
    if not ShouldShowVoiceDebugRoleViews() then
        return nil
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Text = a1.text,
        Size = UDim2.new(1, 0, 1, 0),
        LayoutOrder = a1.layoutOrder,
        Font = Constants.Font.MainWindow,
        TextSize = Constants.DefaultFontSize.MainWindow,
    }
    local textColor = a1.textColor or Constants.Color.Text
    v1.TextColor3 = textColor
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.TextTruncate = Enum.TextTruncate.AtEnd

    return createElement("TextLabel", v1)
end