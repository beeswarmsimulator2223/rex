-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.getBubbleTone
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
require(Parent.Foundation)

local function fade(a1) -- Line: 17
    return {Color3 = a1.Color3, Transparency = 1 - (1 - (a1.Transparency or 0)) * 0.5}
end

return function(a1, a2, a3) -- Line: 26; types: a1: boolean, a3: boolean?
    local v1 = if not a1 then
        {
            backgroundStyle = a2.Color.Shift.Shift_400,
            textStyle = a2.Color.Content.Emphasis,
        }
    else
        {
            backgroundStyle = a2.Color.System.Emphasis,
            textStyle = a2.Color.ActionEmphasis.Foreground,
        }

    if not a3 then
        return v1
    end

    local v2 = {}
    local backgroundStyle = v1.backgroundStyle
    v2.backgroundStyle = {
        Color3 = backgroundStyle.Color3,
        Transparency = 1 - (1 - (backgroundStyle.Transparency or 0)) * 0.5,
    }
    local textStyle = v1.textStyle
    v2.textStyle = {
        Color3 = textStyle.Color3,
        Transparency = 1 - (1 - (textStyle.Transparency or 0)) * 0.5,
    }

    return v2
end