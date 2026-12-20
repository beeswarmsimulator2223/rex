-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.lazyMembers
-- Decompile time: 1.16 ms

return function(a1, a2) -- Line: 7; types: a1: table, a2: table
    local function load(a1_2) -- Line: 8; upvalues: a2 (val), a1 (val); types: a1_2: string
        local v1 = a2[a1_2]()
        rawset(a1, a1_2, v1)

        return v1
    end

    local v1 = {
        __index = function(a1_2, a2_2) -- Line: 15; upvalues: a2 (val), a1 (val)
            if a2[a2_2] == nil then
                return nil
            end

            local v1 = a2[a2_2]()
            rawset(a1, a2_2, v1)

            return v1
        end,
        __iter = function(a1_2) -- Line: 21; upvalues: a2 (val), a1 (val)
            local v1

            for i in a2 do
                if rawget(a1_2, i) == nil then
                    v1 = a2[i]()
                    rawset(a1, i, v1)
                end
            end

            return next, a1_2
        end,
    }

    setmetatable(a1, v1)
end