-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.usePlayShutterSound
-- Decompile time: 1.76 ms

local Parent = script.Parent.Parent.Parent
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local React = require(Parent.React)

return function() -- Line: 13; upvalues: React (val), RobloxGui (val)
    local u3 = React.useRef(nil)
    React.useEffect(
        function() -- Line: 16; upvalues: RobloxGui (upval), u3 (val)
            local Sound = Instance.new("Sound")
            Sound.Name = "ShutterSound"
            Sound.Parent = RobloxGui
            Sound.Volume = 1

            if not _G.__TEST_SUITE_PACKAGE__ and not _G.__TESTEZ_RUNNING_TEST__ then
                Sound.SoundId = "rbxassetid://10066921516"
            end

            u3.current = Sound

            return function() -- Line: 27; upvalues: u3 (upval), Sound (val)
                u3.current = nil
                Sound:Destroy()
            end
        end,
        {}
    )

    return (React.useCallback(
        function() -- Line: 33; upvalues: u3 (val)
            if u3.current then
                u3.current:Play()
            end
        end,
        {}
    ))
end