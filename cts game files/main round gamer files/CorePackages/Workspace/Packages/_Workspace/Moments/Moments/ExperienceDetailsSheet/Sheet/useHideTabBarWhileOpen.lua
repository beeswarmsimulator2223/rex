-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.ExperienceDetailsSheet.Sheet.useHideTabBarWhileOpen
-- Decompile time: 1.56 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)
local AppTabBarRodux = require(Parent.AppTabBarRodux)
local useDispatch = (require(Parent.RoactUtils)).Hooks.RoactRodux.useDispatch
local SetTabBarVisible = AppTabBarRodux.Actions.SetTabBarVisible

return function(a1)
    -- Line: 22
    -- upvalues: useDispatch (val), React (val), SetTabBarVisible (val)
    -- types: a1: boolean
    local u2 = useDispatch()
    local v1 = {a1, u2}

    React.useEffect(
        function() -- Line: 27; upvalues: a1 (val), u2 (val), SetTabBarVisible (upval)
            if a1 then
                u2(SetTabBarVisible(false))
            end

            return function() -- Line: 32; upvalues: a1 (upval), u2 (upval), SetTabBarVisible (upval)
                if a1 then
                    u2(SetTabBarVisible(true))
                end
            end
        end,
        v1
    )
end