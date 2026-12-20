-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.KeyLabel.getVisualForKey
-- Decompile time: 0.80 ms

local Foundation = script:FindFirstAncestor("Foundation")
local UserInputService = (require(Foundation.Utility.Wrappers)).Services.UserInputService
local u11 = {}

return function(a1) -- Line: 13; upvalues: u11 (val), UserInputService (val)
    if u11[a1] then
        return u11[a1]
    end

    local ImageForKeyCode = UserInputService:GetImageForKeyCode(a1)

    if ImageForKeyCode and ImageForKeyCode ~= "" then
        return {keyVisualType = "Image", size = UDim2.fromScale(0.7, 0.7), key = ImageForKeyCode}
    end

    local v1 = UserInputService:GetStringForKeyCode(a1)
    local v2 = {keyVisualType = "String", size = UDim2.fromScale(0.8, 0.8), key = v1 or ""}
    u11[a1] = v2

    return v2
end