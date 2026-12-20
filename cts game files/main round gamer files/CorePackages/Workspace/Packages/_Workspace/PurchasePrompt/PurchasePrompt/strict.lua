-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.strict
-- Decompile time: 0.87 ms

local function invalidKey(a1, a2) -- Line: 7
    error(("%q (%s) is not a valid member of %s"):format(tostring(a2), typeof(a2), (tostring(a1))), 2)
end

return function(a1, a2) -- Line: 13; upvalues: invalidKey (val)
    return (setmetatable(
        a1,
        {
            __index = invalidKey,
            __newindex = invalidKey,
            __tostring = function() -- Line: 17; upvalues: a2 (val)
                return a2
            end,
        }
    ))
end