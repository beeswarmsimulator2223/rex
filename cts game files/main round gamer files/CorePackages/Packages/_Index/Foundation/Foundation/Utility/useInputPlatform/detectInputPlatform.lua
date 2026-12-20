-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useInputPlatform.detectInputPlatform
-- Decompile time: 4.88 ms

local Foundation = script:FindFirstAncestor("Foundation")
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService
local InputPlatform = require(Foundation.Enums.InputPlatform)

local function hasConnectedGamepad() -- Line: 22; upvalues: UserInputService (val)
    local success, err = pcall(function() -- Line: 23; upvalues: UserInputService (upval)
        return UserInputService:GetConnectedGamepads()
    end)
    local v1 = success

    if v1 then
        v1 = false

        if typeof(err) == "table" then
            v1 = #err > 0
        end
    end

    return v1
end

local u16 = {
    Enum.KeyCode.ButtonStart,
    Enum.KeyCode.ButtonSelect,
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonL1,
    Enum.KeyCode.DPadUp,
}

local function getPlatformFromImage(a1) -- Line: 39; upvalues: UserInputService (val), InputPlatform (val)
    local success, err = pcall(function() -- Line: 40; upvalues: UserInputService (upval), a1 (val)
        return UserInputService:GetImageForKeyCode(a1)
    end)

    if success and typeof(err) == "string" and err ~= "" then
        local v1 = err:lower()

        if v1:find("ps5") then
            return InputPlatform.PS5
        end

        if v1:find("ps4") then
            return InputPlatform.PS4
        end

        if v1:find("xbox") then
            return InputPlatform.Xbox
        end

        return nil
    end

    return nil
end

local function getPlatformFromGamepadAssets() -- Line: 62; upvalues: u16 (val), getPlatformFromImage (val)
    local v1

    for i, j in u16 do
        v1 = getPlatformFromImage(j)

        if v1 ~= nil then
            return v1
        end
    end

    return nil
end

local function isPlaystation() -- Line: 73; upvalues: UserInputService (val)
    local success, err = pcall(function() -- Line: 74; upvalues: UserInputService (upval)
        return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA)
    end)
    return success and err == "ButtonCross"
end

return function()
    -- Line: 80
    -- upvalues: UserInputService (val), InputPlatform (val), u16 (val), getPlatformFromImage (val)
    local err_2, success_2, v1
    local success, err = pcall(function() -- Line: 23; upvalues: UserInputService (upval)
        return UserInputService:GetConnectedGamepads()
    end)
    local v2 = success

    if v2 then
        v2 = false

        if typeof(err) == "table" then
            v2 = #err > 0
        end
    end

    if not v2 then
        return InputPlatform.Default
    end

    for i, j in u16 do
        v1 = getPlatformFromImage(j)

        if v1 ~= nil then
            v2 = v1

            if v2 ~= nil then
                return v2
            end

            success_2, err_2 = pcall(function() -- Line: 74; upvalues: UserInputService (upval)
                return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA)
            end)

            if success_2 and err_2 == "ButtonCross" then
                return InputPlatform.PS5
            end

            return InputPlatform.Xbox
        end
    end

    v2 = nil

    if v2 ~= nil then
        return v2
    end

    success_2, err_2 = pcall(function() -- Line: 74; upvalues: UserInputService (upval)
        return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA)
    end)

    if success_2 and err_2 == "ButtonCross" then
        return InputPlatform.PS5
    end

    return InputPlatform.Xbox
end