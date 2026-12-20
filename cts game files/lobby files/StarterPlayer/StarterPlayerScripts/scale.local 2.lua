-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["scale.local 2"]
-- Decompile time: 8.83 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local u20 = Players.LocalPlayer:WaitForChild("PlayerGui")

if _G.platformcheck then
    pcall(function() -- Line: 9
        if typeof(_G.platformcheck) == "function" then
            _G.platformcheck()
            return
        end

        task.cancel(_G.platformcheck)
    end)

    _G.platformcheck = nil
end

local u28 = {
    [Enum.UserInputType.MouseButton1] = true,
    [Enum.UserInputType.MouseButton2] = true,
    [Enum.UserInputType.MouseButton3] = true,
    [Enum.UserInputType.MouseWheel] = true,
    [Enum.UserInputType.MouseMovement] = true,
}
local u39 = {
    [Enum.UserInputType.Touch] = true,
    [Enum.UserInputType.Gyro] = true,
    [Enum.UserInputType.Accelerometer] = true,
}
local u46 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true,
}
local u63 = {}
local u64 = {}
local u65 = nil
local u66 = nil
local u67 = nil

local function fromcapabilities() -- Line: 52; upvalues: GuiService (val), UserInputService (val)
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

local u78 = game:GetService("RunService"):IsStudio()

local function detect()
    -- Line: 69
    -- upvalues: u78 (val), UserInputService (val), u39 (val), u46 (val), u28 (val), u65 (ref), GuiService (val)
    if u78 and UserInputService.TouchEnabled then
        return "mobile", Enum.UserInputType.Touch
    end

    local LastInputType = UserInputService:GetLastInputType()

    if u39[LastInputType] then
        return "mobile", Enum.UserInputType.Touch
    end

    if u46[LastInputType] then
        return "console", Enum.UserInputType.Gamepad1
    end

    if u28[LastInputType] then
        return "pc", Enum.UserInputType.MouseMovement
    end

    if LastInputType == Enum.UserInputType.Keyboard then
        if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
            return "mobile", Enum.UserInputType.Touch
        end

        return "pc", Enum.UserInputType.Keyboard
    end

    if LastInputType == Enum.UserInputType.Focus and u65 then
        return u65, nil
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

local function measure() -- Line: 97; upvalues: u67 (ref), u20 (val), u66 (ref)
    if not u67 or not u67.Parent then
        u67 = u20:FindFirstChildOfClass("ScreenGui")
    end

    if not u67 then
        return u66 or 1
    end

    local AbsoluteSize = u67.AbsoluteSize

    if 3500 < AbsoluteSize.X and 1800 < AbsoluteSize.Y then
        return 3
    end

    if 2000 < AbsoluteSize.X and 1200 < AbsoluteSize.Y then
        return 2
    end

    return 1
end

local function platattr(a1) -- Line: 117; upvalues: u65 (ref)
    return a1:GetAttribute(if u65 ~= "mobile" then "pc" else "mobile")
end

local function apply(a1, a2) -- Line: 121; upvalues: u65 (ref), u66 (ref)
    local Attribute = a1:GetAttribute(if u65 ~= "mobile" then "pc" else "mobile")

    if Attribute ~= nil then
        if not a1:IsA("UIGridLayout") then
            a1.Size = Attribute
        else
            a1.CellSize = Attribute
        end
    end

    if a2.resprop and u65 ~= "mobile" then
        local Attribute_2 = nil

        if u66 == 2 then
            Attribute_2 = a1:GetAttribute("scale_2k")
        elseif u66 == 3 then
            Attribute_2 = a1:GetAttribute("scale_4k")
        end

        if Attribute_2 == nil then
            if a2.resprop ~= "TextSize" then
                Attribute_2 = a1:GetAttribute(if u65 ~= "mobile" then "pc" else "mobile")
            end

            if Attribute_2 == nil then
                Attribute_2 = a2.resbase
            end
        end

        if Attribute_2 ~= nil then
            a1[a2.resprop] = Attribute_2
        end
    end
end

local function track(a1) -- Line: 160; upvalues: u63 (val), apply (val)
    if u63[a1] then
        return
    end

    local Attribute = a1:GetAttribute("mobile")
    local Attribute_2 = a1:GetAttribute("pc")
    local Attribute_3 = a1:GetAttribute("scale_2k")
    local Attribute_4 = a1:GetAttribute("scale_4k")

    if Attribute == nil and Attribute_2 == nil and Attribute_3 == nil and Attribute_4 == nil then
        return
    end

    if not a1:IsA("GuiObject") and not a1:IsA("UIGridLayout") then
        return
    end

    local u28 = {}
    local v1 = Attribute_3

    if v1 == nil then
        v1 = Attribute_4
    end

    if v1 ~= nil then
        if a1:IsA("UIGridLayout") then
            u28.resprop = "CellSize"
        elseif typeof(v1) ~= "number" then
            u28.resprop = "Size"
        else
            u28.resprop = "TextSize"
        end

        local success, err = pcall(function() -- Line: 194; upvalues: a1 (val), u28 (val)
            return a1[u28.resprop]
        end)

        if not success then
            u28.resprop = nil
        else
            u28.resbase = err
        end
    end

    u63[a1] = u28
    apply(a1, u28)
end

local function evaluate()
    -- Line: 210
    -- upvalues: detect (val), u67 (ref), u20 (val), u66 (ref), u65 (ref), u63 (val), apply (val)
    local v1
    local v2, v3 = detect()

    if not u67 or not u67.Parent then
        u67 = u20:FindFirstChildOfClass("ScreenGui")
    end

    if u67 then
        local AbsoluteSize = u67.AbsoluteSize
        v1 = if not (3500 < AbsoluteSize.X) then
            if not (2000 < AbsoluteSize.X) then 1 else if not (1200 < AbsoluteSize.Y) then 1 else 2
        else
            if not (1800 < AbsoluteSize.Y) then
                if not (2000 < AbsoluteSize.X) then
                    1
                else
                    if not (1200 < AbsoluteSize.Y) then 1 else 2
            else
                3
    else
        v1 = u66 or 1
    end

    local v4 = true

    if v2 == u65 then
        v4 = v1 ~= u66
    end

    u65 = v2
    u66 = v1
    _G.PLATFORM = v2

    if v3 then
        _G.LAST_INPUT = v3
    end

    if not v4 then
        return
    end

    for k, v in pairs(u63) do
        if not k.Parent then
            u63[k] = nil
        else
            apply(k, v)
        end
    end
end

local u86 = true

evaluate()
table.insert(u64, (u20.DescendantAdded:Connect(track)))

for i, v in ipairs(u20:GetDescendants()) do
    track(v)
end

table.insert(
    u64,
    (u20.DescendantRemoving:Connect(function(a1) -- Line: 249; upvalues: u63 (val)
        u63[a1] = nil
    end))
)

table.insert(u64, (UserInputService.LastInputTypeChanged:Connect(evaluate)))

task.spawn(function() -- Line: 256; upvalues: u86 (ref), evaluate (val)
    while u86 do
        task.wait(3)

        if not u86 then
            break
        end

        evaluate()
    end
end)

local __G = _G

function __G.platformcheck() -- Line: 268; upvalues: u86 (ref), u64 (val), u63 (val)
    u86 = false

    for i, v in ipairs(u64) do
        pcall(function() -- Line: 272; upvalues: v (val)
            v:Disconnect()
        end)
    end

    table.clear(u64)
    table.clear(u63)
end