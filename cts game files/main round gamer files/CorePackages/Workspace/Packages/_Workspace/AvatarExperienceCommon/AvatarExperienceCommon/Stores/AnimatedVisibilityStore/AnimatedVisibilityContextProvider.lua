-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.AnimatedVisibilityStore.AnimatedVisibilityContextProvider
-- Decompile time: 2.71 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local React = require(Parent.React)
local createAnimatedVisibilityStore = require(script.Parent.createAnimatedVisibilityStore)
local AnimatedVisibilityContext = require(script.Parent.AnimatedVisibilityContext)

return function(a1)
    -- Line: 14
    -- upvalues: React (val), createAnimatedVisibilityStore (val), AnimatedVisibilityContext (val)
    -- types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 15; upvalues: createAnimatedVisibilityStore (upval), a1 (val)
            return createAnimatedVisibilityStore(a1.initialRatio)
        end,
        {}
    )
    local v1 = {u5}

    React.useEffect(
        function() -- Line: 19; upvalues: u5 (val)
            return function() -- Line: 20; upvalues: u5 (upval)
                u5.destroy()
            end
        end,
        v1
    )

    return React.createElement(
        AnimatedVisibilityContext.Provider,
        {value = {animatedMenusStore = u5}},
        a1.children
    )
end