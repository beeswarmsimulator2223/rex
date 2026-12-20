-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.OpenMenuButton
-- Decompile time: 1.32 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local GlobalConfig = require(Parent.GlobalConfig)
local u28 = t.strictInterface({onClick = t.callback})

return function(a1)
    -- Line: 24
    -- upvalues: GlobalConfig (val), u28 (val), Roact (val), ImageSetButton (val), Assets (val)
    if GlobalConfig.propValidation then
        assert((u28(a1)))
    end

    local createElement = Roact.createElement
    local v1 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Image = Assets.Images.RobloxLogo,
        Position = UDim2.new(0, 50, 0.5, 0),
        Size = UDim2.new(0, 32, 0, 32),
    }
    v1[Roact.Event.Activated] = a1.onClick

    return createElement(ImageSetButton, v1)
end