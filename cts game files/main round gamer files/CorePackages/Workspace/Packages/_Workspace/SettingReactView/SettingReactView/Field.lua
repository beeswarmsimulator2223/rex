-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingReactView.SettingReactView.Field
-- Decompile time: 1.82 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local SettingEnum = (require(Parent.SettingsService)).SettingEnum
local React = require(Parent.React)
local Fields = Parent_2.Fields
local Toggle = require(Fields.Toggle)
local TextButton = require(Fields.TextButton)

return function(a1) -- Line: 19; upvalues: SettingEnum (val), React (val), Toggle (val), TextButton (val)
    local v1 = {}

    if a1.field_type == SettingEnum.Toggle then
        return (React.createElement(Toggle, a1))
    end

    if a1.field_type == SettingEnum.TextButton then
        v1 = React.createElement(TextButton, a1)
    end

    return v1
end