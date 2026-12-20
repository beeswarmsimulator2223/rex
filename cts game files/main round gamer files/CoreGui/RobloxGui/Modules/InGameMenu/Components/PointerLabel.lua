-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PointerLabel
-- Decompile time: 2.33 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local GlobalConfig = require(Parent.GlobalConfig)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = (require(CorePackages.Packages.Foundation)).Image
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local u36 = {}
u36[Enum.UserInputType.MouseButton1] = Assets.Images.Mouse1Press
u36[Enum.UserInputType.MouseButton2] = Assets.Images.Mouse2Press
u36[Enum.UserInputType.MouseWheel] = Assets.Images.MouseWheelScroll
local u60 = t.strictInterface({
    input = t.enum(Enum.UserInputType),
    AnchorPoint = t.optional(t.Vector2),
    Position = t.optional(t.UDim2),
    LayoutOrder = t.optional(t.integer),
})

return function(a1)
    -- Line: 34
    -- upvalues: GlobalConfig (val), u60 (val), u36 (val), FFlagCoreUiMigrateUIBloxToFoundation (val), Roact (val)
    -- upvalues: Image (val), ImageSetLabel (val)
    if GlobalConfig.propValidation then
        assert((u60(a1)))
    end

    local v1 = u36[a1.input]

    if FFlagCoreUiMigrateUIBloxToFoundation then
        return Roact.createElement(
            Image,
            {
                Image = v1.Image,
                imageRect = {offset = v1.ImageRectOffset, size = v1.ImageRectSize},
                Size = UDim2.new(0, 36, 0, 36),
                Position = a1.Position,
                AnchorPoint = a1.AnchorPoint,
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    return Roact.createElement(
        ImageSetLabel,
        {
            BackgroundTransparency = 1,
            Image = v1,
            Size = UDim2.new(0, 36, 0, 36),
            Position = a1.Position,
            AnchorPoint = a1.AnchorPoint,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end