-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.assertEqual
-- Decompile time: 0.76 ms

local Parent = script.Parent
return function(a1, a2, a3) -- Line: 12; upvalues: Parent (val); types: a3: string?
    if a1 ~= a2 then
        (require(Parent.Error).new("AssertError", a3 or ("Left \"%*\" does not equal right \"%*\""):format(a1, a2))):throw({left = a1, right = a2})
    end
end