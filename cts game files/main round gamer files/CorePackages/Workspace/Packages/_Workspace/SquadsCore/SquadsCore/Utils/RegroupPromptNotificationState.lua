-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Utils.RegroupPromptNotificationState
-- Decompile time: 21.48 ms

local GuiService = game:GetService("GuiService")
local u5 = {}
local u6 = nil
local u7 = nil

function u5.setActive(a1, a2) -- Line: 7; upvalues: u6 (ref), u7 (ref); types: a2: string?
    u6 = a1
    u7 = a2
end

function u5.getActiveNotifId() -- Line: 12; upvalues: u6 (ref)
    return u6
end

function u5.getActiveSquadId() -- Line: 16; upvalues: u7 (ref)
    return u7
end

function u5.clearActive(a1) -- Line: 20; upvalues: u6 (ref), u7 (ref)
    if a1 == nil or u6 == a1 then
        u6 = nil
        u7 = nil
    end
end

function u5.dismissNotification(a1) -- Line: 27; upvalues: GuiService (val), u5 (val)
    if a1 == nil then
        return
    end

    pcall(function() -- Line: 31; upvalues: GuiService (upval), a1 (val)
        GuiService:DismissNotification(a1)
    end)

    u5.clearActive(a1)
end

return u5