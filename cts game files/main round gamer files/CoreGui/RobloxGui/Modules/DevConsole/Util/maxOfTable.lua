-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Util.maxOfTable
-- Decompile time: 0.45 ms

return function(a1, a2) -- Line: 2
    local v1
    local v2 = {}
    local v3 = a2

    for k, v in pairs(a1) do
        if not v3[k] then
            error("tables did not have matching indices")
            return
        else
            v1 = v < v3[k] and v3[k] or v
            v2[k] = v1
        end
    end

    return v2
end