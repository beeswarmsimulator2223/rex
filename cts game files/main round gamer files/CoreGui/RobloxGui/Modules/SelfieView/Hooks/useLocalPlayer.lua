-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Hooks.useLocalPlayer
-- Decompile time: 1.01 ms

local Packages = (game:GetService("CorePackages")).Packages
local React = require(Packages.React)
local Players = game:GetService("Players")

return function() -- Line: 8; upvalues: React (val), Players (val)
    return React.useMemo(function() -- Line: 9; upvalues: Players (upval)
        local LocalPlayer = Players.LocalPlayer

        while not LocalPlayer do
            Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

            LocalPlayer = Players.LocalPlayer
        end

        assert(LocalPlayer ~= nil)

        return LocalPlayer
    end)
end