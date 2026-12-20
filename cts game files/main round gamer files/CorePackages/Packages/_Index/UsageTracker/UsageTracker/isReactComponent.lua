-- Script path: game:GetService("CorePackages").Packages._Index.UsageTracker.UsageTracker.isReactComponent
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("UsageTracker")).Parent
local ReactIs = require(Parent.ReactIs)

return function(a1) -- Line: 5; upvalues: ReactIs (val)
    local success, err = pcall(ReactIs.isValidElementType, a1)

    if success and err then
        if typeof(a1) == "function" then
            local v1, v2 = debug.info(a1, "a")
            local v3 = string.sub(debug.info(a1, "n"), 1, 3) == "use"

            if v1 == 1 and not v2 and not v3 then
                return true
            end
        elseif typeof(a1) == "table" then
            return true
        end
    end

    return false
end