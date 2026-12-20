-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared["MemoValues.roblox"]
-- Decompile time: 0.59 ms

local u0 = {}
return {
    pack = function(...) -- Line: 22; upvalues: u0 (val)
        if select("#", ...) == 1 then
            return (...)
        end

        return (setmetatable(table.pack(...), u0))
    end,
    unpack = function(a1) -- Line: 29; upvalues: u0 (val)
        if type(a1) == "table" then
            local v1 = getmetatable(a1)

            if rawequal(v1, u0) then
                return table.unpack(a1, 1, a1.n)
            end
        end

        return a1
    end,
}