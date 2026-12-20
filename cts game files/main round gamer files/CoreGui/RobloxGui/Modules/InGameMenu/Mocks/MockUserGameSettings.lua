-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Mocks.MockUserGameSettings
-- Decompile time: 0.89 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 8; upvalues: u0 (val)
    local BindableEvent = Instance.new("BindableEvent")
    local v1 = {
        FullscreenChanged = {
            Connect = function(a1, a2) -- Line: 13; upvalues: BindableEvent (val)
                return BindableEvent.Event:Connect(a2)
            end,
            GoFullscreen = function() -- Line: 16; upvalues: BindableEvent (val)
                BindableEvent:Fire(true)
            end,
        },
    }
    local v2 = {__index = u0}

    setmetatable(v1, v2)

    return v1
end

function u0.InFullScreen(a1) -- Line: 28
    return false
end

return u0