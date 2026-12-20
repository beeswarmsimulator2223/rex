-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiActionParams
-- Decompile time: 3.04 ms

return {
    getStringParam = function(a1, a2, a3) -- Line: 7; types: a1: table, a2: string, a3: string?
        local v1 = a1[a2]

        if typeof(v1) == "string" then
            return v1
        end

        return a3
    end,
    getBooleanParam = function(a1, a2, a3) -- Line: 12; types: a1: table, a2: string, a3: boolean
        local v1 = a1[a2]

        if typeof(v1) == "boolean" then
            return v1
        end

        return a3
    end,
    getCallbackParam = function(a1, a2, a3) -- Line: 17; types: a1: table, a2: string, a3: function?
        local u3 = a1[a2]

        if typeof(u3) ~= "function" then
            return a3
        end

        return function() -- Line: 23; upvalues: u3 (val)
            u3()
        end
    end,
}