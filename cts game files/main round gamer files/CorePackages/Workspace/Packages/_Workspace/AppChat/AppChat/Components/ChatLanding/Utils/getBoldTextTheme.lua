-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.Utils.getBoldTextTheme
-- Decompile time: 1.82 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 6; upvalues: Cryo (val)
    local v1 = {
        TextDefault = {
            Color = a1.Theme.TextEmphasis.Color,
            Transparency = a1.Theme.TextEmphasis.Transparency,
        },
    }
    local v2 = {
        Body = {
            Font = a1.Font.Header1.Font,
            RelativeSize = a1.Font.Body.RelativeSize,
            RelativeMinSize = a1.Font.Body.RelativeMinSize,
        },
        CaptionBody = {
            Font = a1.Font.Header1.Font,
            RelativeSize = a1.Font.CaptionBody.RelativeSize,
            RelativeMinSize = a1.Font.CaptionBody.RelativeMinSize,
        },
    }

    return {
        Theme = Cryo.Dictionary.join(a1.Theme, v1),
        Font = Cryo.Dictionary.join(a1.Font, v2),
        Tokens = a1.Tokens,
    }
end