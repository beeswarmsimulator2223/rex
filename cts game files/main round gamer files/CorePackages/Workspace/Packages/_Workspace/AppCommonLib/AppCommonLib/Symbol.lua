-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Symbol
-- Decompile time: 1.26 ms

return {
    named = function(a1) -- Line: 15
        assert(type(a1) == "string", "Symbols must be created using a string name!")

        local v1 = newproxy(true)
        local u18 = ("Symbol(%s)"):format(a1)
        local v2 = getmetatable(v1)

        function v2.__tostring() -- Line: 22; upvalues: u18 (val)
            return u18
        end

        return v1
    end,
    unnamed = function() -- Line: 33
        local v1 = newproxy(true)
        local v2 = getmetatable(v1)

        function v2.__tostring() -- Line: 36
            return "Unnamed Symbol"
        end

        return v1
    end,
}