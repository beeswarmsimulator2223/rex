-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.XboxPrimaryNav.contentHistory
-- Decompile time: 1.47 ms

local Shell = game:GetService("CoreGui"):FindFirstChild("RobloxGui"):FindFirstChild("Modules"):FindFirstChild("Shell")
local GetFFlagXboxFixPrimaryNavABEvents = require(Shell.Flags.GetFFlagXboxFixPrimaryNavABEvents)

return ((function() -- Line: 12; upvalues: GetFFlagXboxFixPrimaryNavABEvents (val)
    local v1 = {}
    local u1 = nil

    function v1.setLastSelectedContent(a1, a2) -- Line: 17; upvalues: u1 (ref)
        u1 = a2
    end

    function v1.getLastContentName(a1) -- Line: 21; upvalues: GetFFlagXboxFixPrimaryNavABEvents (upval), u1 (ref)
        local success, err = pcall(function()
            -- Line: 22
            -- upvalues: GetFFlagXboxFixPrimaryNavABEvents (upval), u1 (upval)
            if GetFFlagXboxFixPrimaryNavABEvents() then
                return u1:GetId()
            end

            return u1:GetName()
        end)

        if success then
            return err
        end
    end

    return v1
end)())