-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppDebug.AppDebug.dumpInstanceTree
-- Decompile time: 2.62 ms

local dumpInstanceTree

local function dumpProperty(a1, a2) -- Line: 7; types: a1: userdata, a2: string
    local success, err = pcall(function() -- Line: 8; upvalues: a1 (val), a2 (val)
        return a1[a2]
    end)

    if success then
        return (tostring(err))
    end

    return nil
end

local function dumpInstance(a1, a2) -- Line: 14; types: a1: userdata, a2: table?
    local err, success, v1, v2
    local Name = a1.Name
    local v3 = false
    local v4 = a2 or {}
    local v5 = nil
    local v6 = nil

    for i, j in v4, v5, v6 do
        success, err = pcall(function() -- Line: 8; upvalues: a1 (val), j (val)
            return a1[j]
        end)
        v1 = if not success then nil else tostring(err)

        if v1 then
            if v3 then
                v2 = Name .. ", "
            else
                v3 = true
                v2 = Name .. "   ("
            end

            Name = v2 .. j .. "=" .. v1
        end
    end

    if v3 then
        Name = Name .. ")"
    end

    return Name .. "\n"
end

function dumpInstanceTree(a1, a2, a3)
    -- Line: 38
    -- upvalues: dumpInstance (val), dumpInstanceTree (val)
    -- types: a1: userdata?, a2: table?, a3: string
    if a1 == nil then
        return a3 .. "[nil Instance]\n"
    end

    if a1.Name == nil then
        return a3 .. "[Invalid Instance]\n"
    end

    local v1 = a3 .. dumpInstance(a1, a2)

    for i, j in a1:GetChildren() do
        v1 = v1 .. dumpInstanceTree(j, a2, a3 .. "   ")
    end

    return v1
end

return function(a1, a2) -- Line: 61; upvalues: dumpInstanceTree (val); types: a1: userdata?, a2: table?
    return (dumpInstanceTree(a1, a2, ""))
end