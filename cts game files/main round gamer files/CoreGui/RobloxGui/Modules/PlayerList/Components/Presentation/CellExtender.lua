-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Presentation.CellExtender
-- Decompile time: 1.51 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent.Parent
local createShallowEqualAndTables = require(Parent.createShallowEqualAndTables)
local FFlagPlayerListReduceRerenders = require(Parent.Flags.FFlagPlayerListReduceRerenders)
local v1 = Roact.PureComponent:extend("CellExtender")
v1.validateProps = t.strictInterface({
    layoutOrder = t.integer,
    size = t.UDim2,
    backgroundStyle = t.strictInterface({Color = t.Color3, Transparency = t.number}),
    overlayStyle = t.strictInterface({Color = t.Color3, Transparency = t.number}),
    doubleOverlay = t.boolean,
})

function v1.render(a1) -- Line: 28; upvalues: Roact (val)
    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = a1.props.layoutOrder,
            Size = a1.props.size,
            BackgroundTransparency = a1.props.backgroundStyle.Transparency,
            BackgroundColor3 = a1.props.backgroundStyle.Color,
        },
        {
            DoubleOverLay = Roact.createElement(
                "Frame",
                {
                    ZIndex = 1,
                    BorderSizePixel = 0,
                    Visible = a1.props.doubleOverlay,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = a1.props.overlayStyle.Transparency,
                    BackgroundColor3 = a1.props.overlayStyle.Color,
                }
            ),
            OverlayFrame = Roact.createElement(
                "Frame",
                {
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = a1.props.overlayStyle.Transparency,
                    BackgroundColor3 = a1.props.overlayStyle.Color,
                }
            ),
        }
    )
end

if FFlagPlayerListReduceRerenders then
    return React.memo(
        v1,
        createShallowEqualAndTables({"backgroundStyle"})
    )
end

return v1