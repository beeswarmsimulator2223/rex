-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Keyboard.KeyboardHelpPage
-- Decompile time: 4.00 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useKeybinds = require(Parent_2.Hooks.useKeybinds)
local KeyboardGroup = require(script.Parent.KeyboardGroup)

require(Parent_2.Configs.ConfigTypes)

local FFlagHelpPageCCL = require(Parent_2.Flags.FFlagHelpPageCCL)
local View = Foundation.View

return React.memo(function()
    -- Line: 19
    -- upvalues: useKeybinds (val), React (val), View (val), KeyboardGroup (val), FFlagHelpPageCCL (val)
    local v1 = useKeybinds()
    local controls = v1.controls
    local groups = v1.groups
    local v2 = {controls, groups}
    local v3 = React.useMemo(
        function()
            -- Line: 24
            -- upvalues: controls (val), groups (val), React (upval), View (upval), KeyboardGroup (upval)
            if controls ~= nil and groups ~= nil then
                local createElement, group, v1, v2, v3
                local v4 = {}

                for i, j in groups do
                    v4[j.id] = {controls = {}, group = j}
                end

                for k, n in controls do
                    if n.keyboardInput ~= nil then
                        group = n.keyboardInput.group

                        if v4[group.id] ~= nil then
                            v4[group.id].controls[k] = n
                        end
                    end
                end

                local v5 = {}

                for m, i5 in v4 do
                    if next(i5.controls) ~= nil then
                        createElement = React.createElement
                        v1 = View
                        v2 = {
                            tag = "auto-y padding-xxsmall",
                            LayoutOrder = i5.group.layoutOrder,
                            Size = UDim2.new(0.3333333333333333, -1, 0, 0),
                            key = i5.group.id,
                        }
                        v3 = KeyboardGroup

                        table.insert(v5, (createElement(v1, v2, (React.createElement(v3, i5)))))
                    end
                end

                return v5
            end

            return nil
        end,
        v2
    )

    if v3 == nil then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = {
                ["col wrap align-x-left align-y-top size-full-0 auto-y"] = FFlagHelpPageCCL,
                ["row wrap align-x-left align-y-top size-full-0 auto-y"] = not FFlagHelpPageCCL,
            },
        },
        v3
    )
end)