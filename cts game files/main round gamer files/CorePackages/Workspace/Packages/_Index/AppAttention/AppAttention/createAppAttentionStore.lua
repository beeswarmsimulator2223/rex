-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppAttention.AppAttention.createAppAttentionStore
-- Decompile time: 2.51 ms

local Parent = (script:FindFirstAncestor("AppAttention")).Parent
local Signals = require(Parent.Signals)

local function defaultLifecycleObserver() -- Line: 45
    local success, err = pcall(function() -- Line: 46
        return game:GetService("AppLifecycleObserverService")
    end)

    if not success then
        return nil
    end

    return {OnHide = err.OnHide, OnUnhide = err.OnUnhide}
end

local function defaultWindowFocus() -- Line: 55
    local UserInputService = game:GetService("UserInputService")
    return {
        WindowFocusReleased = UserInputService.WindowFocusReleased,
        WindowFocused = UserInputService.WindowFocused,
    }
end

return function(a1) -- Line: 63; upvalues: defaultLifecycleObserver (val), Signals (val); types: a1: table?
    local v1 = a1 or {}
    local lifecycleObserver = v1.lifecycleObserver or defaultLifecycleObserver()
    local windowFocus = v1.windowFocus

    if not windowFocus then
        local UserInputService = game:GetService("UserInputService")
        windowFocus = {
            WindowFocusReleased = UserInputService.WindowFocusReleased,
            WindowFocused = UserInputService.WindowFocused,
        }
    end

    local u20, u21 = Signals.createSignal(false)
    local u25, u26 = Signals.createSignal(false)
    local u27 = {}

    if lifecycleObserver ~= nil then
        table.insert(
            u27,
            (lifecycleObserver.OnHide:Connect(function() -- Line: 78; upvalues: u21 (val)
                u21(true)
            end))
        )

        table.insert(
            u27,
            (lifecycleObserver.OnUnhide:Connect(function() -- Line: 84; upvalues: u21 (val)
                u21(false)
            end))
        )
    end

    table.insert(
        u27,
        (windowFocus.WindowFocusReleased:Connect(function() -- Line: 91; upvalues: u26 (val)
            u26(true)
        end))
    )

    table.insert(
        u27,
        (windowFocus.WindowFocused:Connect(function() -- Line: 97; upvalues: u26 (val)
            u26(false)
        end))
    )

    return {
        getIsHidden = u20,
        getIsUnfocused = u25,
        getIsAway = function(a1) -- Line: 103; upvalues: u20 (val), u25 (val)
            return u20(a1) or u25(a1)
        end,
        dispose = function() -- Line: 111; upvalues: u27 (val)
            for i, j in u27 do
                j:Disconnect()
            end
        end,
    }
end