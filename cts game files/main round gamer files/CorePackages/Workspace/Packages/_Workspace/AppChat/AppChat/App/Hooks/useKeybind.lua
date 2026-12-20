-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Hooks.useKeybind
-- Decompile time: 1.44 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local useExternalEvent = require(Parent.RoactUtils).Hooks.useExternalEvent

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: useExternalEvent (val), UserInputService (val), Cryo (val)
    -- types: a1: table, a2: function, a3: table
    local v1 = {a1}
    local v2 = {a2}

    useExternalEvent(
        UserInputService.InputBegan,
        function(a1_2) -- Line: 16; upvalues: a1 (val), a2 (val); types: a1_2: userdata
            if a1_2.KeyCode == a1.keyCode then
                if a1.modifierKey == nil or a1_2:IsModifierKeyDown(a1.modifierKey) then
                    a2()
                end
            end
        end,
        Cryo.List.join(v1, v2, a3)
    )
end