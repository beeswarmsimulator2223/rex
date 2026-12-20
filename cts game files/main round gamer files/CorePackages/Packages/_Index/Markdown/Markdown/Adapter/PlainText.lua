-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.PlainText
-- Decompile time: 2.08 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
require(Parent.CommonMark)
require(script.Parent.Registry)

return function(a1, a2) -- Line: 15
    local literal, unknownInline, v1, v2, v3, v4
    local v5 = {}
    local v6 = a2:getFirstChild()
    local v7 = a1

    while v6 ~= nil do
        unknownInline = v7.inline[v6.kind] or v7.unknownInline
        v2 = false

        if unknownInline.form == "text" then
            table.insert(v5, (unknownInline.text(v6)))
        elseif unknownInline.form ~= "drop" then
            literal = if v6.kind ~= "HardLineBreak" then v6.literal else "\n"

            if type(literal) == "string" then
                table.insert(v5, literal)
            end

            v2 = true
        end

        v3 = if not v2 then nil else v6:getFirstChild()

        if v3 == nil then
            v4 = v6

            while v4 ~= v1 do
                if v4:getNext() ~= nil then
                    break
                end

                v4 = v4:getParent()
            end

            v6 = if v4 ~= v1 then v4:getNext() else nil
        else
            v6 = v3
        end
    end

    return table.concat(v5)
end