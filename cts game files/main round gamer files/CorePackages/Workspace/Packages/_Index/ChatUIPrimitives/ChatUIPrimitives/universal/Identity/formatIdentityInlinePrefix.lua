-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Identity.formatIdentityInlinePrefix
-- Decompile time: 5.56 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Foundation = require(Parent.Foundation)
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local formatInlineIcon = require(ChatUIPrimitives.Utils.formatInlineIcon)

require(script.Parent.Parent.Types)

local CircleI = Foundation.Enums.IconName.CircleI

local function avatarSpacer(a1) -- Line: 21; upvalues: formatInlineIcon (val), CircleI (val); types: a1: number
    return (formatInlineIcon(
        CircleI,
        {transparency = "1", size = tostring(a1)}
    )) .. " "
end

local function colorAttribute(a1) -- Line: 25; types: a1: userdata
    return (("#%*"):format((a1:ToHex())))
end

local function colored(a1, a2) -- Line: 29; types: a1: string, a2: userdata?
    if a2 == nil then
        return a1
    end

    return (("<font color=\"%*\">%*</font>"):format(("#%*"):format((a2:ToHex())), a1))
end

local function invisiblePadding(a1) -- Line: 38; types: a1: number
    return (("<font size=\"%*\" transparency=\"1\">_</font>"):format(a1))
end

local function roleBadge(a1, a2) -- Line: 42; upvalues: escapeRichText (val); types: a2: table
    local v1 = ("<font size=\"%*\" transparency=\"1\">_</font>"):format(a2.fontSize)
    local v2 = (("<font size=\"%*\" color=\"%*\">"):format(a2.fontSize, (("#%*"):format(((a2.getTextColor(a1.color)):ToHex())))))
        .. ("%*</font>"):format((escapeRichText(a1.displayText)))

    return (("<mark color=\"%*\" transparency=\"0\">%*%*%*</mark>"):format(("#%*"):format((a1.color:ToHex())), v1, v2, v1))
end

return function(a1, a2, a3)
    -- Line: 52
    -- upvalues: formatInlineIcon (val), CircleI (val), escapeRichText (val), roleBadge (val)
    -- types: a2: number?, a3: table?
    local roles, v1

    if a1 == nil then
        return ""
    end

    local v2 = if a2 == nil then
        ""
    else
        (formatInlineIcon(
            CircleI,
            {transparency = "1", size = tostring(a2)}
        )) .. " "
    local v3 = escapeRichText(a1.displayName)

    if #(if a3 == nil then {} else if a1.roles == nil then {} else a1.roles) == 0 then
        v1 = ("%*:"):format(v3)
        local displayColor = a1.displayColor

        return (("%*%* "):format(v2, if displayColor ~= nil then ("<font color=\"%*\">%*</font>"):format(("#%*"):format((displayColor:ToHex())), v1) else v1))
    end

    local v4 = {}

    for i, j in roles do
        table.insert(v4, (roleBadge(j, a3)))
    end

    local displayColor_2 = a1.displayColor
    v1 = if displayColor_2 ~= nil then
        ("<font color=\"%*\">%*</font>"):format(("#%*"):format((displayColor_2:ToHex())), v3)
    else
        v3
    local v5 = table.concat(v4, " ")
    local displayColor_3 = a1.displayColor

    return (("%*%* %*%* "):format(v2, v1, v5, if displayColor_3 ~= nil then ("<font color=\"%*\">:</font>"):format((("#%*"):format((displayColor_3:ToHex())))) else ":"))
end