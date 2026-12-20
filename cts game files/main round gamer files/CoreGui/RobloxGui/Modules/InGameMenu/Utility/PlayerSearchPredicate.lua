-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Utility.PlayerSearchPredicate
-- Decompile time: 0.70 ms

return function(a1, a2, a3) -- Line: 3
    if a1 ~= nil and a1 ~= "" then
        if a3 then
            local v1 = utf8.nfdnormalize(a3)
            local v2 = utf8.nfdnormalize(a1)

            if string.find(v1:lower(), v2:lower(), 1, true) ~= nil then
                return true
            end
        end

        return string.find(a2:lower(), a1:lower(), 1, true) ~= nil
    end

    return true
end