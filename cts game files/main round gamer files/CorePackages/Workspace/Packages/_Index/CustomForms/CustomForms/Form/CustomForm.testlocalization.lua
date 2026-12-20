-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Form["CustomForm.testlocalization"]
-- Decompile time: 0.49 ms

local u0 = {["Feature.CustomForms.Label.Percent"] = "{number}%"}
return {
    Format = function(a1, a2, a3) -- Line: 8; upvalues: u0 (val); types: a2: string, a3: table?
        return (string.gsub(
            u0[a2] or a2,
            "{(%w+)}",
            function(a1) -- Line: 11; upvalues: a3 (val); types: a1: string
                if a3 and a3[a1] ~= nil then
                    return (tostring(a3[a1]))
                end

                return "{" .. a1 .. "}"
            end
        ))
    end,
    GetLocale = function() -- Line: 16
        return "en-us"
    end,
}