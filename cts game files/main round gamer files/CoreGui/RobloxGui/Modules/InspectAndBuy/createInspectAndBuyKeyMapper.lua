-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.createInspectAndBuyKeyMapper
-- Decompile time: 0.60 ms

return function(a1) -- Line: 7
    return function(a1_2, ...) -- Line: 9; upvalues: a1 (val)
        local v1 = "inspectAndBuy." .. a1_2 .. "." .. a1

        for i = 1, (select("#", ...)) do
            v1 = v1 .. "." .. tostring((select(i, ...)))
        end

        return v1
    end
end