-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.isKeyCodePressed
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local ArgCheck = require(Parent.ArgCheck)

return function(a1, ...) -- Line: 6; upvalues: ArgCheck (val)
    ArgCheck.isType(a1, "table", "isKeyCodePressed.pressedKeys")

    local v1 = {...}

    for i, v in ipairs(a1) do
        for i2, i3 in ipairs(v1) do
            if v.KeyCode == i3 then
                return true
            end
        end
    end

    return false
end