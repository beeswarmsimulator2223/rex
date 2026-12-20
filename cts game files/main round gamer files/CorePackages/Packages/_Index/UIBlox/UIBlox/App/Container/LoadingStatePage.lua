-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.LoadingStatePage
-- Decompile time: 0.68 ms

local Parent = script.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local Foundation = require(Parent.Foundation)
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize
local v1 = Roact.PureComponent:extend("LoadingStatePage")

function v1.render(a1) -- Line: 13; upvalues: Roact (val), Loading (val), IconSize (val)
    return Roact.createElement(
        Loading,
        {
            size = IconSize.Medium,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
    )
end

return v1