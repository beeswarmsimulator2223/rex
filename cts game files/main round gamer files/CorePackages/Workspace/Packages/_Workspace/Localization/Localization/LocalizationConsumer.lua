-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.LocalizationConsumer
-- Decompile time: 4.83 ms

local Parent = script:FindFirstAncestor("Localization").Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local RobloxLocaleIdKey = require(script.Parent.RobloxLocaleIdKey)
local LocalizationRoactContext = require(script.Parent.LocalizationRoactContext)
local localizeStrings = require(script.Parent.localizeStrings)
local u36 = React.Component:extend("LocalizationConsumer")

function u36.init(a1) -- Line: 14; upvalues: LocalizationService (val)
    local localization = a1.props.localization

    if localization == nil then
        error("LocalizationConsumer must be below a LocalizationProvider.")
    end

    a1.state = {locale = LocalizationService.RobloxLocaleId}

    function a1.updateLocalization(a1_2) -- Line: 25; upvalues: localization (val), a1 (val)
        local v1 = localization:GetLocale()

        if v1 ~= a1.state.locale then
            a1:setState({locale = v1})
        end
    end

    a1.connections = {(localization.changed:connect(a1.updateLocalization))}
end

function u36.willUnmount(a1) -- Line: 39
    for k, v in pairs(a1.connections) do
        v:disconnect()
    end
end

function u36.render(a1) -- Line: 45; upvalues: ArgCheck (val), localizeStrings (val), RobloxLocaleIdKey (val)
    local localization = a1.props.localization
    local render = a1.props.render
    local stringsToBeLocalized = a1.props.stringsToBeLocalized

    ArgCheck.isType(render, "function", "LocalizationConsumer.props.render")
    ArgCheck.isType(stringsToBeLocalized, "table", "LocalizationConsumer.props.stringsToBeLocalized")

    local v1 = localizeStrings(localization, stringsToBeLocalized)
    v1[RobloxLocaleIdKey] = a1.state.locale

    return render(v1)
end

return function(a1) -- Line: 60; upvalues: React (val), LocalizationRoactContext (val), u36 (val)
    return React.createElement(
        LocalizationRoactContext.Consumer,
        {
            render = function(a1_2) -- Line: 62; upvalues: React (upval), u36 (upval), a1 (val)
                return React.createElement(
                    u36,
                    {
                        localization = a1_2,
                        render = a1.render,
                        stringsToBeLocalized = a1.stringsToBeLocalized,
                    }
                )
            end,
        }
    )
end