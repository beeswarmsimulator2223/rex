-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.UnitTestHelpers.mockNavigation
-- Decompile time: 0.70 ms

local dependencies = require(script.Parent.Parent.Parent.dependencies)
local Roact = dependencies.Roact
local RoactNavigation = dependencies.RoactNavigation
local u9 = {state = {routeName = "", key = "", params = {}}}

function u9.dispatch() -- Line: 11
end

function u9.goBack() -- Line: 12
end

function u9.addListener() -- Line: 13
end

function u9.isFocused() -- Line: 14
end

function u9.setParams() -- Line: 15
end

function u9.getParam() -- Line: 16
end

return function(a1) -- Line: 19; upvalues: Roact (val), RoactNavigation (val), u9 (val)
    return Roact.createElement(
        RoactNavigation.Provider,
        {value = u9},
        {Element = a1}
    )
end