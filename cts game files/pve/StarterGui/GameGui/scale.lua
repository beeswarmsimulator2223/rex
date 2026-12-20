-- Script path: game:GetService("StarterGui").GameGui.scale
-- Decompile time: 4.79 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

game:GetService("CollectionService")

local LocalPlayer = Players.LocalPlayer
local u21 = false
local u22 = false
local u23 = false
local u24 = {}
local u25 = {
    [Enum.UserInputType.MouseButton1] = true,
    [Enum.UserInputType.MouseButton2] = true,
    [Enum.UserInputType.MouseButton3] = true,
    [Enum.UserInputType.MouseWheel] = true,
    [Enum.UserInputType.MouseMovement] = true,
}
local u36 = {
    [Enum.UserInputType.Touch] = true,
    [Enum.UserInputType.Gyro] = true,
    [Enum.UserInputType.Accelerometer] = true,
}
local u43 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true,
}
local u60 = nil

local function fromcapabilities() -- Line: 39; upvalues: GuiService (val), UserInputService (val)
    if GuiService:IsTenFootInterface() then
        return "console"
    end

    if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
        return "mobile"
    end

    if UserInputService.TouchEnabled then
        return "mobile"
    end

    if UserInputService.GamepadEnabled
        and not UserInputService.KeyboardEnabled
        and not UserInputService.MouseEnabled then
        return "console"
    end

    return "pc"
end

local function detect()
    -- Line: 54
    -- upvalues: UserInputService (val), u36 (val), u43 (val), u25 (val), u60 (ref), GuiService (val)
    local LastInputType = UserInputService:GetLastInputType()

    if u36[LastInputType] then
        return "mobile", Enum.UserInputType.Touch
    end

    if u43[LastInputType] then
        return "console", Enum.UserInputType.Gamepad1
    end

    if u25[LastInputType] then
        return "pc", Enum.UserInputType.MouseMovement
    end

    if LastInputType == Enum.UserInputType.Keyboard then
        if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
            return "mobile", Enum.UserInputType.Touch
        end

        return "pc", Enum.UserInputType.Keyboard
    end

    if LastInputType == Enum.UserInputType.Focus and u60 then
        return u60, nil
    end

    return if not GuiService:IsTenFootInterface() then
        if not UserInputService.TouchEnabled then
            if not UserInputService.TouchEnabled then
                if not UserInputService.GamepadEnabled then
                    "pc"
                else
                    if UserInputService.KeyboardEnabled then
                        "pc"
                    else
                        if UserInputService.MouseEnabled then "pc" else "console"
            else
                "mobile"
        else
            if UserInputService.MouseEnabled then
                if not UserInputService.TouchEnabled then
                    if not UserInputService.GamepadEnabled then
                        "pc"
                    else
                        if UserInputService.KeyboardEnabled then
                            "pc"
                        else
                            if UserInputService.MouseEnabled then "pc" else "console"
                else
                    "mobile"
            else
                "mobile"
    else
        "console", nil
end

if _G.platformcheck then
    pcall(function() -- Line: 78
        task.cancel(_G.platformcheck)
    end)

    _G.platformcheck = nil
end

local u70 = 0
local __G = _G
__G.platformcheck = task.spawn(function()
    -- Line: 87
    -- upvalues: u70 (ref), LocalPlayer (val), u24 (val), u60 (ref), detect (val), u21 (ref), u23 (ref), u22 (ref)
    local v1, v2, v3

    while task.wait(3) do
        if u70 <= 3 then
            u70 = u70 + 1

            for k, v in pairs(LocalPlayer.PlayerGui:GetDescendants()) do
                if v:IsA("CanvasGroup") or v:GetAttribute("mobile") then
                    if not table.find(u24, v) then
                        table.insert(u24, v)
                    end
                elseif v:GetAttribute("pc") and not table.find(u24, v) then
                    table.insert(u24, v)
                end
            end
        end

        v2, v3 = detect()
        u60 = v2
        v1 = v3
        u21 = u60 == "mobile"
        u23 = u60 == "console"
        u22 = u60 == "pc"
        _G.PLATFORM = u60

        if v1 then
            _G.LAST_INPUT = v1
        end

        if next(u24) then
            if u21 then
                for k4, k5 in pairs(u24) do
                    if k5:GetAttribute("mobile") then
                        if not k5:IsA("UIGridLayout") then
                            k5.Size = k5:GetAttribute("mobile")
                        else
                            k5.CellSize = k5:GetAttribute("mobile")
                        end
                    end
                end
            elseif u22 then
                for k2, i in pairs(u24) do
                    if i:GetAttribute("pc") then
                        if not i:IsA("UIGridLayout") then
                            i.Size = i:GetAttribute("pc")
                        else
                            i.CellSize = i:GetAttribute("pc")
                        end
                    end
                end
            elseif u23 then
                for k3, j in pairs(u24) do
                    if j:GetAttribute("pc") then
                        if not j:IsA("UIGridLayout") then
                            j.Size = j:GetAttribute("pc")
                        else
                            j.CellSize = j:GetAttribute("pc")
                        end
                    end
                end
            end
        end
    end
end)