-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Resources.Images
-- Decompile time: 1.36 ms

local v1
local CorePackages = game:GetService("CorePackages")
local ArgCheck = require(CorePackages.Workspace.Packages.ArgCheck)
local v2 = {}

for k, v in pairs((require(script.Parent.GetImageSetData)((game:GetService("GuiService"):GetResolutionScale())))) do
    ArgCheck.isType(v, "table", "value")

    v1 = {}

    for k2, i in pairs(v) do
        if k2 ~= "ImageSet" then
            v1[k2] = i
        else
            v1.Image = string.format("rbxasset://textures/ui/ImageSet/%s.png", i)
        end
    end

    v2[k] = v1
end

local v3 = {
    __index = function(a1, a2) -- Line: 30
        error(("%q is not a valid member of Images"):format((tostring(a2))), 2)
    end,
}
setmetatable(v2, v3)

return v2