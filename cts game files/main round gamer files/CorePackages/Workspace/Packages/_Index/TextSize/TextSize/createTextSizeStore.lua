-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TextSize.TextSize.createTextSizeStore
-- Decompile time: 1.11 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = script:FindFirstAncestor("TextSize").Parent
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)

return function() -- Line: 8; upvalues: Signals (val), Foundation (val), UserGameSettings (val)
    local v1, u8 = Signals.createSignal(Foundation.Utility.getTextSizeOffset() or 0)
    local u17 = (UserGameSettings:GetPropertyChangedSignal("PreferredTextSize")):Connect(function()
        -- Line: 11
        -- upvalues: u8 (val), Foundation (upval)
        u8(Foundation.Utility.getTextSizeOffset() or 0)
    end)

    return {
        getTextSizeOffset = v1,
        cleanup = function() -- Line: 17; upvalues: u17 (ref)
            if u17 then
                u17:Disconnect()

                u17 = nil
            end
        end,
    }
end