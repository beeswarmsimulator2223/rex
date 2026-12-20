-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertView.AlertViewSoakArea
-- Decompile time: 0.81 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Roact = require(SocialLibraries.dependencies).Roact
local u14 = game:DefineFastFlag("SocialLibrariesSelectableAlertViewShim", false)
local v1 = Roact.PureComponent:extend("AlertViewSoakArea")
v1.defaultProps = {
    Visible = true,
    BackgroundTransparency = 0.75,
    BackgroundColor3 = Color3.fromRGB(255, 0, 255),
}

function v1.render(a1) -- Line: 14; upvalues: Roact (val), u14 (val)
    return Roact.createElement(
        "ImageButton",
        {
            Active = true,
            AutoButtonColor = false,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = a1.props.BackgroundTransparency,
            BackgroundColor3 = a1.props.BackgroundColor3,
            Selectable = if not u14 then nil else false,
            Visible = a1.props.Visible,
        },
        a1.props[Roact.Children]
    )
end

return v1