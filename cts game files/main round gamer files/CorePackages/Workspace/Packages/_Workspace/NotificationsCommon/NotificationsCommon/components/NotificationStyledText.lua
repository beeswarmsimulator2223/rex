-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.components.NotificationStyledText
-- Decompile time: 10.60 ms

local Parent_2 = script:FindFirstAncestor("NotificationsCommon").Parent
local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local useStyle = dependencies.UIBlox.Core.Style.useStyle

require(Parent.type)

local Text = require(Parent_2.AppCommonLib).Text
local React = dependencies.React

require(Parent_2.Foundation)

local u32 = game:DefineFastFlag("EnableNotificationStyledTextUtf16Offsets", false)
local u33 = {}

function u33.highlight(a1) -- Line: 53; types: a1: string
    return "<b>" .. a1 .. "</b>"
end

function u33.warning(a1) -- Line: 56; types: a1: string
    return "<b>" .. a1 .. "</b>"
end

function utf8Sub(a1, a2, a3) -- Line: 61; types: a1: string, a2: number, a3: number
    local v1 = utf8.offset(a1, a2)
    local v2 = utf8.offset(a1, a3 + 1)

    if v1 ~= nil and v2 ~= nil then
        return (string.sub(a1, v1, v2 - 1))
    end

    return (string.sub(a1, a2, a3))
end

local function utf16IndexToCodepointIndex(a1, a2) -- Line: 74; types: a1: string, a2: number
    local v1 = 0
    local v2 = 0

    for i, j in utf8.codes(a1) do
        if a2 <= v1 then
            break
        end

        v1 = v1 + (if not (j > 65535) then 1 else 2)
        v2 = v2 + 1
    end

    return v2
end

local function formatString(a1)
    -- Line: 87
    -- upvalues: u32 (val), u33 (val), Text (val), utf16IndexToCodepointIndex (val)
    local Format_2, v1, v2, v3, v4, v5, v6

    if not u32 then
        local Format, v7
        local v8 = a1.text .. " "
        local styledElements = a1.styledElements
        local v9 = {
            {Position = 0, ReferenceCount = 0, Format = "highlight"},
            {ReferenceCount = 0, Format = "highlight", Position = utf8.len(a1.text)},
        }

        if styledElements then
            for k4, k5 in pairs(styledElements) do
                table.insert(
                    v9,
                    {
                        ReferenceCount = 1,
                        Position = k5.offset,
                        Format = k5.styledElementType,
                    }
                )

                table.insert(
                    v9,
                    {
                        ReferenceCount = -1,
                        Position = k5.offset + k5.length,
                        Format = k5.styledElementType,
                    }
                )
            end
        end

        table.sort(
            v9,
            function(a1, a2) -- Line: 124
                return a1.Position < a2.Position
            end
        )

        v4 = {}

        for k6 in pairs(u33) do
            v4[k6] = 0
        end

        v5 = ""
        v6 = #v9 - 1

        for n = 1, v6 do
            v7 = v9[n]
            v1 = v9[n + 1]

            if v7.Format then
                Format = v7.Format
                v4[Format] = v4[Format] + v7.ReferenceCount
            end

            if v7.Position ~= v1.Position then
                v2 = utf8Sub(v8, v7.Position + 1, v1.Position)

                for k7, m in pairs(u33) do
                    if 0 < v4[k7] then
                        v2 = m(v2)
                    end
                end

                v5 = v5 .. v2
            end
        end

        return Text.Trim(v5)
    end

    local text = a1.text
    local v10 = utf8.len(text)

    if v10 == nil then
        return text
    end

    local styledElements_2 = a1.styledElements
    v4 = {
        {Position = 0, ReferenceCount = 0, Format = "highlight"},
        {ReferenceCount = 0, Format = "highlight", Position = v10},
    }

    if styledElements_2 then
        for k, v in pairs(styledElements_2) do
            table.insert(
                v4,
                {
                    ReferenceCount = 1,
                    Position = utf16IndexToCodepointIndex(text, v.offset),
                    Format = v.styledElementType,
                }
            )

            table.insert(
                v4,
                {
                    ReferenceCount = -1,
                    Position = utf16IndexToCodepointIndex(text, v.offset + v.length),
                    Format = v.styledElementType,
                }
            )
        end
    end

    table.sort(
        v4,
        function(a1, a2) -- Line: 194
            return a1.Position < a2.Position
        end
    )

    v5 = {}

    for k2 in pairs(u33) do
        v5[k2] = 0
    end

    v6 = ""
    local v11 = #v4 - 1

    for i = 1, v11 do
        v1 = v4[i]
        v2 = v4[i + 1]

        if v1.Format then
            Format_2 = v1.Format
            v5[Format_2] = v5[Format_2] + v1.ReferenceCount
        end

        if v1.Position ~= v2.Position then
            v3 = utf8Sub(text, v1.Position + 1, v2.Position)

            for k3, j in pairs(u33) do
                if 0 < v5[k3] then
                    v3 = j(v3)
                end
            end

            v6 = v6 .. v3
        end
    end

    return Text.Trim(v6)
end

return function(a1) -- Line: 225; upvalues: useStyle (val), formatString (val), React (val); types: a1: table
    local v1 = useStyle()
    local v2 = if not a1.Text then "" else formatString(a1.Text)
    local createElement = React.createElement
    local v3 = {RichText = true, BackgroundTransparency = 1, TextWrapped = true, Text = v2}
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
    v3.LayoutOrder = a1.LayoutOrder

    return createElement("TextLabel", v3)
end