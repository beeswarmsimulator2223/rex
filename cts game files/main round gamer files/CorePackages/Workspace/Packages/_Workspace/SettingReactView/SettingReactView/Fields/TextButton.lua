-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingReactView.SettingReactView.Fields.TextButton
-- Decompile time: 2.19 ms

local Parent = script:FindFirstAncestor("SettingReactView").Parent
require(Parent.SettingsService)

local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local Enums = Foundation.Enums
local ButtonVariant = Enums.ButtonVariant
local ButtonSize = Enums.ButtonSize

return function(a1) -- Line: 19; upvalues: React (val), Button (val), ButtonVariant (val), ButtonSize (val)
    local text_2

    if not a1.text or type(a1.text) ~= "table" then
        text_2 = a1.text
    else
        local v1, v2 = React.useState(a1.text:get())
        text_2 = v1

        a1.text:connect(v2)
    end

    return React.createElement(
        Button,
        {
            onActivated = React.useCallback(
                function() -- Line: 30; upvalues: a1 (val)
                    if a1.onActivated then
                        a1.onActivated:signal():fire()
                    end
                end,
                {a1.onActivated}
            ),
            text = text_2,
            isDisabled = not a1.onActivated,
            variant = ButtonVariant.Standard,
            size = ButtonSize.Medium,
        }
    )
end