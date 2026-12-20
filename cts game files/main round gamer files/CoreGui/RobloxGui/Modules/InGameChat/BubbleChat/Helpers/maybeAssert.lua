-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.maybeAssert
-- Decompile time: 0.30 ms

local GlobalConfig = require(script.Parent.Parent.GlobalConfig)
return function(...) -- Line: 4; upvalues: GlobalConfig (val)
    if GlobalConfig.actionValidation then
        return assert(...)
    end
end