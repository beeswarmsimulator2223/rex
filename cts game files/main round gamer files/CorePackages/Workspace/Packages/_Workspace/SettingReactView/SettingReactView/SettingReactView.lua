-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingReactView.SettingReactView.SettingReactView
-- Decompile time: 1.21 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent

require(Parent.SettingsService)

local FieldRow = require(Parent_2.FieldRow)
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View

return function(a1) -- Line: 17; upvalues: React (val), FieldRow (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "padding-x-medium align-x-center align-y-top padding-small col size-full auto-y gui-object-defaults",
            Visible = a1.visible,
        },
        {
            ((function() -- Line: 18; upvalues: a1 (val), React (upval), FieldRow (upval)
                local v1 = {}

                for i, j in a1.settings do
                    v1[j.id] = (React.createElement(FieldRow, j))
                end

                return v1
            end)()),
        }
    )
end