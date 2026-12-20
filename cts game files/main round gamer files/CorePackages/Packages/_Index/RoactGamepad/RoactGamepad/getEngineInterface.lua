-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.getEngineInterface
-- Decompile time: 3.28 ms

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local u20 = {}

function u20.getGamepadConnected(a1) -- Line: 13; upvalues: UserInputService (val)
    return UserInputService:GetGamepadConnected(a1)
end

function u20.getGamepadState(a1) -- Line: 17; upvalues: UserInputService (val)
    return UserInputService:GetGamepadState(a1)
end

function u20.getNavigationGamepads() -- Line: 21; upvalues: UserInputService (val)
    return UserInputService:GetNavigationGamepads()
end

function u20.getSelection() -- Line: 25; upvalues: GuiService (val)
    return GuiService.SelectedCoreObject
end

function u20.setSelection(a1) -- Line: 29; upvalues: GuiService (val)
    GuiService.SelectedCoreObject = a1
end

function u20.subscribeToSelectionChanged(a1) -- Line: 33; upvalues: GuiService (val)
    return (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(a1)
end

function u20.subscribeToRenderStepped(a1) -- Line: 37; upvalues: RunService (val)
    return RunService.RenderStepped:Connect(a1)
end

function u20.subscribeToGamepadConnected(a1) -- Line: 41; upvalues: UserInputService (val)
    return UserInputService.GamepadConnected:Connect(a1)
end

function u20.subscribeToGamepadDisconnected(a1) -- Line: 45; upvalues: UserInputService (val)
    return UserInputService.GamepadDisconnected:Connect(a1)
end

function u20.subscribeToInputBegan(a1) -- Line: 49; upvalues: UserInputService (val)
    return UserInputService.InputBegan:Connect(a1)
end

function u20.subscribeToInputEnded(a1) -- Line: 53; upvalues: UserInputService (val)
    return UserInputService.InputEnded:Connect(a1)
end

local u32 = {}

function u32.getSelection() -- Line: 63; upvalues: GuiService (val)
    return GuiService.SelectedObject
end

function u32.setSelection(a1) -- Line: 67; upvalues: GuiService (val)
    GuiService.SelectedObject = a1
end

function u32.subscribeToSelectionChanged(a1) -- Line: 71; upvalues: GuiService (val)
    return (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(a1)
end

u32.getGamepadConnected = u20.getGamepadConnected
u32.getGamepadState = u20.getGamepadState
u32.getNavigationGamepads = u20.getNavigationGamepads
u32.subscribeToRenderStepped = u20.subscribeToRenderStepped
u32.subscribeToGamepadConnected = u20.subscribeToGamepadConnected
u32.subscribeToGamepadDisconnected = u20.subscribeToGamepadDisconnected
u32.subscribeToInputBegan = u20.subscribeToInputBegan
u32.subscribeToInputEnded = u20.subscribeToInputEnded

return function(a1) -- Line: 87; upvalues: CoreGui (val), u20 (val), u32 (val)
    if a1:IsDescendantOf(CoreGui) then
        return u20
    end

    if a1:FindFirstAncestorWhichIsA("PlayerGui") == nil then
        error("Gamepad navigation not supported. Must be a child of CoreGui or a PlayerGui")
    end

    return u32
end