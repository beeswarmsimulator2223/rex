-- Script path: game:GetService("CorePackages").Packages._Index.FoundationImages.FoundationImages.getResolutionScale
-- Decompile time: 0.87 ms

local GuiService = game:GetService("GuiService")
local success, err = pcall(GuiService.GetResolutionScale, GuiService)
local GetImageSetData = require(script.Parent.Generated.GetImageSetData)

if not success then
    err = 1
end

if GuiService:IsTenFootInterface() then
    err = 3
end

return function() -- Line: 18; upvalues: GetImageSetData (val), err (ref)
    local v1
    _, v1 = GetImageSetData(err)

    return v1
end