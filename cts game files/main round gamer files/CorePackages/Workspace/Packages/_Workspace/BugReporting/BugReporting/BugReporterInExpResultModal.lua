-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.BugReporterInExpResultModal
-- Decompile time: 3.94 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useCurrentCamera = require(Parent.RobloxAppHooks).useCurrentCamera
local BugReporterInExpBackdrop = require(script.Parent.BugReporterInExpBackdrop)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local useStyle = UIBlox.Core.Style.useStyle
local normalizeFontFace = Foundation.Utility.normalizeFontFace

return function(a1)
    -- Line: 26
    -- upvalues: useStyle (val), useCurrentCamera (val), useLocalization (val), React (val)
    -- upvalues: BugReporterInExpBackdrop (val), PartialPageModal (val), ButtonType (val), normalizeFontFace (val)
    -- types: a1: table
    local Tokens = useStyle().Tokens
    local v1 = useCurrentCamera()
    local v2 = useLocalization({
        title = "Feature.InAppBugReporting.Message.Title",
        success = "Feature.InAppBugReporting.Message.ToastSuccess",
        failure = "Feature.InAppBugReporting.Message.ToastFailure",
        ok = "CommonUI.Controls.Action.OK",
    })
    local Size_600 = Tokens.Size.Size_600
    local createElement = React.createElement
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {
        marginSize = 0,
        title = v2.title,
        screenSize = Vector2.new(math.floor(v1.ViewportSize.X), (math.floor(v1.ViewportSize.Y))),
        buttonStackProps = {
            buttons = {
                {
                    buttonType = ButtonType.PrimaryContextual,
                    props = {onActivated = a1.onClose, text = v2.ok},
                },
            },
        },
        onCloseClicked = a1.onClose,
    }
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
        FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
        TextSize = Tokens.Typography.BodyLarge.FontSize,
        TextColor3 = Tokens.Color.Content.Emphasis.Color3,
        TextTransparency = Tokens.Color.Content.Emphasis.Transparency,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local success = if not a1.succeeded then v2.failure else v2.success
    v6.Text = success
    v5.Message = createElement_3(
        "TextLabel",
        v6,
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, Size_600),
                    PaddingBottom = UDim.new(0, Size_600),
                    PaddingLeft = UDim.new(0, Size_600),
                    PaddingRight = UDim.new(0, Size_600),
                }
            ),
        }
    )
    v3.Modal = createElement_2(PartialPageModal, v4, v5)

    return createElement(BugReporterInExpBackdrop, nil, v3)
end