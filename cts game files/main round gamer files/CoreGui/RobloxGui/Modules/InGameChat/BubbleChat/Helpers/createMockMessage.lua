-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.createMockMessage
-- Decompile time: 0.69 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local u9 = 0

return function(a1) -- Line: 7; upvalues: u9 (ref), Cryo (val)
    u9 = u9 + 1
    return Cryo.Dictionary.join(
        {
            name = "Foo",
            userId = "1",
            text = "Hello, World!",
            id = tostring(u9),
            timestamp = u9,
        },
        a1
    )
end