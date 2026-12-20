-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.CommonUtil
-- Decompile time: 0.84 ms

return {
    TableConcat = function(a1, a2) -- Line: 12
        local v1 = #a2

        for i = 1, v1 do
            a1[#a1 + 1] = a2[i]
        end

        return a1
    end,
    SortByName = function(a1) -- Line: 21
        table.sort(
            a1,
            function(a1, a2) -- Line: 22
                return a1.Name < a2.Name
            end
        )
        return a1
    end,
}