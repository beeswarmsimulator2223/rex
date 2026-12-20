-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlLayouts.GamepadControls
-- Decompile time: 3.73 ms

local UserInputService = game:GetService("UserInputService")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Parent = script.Parent.Parent.Parent.Parent
local ControlLayoutContainer = require(script.Parent.Parent.ControlLayoutContainer)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local Assets = require(Parent.Resources.Assets)
local Controls = require(Parent.Resources.Controls)
local React = require(CorePackages.Packages.React)
local withLocalization = require(Parent.Localization.withLocalization)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = (require(CorePackages.Packages.Foundation)).Image
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local u65 = #Controls.gamepadLabels.right * 43 + 62

local function verticalControlsList(a1)
    -- Line: 47
    -- upvalues: withLocalization (val), Roact (val), ThemedTextLabel (val)
    return withLocalization(a1.controls)(function(a1_2)
        -- Line: 48
        -- upvalues: Roact (upval), ThemedTextLabel (upval), a1 (val)
        local v1
        local v2 = {
            ListLayout = Roact.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 21)}
            ),
        }

        for i, v in ipairs(a1_2) do
            v1 = "controlLabel_" .. i
            v2[v1] = (Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Header2",
                    themeKey = "TextEmphasis",
                    TextXAlignment = a1.TextXAlignment,
                    Size = UDim2.new(0, 1, 0, 22),
                    Text = v,
                    LayoutOrder = i,
                }
            ))
        end

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Position = a1.Position,
                Size = UDim2.new(0, 0, 1, 0),
            },
            v2
        )
    end)
end

return function(a1)
    -- Line: 76
    -- upvalues: UserInputService (val), Roact (val), ControlLayoutContainer (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), ImageSetLabel (val), Assets (val), React (val)
    -- upvalues: verticalControlsList (val), Controls (val), u65 (val)
    local Platform = UserInputService:GetPlatform()
    local v1 = true

    if Platform ~= Enum.Platform.XBox360 then
        v1 = Platform == Enum.Platform.XBoxOne
    end

    local createElement = Roact.createElement
    local v2 = {
        titleText = "CoreScripts.InGameMenu.Controls.GamepadTitle",
        closeButtonRef = a1.closeButtonRef,
    }
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {BackgroundTransparency = if not FFlagCoreUiMigrateUIBloxToFoundation then 1 else nil}
    v4.backgroundStyle = if not FFlagCoreUiMigrateUIBloxToFoundation then nil else {Transparency = 1}
    local GamepadXbox = v1 and Assets.Images.GamepadXbox or Assets.Images.Gamepad
    v4.Image = GamepadXbox
    v4.Size = UDim2.new(0, 473, 0, 465)
    v4.Position = UDim2.new(0.5, 16.5, 0.5, 0)
    v4.AnchorPoint = Vector2.new(0.5, 0.5)
    v4.testId = if not FFlagCoreUiMigrateUIBloxToFoundation then nil else "GamepadInstructions"
    local v5 = if not FFlagCoreUiMigrateUIBloxToFoundation then "data-testid=GamepadInstructions" else nil
    v4[React.Tag] = v5
    v3.GamepadImage = createElement_2(
        if not FFlagCoreUiMigrateUIBloxToFoundation then ImageSetLabel else Image,
        v4,
        {
            LeftControlsList = Roact.createElement(
                verticalControlsList,
                {
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Position = UDim2.new(0, -26, 0, 62),
                    controls = Controls.gamepadLabels.left,
                }
            ),
            RightControlsList = Roact.createElement(
                verticalControlsList,
                {
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(1, -7, 0, 62),
                    controls = Controls.gamepadLabels.right,
                }
            ),
            RightIconsControlslIst = Roact.createElement(
                verticalControlsList,
                {
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(1, 26, 0, u65),
                    controls = Controls.gamepadLabels.camera,
                }
            ),
        }
    )

    return createElement(ControlLayoutContainer, v2, v3)
end