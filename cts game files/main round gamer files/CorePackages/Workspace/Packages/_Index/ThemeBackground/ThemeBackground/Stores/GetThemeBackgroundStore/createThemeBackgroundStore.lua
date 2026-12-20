-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ThemeBackground.ThemeBackground.Stores.GetThemeBackgroundStore.createThemeBackgroundStore
-- Decompile time: 1.29 ms

local ThemeBackground = script:FindFirstAncestor("ThemeBackground")
local Parent = ThemeBackground.Parent
local Signals = require(Parent.Signals)

require(ThemeBackground.ThemeBackgroundTypes)

local u16 = table.freeze({position = Vector2.zero, size = Vector2.zero})

return function() -- Line: 26; upvalues: Signals (val), u16 (val)
    local v1, u4 = Signals.createSignal(nil)
    local v2, u9 = Signals.createSignal(u16)

    return {
        getThemeBackground = v1,
        getGeometry = v2,
        setThemeBackground = function(a1) -- Line: 30; upvalues: u4 (val)
            u4(a1)
        end,
        setGeometry = function(a1) -- Line: 34; upvalues: u9 (val)
            u9(a1)
        end,
        reset = function() -- Line: 38; upvalues: u4 (val), u9 (val), u16 (upval)
            u4(nil)
            u9(u16)
        end,
    }
end