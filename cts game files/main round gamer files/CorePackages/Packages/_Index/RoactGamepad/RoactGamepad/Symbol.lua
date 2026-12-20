-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.Symbol
-- Decompile time: 0.55 ms

return {
    named = function(a1) -- Line: 16
        assert(type(a1) == "string", "Symbols must be created using a string name!")

        local v1 = newproxy(true)
        local u18 = ("Symbol(%s)"):format(a1)
        local v2 = getmetatable(v1)

        function v2.__tostring() -- Line: 23; upvalues: u18 (val)
            return u18
        end

        return v1
    end,
}