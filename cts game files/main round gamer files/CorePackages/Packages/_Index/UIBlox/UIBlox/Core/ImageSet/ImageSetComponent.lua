-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.ImageSet.ImageSetComponent
-- Decompile time: 1.27 ms

local createImageSetComponent = require(script.Parent.createImageSetComponent)
local Parent_2 = script.Parent.Parent.Parent
local ImagesResolutionScale = require(Parent_2.App.ImageSet.Images).ImagesResolutionScale

return {
    Button = createImageSetComponent("ImageButton", ImagesResolutionScale),
    Label = createImageSetComponent("ImageLabel", ImagesResolutionScale),
}