-- Script path: game:GetService("CorePackages").Packages._Index.Rodux.Rodux.loggerMiddleware
-- Decompile time: 0.87 ms

local prettyPrint = require(script.Parent.prettyPrint)
local u5 = {}
u5.outputFunction = print

function u5.middleware(a1, a2) -- Line: 10; upvalues: u5 (val), prettyPrint (val)
    return function(a1_2) -- Line: 11; upvalues: a1 (val), u5 (upval), prettyPrint (upval), a2 (val)
        local v1 = a1(a1_2)
        u5.outputFunction(("Action dispatched: %s\nState changed to: %s"):format(prettyPrint(a1_2), (prettyPrint((a2:getState())))))

        return v1
    end
end

return u5