-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PinShortcut.PinShortcut.pinExperienceAndNotify
-- Decompile time: 1.70 ms

local pinExperienceAndNotify
local showPinExperienceResult = require(script.Parent.showPinExperienceResult)

function pinExperienceAndNotify(a1, a2, a3, a4, a5)
    -- Line: 22
    -- upvalues: showPinExperienceResult (val), pinExperienceAndNotify (val)
    -- types: a3: string, a4: function
    local PinShortcutService = a5

    if not PinShortcutService then
        PinShortcutService = game:GetService("PinShortcutService")
    end

    local u11 = nil
    u11 = PinShortcutService.OnPinExperienceCompleted:Connect(function(a1, a2, a3, a4_2)
        -- Line: 34
        -- upvalues: u11 (ref), PinShortcutService (val), showPinExperienceResult (upval), a4 (val)
        -- upvalues: pinExperienceAndNotify (upval)
        -- types: a2: number, a3: number, a4_2: string
        if u11 then
            u11:Disconnect()

            u11 = nil
        end

        local u10 = false
        pcall(function() -- Line: 46; upvalues: u10 (ref), PinShortcutService (upval)
            u10 = PinShortcutService:ShouldShowLuaNotificationOnPinExperienceCompleted()
        end)

        if not u10 then
            return
        end

        local v1 = showPinExperienceResult
        local v2 = {
            onViewShortcut = if not PinShortcutService:IsRevealPinnedExperienceAvailable() then
                nil
            else
                function() -- Line: 56; upvalues: PinShortcutService (upval), a2 (val)
                    pcall(function() -- Line: 57; upvalues: PinShortcutService (upval), a2 (upval)
                        PinShortcutService:RevealPinnedExperience(a2)
                    end)
                end,
            onRetry = function()
                -- Line: 62
                -- upvalues: pinExperienceAndNotify (upval), a2 (val), a3 (val), a4_2 (val), a4 (upval)
                -- upvalues: PinShortcutService (upval)
                pinExperienceAndNotify(a2, a3, a4_2, a4, PinShortcutService)
            end,
        }

        v1(a4, a1, a4_2, v2)
    end)

    if not pcall(function() -- Line: 69; upvalues: PinShortcutService (val), a1 (val), a2 (val), a3 (val)
            PinShortcutService:PinExperience(a1, a2, a3)
        end)
        and u11 then
        u11:Disconnect()

        u11 = nil
    end
end

return pinExperienceAndNotify