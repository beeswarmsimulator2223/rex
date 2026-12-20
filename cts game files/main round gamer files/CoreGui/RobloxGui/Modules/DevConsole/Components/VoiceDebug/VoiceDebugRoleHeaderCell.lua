-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleHeaderCell
-- Decompile time: 0.62 ms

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

    return Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = string.upper(a1.text),
            Size = a1.size,
            Position = a1.pos,
            Font = Constants.Font.MainWindowHeader,
            TextSize = Constants.DefaultFontSize.MainWindowHeader,
            TextColor3 = Constants.Color.BorderGray,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
    )
end