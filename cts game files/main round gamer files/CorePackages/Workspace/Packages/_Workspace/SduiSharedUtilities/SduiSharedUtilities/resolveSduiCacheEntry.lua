-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.resolveSduiCacheEntry
-- Decompile time: 1.80 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local FFlagSduiAlwaysCacheWithIdentifier = require(Parent.SharedFlags).FFlagSduiAlwaysCacheWithIdentifier

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: FFlagSduiAlwaysCacheWithIdentifier (val)
    -- types: a1: table?, a2: string, a3: string?
    if not a1 then
        return nil
    end

    local v1 = a1[a3 or a2]

    if v1 then
        return v1
    end

    if a3 == nil then
        if FFlagSduiAlwaysCacheWithIdentifier then
            local v2 = nil

            for k, n in a1 do
                if v2 ~= nil then
                    return nil
                end

                v2 = n
            end

            return v2
        end

        for i, j in a1 do
            return j
        end
    end

    return nil
end