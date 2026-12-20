-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.validateMessage
-- Decompile time: 0.58 ms

local CorePackages = game:GetService("CorePackages")
local t = require(CorePackages.Packages.t)
local Constants = require(script.Parent.Parent.Constants)
local maybeAssert = require(script.Parent.maybeAssert)

return function(a1) -- Line: 15; upvalues: maybeAssert (val), t (val), Constants (val)
    maybeAssert(t.string(a1))

    if utf8.len(a1) == nil then
        return false
    end

    local v1 = utf8.len(utf8.nfcnormalize(a1))

    if Constants.MAX_MESSAGE_LENGTH < v1 then
        return false, v1
    end

    return true
end