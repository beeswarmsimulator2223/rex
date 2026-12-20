-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertViews.InfoAlertView
-- Decompile time: 1.21 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local Components = SocialLibraries.Components
local ButtonType = dependencies.UIBlox.App.Button.Enum.ButtonType
local AlertViewBuilder = require(Components.AlertViewBuilder.AlertViewBuilder)
local v1 = Roact.Component:extend("InfoAlertView")
v1.defaultProps = {
    titleText = "TestTitle",
    bodyText = "TestBody",
    confirmText = "TestConfirm",
    soakAreaTransparency = 0.9,
    width = UDim.new(0.5, 0),
    screenSize = Vector2.new(0, 0),
    onModalClose = function() -- Line: 18
    end,
    soakAreaColor3 = Color3.fromRGB(0, 0, 255),
}

function v1.render(a1) -- Line: 24; upvalues: Roact (val), AlertViewBuilder (val), ButtonType (val)
    local props = a1.props
    return Roact.createElement(
        AlertViewBuilder,
        {
            title = props.titleText,
            bodyText = props.bodyText,
            width = props.width,
            screenSize = props.screenSize,
            onModalClose = props.onModalClose,
            buttons = {
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {text = props.confirmText, onActivated = props.onModalClose},
                },
            },
            soakAreaColor3 = props.soakAreaColor3,
            soakAreaTransparency = props.soakAreaTransparency,
        }
    )
end

return v1