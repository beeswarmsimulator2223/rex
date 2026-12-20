-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.StoryMiddleware
-- Decompile time: 1.01 ms

local dependencies = require(script.Parent.dependencies)
local Roact = dependencies.Roact
local AppStyleProvider = dependencies.UIBlox.App.Style.AppStyleProvider
local u10 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return function(a1) -- Line: 21; upvalues: Roact (val), AppStyleProvider (val), u10 (val)
    return function(a1_2) -- Line: 22; upvalues: Roact (upval), AppStyleProvider (upval), u10 (upval), a1 (val)
        local createElement = Roact.createElement
        local v1 = AppStyleProvider
        local v2 = {}
        local Default = a1_2 and u10[a1_2.theme] or u10.Default
        v2.style = Default

        return createElement(
            v1,
            v2,
            {Child = Roact.createElement(a1, a1_2)}
        )
    end
end