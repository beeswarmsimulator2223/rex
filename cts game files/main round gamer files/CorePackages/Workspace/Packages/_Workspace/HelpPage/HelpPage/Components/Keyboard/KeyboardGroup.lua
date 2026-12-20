-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Keyboard.KeyboardGroup
-- Decompile time: 3.44 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent_2.Configs.ConfigTypes)

local Localization = require(Parent.Localization)
local KeyboardAction = require(script.Parent.KeyboardAction)
local FFlagHelpPageCCL = require(Parent_2.Flags.FFlagHelpPageCCL)
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local u35 = React.memo(function(a1)
    -- Line: 25
    -- upvalues: useTokens (val), useLocalization (val), React (val), View (val), Text (val), FFlagHelpPageCCL (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col align-y-center align-x-left size-full-0 auto-y padding-x-small padding-y-small",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            React.createElement(
                Text,
                {
                    key = "title-text",
                    tag = {
                        ["auto-xy text-title-small text-wrap text-align-x-left"] = FFlagHelpPageCCL,
                        ["auto-xy text-title-medium text-wrap text-align-x-left"] = not FFlagHelpPageCCL,
                    },
                    textStyle = (useTokens()).Color.Extended.White.White_100,
                    Text = (useLocalization({title = a1.title})).title,
                }
            ),
        }
    )
end)

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: React (val), u35 (val), KeyboardAction (val), View (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col align-y-top align-x-center size-full gap-xxsmall",
            testId = "KeyboardGroup",
            LayoutOrder = a1.group.layoutOrder,
        },
        (React.useMemo(
            function() -- Line: 53; upvalues: React (upval), u35 (upval), a1 (val), KeyboardAction (upval)
                local v1 = {}
                table.insert(
                    v1,
                    (React.createElement(
                        u35,
                        {
                            LayoutOrder = 0,
                            title = a1.group.label,
                            key = "groupTitle-" .. a1.group.id,
                        }
                    ))
                )

                for i, j in a1.controls do
                    if j.keyboardInput ~= nil then
                        table.insert(
                            v1,
                            (React.createElement(
                                KeyboardAction,
                                {
                                    control = j,
                                    LayoutOrder = j.keyboardInput.layoutOrder,
                                    key = j.label .. j.keyboardInput.layoutOrder,
                                }
                            ))
                        )
                    end
                end

                return v1
            end,
            {a1.controls, a1.group}
        ))
    )
end)