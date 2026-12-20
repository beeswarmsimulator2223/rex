-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.tryYield
-- Decompile time: 1.13 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local u13 = require(Parent.flags.getFIntUGCValidationMaxMsPerFrame)() / 1000

return function(a1) -- Line: 8; upvalues: u13 (val)
    if a1.shouldYield and u13 <= tick() - a1.lastTickSeconds then
        task.wait()

        a1.lastTickSeconds = tick()
    end
end