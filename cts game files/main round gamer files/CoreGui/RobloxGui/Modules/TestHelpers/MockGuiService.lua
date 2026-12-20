-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TestHelpers.MockGuiService
-- Decompile time: 1.45 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 4; upvalues: u0 (val)
    local BindableEvent = Instance.new("BindableEvent")
    local v1 = {
        MenuIsOpen = false,
        broadcasts = {},
        NativeClose = {
            Connect = function(a1, a2) -- Line: 10; upvalues: BindableEvent (val)
                return BindableEvent.Event:Connect(a2)
            end,
        },
        openedMenus = {},
    }
    local v2 = {__index = u0}

    setmetatable(v1, v2)

    return v1
end

function u0.SetMenuIsOpen(a1, a2, a3) -- Line: 23
    if not a2 then
        local v1 = table.find(a1.openedMenus, a3)

        if v1 then
            table.remove(a1.openedMenus, v1)
        end
    else
        table.insert(a1.openedMenus, a3)
    end

    a1.MenuIsOpen = #a1.openedMenus > 0
end

function u0.BroadcastNotification(a1, a2, a3) -- Line: 36
    table.insert(
        a1.broadcasts,
        {data = a2, notification = a3}
    )
end

function u0.GetNotificationTypeList(a1) -- Line: 45
    return {NATIVE_EXIT = 35, RESTART_APP = 41}
end

return u0