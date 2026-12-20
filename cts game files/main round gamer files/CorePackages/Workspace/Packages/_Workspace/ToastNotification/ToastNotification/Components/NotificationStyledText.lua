-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.NotificationStyledText
-- Decompile time: 5.72 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local dependencies = require(Parent.dependencies)
local useStyle = dependencies.UIBlox.Core.Style.useStyle

require(Parent.type)

local React = dependencies.React
require(Parent_2.Foundation)

local u18 = {}

function u18.highlight(a1) -- Line: 49; types: a1: string
    return "<b>" .. a1 .. "</b>"
end

local function formatString(a1) -- Line: 54; upvalues: u18 (val)
    local Format, v1, v2, v3
    local text = a1.text
    local styledElements = a1.styledElements
    local v4 = {
        {Position = 0, ReferenceCount = 0, Format = "highlight"},
        {ReferenceCount = 0, Format = "highlight", Position = #a1.text},
    }

    if styledElements then
        for k, v in pairs(styledElements) do
            table.insert(
                v4,
                {ReferenceCount = 1, Position = v.offset, Format = v.styledElementType}
            )

            table.insert(
                v4,
                {
                    ReferenceCount = -1,
                    Position = v.offset + v.length,
                    Format = v.styledElementType,
                }
            )
        end
    end

    table.sort(
        v4,
        function(a1, a2) -- Line: 89
            return a1.Position < a2.Position
        end
    )

    local v5 = {}

    for k2 in pairs(u18) do
        v5[k2] = 0
    end

    local v6 = ""
    local v7 = #v4 - 1

    for i = 1, v7 do
        v3 = v4[i]
        v1 = v4[i + 1]

        if v3.Format then
            Format = v3.Format
            v5[Format] = v5[Format] + v3.ReferenceCount
        end

        if v3.Position ~= v1.Position then
            v2 = text:sub(v3.Position + 1, v1.Position)

            for k3, j in pairs(u18) do
                if 0 < v5[k3] then
                    v2 = j(v2)
                end
            end

            v6 = v6 .. v2
        end
    end

    return v6
end

return function(a1) -- Line: 120; upvalues: useStyle (val), formatString (val), React (val); types: a1: table
    local v1 = useStyle()
    local v2 = if not a1.Text then "" else formatString(a1.Text)
    local createElement = React.createElement
    local v3 = {RichText = true, Text = v2, BackgroundTransparency = 1}
    local TextColor3 = a1.TextColor3 or v1.Theme.TextDefault.Color
    v3.TextColor3 = TextColor3
    local TextTransparency = a1.TextTransparency or v1.Theme.TextDefault.Transparency
    v3.TextTransparency = TextTransparency
    v3.Font = if not a1.FontFace then a1.Font or v1.Font.Body.Font else nil
    v3.FontFace = a1.FontFace
    v3.AutomaticSize = a1.AutomaticSize
    v3.Size = a1.Size
    v3.TextSize = a1.TextSize
    v3.Position = a1.Position
    v3.AnchorPoint = a1.AnchorPoint
    v3.TextXAlignment = a1.TextXAlignment
    v3.TextTruncate = Enum.TextTruncate.AtEnd
    v3.TextWrapped = true
    v3[React.Tag] = a1.testTag

    return createElement(
        "TextLabel",
        v3,
        {
            UISizeConstraint = if not a1.MaxSize then
                nil
            else
                React.createElement(
                    "UISizeConstraint",
                    {MaxSize = a1.MaxSize}
                ),
        }
    )
end