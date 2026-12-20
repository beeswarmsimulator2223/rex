-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertViews.WarningAlertView
-- Decompile time: 1.34 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local Components = SocialLibraries.Components
local ButtonType = dependencies.UIBlox.App.Button.Enum.ButtonType
local AlertViewBuilder = require(Components.AlertViewBuilder.AlertViewBuilder)
local v1 = Roact.Component:extend("WarningAlertView")
v1.defaultProps = {
    titleText = "TestTitle",
    bodyText = "TestBody",
    cancelText = "TestCancel",
    confirmText = "TestConfirm",
    failureTitleText = "failure title!",
    failureBodyText = "Thing failure!",
    failureButtonText = "failure Placeholder!",
    displayFailed = false,
    soakAreaTransparency = 0.9,
    screenSize = Vector2.new(0, 0),
    width = UDim.new(0.5, 0),
    onActivated = function() -- Line: 24
    end,
    onModalClose = function() -- Line: 25
    end,
    soakAreaColor3 = Color3.fromRGB(0, 0, 255),
}

local function No_Op() -- Line: 31
end

function v1.render(a1) -- Line: 33; upvalues: ButtonType (val), No_Op (val), Roact (val), AlertViewBuilder (val)
    local failureBodyText, failureTitleText, v1
    local props = a1.props

    if not props.displayFailed then
        failureTitleText = a1.props.titleText
        failureBodyText = a1.props.bodyText
        v1 = {
            {
                buttonType = ButtonType.Secondary,
                props = {text = props.cancelText, onActivated = No_Op},
            },
            {
                buttonType = ButtonType.PrimarySystem,
                props = {text = props.confirmText, onActivated = props.onActivated},
            },
        }
    else
        failureTitleText = a1.props.failureTitleText
        failureBodyText = a1.props.failureBodyText
        v1 = {
            {
                buttonType = ButtonType.Alert,
                props = {text = props.failureButtonText, onActivated = No_Op},
            },
        }
    end

    return Roact.createElement(
        AlertViewBuilder,
        {
            title = failureTitleText,
            bodyText = failureBodyText,
            screenSize = a1.props.screenSize,
            width = a1.props.width,
            onModalClose = a1.props.onModalClose,
            buttons = v1,
            soakAreaColor3 = props.soakAreaColor3,
            soakAreaTransparency = props.soakAreaTransparency,
        }
    )
end

return v1