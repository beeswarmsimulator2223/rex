-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.UnitTestHelpers.dumpInstanceTree
-- Decompile time: 1.05 ms

local dumpInstanceTree

function dumpInstanceTree(a1, a2) -- Line: 1; upvalues: dumpInstanceTree (val); types: a1: userdata?, a2: string?
    local v1 = a2 or ""
    assert(v1 ~= nil, "indent must be a string")

    if a1 == nil then
        print(v1 .. "[nil Instance]")
        return
    end

    assert(a1 ~= nil, "instance must be non-nil")
    print(v1 .. a1.Name)

    v1 = v1 .. "  "

    for i, v in ipairs(a1:GetChildren()) do
        dumpInstanceTree(v, v1)
    end
end

return dumpInstanceTree