-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.AssetImage
-- Decompile time: 2.17 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local Cryo = InGameMenuDependencies.Cryo
local UIBlox = InGameMenuDependencies.UIBlox
local Parent_2 = script.Parent.Parent
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Assets = require(Parent_2.Resources.Assets)

local function makeAssetImageComponent(a1) -- Line: 20; upvalues: Roact (val), Assets (val), Cryo (val)
    return Roact.forwardRef(function(a1_2, a2)
        -- Line: 21
        -- upvalues: Assets (upval), Cryo (upval), Roact (upval), a1 (val)
        local imageKey = a1_2.imageKey
        local v1 = Assets.Images[imageKey]

        return Roact.createElement(
            a1,
            Cryo.Dictionary.join(
                Cryo.Dictionary.join(
                    a1_2,
                    {imageKey = Cryo.None},
                    if typeof(v1) ~= "string" then v1 else {Image = v1},
                    {BackgroundTransparency = 1}
                ),
                {[Roact.Ref] = a2}
            )
        )
    end)
end

return {
    Label = Roact.forwardRef(function(a1, a2)
        -- Line: 21
        -- upvalues: Assets (val), Cryo (val), Roact (val), ImageSetLabel (val)
        local v1 = Assets.Images[a1.imageKey]
        return Roact.createElement(
            ImageSetLabel,
            Cryo.Dictionary.join(
                Cryo.Dictionary.join(
                    a1,
                    {imageKey = Cryo.None},
                    if typeof(v1) ~= "string" then v1 else {Image = v1},
                    {BackgroundTransparency = 1}
                ),
                {[Roact.Ref] = a2}
            )
        )
    end),
    Button = Roact.forwardRef(function(a1, a2)
        -- Line: 21
        -- upvalues: Assets (val), Cryo (val), Roact (val), ImageSetButton (val)
        local v1 = Assets.Images[a1.imageKey]
        return Roact.createElement(
            ImageSetButton,
            Cryo.Dictionary.join(
                Cryo.Dictionary.join(
                    a1,
                    {imageKey = Cryo.None},
                    if typeof(v1) ~= "string" then v1 else {Image = v1},
                    {BackgroundTransparency = 1}
                ),
                {[Roact.Ref] = a2}
            )
        )
    end),
}