-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.joinTags
-- Decompile time: 1.16 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local forEachArgs = (require(Parent.Dash)).forEachArgs
local concat = table.concat

return function(...) -- Line: 11; upvalues: forEachArgs (val), concat (val)
    local u0 = {}
    forEachArgs(
        function(a1) -- Line: 13; upvalues: u0 (val)
            if typeof(a1) == "string" then
                table.insert(u0, a1)
                return
            end

            if typeof(a1) == "table" then
                for i, j in a1 do
                    if j then
                        table.insert(u0, i)
                    end
                end
            end
        end,
        ...
    )

    return concat(u0, " ")
end