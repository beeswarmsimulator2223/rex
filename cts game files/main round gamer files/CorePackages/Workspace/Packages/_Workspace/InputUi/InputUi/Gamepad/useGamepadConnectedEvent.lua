-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InputUi.InputUi.Gamepad.useGamepadConnectedEvent
-- Decompile time: 1.37 ms

local Parent = (script:FindFirstAncestor("InputUi")).Parent
local React = require(Parent.React)
local MemStorageService = game:GetService("MemStorageService")

return function(a1, a2)
    -- Line: 12
    -- upvalues: React (val), MemStorageService (val)
    -- types: a1: function, a2: function
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 13; upvalues: MemStorageService (upval), a2 (val), a1 (val)
            local u5 = MemStorageService:BindAndFire(
                "ActiveGamepadConnected",
                function(a1_2) -- Line: 14; upvalues: a2 (upval), a1 (upval)
                    if a1_2 == "false" then
                        a2()
                        return
                    end

                    a1()
                end
            )
            return function() -- Line: 22; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v1
    )
end