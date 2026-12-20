-- Script path: game:GetService("CorePackages").Packages._Index.BuilderIcons.BuilderIcons.builderIconPlatformUtils.getInputPlatform
-- Decompile time: 0.95 ms

local UserInputService = require(script.Parent.Parent.Services).UserInputService
local Platform = require(script.Parent.Platform)
local u12 = {ps4 = Platform.PS4, ps5 = Platform.PS5, xbox = Platform.Xbox}

return function() -- Line: 10; upvalues: UserInputService (val), u12 (val), Platform (val)
    local ImageForKeyCode = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonStart)

    for i, j in u12 do
        if ImageForKeyCode:find(i) then
            return j
        end
    end

    if UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross" then
        return Platform.PS5
    end

    return Platform.Xbox
end