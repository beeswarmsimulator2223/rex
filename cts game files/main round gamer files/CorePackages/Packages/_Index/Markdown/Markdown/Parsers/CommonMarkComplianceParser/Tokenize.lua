-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.CommonMarkComplianceParser.Tokenize
-- Decompile time: 25.86 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

local Constants = require(script.Parent.Parent.Constants)
local PostProcessTokens = require(script.Parent.PostProcessTokens)
local Utils = require(script.Parent.Utils)
local Flags = (require(Markdown.Parent.MarkdownCore)).Flags
local insert = table.insert
local u30 = {ACTION = true, OPEN = true, CLOSE = true, OPEN_CLOSE = true}

local function createInlineCodeTracker(a1) -- Line: 25; types: a1: string
    local u1 = -1
    local u2 = nil
    local u3 = 0
    local u4 = -1
    local u5 = nil

    local function finishRun() -- Line: 32; upvalues: u3 (ref), u2 (ref), u5 (ref)
        if u3 == 0 then
            return
        end

        if u2 == nil then
            u2 = u3
        elseif u2 == u3 then
            u2 = nil
        end

        u3 = 0
        u5 = nil
    end

    local function startLine(a1)
        -- Line: 47
        -- upvalues: u1 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref)
        -- types: a1: number
        if a1 ~= u1 then
            u1 = a1
            u2 = nil
            u3 = 0
            u4 = -1
            u5 = nil
        end
    end

    return {
        addBacktick = function(a1, a2)
            -- Line: 58
            -- upvalues: u1 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref)
            -- types: a1: number, a2: number
            if a1 ~= u1 then
                u1 = a1
                u2 = nil
                u3 = 0
                u4 = -1
                u5 = nil
            end

            if a2 ~= u4 + 1 and u3 ~= 0 then
                if u2 == nil then
                    u2 = u3
                elseif u2 == u3 then
                    u2 = nil
                end

                u3 = 0
                u5 = nil
            end

            u3 = u3 + 1
            u4 = a2
        end,
        isInside = function(a1) -- Line: 68; upvalues: u1 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref); types: a1: number
            if a1 ~= u1 then
                u1 = a1
                u2 = nil
                u3 = 0
                u4 = -1
                u5 = nil
            end

            if u3 ~= 0 then
                if u2 == nil then
                    u2 = u3
                elseif u2 == u3 then
                    u2 = nil
                end

                u3 = 0
                u5 = nil
            end

            return u2 ~= nil
        end,
        isInsideClosed = function(a1_2, a2)
            -- Line: 75
            -- upvalues: u1 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref), a1 (val)
            -- types: a1_2: number, a2: number
            if a1_2 ~= u1 then
                u1 = a1_2
                u2 = nil
                u3 = 0
                u4 = -1
                u5 = nil
            end

            if u3 ~= 0 then
                if u2 == nil then
                    u2 = u3
                elseif u2 == u3 then
                    u2 = nil
                end

                u3 = 0
                u5 = nil
            end

            if u2 == nil then
                return false
            end

            if u5 == nil then
                u5 = false
                local v1 = string.find(a1, "\n", a2, true) or #a1 + 1

                for i in string.gmatch(string.sub(a1, a2, v1 - 1), "`+") do
                    if #i == u2 then
                        u5 = true
                        break
                    end
                end
            end

            return u5
        end,
    }
end

local u32 = {{"TABLE_ROW", "^[ \t]*|?"}}

local function getTableRowCells(a1) -- Line: 102; upvalues: insert (val); types: a1: string
    local v1 = {}

    for i in string.gmatch((string.gsub(string.gsub(string.gsub(string.match(a1, "^%s*(.-)%s*$") or "", "^|", ""), "|$", ""), "\\|", "")) .. "|", "([^|]*)|") do
        insert(v1, i)
    end

    return v1
end

local function isDelimiterRow(a1) -- Line: 116; upvalues: getTableRowCells (val); types: a1: string
    if not string.find(a1, "|", 1, true) then
        return false
    end

    for i, j in getTableRowCells(a1) do
        if not string.match(j, "^%s*:?%-+:?%s*$") then
            return false
        end
    end

    return true
end

local u38 = {
    "^ ? ? ?##?#?#?#?#?[ \t]",
    "^ ? ? ?##?#?#?#?#?$",
    "^ ? ? ?%-[ \t]*%-[ \t]*%-[ \t]*[%- \t]*$",
    "^ ? ? ?%*[ \t]*%*[ \t]*%*[ \t]*[%* \t]*$",
    "^ ? ? ?_[ \t]*_[ \t]*_[ \t]*[_ \t]*$",
    "^%s*[%*%-] ",
    "^%s*```",
    "^%s*~~~",
    "^%s*>",
    "^%s*[0-9]+%.[ \t]",
    "^%s*[A-Za-z]%.[ \t]",
}

local function startsOtherBlock(a1) -- Line: 144; upvalues: u38 (val); types: a1: string
    for i, j in u38 do
        if string.find(a1, j) then
            return true
        end
    end

    return false
end

local function couldBecomeDelimiterRow(a1, a2)
    -- Line: 154
    -- upvalues: getTableRowCells (val)
    -- types: a1: string, a2: number
    local v1 = false

    if string.find(a1, "^[%s|:%-]*$") ~= nil then
        v1 = #getTableRowCells(a1) <= a2
    end

    return v1
end

local function isTableRow(a1, a2, a3, a4)
    -- Line: 158
    -- upvalues: isDelimiterRow (val), u38 (val), getTableRowCells (val)
    -- types: a1: string, a2: number, a3: boolean, a4: boolean
    local v1
    local v2 = string.find(a1, "\n", a2, true)
    local v3 = string.sub(a1, a2, if not v2 then #a1 else v2 - 1)

    if a3 then
        v1 = false

        if string.find(v3, "%S") ~= nil then
            v1 = isDelimiterRow(v3)

            if not v1 then
                for k, n in u38 do
                    if string.find(v3, n) then
                        return false
                    end
                end

                v1 = true
            end
        end

        return v1
    end

    if string.find(v3, "|", 1, true) then
        local v4, v5
        local v6 = u38
        local v7 = nil
        local v8 = nil

        for i, j in v6, v7, v8 do
            if string.find(v3, j) then
                if true then
                    return false
                end

                v1 = a4 and string.sub(v3, 1, 1) == "|"

                if not v2 then
                    return v1
                end

                v6 = string.find(a1, "\n", v2 + 1, true)
                v5 = if not v6 then #a1 else v6 - 1
                v7 = string.sub(a1, v2 + 1, v5)
                v8 = #getTableRowCells(v3)

                if isDelimiterRow(v7) and #getTableRowCells(v7) == v8 then
                    return true
                end

                v4 = v1

                if v4 then
                    v4 = not v6

                    if v4 then
                        v4 = false

                        if string.find(v7, "^[%s|:%-]*$") ~= nil then
                            v4 = #getTableRowCells(v7) <= v8
                        end
                    end
                end

                return v4
            end
        end

        v1 = false

        if not v1 then
            v1 = a4 and string.sub(v3, 1, 1) == "|"

            if not v2 then
                return v1
            end

            v6 = string.find(a1, "\n", v2 + 1, true)
            v5 = if not v6 then #a1 else v6 - 1
            v7 = string.sub(a1, v2 + 1, v5)
            v8 = #getTableRowCells(v3)

            if isDelimiterRow(v7) and #getTableRowCells(v7) == v8 then
                return true
            end

            v4 = v1

            if v4 then
                v4 = not v6

                if v4 then
                    v4 = false

                    if string.find(v7, "^[%s|:%-]*$") ~= nil then
                        v4 = #getTableRowCells(v7) <= v8
                    end
                end
            end

            return v4
        end
    end

    return false
end

local v1 = {{"BREAK", "^\\\n"}, {"ESCAPE", "^\\(%p)"}}
local v2 = {{"IMAGE", "^!%[([^%]]+)%]%(([^%)]+)%)"}}
local v3 = {
    {"OPEN_CLOSE", "^<([%w-]+)%s?([^>]*)/>"},
    {"CLOSE", "^</([%w-]+)%s?([^>]*)>"},
    {"OPEN", "^<([%w-]+)%s?([^>]*)>"},
}
local v4 = {{"BOLD_2", "^%*%*"}, {"BOLD", "^%*"}}
local v5 = {{"ITALIC_2", "^__"}, {"ITALIC", "^_"}}
local v6 = {{"STRIKE", "^~"}}
local v7 = {{"INLINE_CODE", "^`"}}
local u96 = {
    ["\\"] = v1,
    ["!"] = v2,
    ["<"] = v3,
    ["*"] = v4,
    _ = v5,
    ["~"] = v6,
    ["`"] = v7,
}
local u97 = {
    ["\n"] = {
        {"LINE_BREAK", "^\n", 1},
        {"HEADING", "^ ? ? ?(##?#?#?#?#?)[ \t]+", 1},
        {"HEADING", "^ ? ? ?(##?#?#?#?#?)\n", 1},
        {"DIVIDER", "^ ? ? ?%-[ \t]*%-[ \t]*%-[ \t]*[%- \t]*\n", 1},
        {"DIVIDER", "^ ? ? ?%*[ \t]*%*[ \t]*%*[ \t]*[%* \t]*\n", 1},
        {"DIVIDER", "^ ? ? ?_[ \t]*_[ \t]*_[ \t]*[_ \t]*\n", 1},
        {"BULLET_LIST_ITEM", "^(%s*)(%* )"},
        {"BULLET_LIST_ITEM_2", "^(%s*)(- )"},
        {"CODE_BLOCK", "^```[ \t]*([^\n]*)[ \t]*\n(.-)```"},
        {"CODE_BLOCK", "^```[ \t]*([^\n]*)[ \t]*\n(.+)$"},
        {"CODE_BLOCK", "^~~~[ \t]*([^\n]*)[ \t]*\n(.-)~~~"},
        {"CODE_BLOCK", "^~~~[ \t]*([^\n]*)[ \t]*\n(.+)$"},
        {"QUOTE", "^%s*>"},
        {"ORDERED_LIST_ITEM", "^(%s*)([0-9]+)%.[ \t]+"},
        {"ORDERED_LIST_ITEM", "^(%s*)([A-Za-z])%.[ \t]+"},
        {"TABLE_ROW", "^|"},
    },
    ["\\"] = v1,
}
u97["-"] = {{"TABLE_HEADER", "^[-]+"}}
u97["="] = {{"TABLE_HEADER_2", "^[=]+"}}
u97["!"] = v2
u97["|"] = {{"TABLE_DIVIDER", "^|"}}
u97["<"] = v3
u97["*"] = v4
u97._ = v5
u97["~"] = v6
u97["["] = {
    {"LINK", "^%[([^%]]*)%]%([ \t]*([^\n\t ]+)[ \t]\"([^\n]+)\"[ \t]*%)"},
    {"LINK", "^%[([^%]]*)%]%([ \t]*([^\n\t ]+)[ \t]'([^\n]+)'[ \t]*%)"},
    {"LINK", "^%[([^%]]*)%]%([ \t]*([^\n\t ]+)[ \t]%(([^\n]+)%)[ \t]*%)"},
    {"LINK", "^%[([^%]]*)%]%([ \t]*%)"},
    {"LINK", "^%[([^%]]*)%]%([ \t]*<>[ \t]*%)"},
    {"LINK", "^%[([^%]]*)%]%([ \t]*<([^\n\t]+)>[ \t]*%)"},
    {"LINK", "^%[([^%]]*)%]%([ \t]*([^\n\t ]+)[ \t]*%)"},
    {"ACTION", "^%[%[([^%]]+)%]%]"},
}
u97["`"] = v7
local u190 = {{"LINE_BREAK", "^[ \t\r]+\n", 1}}

table.move(u97["\n"], 1, #u97["\n"], #u190 + 1, u190)

local function withoutTableRow(a1) -- Line: 276; upvalues: insert (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j[1] ~= "TABLE_ROW" then
            insert(v1, j)
        end
    end

    return v1
end

local u207 = withoutTableRow(u97["\n"])
local u210 = withoutTableRow(u190)
local u211 = {}
u211.LINK = {
    startToken = "LINK_START",
    endToken = "LINK_END",
    textStartOffset = 1,
    mapToText = function(a1) -- Line: 292
        return a1.capture and a1.capture[1] or ""
    end,
}
local u214 = {{"HEADING", "^  ? ?(#+)%s*\n", 1}}

local function tokenizeTextSpan(a1, a2, a3, a4)
    -- Line: 306
    -- upvalues: Flags (val), createInlineCodeTracker (val), isTableRow (val), u96 (val), u210 (val), u190 (val)
    -- upvalues: u32 (val), u207 (val), u97 (val), u214 (val), Utils (val), u30 (val), Constants (val), insert (val)
    -- upvalues: PostProcessTokens (val)
    -- types: a1: string, a2: number, a3: boolean
    local FFlagMarkdownTables_2, FFlagMarkdownTables_3, FFlagMarkdownTables_4, v1, v2, v3, v4, v5, v6, v7, v8, v9,
        v10, v11, v12, v13, v14, v15, v16, v17
    local v18 = 0
    local v19 = 0
    local v20 = 0
    local v21 = {}
    local v22 = nil
    local v23 = false
    local FFlagMarkdownTables = Flags.FFlagMarkdownTables and a4.isStreaming == true
    local v24 = if not Flags.FFlagMarkdownTagFallbacks then nil else createInlineCodeTracker(a1)
    local v25, v26, v27, v28 = a1, a3, a4, a2

    while v18 <= #v25 do
        v1 = if v18 ~= 0 then
            string.sub(v25, v18, v18)
        else
            if v26 then string.sub(v25, v18, v18) else "\n"
        v2 = false

        if v1 == "\n" then
            v2 = not v26
        end

        FFlagMarkdownTables_2 = Flags.FFlagMarkdownTables

        if FFlagMarkdownTables_2 then
            FFlagMarkdownTables_2 = v2

            if FFlagMarkdownTables_2 then
                v5 = FFlagMarkdownTables

                if v5 then
                    v5 = true

                    if not (v18 <= 1) then
                        v5 = string.sub(v25, v18 - 1, v18 - 1) == "\n"
                    end
                end

                FFlagMarkdownTables_2 = isTableRow(v25, v18 + 1, v23, v5)
            end
        end

        FFlagMarkdownTables_3 = Flags.FFlagMarkdownTables and v2 and not FFlagMarkdownTables_2
        v3 = if not v26 then
            if v1 ~= "\n" then
                if not FFlagMarkdownTables_2 then
                    if not FFlagMarkdownTables_3 then u97[v1] or u214 else u207
                else
                    u32
            else
                if v22 ~= "QUOTE" then
                    if not FFlagMarkdownTables_2 then
                        if not FFlagMarkdownTables_3 then u97[v1] or u214 else u207
                    else
                        u32
                else
                    if not FFlagMarkdownTables_3 then u190 else u210
        else
            u96[v1] or {}
        v4 = false
        v5 = nil
        v6 = 0

        if v1 == "\n" and not v26 then
            v6 = 1
            v20 = v18
        end

        v7 = nil
        v8 = nil

        for i, j in v3, v7, v8 do
            v9 = j[2]
            v10, v11 = string.find(v25, v9, v18 + v6)

            if v10 and v11 then
                v12 = string.sub(v25, v10, v11)
                v13 = j[1]
                v14 = j[3]
                v14 = #v12 - (v14 or 0)
                v15 = nil

                if not v26 then
                    _, v16 = string.find(v12, "\n[^\n]*$")

                    if v16 then
                        v20 = v16 + v10
                    end
                end

                FFlagMarkdownTables_4 = Flags.FFlagMarkdownTables

                if FFlagMarkdownTables_4 then
                    FFlagMarkdownTables_4 = false

                    if v22 == "TABLE_ROW" then
                        FFlagMarkdownTables_4 = v12 == "\\|"
                    end
                end

                if v13 == "ESCAPE" and not FFlagMarkdownTables_4 then
                    v16 = if not v24 then
                        Utils.isInsideInlineCode(v21, v20)
                    else
                        v24.isInside(v20)

                    if v16 then
                        continue
                    end
                end

                if v24 and u30[v13] and v24.isInsideClosed(v20, v18) then
                    continue
                end

                if Constants.STYLED_TEXT[v13] then
                    v15 = Utils.getCharacterContext(v25, v18, v6 + v14)
                end

                v16 = {string.match(v25, v9, v18 + v6)}

                if v26 and v1 == "<" and #v16 > 0 and not v27.inlineTags[v16[1]] then
                    continue
                end

                if v18 ~= v19 then
                    insert(
                        v21,
                        {
                            name = "TEXT",
                            text = string.sub(v25, v19, v18 - 1),
                            offset = v19 + v28,
                        }
                    )
                end

                v17 = not v26 and v1 == "\n"

                if v17 then
                    v22 = v13
                end

                insert(
                    v21,
                    {
                        name = v13,
                        text = v12,
                        capture = if not (#v16 > 0) then nil else v16,
                        isBlock = v17,
                        offset = v18 + v28,
                        context = v15,
                    }
                )

                if v24 and v13 == "INLINE_CODE" then
                    v24.addBacktick(v20, v18)
                end

                v18 = v18 + (v6 + v14)
                v19 = v18
                v4 = true
                v5 = v13
                break
            end
        end

        if not v4 then
            v18 = v18 + 1
        end

        if Flags.FFlagMarkdownTables and v2 then
            v23 = v5 == "TABLE_ROW"
        end
    end

    if v18 ~= v19 then
        insert(
            v21,
            {
                name = "TEXT",
                text = string.sub(v25, v19, v18 - 1),
                offset = v19 + v28,
            }
        )
    end

    return PostProcessTokens(v21)
end

return function(a1, a2) -- Line: 453; upvalues: tokenizeTextSpan (val), u211 (val), insert (val); types: a1: string
    local v1, v2, v3, v4, v5
    local v6 = {}

    for i, j in (tokenizeTextSpan(a1, 0, false, a2)) do
        v5 = u211[j.name]

        if not v5 then
            insert(v6, j)
        else
            v1 = {
                {
                    name = v5.startToken,
                    offset = j.offset,
                    text = string.sub(a1, j.offset, j.offset + v5.textStartOffset - 1),
                    capture = j.capture,
                },
            }
            v2 = v5.mapToText(j)
            v3 = tokenizeTextSpan(v2, j.offset + v5.textStartOffset, true, a2)

            table.move(v3, 1, #v3, 2, v1)

            v4 = j.offset + v5.textStartOffset + #v2
            insert(
                v1,
                {
                    name = v5.endToken,
                    offset = v4,
                    text = string.sub(a1, v4, j.offset + #j.text - 1),
                }
            )

            table.move(v1, 1, #v1, #v6 + 1, v6)
        end
    end

    return v6
end