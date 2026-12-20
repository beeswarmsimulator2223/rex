-- Script path: game:GetService("CorePackages").Packages._Index.BuilderIcons.BuilderIcons.builderIconPlatformUtils.getBuilderIconForCurrentPlatform
-- Decompile time: 1.86 ms

local Platform = require(script.Parent.Platform)
local getInputPlatform = require(script.Parent.getInputPlatform)
local PlatformIconMap = require(script.Parent.PlatformIconMap)
local UserInputService = require(script.Parent.Parent.Services).UserInputService
local GuiService = require(script.Parent.Parent.Services).GuiService
local u29 = {}
u29[Platform.PS4] = Enum.Platform.PS4
u29[Platform.PS5] = Enum.Platform.PS5
u29[Platform.Xbox] = Enum.Platform.XBoxOne

local function getPlatform()
    -- Line: 13
    -- upvalues: UserInputService (val), GuiService (val), getInputPlatform (val), u29 (val)
    local success, err = pcall(UserInputService.GetPlatform, UserInputService)

    if success then
        return err
    end

    local v1 = GuiService:IsTenFootInterface()
    local v2 = getInputPlatform()

    if v1 then
        return u29[v2]
    end

    return nil
end

return function()
    -- Line: 27
    -- upvalues: UserInputService (val), GuiService (val), getInputPlatform (val), u29 (val), PlatformIconMap (val)
    local v1
    local success, err = pcall(UserInputService.GetPlatform, UserInputService)

    if not success then
        local v2 = GuiService:IsTenFootInterface()
        local v3 = getInputPlatform()
        v1 = if not v2 then nil else u29[v3]
    else
        v1 = err
    end

    return PlatformIconMap[v1]
end