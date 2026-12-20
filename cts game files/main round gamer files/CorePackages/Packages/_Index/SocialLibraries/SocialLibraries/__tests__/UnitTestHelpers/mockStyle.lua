-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.UnitTestHelpers.mockStyle
-- Decompile time: 0.56 ms

local dependencies = require(script.Parent.Parent.Parent.dependencies)
local UIBlox = dependencies.UIBlox
local Roact = dependencies.Roact

return function(a1) -- Line: 5; upvalues: Roact (val), UIBlox (val)
    return Roact.createElement(
        UIBlox.App.Style.AppStyleProvider,
        {style = {themeName = "Dark", fontName = "Gotham"}},
        {TestElement = a1}
    )
end