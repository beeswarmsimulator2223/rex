-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiParseHelpers
-- Decompile time: 1.67 ms

local hasCycle
local Parent = (script:FindFirstAncestor("SduiCoreSystem")).Parent
local tutils = require(Parent.tutils)

function hasCycle(a1, a2) -- Line: 5; upvalues: hasCycle (val); types: a1: table, a2: table?
    if a2 == nil then
        a2 = {}
    end

    assert(a2, "seenNodes must exist")

    for i, j in a1 do
        if typeof(j) == "table" then
            if a2[j] then
                return true
            end

            a2[j] = true

            if hasCycle(j, a2) then
                return true
            end
        end
    end

    return false
end

return {
    hasCycle = hasCycle,
    stringifyValue = function(a1) -- Line: 26; upvalues: hasCycle (val), tutils (val)
        if typeof(a1) ~= "table" then
            return tutils.toString(a1)
        end

        if hasCycle(a1) then
            return "table-with-cycle"
        end

        return tutils.toString(a1)
    end,
}