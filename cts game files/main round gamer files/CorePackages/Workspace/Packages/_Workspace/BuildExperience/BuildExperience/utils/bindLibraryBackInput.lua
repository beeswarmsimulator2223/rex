-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.bindLibraryBackInput
-- Decompile time: 4.62 ms

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

return function(a1) -- Line: 13; upvalues: UserInputService (val), CoreGui (val); types: a1: function
    local InputBinding
    local InputContext = Instance.new("InputContext")
    InputContext.Name = "BuildLibraryBack"
    InputContext.Priority = 2000
    InputContext.Sink = true
    local InputAction = Instance.new("InputAction")
    InputAction.Name = "Back"
    InputAction.Type = Enum.InputActionType.Bool

    for i, j in {Enum.KeyCode.Escape, Enum.KeyCode.ButtonB} do
        InputBinding = Instance.new("InputBinding")
        InputBinding.KeyCode = j
        InputBinding.Parent = InputAction
    end

    InputAction.Parent = InputContext
    local u26 = false
    local u27 = false
    local u39 = false
    local v1 = not u26 and not u27 and UserInputService:GetFocusedTextBox() == nil

    if not v1 then
        u39 = false
    end

    InputContext.Enabled = v1
    local u43 = {}
    local v2 = InputAction.Pressed:Connect(function() -- Line: 43; upvalues: u39 (ref), InputContext (val)
        u39 = InputContext.Enabled
    end)
    local v3 = InputAction.Released:Connect(function() -- Line: 46; upvalues: u39 (ref), a1 (val)
        if u39 then
            u39 = false
            a1()
        end
    end)
    local v4 = UserInputService.TextBoxFocused:Connect(function()
        -- Line: 33
        -- upvalues: u26 (ref), u27 (ref), UserInputService (upval), u39 (ref), InputContext (val)
        local v1 = not u26 and not u27 and UserInputService:GetFocusedTextBox() == nil

        if not v1 then
            u39 = false
        end

        InputContext.Enabled = v1
    end)
    local v5 = UserInputService.TextBoxFocusReleased:Connect(function()
        -- Line: 53
        -- upvalues: u27 (ref), UserInputService (upval), u26 (ref), u39 (ref), InputContext (val)
        local v1 = UserInputService:IsKeyDown(Enum.KeyCode.Escape)
            or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonB)
        v1 = not u26 and not v1 and UserInputService:GetFocusedTextBox() == nil

        if not v1 then
            u39 = false
        end

        InputContext.Enabled = v1
    end)
    local InputEnded = UserInputService.InputEnded
    u43[1] = v2
    u43[2] = v3
    u43[3] = v4
    u43[4] = v5
    u43[5] = InputEnded:Connect(function(a1)
        -- Line: 58
        -- upvalues: u27 (ref), u26 (ref), UserInputService (upval), u39 (ref), InputContext (val)
        if u27 then
            if a1.KeyCode == Enum.KeyCode.Escape
                or a1.KeyCode == Enum.KeyCode.ButtonB then
                u27 = false
                local v1 = not u26 and not u27 and UserInputService:GetFocusedTextBox() == nil

                if not v1 then
                    u39 = false
                end

                InputContext.Enabled = v1
            end
        end
    end)
    InputContext.Parent = CoreGui

    return {
        setChatOpen = function(a1)
            -- Line: 70
            -- upvalues: u26 (ref), u27 (ref), UserInputService (upval), u39 (ref), InputContext (val)
            -- types: a1: boolean
            local v1 = not a1 and not u27 and UserInputService:GetFocusedTextBox() == nil

            if not v1 then
                u39 = false
            end

            InputContext.Enabled = v1
        end,
        unbind = function() -- Line: 74; upvalues: u43 (val), InputContext (val)
            for i, j in u43 do
                j:Disconnect()
            end

            InputContext:Destroy()
        end,
    }
end