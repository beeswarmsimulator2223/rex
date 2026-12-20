-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SplashScreenManager.SplashScreenManager.useIsFPSAtTarget
-- Decompile time: 2.19 ms

local Parent = (script:FindFirstAncestor("SplashScreenManager")).Parent
local React = require(Parent.React)
local SplashScreenManager = require(script.Parent.SplashScreenManager)

return function() -- Line: 9; upvalues: React (val), SplashScreenManager (val)
    local v1, u6 = React.useState(SplashScreenManager.isFPSAtTarget())
    local v2 = {u6}
    local u12 = React.useCallback(
        function(a1) -- Line: 11; upvalues: u6 (val)
            u6(a1)
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 15; upvalues: SplashScreenManager (upval), u12 (val)
            SplashScreenManager.addStatusChangeListener(u12)
            return function() -- Line: 17; upvalues: SplashScreenManager (upval), u12 (upval)
                SplashScreenManager.removeStatusChangeListener(u12)
            end
        end,
        {}
    )

    return v1
end