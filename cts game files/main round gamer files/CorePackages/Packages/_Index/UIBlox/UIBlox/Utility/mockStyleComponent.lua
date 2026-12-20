-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.mockStyleComponent
-- Decompile time: 1.41 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Parent.Roact)
local AppStyleProvider = require(Parent.App.Style.AppStyleProvider)
local FoundationProvider = require(Parent.Parent.Foundation).FoundationProvider

require(Parent.App.Style.StyleTypes)

return function(a1, a2) -- Line: 11; upvalues: Roact (val), FoundationProvider (val), AppStyleProvider (val)
    return Roact.createElement(
        FoundationProvider,
        {
            theme = "Dark",
            preferences = if not a2 then
                nil
            else
                {
                    reducedMotion = a2.reducedMotion,
                    preferredTransparency = a2.preferredTransparency,
                },
        },
        Roact.createElement(
            AppStyleProvider,
            {style = {themeName = "Dark", fontName = "Gotham", settings = a2}},
            {
                Content = Roact.createElement(
                    "Frame",
                    {Size = UDim2.new(1, 0, 1, 0)},
                    a1
                ),
            }
        )
    )
end