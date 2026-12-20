-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.getSelectionEntryDirection
-- Decompile time: 7.55 ms

local Foundation = script:FindFirstAncestor("Foundation")
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService
local constants = require(script.Parent.constants)

local function getActiveGamepad() -- Line: 7; upvalues: UserInputService (val)
    local LastInputType = UserInputService:GetLastInputType()

    if LastInputType.Name:match("^Gamepad")
        and table.find(UserInputService:GetConnectedGamepads(), LastInputType) ~= nil then
        return LastInputType
    end

    return nil
end

local function isHeld(a1, a2) -- Line: 18; upvalues: UserInputService (val)
    if UserInputService:IsKeyDown(a1) then
        return true
    end

    local LastInputType = UserInputService:GetLastInputType()
    local v1 = if not LastInputType.Name:match("^Gamepad") then
        nil
    else
        if table.find(UserInputService:GetConnectedGamepads(), LastInputType) == nil then
            nil
        else
            LastInputType
    local v2 = false

    if v1 ~= nil then
        v2 = UserInputService:IsGamepadButtonDown(v1, a2)
    end

    return v2
end

local function getThumbstickDirection(a1)
    -- Line: 27
    -- upvalues: UserInputService (val), constants (val)
    -- types: a1: boolean
    local X, Y, v1, v2, v3
    local LastInputType = UserInputService:GetLastInputType()

    if not (if not LastInputType.Name:match("^Gamepad") then
        nil
    else
        if table.find(UserInputService:GetConnectedGamepads(), LastInputType) == nil then
            nil
        else
            LastInputType) then
        return 0
    end

    for i, j in UserInputService:GetGamepadState(v1) do
        if j.KeyCode == Enum.KeyCode.Thumbstick1 then
            X = j.Position.X
            Y = j.Position.Y

            if not a1 then
                v3 = true

                if not (constants.thumbstickDeadzone <= X) then
                    v3 = Y <= -constants.thumbstickDeadzone
                end
            else
                v3 = true

                if not (constants.thumbstickDeadzone <= Y) then
                    v3 = constants.thumbstickDeadzone <= X
                end
            end

            if not a1 then
                v2 = true

                if not (X <= -constants.thumbstickDeadzone) then
                    v2 = constants.thumbstickDeadzone <= Y
                end
            else
                v2 = true

                if not (Y <= -constants.thumbstickDeadzone) then
                    v2 = X <= -constants.thumbstickDeadzone
                end
            end

            if v3 then
                return 1
            end

            if v2 then
                return -1
            end

            return 0
        end
    end

    return 0
end

return function(a1) -- Line: 56; upvalues: UserInputService (val), getThumbstickDirection (val); types: a1: boolean
    local v1, v2, v3, v4

    if not a1 then
        local Right_2 = Enum.KeyCode.Right
        local DPadRight_2 = Enum.KeyCode.DPadRight

        if not UserInputService:IsKeyDown(Right_2) then
            local LastInputType_3 = UserInputService:GetLastInputType()
            v3 = if not LastInputType_3.Name:match("^Gamepad") then
                nil
            else
                if table.find(UserInputService:GetConnectedGamepads(), LastInputType_3) == nil then
                    nil
                else
                    LastInputType_3
            v1 = false

            if v3 ~= nil then
                v1 = UserInputService:IsGamepadButtonDown(v3, DPadRight_2)
            end
        else
            v1 = true
        end

        if not v1 then
            local Down = Enum.KeyCode.Down
            local DPadDown = Enum.KeyCode.DPadDown

            if not UserInputService:IsKeyDown(Down) then
                local LastInputType_4 = UserInputService:GetLastInputType()
                v3 = if not LastInputType_4.Name:match("^Gamepad") then
                    nil
                else
                    if table.find(UserInputService:GetConnectedGamepads(), LastInputType_4) == nil then
                        nil
                    else
                        LastInputType_4
                v1 = false

                if v3 ~= nil then
                    v1 = UserInputService:IsGamepadButtonDown(v3, DPadDown)
                end
            else
                v1 = true
            end
        end
    else
        local Up = Enum.KeyCode.Up
        local DPadUp = Enum.KeyCode.DPadUp

        if not UserInputService:IsKeyDown(Up) then
            local LastInputType = UserInputService:GetLastInputType()
            v3 = if not LastInputType.Name:match("^Gamepad") then
                nil
            else
                if table.find(UserInputService:GetConnectedGamepads(), LastInputType) == nil then
                    nil
                else
                    LastInputType
            v1 = false

            if v3 ~= nil then
                v1 = UserInputService:IsGamepadButtonDown(v3, DPadUp)
            end
        else
            v1 = true
        end

        if not v1 then
            local Right = Enum.KeyCode.Right
            local DPadRight = Enum.KeyCode.DPadRight

            if not UserInputService:IsKeyDown(Right) then
                local LastInputType_2 = UserInputService:GetLastInputType()
                v3 = if not LastInputType_2.Name:match("^Gamepad") then
                    nil
                else
                    if table.find(UserInputService:GetConnectedGamepads(), LastInputType_2) == nil then
                        nil
                    else
                        LastInputType_2
                v1 = false

                if v3 ~= nil then
                    v1 = UserInputService:IsGamepadButtonDown(v3, DPadRight)
                end
            else
                v1 = true
            end
        end
    end

    if not a1 then
        local Left_2 = Enum.KeyCode.Left
        local DPadLeft_2 = Enum.KeyCode.DPadLeft

        if not UserInputService:IsKeyDown(Left_2) then
            local LastInputType_7 = UserInputService:GetLastInputType()
            v4 = if not LastInputType_7.Name:match("^Gamepad") then
                nil
            else
                if table.find(UserInputService:GetConnectedGamepads(), LastInputType_7) == nil then
                    nil
                else
                    LastInputType_7
            v2 = false

            if v4 ~= nil then
                v2 = UserInputService:IsGamepadButtonDown(v4, DPadLeft_2)
            end
        else
            v2 = true
        end

        if not v2 then
            local Up_2 = Enum.KeyCode.Up
            local DPadUp_2 = Enum.KeyCode.DPadUp

            if not UserInputService:IsKeyDown(Up_2) then
                local LastInputType_8 = UserInputService:GetLastInputType()
                v4 = if not LastInputType_8.Name:match("^Gamepad") then
                    nil
                else
                    if table.find(UserInputService:GetConnectedGamepads(), LastInputType_8) == nil then
                        nil
                    else
                        LastInputType_8
                v2 = false

                if v4 ~= nil then
                    v2 = UserInputService:IsGamepadButtonDown(v4, DPadUp_2)
                end
            else
                v2 = true
            end
        end
    else
        local Down_2 = Enum.KeyCode.Down
        local DPadDown_2 = Enum.KeyCode.DPadDown

        if not UserInputService:IsKeyDown(Down_2) then
            local LastInputType_5 = UserInputService:GetLastInputType()
            v4 = if not LastInputType_5.Name:match("^Gamepad") then
                nil
            else
                if table.find(UserInputService:GetConnectedGamepads(), LastInputType_5) == nil then
                    nil
                else
                    LastInputType_5
            v2 = false

            if v4 ~= nil then
                v2 = UserInputService:IsGamepadButtonDown(v4, DPadDown_2)
            end
        else
            v2 = true
        end

        if not v2 then
            local Left = Enum.KeyCode.Left
            local DPadLeft = Enum.KeyCode.DPadLeft

            if not UserInputService:IsKeyDown(Left) then
                local LastInputType_6 = UserInputService:GetLastInputType()
                v4 = if not LastInputType_6.Name:match("^Gamepad") then
                    nil
                else
                    if table.find(UserInputService:GetConnectedGamepads(), LastInputType_6) == nil then
                        nil
                    else
                        LastInputType_6
                v2 = false

                if v4 ~= nil then
                    v2 = UserInputService:IsGamepadButtonDown(v4, DPadLeft)
                end
            else
                v2 = true
            end
        end
    end

    if v1 then
        return 1
    end

    if v2 then
        return -1
    end

    return (getThumbstickDirection(a1))
end