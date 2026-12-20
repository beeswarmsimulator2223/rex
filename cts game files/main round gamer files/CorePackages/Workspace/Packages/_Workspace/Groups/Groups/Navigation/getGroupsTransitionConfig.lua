-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Navigation.getGroupsTransitionConfig
-- Decompile time: 0.91 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
return function() -- Line: 11; upvalues: UserGameSettings (val)
    if UserGameSettings.ReducedMotion then
        return {transitionSpec = {frequency = 1000000, dampingRatio = 1}}
    end

    return {}
end