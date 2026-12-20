-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.createMockMessage
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Dictionary = (require(Parent.llama)).Dictionary
local u10 = 0

return function(a1) -- Line: 7; upvalues: u10 (ref), Dictionary (val)
    u10 = u10 + 1
    return Dictionary.join(
        {
            name = "Foo",
            userId = "1",
            text = "Hello, World!",
            id = tostring(u10),
            timestamp = u10,
        },
        a1
    )
end