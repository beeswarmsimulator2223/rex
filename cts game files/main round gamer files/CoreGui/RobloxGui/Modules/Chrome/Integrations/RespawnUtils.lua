-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.RespawnUtils
-- Decompile time: 3.27 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Chrome = script:FindFirstAncestor("Chrome")
local MappedSignal = (require(Chrome.ChromeShared.Service.ChromeUtils)).MappedSignal
local Signal = (require(CorePackages.Workspace.Packages.AppCommonLib)).Signal
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local FFlagRespawnChromeShortcutTelemetry = require(Chrome.Flags.FFlagRespawnChromeShortcutTelemetry)
local u35 = false
local u37 = Signal.new()
local v1 = MappedSignal.new(
    u37,
    function() -- Line: 17; upvalues: u35 (ref)
        return u35
    end
)

task.defer(function() -- Line: 21; upvalues: RobloxGui (val), u35 (ref), u37 (val)
    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
    SettingsHub.CurrentPageSignal:connect(function(a1)
        -- Line: 23
        -- upvalues: u35 (upval), SettingsHub (val), u37 (upval)
        u35 = a1 == SettingsHub.Instance.ResetCharacterPage.Page.Name
        u37:fire()
    end)
end)

return {
    respawnPageOpenSignal = v1,
    respawnPage = function(a1)
        -- Line: 33
        -- upvalues: RobloxGui (val), u35 (ref), FFlagRespawnChromeShortcutTelemetry (val)
        -- types: a1: table?
        local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
        local ResetCharacterPage = SettingsHub.Instance.ResetCharacterPage

        local function switchToRespawnPage()
            -- Line: 36
            -- upvalues: a1 (val), SettingsHub (val), ResetCharacterPage (val)
            SettingsHub.Instance:SwitchToPage(
                ResetCharacterPage,
                true,
                nil,
                nil,
                nil,
                {used_shortcut = if not a1 then nil else a1.usedShortcut}
            )
        end

        if not SettingsHub:GetVisibility() then
            if FFlagRespawnChromeShortcutTelemetry then
                SettingsHub:SetVisibility(true)

                SettingsHub.Instance:SwitchToPage(
                    ResetCharacterPage,
                    true,
                    nil,
                    nil,
                    nil,
                    {used_shortcut = if not a1 then nil else a1.usedShortcut}
                )

                return
            end

            SettingsHub:SetVisibility(true, false, ResetCharacterPage)

            return
        end

        if u35 then
            SettingsHub:SetVisibility(false)
            return
        end

        if FFlagRespawnChromeShortcutTelemetry then
            SettingsHub.Instance:SwitchToPage(
                ResetCharacterPage,
                true,
                nil,
                nil,
                nil,
                {used_shortcut = if not a1 then nil else a1.usedShortcut}
            )
            return
        end

        SettingsHub.Instance:SwitchToPage(ResetCharacterPage, true)
    end,
}