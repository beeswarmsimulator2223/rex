-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.ChromeIntegrationUtils
-- Decompile time: 1.52 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UserInputService = game:GetService("UserInputService")
local FFlagEnableConsoleExpControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableConsoleExpControls

function dismissRobloxMenuAndRun(a1)
    -- Line: 10
    -- upvalues: FFlagEnableConsoleExpControls (val), UserInputService (val), GuiService (val), RobloxGui (val)
    if FFlagEnableConsoleExpControls and UserInputService.GamepadEnabled then
        GuiService.SelectedCoreObject = nil
    end

    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

    if not GuiService.MenuIsOpen then
        a1(false)
        return
    end

    local u16 = tick() + 3
    local u17 = nil
    u17 = (GuiService.MenuClosed:Connect(function() -- Line: 20; upvalues: u17 (ref), u16 (val), a1 (val)
        if u17 then
            u17:Disconnect()

            u17 = nil
        end

        if tick() < u16 then
            a1(true)
        end
    end))

    SettingsHub:SetVisibility(false)
end

return {dismissRobloxMenuAndRun = dismissRobloxMenuAndRun}