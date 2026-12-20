-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.statusCodeActions
-- Decompile time: 1.43 ms

require(script.Parent.types)

local u5 = {}

return {
    add = function(a1, a2) -- Line: 11; upvalues: u5 (ref); types: a1: number, a2: function
        local v1 = u5[a1]

        if v1 == nil then
            u5[a1] = {}
        end

        table.insert(v1, a2)
    end,
    remove = function(a1, a2) -- Line: 21; upvalues: u5 (ref); types: a1: number, a2: function
        local v1 = u5[a1]

        if v1 == nil then
            return
        end

        for i, j in v1 do
            if j == a2 then
                table.remove(v1, i)
                break
            end
        end

        if #v1 == 0 then
            u5[a1] = nil
        end
    end,
    clear = function() -- Line: 37; upvalues: u5 (ref)
        u5 = {}
    end,
    snapshot = function() -- Line: 42; upvalues: u5 (ref)
        local v1

        if next(u5) == nil then
            return nil
        end

        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in u5, v3, v4 do
            v1 = {}

            for k = #j, 1, -1 do
                table.insert(v1, j[k])
            end

            v2[i] = v1
        end

        return v2
    end,
}