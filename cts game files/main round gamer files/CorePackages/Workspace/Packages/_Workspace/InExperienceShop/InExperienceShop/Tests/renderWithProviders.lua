-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Tests.renderWithProviders
-- Decompile time: 1.01 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local ReactTestingLibrary = require(Parent.Dev.ReactTestingLibrary)
local FoundationProvider = (require(Parent.Foundation)).FoundationProvider

return function(a1) -- Line: 9; upvalues: ReactTestingLibrary (val), React (val), FoundationProvider (val)
    return ReactTestingLibrary.render(
        React.createElement(
            FoundationProvider,
            {colorMode = "Dark"},
            a1
        )
    )
end