-- Script path: game:GetService("CorePackages").Packages._Index.Symbol.Symbol.Symbol
-- Decompile time: 0.39 ms

return {
    new = function(a1) -- Line: 29; types: a1: string?
        local v1 = newproxy(true)
        local u10 = "Symbol()"

        if a1 then
            u10 = ("Symbol(%s)"):format(a1)
        end

        local v2 = getmetatable(v1)

        function v2.__tostring() -- Line: 37; upvalues: u10 (ref)
            return u10
        end

        return v1
    end,
}