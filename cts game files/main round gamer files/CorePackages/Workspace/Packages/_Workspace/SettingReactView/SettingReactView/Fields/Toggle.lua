-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingReactView.SettingReactView.Fields.Toggle
-- Decompile time: 1.53 ms

local Parent = script:FindFirstAncestor("SettingReactView").Parent
require(Parent.SettingsService)

local React = require(Parent.React)
local Toggle = (require(Parent.Foundation)).Toggle

return function(a1) -- Line: 16; upvalues: React (val), Toggle (val)
    local u7, u8 = React.useState(a1.onChanged:get())
    a1.onChanged:connect(function(a1) -- Line: 18; upvalues: u8 (val); types: a1: boolean
        u8(a1)
    end)

    return React.createElement(
        Toggle,
        {
            label = "",
            isDisabled = false,
            isChecked = u7,
            onActivated = React.useCallback(
                function() -- Line: 21; upvalues: a1 (val), u7 (val)
                    a1.onChanged:set(not u7)
                end,
                {u7}
            ),
        }
    )
end