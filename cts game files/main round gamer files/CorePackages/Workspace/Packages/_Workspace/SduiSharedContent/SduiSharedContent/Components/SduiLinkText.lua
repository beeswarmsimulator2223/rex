-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiLinkText
-- Decompile time: 3.98 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local checkAndFormatPossibleLink = (require(Parent.CollectionViews)).checkAndFormatPossibleLink
local SduiText = require(script.Parent.SduiText)
local useTokens = Foundation.Hooks.useTokens
local FFlagSduiLinkTextStyleOverride = require(SduiSharedContent.Flags.FFlagSduiLinkTextStyleOverride)

return function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), FFlagSduiLinkTextStyleOverride (val), checkAndFormatPossibleLink (val), React (val)
    -- upvalues: SduiText (val), Cryo (val)
    local v1 = useTokens()
    local text = a1.text
    local richText = a1.richText

    if text then
        local Color3 = if not a1.linkStyle then
            v1.Color.Content.Link.Color3
        else
            if not a1.linkStyle.Color3 then
                v1.Color.Content.Link.Color3
            else
                a1.linkStyle.Color3
        local v2 = string.format("rgb(%d, %d, %d)", math.round(Color3.R * 255), math.round(Color3.G * 255), (math.round(Color3.B * 255)))
        local v3 = if not FFlagSduiLinkTextStyleOverride then true else a1.isLinkBold ~= false
        local v4 = if not FFlagSduiLinkTextStyleOverride then false else a1.isLinkUnderlined == true
        local v5 = ("<font color=\"%*\">"):format(v2)
        local v6 = "</font>"

        if v4 then
            v5 = v5 .. "<u>"
            v6 = "</u>" .. v6
        end

        if v3 then
            v5 = v5 .. "<b>"
            v6 = "</b>" .. v6
        end

        local v7, v8 = checkAndFormatPossibleLink(text, nil, nil, v5, v6)

        if v7 then
            text = v8
            richText = true
        end
    end

    return React.createElement(
        SduiText,
        Cryo.Dictionary.join(
            a1,
            {
                text = text,
                richText = richText,
                linkStyle = Cryo.None,
                isLinkBold = if not FFlagSduiLinkTextStyleOverride then nil else Cryo.None,
                isLinkUnderlined = if not FFlagSduiLinkTextStyleOverride then nil else Cryo.None,
            }
        )
    )
end