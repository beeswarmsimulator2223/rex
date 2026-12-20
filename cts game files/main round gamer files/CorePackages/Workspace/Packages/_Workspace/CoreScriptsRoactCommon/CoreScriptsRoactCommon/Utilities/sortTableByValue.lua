-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Utilities.sortTableByValue
-- Decompile time: 0.98 ms

local function defaultCompareFn(a1, a2) -- Line: 1
    return a1.value < a2.value
end

return function(a1, a2) -- Line: 5; upvalues: defaultCompareFn (val); types: a1: table, a2: function?
    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {key = i, value = j}
        )
    end

    table.sort(v1, if not a2 then defaultCompareFn else a2)

    return v1
end