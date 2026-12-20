-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.TagUtils
-- Decompile time: 1.63 ms

return {
    combineReactTags = function(...) -- Line: 15
        local v1
        local v2 = table.pack(...)
        local v3 = {}
        local n = v2.n

        for i = 1, n do
            v1 = v2[i]

            if v1 and v1 ~= "" then
                table.insert(v3, v1)
            end
        end

        if #v3 > 0 then
            return (table.concat(v3, " "))
        end

        return nil
    end,
}