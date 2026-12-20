-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Internal.createDebugLogger
-- Decompile time: 1.65 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DebugFlags = require(ViewRecycler.Internal.DebugFlags)

return function(a1) -- Line: 7; upvalues: DebugFlags (val); types: a1: string
    return function(a1_2, ...) -- Line: 8; upvalues: DebugFlags (upval), a1 (val)
        if not DebugFlags.shouldLog then
            return
        end

        if typeof(a1_2) == "string" then
            print((("[%*] %*"):format(a1, (string.format(a1_2, ...)))))
            return
        end

        print(("[%*]"):format(a1), a1_2(...))
    end
end