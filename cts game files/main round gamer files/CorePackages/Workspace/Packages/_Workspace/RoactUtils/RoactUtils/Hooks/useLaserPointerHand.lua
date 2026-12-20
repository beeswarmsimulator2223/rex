-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useLaserPointerHand
-- Decompile time: 3.77 ms

local VRService = game:GetService("VRService")
local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)
local useExternalEvent = require(script.Parent.useExternalEvent)

return function() -- Line: 19; upvalues: React (val), useExternalEvent (val), VRService (val)
    local Right, Right_2 = React.useState("Right")
    useExternalEvent(
        VRService.LaserPointerTriggered,
        (React.useCallback(function(a1) -- Line: 22; upvalues: Right (val), Right_2 (val)
            if a1.KeyCode ~= Enum.KeyCode.ButtonR1
                and a1.KeyCode ~= Enum.KeyCode.ButtonR2
                and a1.KeyCode ~= Enum.KeyCode.ButtonR3
                and a1.KeyCode ~= Enum.KeyCode.ButtonA
                and a1.KeyCode ~= Enum.KeyCode.ButtonB then
                if a1.KeyCode == Enum.KeyCode.ButtonL1
                    or a1.KeyCode == Enum.KeyCode.ButtonL2
                    or a1.KeyCode == Enum.KeyCode.ButtonL3
                    or a1.KeyCode == Enum.KeyCode.ButtonX then
                    if Right ~= "Left" then
                        Right_2("Left")
                    end
                elseif a1.KeyCode == Enum.KeyCode.ButtonY and Right ~= "Left" then
                    Right_2("Left")
                end

                return
            end

            if Right ~= "Right" then
                Right_2("Right")
                return
            end

            if a1.KeyCode == Enum.KeyCode.ButtonL1
                or a1.KeyCode == Enum.KeyCode.ButtonL2
                or a1.KeyCode == Enum.KeyCode.ButtonL3
                or a1.KeyCode == Enum.KeyCode.ButtonX then
                if Right ~= "Left" then
                    Right_2("Left")
                end
            elseif a1.KeyCode == Enum.KeyCode.ButtonY and Right ~= "Left" then
                Right_2("Left")
            end
        end))
    )

    return Right
end