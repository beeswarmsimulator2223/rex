-- Script path: game:GetService("StarterGui").Other.warning.Detail
-- Decompile time: 7.04 ms

local LastInputType, v1, v2
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

game:GetService("RunService")

local Parent = script.Parent

repeat
    task.wait(1)

    LastInputType = UserInputService:GetLastInputType()

    if LastInputType == Enum.UserInputType.MouseButton1
        or LastInputType == Enum.UserInputType.MouseButton2
        or LastInputType == Enum.UserInputType.MouseButton3
        or LastInputType == Enum.UserInputType.MouseWheel
        or LastInputType == Enum.UserInputType.MouseMovement then
        _G.LAST_INPUT = Enum.UserInputType.MouseMovement
    elseif not UserInputService.MouseEnabled then
        if LastInputType == Enum.UserInputType.Keyboard
            or LastInputType == Enum.UserInputType.Focus
            or not LastInputType then
            _G.LAST_INPUT = Enum.UserInputType.Keyboard
        elseif not UserInputService.TouchEnabled then
            if GuiService:IsTenFootInterface() then
                _G.LAST_INPUT = Enum.UserInputType.Gamepad1
            elseif LastInputType ~= Enum.UserInputType.Gamepad1 then
                if LastInputType == Enum.UserInputType.Touch
                    or LastInputType == Enum.UserInputType.Gyro
                    or LastInputType == Enum.UserInputType.Accelerometer then
                    _G.LAST_INPUT = Enum.UserInputType.Touch
                end
            elseif Enum.UserInputType.Gamepad2 then
                _G.LAST_INPUT = Enum.UserInputType.Gamepad1
            elseif LastInputType == Enum.UserInputType.Touch
                or LastInputType == Enum.UserInputType.Gyro
                or LastInputType == Enum.UserInputType.Accelerometer then
                _G.LAST_INPUT = Enum.UserInputType.Touch
            end
        elseif not UserInputService.MouseEnabled then
            _G.LAST_INPUT = Enum.UserInputType.Touch
        elseif GuiService:IsTenFootInterface() then
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
        elseif LastInputType ~= Enum.UserInputType.Gamepad1 then
            if LastInputType == Enum.UserInputType.Touch
                or LastInputType == Enum.UserInputType.Gyro
                or LastInputType == Enum.UserInputType.Accelerometer then
                _G.LAST_INPUT = Enum.UserInputType.Touch
            end
        elseif Enum.UserInputType.Gamepad2 then
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
        elseif LastInputType == Enum.UserInputType.Touch
            or LastInputType == Enum.UserInputType.Gyro
            or LastInputType == Enum.UserInputType.Accelerometer then
            _G.LAST_INPUT = Enum.UserInputType.Touch
        end
    elseif not UserInputService.TouchEnabled then
        _G.LAST_INPUT = Enum.UserInputType.MouseMovement
    elseif LastInputType == Enum.UserInputType.Keyboard
        or LastInputType == Enum.UserInputType.Focus
        or not LastInputType then
        _G.LAST_INPUT = Enum.UserInputType.Keyboard
    elseif not UserInputService.TouchEnabled then
        if GuiService:IsTenFootInterface() then
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
        elseif LastInputType ~= Enum.UserInputType.Gamepad1 then
            if LastInputType == Enum.UserInputType.Touch
                or LastInputType == Enum.UserInputType.Gyro
                or LastInputType == Enum.UserInputType.Accelerometer then
                _G.LAST_INPUT = Enum.UserInputType.Touch
            end
        elseif Enum.UserInputType.Gamepad2 then
            _G.LAST_INPUT = Enum.UserInputType.Gamepad1
        elseif LastInputType == Enum.UserInputType.Touch
            or LastInputType == Enum.UserInputType.Gyro
            or LastInputType == Enum.UserInputType.Accelerometer then
            _G.LAST_INPUT = Enum.UserInputType.Touch
        end
    elseif not UserInputService.MouseEnabled then
        _G.LAST_INPUT = Enum.UserInputType.Touch
    elseif GuiService:IsTenFootInterface() then
        _G.LAST_INPUT = Enum.UserInputType.Gamepad1
    elseif LastInputType ~= Enum.UserInputType.Gamepad1 then
        if LastInputType == Enum.UserInputType.Touch
            or LastInputType == Enum.UserInputType.Gyro
            or LastInputType == Enum.UserInputType.Accelerometer then
            _G.LAST_INPUT = Enum.UserInputType.Touch
        end
    elseif Enum.UserInputType.Gamepad2 then
        _G.LAST_INPUT = Enum.UserInputType.Gamepad1
    elseif LastInputType == Enum.UserInputType.Touch
        or LastInputType == Enum.UserInputType.Gyro
        or LastInputType == Enum.UserInputType.Accelerometer then
        _G.LAST_INPUT = Enum.UserInputType.Touch
    end

    v2 = UDim2.new(0.225, 0, 0, 1)

    if UserInputService.TouchEnabled then
        v1 = 18
        v2 = UDim2.new(0.5, 0, 0, 1)
    else
        v1 = if not (2000 < Parent.AbsoluteSize.X) then
            if not (3500 < Parent.AbsoluteSize.X) then
                19
            else
                if not (1800 < Parent.AbsoluteSize.Y) then 19 else 40
        else
            if not (1200 < Parent.AbsoluteSize.Y) then
                if not (3500 < Parent.AbsoluteSize.X) then
                    19
                else
                    if not (1800 < Parent.AbsoluteSize.Y) then 19 else 40
            else
                if not (Parent.AbsoluteSize.X < 3500) then
                    if not (3500 < Parent.AbsoluteSize.X) then
                        19
                    else
                        if not (1800 < Parent.AbsoluteSize.Y) then 19 else 40
                else
                    if not (Parent.AbsoluteSize.Y < 1800) then
                        if not (3500 < Parent.AbsoluteSize.X) then
                            19
                        else
                            if not (1800 < Parent.AbsoluteSize.Y) then 19 else 40
                    else
                        23
    end

    for k, v in pairs(Parent:GetChildren()) do
        if v:IsA("Frame") then
            v.Size = v2
        end
    end

    for k2, i in pairs(Parent:GetDescendants()) do
        if i:IsA("TextLabel") then
            i.TextSize = v1
        end
    end
until _G.STOP_TUTORIAL_DETAIL