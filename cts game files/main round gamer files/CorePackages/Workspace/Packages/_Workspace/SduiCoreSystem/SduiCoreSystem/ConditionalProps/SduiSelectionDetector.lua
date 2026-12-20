-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ConditionalProps.SduiSelectionDetector
-- Decompile time: 2.07 ms

local Parent = (script:FindFirstAncestor("SduiCoreSystem")).Parent
local React = require(Parent.React)

return React.memo(function(a1) -- Line: 10; upvalues: React (val); types: a1: table
    local guiObject = a1.guiObject
    local setSelected = a1.setSelected
    local v1 = {guiObject, setSelected}

    React.useEffect(
        function() -- Line: 14; upvalues: guiObject (val), setSelected (val)
            local u0 = {}

            if guiObject then
                table.insert(
                    u0,
                    (guiObject.SelectionGained:Connect(function() -- Line: 19; upvalues: setSelected (upval)
                        setSelected(true)
                    end))
                )

                table.insert(
                    u0,
                    (guiObject.SelectionLost:Connect(function() -- Line: 25; upvalues: setSelected (upval)
                        setSelected(false)
                    end))
                )
            end

            return function() -- Line: 30; upvalues: u0 (val)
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