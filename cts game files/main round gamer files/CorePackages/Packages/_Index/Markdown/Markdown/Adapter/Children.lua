-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.Children
-- Decompile time: 3.17 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
require(Parent.CommonMark)
require(script.Parent.Registry)

return {
    units = function(a1, a2, a3) -- Line: 25; types: a3: boolean
        local form, unknownBlock, v1
        local u97 = {}
        local u78 = nil

        local function flushRun() -- Line: 28; upvalues: u78 (ref), u97 (val)
            if u78 ~= nil then
                table.insert(
                    u97,
                    {inlines = u78}
                )

                u78 = nil
            end
        end

        local v2 = {a1:getFirstChild()}
        local v3 = 1
        local v4, v5 = a3, a2

        while v3 > 0 do
            v1 = v2[v3]

            if v1 ~= nil then
                v2[v3] = (v1:getNext())

                if v1.isBlock then
                    if not v4 or v1.kind ~= "ListItem" then
                        unknownBlock = v5.block[v1.kind] or v5.unknownBlock
                        form = unknownBlock.form
                    else
                        form = "handler"
                    end

                    if form ~= "drop" then
                        if form ~= "children" then
                            if u78 ~= nil then
                                table.insert(
                                    u97,
                                    {inlines = u78}
                                )

                                u78 = nil
                            end

                            table.insert(
                                u97,
                                {block = v1}
                            )
                        else
                            if u78 ~= nil then
                                table.insert(
                                    u97,
                                    {inlines = u78}
                                )

                                u78 = nil
                            end

                            v3 = v3 + 1
                            v2[v3] = (v1:getFirstChild())
                        end
                    end
                elseif u78 ~= nil then
                    table.insert(u78, v1)
                else
                    u78 = {v1}
                end
            else
                v2[v3] = nil
                v3 = v3 - 1

                if u78 ~= nil then
                    table.insert(
                        u97,
                        {inlines = u78}
                    )

                    u78 = nil
                end
            end
        end

        return u97
    end,
    isList = function(a1) -- Line: 72; types: a1: table
        local block = a1.block
        local v1 = false

        if block ~= nil then
            v1 = true

            if block.kind ~= "BulletList" then
                v1 = block.kind == "OrderedList"
            end
        end

        return v1
    end,
    isParagraphLike = function(a1) -- Line: 78; types: a1: table
        local block = a1.block
        local v1 = true

        if block ~= nil then
            v1 = block.kind == "Paragraph"
        end

        return v1
    end,
}