-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.getSettingsForMessage
-- Decompile time: 0.81 ms

local CorePackages = game:GetService("CorePackages")
local t = require(CorePackages.Packages.t)
local Types = require(script.Parent.Parent.Types)
local maybeAssert = require(script.Parent.maybeAssert)
local Flags = script.Parent.Parent.Parent.Parent.Flags

return function(a1, a2) -- Line: 12; upvalues: maybeAssert (val), Types (val), t (val)
    maybeAssert(Types.IChatSettings(a1))
    maybeAssert(t.optional(Types.IMessage)(a2))

    local UserSpecificSettings = a1.UserSpecificSettings

    if UserSpecificSettings and a2 then
        local v1 = UserSpecificSettings[a2.userId]

        if not v1 and a2.adornee then
            v1 = UserSpecificSettings[a2.adornee:GetFullName()]
        end

        return v1 or a1
    end

    return a1
end