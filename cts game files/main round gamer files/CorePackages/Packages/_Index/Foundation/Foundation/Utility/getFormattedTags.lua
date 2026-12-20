-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getFormattedTags
-- Decompile time: 1.59 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Flags = require(Foundation.Utility.Flags)

require(Foundation.Components.Types)

local devAssert = require(Foundation.Utility.devAssert)

return function(a1) -- Line: 8; upvalues: Flags (val), devAssert (val)
    if a1 ~= nil then
        if typeof(a1) == "table" then
            local v1 = {}

            for i, j in a1 do
                if j then
                    table.insert(v1, i)
                end
            end

            return table.concat(v1, " ")
        end

        if typeof(a1) == "string" then
            return a1
        end

        if not Flags.FoundationDevOnlyPropAsserts then
            assert(false, "Invalid argument to useStyleTags. Expected a table or string, got " .. (typeof(a1)))
        else
            devAssert(false, "Invalid argument to useStyleTags. Expected a table or string, got " .. typeof(a1))
        end
    end

    return nil
end