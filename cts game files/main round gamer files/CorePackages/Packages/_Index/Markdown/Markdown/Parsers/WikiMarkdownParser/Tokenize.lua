-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.WikiMarkdownParser.Tokenize
-- Decompile time: 3.95 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

local insert = table.insert

return function(a1) -- Line: 11; upvalues: insert (val); types: a1: string
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = {}
    local v7 = {"DIVIDER", "^[=]+[ \t]*\n", "^([=]+)[ \t]*\n", 1}
    local v8 = {"BULLET_LIST_ITEM", "^%s*%*", "^(%s*)(%*)"}
    local v9 = {"BULLET_LIST_ITEM_2", "^%s*-", "^(%s*)(-)"}
    local v10 = {"CODE_BLOCK", "^```[%w]*\n.-```", "^```([%w]*)\n(.-)```"}
    v6[1] = {"LINE_BREAK", "^\n", "^\n", 1}
    v6[2] = {"HEADING", "^[#]+", "^([#]+)"}
    v6[3] = {"DIVIDER", "^[-]+[ \t]*\n", "^([-]+)[ \t]*\n", 1}
    v6[4] = v7
    v6[5] = v8
    v6[6] = v9
    v6[7] = v10
    v6[8] = {"CODE_BLOCK", "^```[%w]*\n.+$", "^```([%w]*)\n(.+)$"}
    v6[9] = {"QUOTE", "^%s*>"}
    v6[10] = {"ORDERED_LIST_ITEM", "^%s*[0-9]+%.[ \t]+", "^(%s*)([0-9]+)%.[ \t]+"}
    v6[11] = {"ORDERED_LIST_ITEM", "^%s*[A-Za-z]%.[ \t]+", "^(%s*)([A-Za-z])%.[ \t]+"}
    v6[12] = {"TABLE_ROW", "^|"}
    v5["\n"] = v6
    v5["\\"] = {{"ESCAPE", "^\\.", "^\\(.)"}}
    v5["-"] = {{"TABLE_HEADER", "^[-]+"}}
    v5["="] = {{"TABLE_HEADER_2", "^[=]+"}}
    v5["!"] = {{"IMAGE", "^!%[[^%]]+%]%([^%)]+%)", "^!%[([^%]]+)%]%(([^%)]+)%)"}}
    v5["|"] = {{"TABLE_DIVIDER", "^|"}}
    v6 = {}
    local v11 = {"OPEN", "^<[^>]*>", "^<([%w-]+)%s?([^>]*)>"}
    v6[1] = {"OPEN_CLOSE", "^<[^>]*/>", "^<([%w-]+)%s?([^>]*)/>"}
    v6[2] = {"CLOSE", "^</[^>]*>", "^</([%w-]+)%s?([^>]*)>"}
    v6[3] = v11
    v5["<"] = v6
    v5["*"] = {{"BOLD_2", "^%*%*"}, {"BOLD", "^%*"}}
    v5._ = {{"ITALIC_2", "^__"}, {"ITALIC", "^_"}}
    v5["~"] = {{"STRIKE", "^~"}}
    v5["["] = {
        {"LINK", "^%[[^%]]+%]%([^%)]+%)", "^%[([^%]]+)%]%(([^%)]+)%)"},
        {"ACTION", "^%[%[[^%]]+%]%]", "^%[%[([^%]]+)%]%]"},
    }
    v5["`"] = {{"INLINE_CODE", "^`[^\n`]*`", "^`([^\n`]*)`"}, {"INLINE_CODE", "^`[^\n`]+$", "^`([^\n`]+)$"}}
    v6 = 0
    local v12 = 0
    local v13 = {}
    local v14 = a1

    while v6 <= #v14 do
        v7 = v5[if v6 ~= 0 then v14:sub(v6, v6) else "\n"]
        v8 = false

        if v7 then
            v10 = v14:sub(v6 + (if v11 ~= "\n" then 0 else 1))

            for i, j in v7 do
                v1 = v10:match(j[2])

                if v1 then
                    v2 = j[1]
                    v3 = j[3]
                    v4 = j[4]
                    v4 = #v1 - (v4 or 0)

                    if v6 ~= v12 then
                        insert(
                            v13,
                            {name = "TEXT", text = v14:sub(v12, v6 - 1), offset = v12}
                        )
                    end

                    insert(
                        v13,
                        {
                            name = v2,
                            text = v1,
                            capture = if not v3 then nil else {v10:match(v3)},
                            isBlock = v11 == "\n",
                            offset = v6,
                        }
                    )

                    v6 = v6 + (v9 + v4)
                    v12 = v6
                    v8 = true
                    break
                end
            end
        end

        if not v8 then
            v6 = v6 + 1
        end
    end

    if v6 ~= v12 then
        insert(
            v13,
            {name = "TEXT", text = v14:sub(v12, v6 - 1), offset = v12}
        )
    end

    return v13
end