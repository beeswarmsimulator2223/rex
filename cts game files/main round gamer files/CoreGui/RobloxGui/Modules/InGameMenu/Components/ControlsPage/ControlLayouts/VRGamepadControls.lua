-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlLayouts.VRGamepadControls
-- Decompile time: 3.54 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local InGameMenu = script:FindFirstAncestor("InGameMenu")
local Array = (require(CorePackages.Packages.LuauPolyfill)).Array
local ControlLayoutContainer = require(script.Parent.Parent.ControlLayoutContainer)
local ThemedTextLabel = require(InGameMenu.Components.ThemedTextLabel)
local Assets = require(InGameMenu.Resources.Assets)
local Controls = require(InGameMenu.Resources.Controls)
local React = require(CorePackages.Packages.React)
local withLocalization = require(InGameMenu.Localization.withLocalization)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = (require(CorePackages.Packages.Foundation)).Image
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local u61 = {
    ResetCameraLabel = "CoreScripts.InGameMenu.Controls.ResetCameraLabel",
    MenuLabel = "CoreScripts.InGameMenu.Controls.MenuLabel",
    SelectItemLabel = "CoreScripts.InGameMenu.Controls.SelectItemLabel",
    BackExitLabel = "CoreScripts.InGameMenu.Controls.BackExitLabel",
    FirstPersonCameraLabel = "CoreScripts.InGameMenu.Controls.FirstPersonCameraLabel",
    JumpSelectLabel = "CoreScripts.InGameMenu.Controls.JumpSelectLabel",
}

return function(a1)
    -- Line: 43
    -- upvalues: Roact (val), ControlLayoutContainer (val), FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val)
    -- upvalues: ImageSetLabel (val), Assets (val), React (val), Array (val), Controls (val), u61 (val)
    -- upvalues: withLocalization (val), ThemedTextLabel (val)
    local createElement = Roact.createElement
    local v1 = {}
    local createElement_2 = Roact.createElement
    local v2 = {
        BackgroundTransparency = if not FFlagCoreUiMigrateUIBloxToFoundation then 1 else nil,
        backgroundStyle = if not FFlagCoreUiMigrateUIBloxToFoundation then nil else {Transparency = 1},
        Image = Assets.Images.GamepadQuest,
        Size = UDim2.new(1, 0, 0.6, 0),
        Position = UDim2.new(0.5, 16.5, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        SizeConstraint = Enum.SizeConstraint.RelativeXX,
        testId = if not FFlagCoreUiMigrateUIBloxToFoundation then nil else "VRGamepadInstructions",
    }
    local v3 = if not FFlagCoreUiMigrateUIBloxToFoundation then "data-testid=VRGamepadInstructions" else nil
    v2[React.Tag] = v3
    v1.GamepadImage = createElement_2(
        if not FFlagCoreUiMigrateUIBloxToFoundation then ImageSetLabel else Image,
        v2,
        {
            (Array.map(
                Controls.questGamepadLabels,
                function(a1, a2)
                    -- Line: 58
                    -- upvalues: u61 (upval), withLocalization (upval), Roact (upval), ThemedTextLabel (upval)
                    return withLocalization({u61[a1.labelKey]})(function(a1_2)
                        -- Line: 61
                        -- upvalues: Roact (upval), ThemedTextLabel (upval), a1 (val), a2 (val)
                        local createElement = Roact.createElement
                        local v1 = ThemedTextLabel
                        local v2 = {
                            fontKey = "Header2",
                            themeKey = "TextEmphasis",
                            TextScaled = true,
                            key = a1.labelKey,
                        }
                        local xAlignment = a1.xAlignment or Enum.TextXAlignment.Right
                        v2.TextXAlignment = xAlignment
                        v2.Size = UDim2.new(a1.width, 0, 0.026, 0)
                        v2.Text = a1_2[1]
                        v2.LayoutOrder = a2
                        v2.Position = UDim2.new(a1.xPosition, 0, a1.yPosition, 0)

                        return createElement(v1, v2)
                    end)
                end
            )),
        }
    )

    return createElement(
        ControlLayoutContainer,
        {titleText = "CoreScripts.InGameMenu.Controls.GamepadTitle"},
        v1
    )
end