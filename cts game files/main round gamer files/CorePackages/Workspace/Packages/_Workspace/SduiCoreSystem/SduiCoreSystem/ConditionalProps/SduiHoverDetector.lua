-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ConditionalProps.SduiHoverDetector
-- Decompile time: 2.83 ms

local Parent = script:FindFirstAncestor("SduiCoreSystem").Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local GetInputModeStore = Responsive.GetInputModeStore

return React.memo(function(a1)
    -- Line: 12
    -- upvalues: React (val), GetInputModeStore (val), Responsive (val)
    -- types: a1: table
    local guiObject = a1.guiObject
    local v1 = {guiObject}

    React.useEffect(
        function() -- Line: 18; upvalues: guiObject (val), GetInputModeStore (upval), Responsive (upval), a1 (val)
            local u0 = {}

            if guiObject then
                table.insert(
                    u0,
                    (guiObject.MouseEnter:Connect(function()
                        -- Line: 23
                        -- upvalues: GetInputModeStore (upval), Responsive (upval), a1 (upval)
                        if (GetInputModeStore(false).getLastInputType(false))
                            == Responsive.Input.Pointer then
                            a1.setHovered(true)
                        end
                    end))
                )

                table.insert(
                    u0,
                    (guiObject.MouseLeave:Connect(function() -- Line: 33; upvalues: a1 (upval)
                        a1.setHovered(false)
                    end))
                )
            end

            return function() -- Line: 38; upvalues: u0 (val)
                for i, j in u0 do
                    if j then
                        j:Disconnect()
                    end
                end
            end
        end,
        v1
    )
end)