-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.shouldSelectorArrowStep
-- Decompile time: 1.32 ms

local FFlagSettingsSelectorStepOnPressOnly = require(script.Parent.Flags.FFlagSettingsSelectorStepOnPressOnly)
return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: FFlagSettingsSelectorStepOnPressOnly (val)
    -- types: a2: boolean, a3: boolean
    if not FFlagSettingsSelectorStepOnPressOnly then
        return a2 or a3 and a1 == Enum.UserInputType.MouseButton1
    end

    local v1 = true

    if a1 ~= Enum.UserInputType.MouseButton1 then
        v1 = a1 == Enum.UserInputType.Touch
    end

    return v1
end