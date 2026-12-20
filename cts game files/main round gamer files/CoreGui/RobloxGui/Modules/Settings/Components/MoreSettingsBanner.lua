-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.MoreSettingsBanner
-- Decompile time: 2.81 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Localization = require(CorePackages.Workspace.Packages.Localization)
local Parent_2 = script.Parent.Parent
local shouldShowMoreSettingsBanner = require(Parent_2.shouldShowMoreSettingsBanner)
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 23
    -- upvalues: React (val), useLocalization (val), useTokens (val), shouldShowMoreSettingsBanner (val), View (val)
    -- upvalues: Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    local isPioneerLaunch = a1.isPioneerLaunch
    local getAvailability = a1.getAvailability
    local v1, u7 = React.useState(false)
    local v2 = useLocalization({text = "CoreScripts.InGameMenu.GameSettings.MoreSettingsAvailable"})
    local v3 = useTokens()
    local v4 = {isPioneerLaunch, getAvailability}

    React.useEffect(
        function()
            -- Line: 31
            -- upvalues: shouldShowMoreSettingsBanner (upval), isPioneerLaunch (val), getAvailability (val), u7 (val)
            local u0 = false
            task.spawn(function()
                -- Line: 34
                -- upvalues: shouldShowMoreSettingsBanner (upval), isPioneerLaunch (upval), getAvailability (upval)
                -- upvalues: u0 (ref), u7 (upval)
                local v1 = shouldShowMoreSettingsBanner(isPioneerLaunch, getAvailability)

                if not u0 and v1 then
                    u7(true)
                end
            end)

            return function() -- Line: 41; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v4
    )

    if v1 and v2.text ~= "" then
        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                padding = {
                    left = UDim.new(0, 10),
                    right = UDim.new(0, 10),
                    bottom = UDim.new(0, v3.Padding.Large),
                },
            },
            {
                Banner = React.createElement(
                    View,
                    {
                        tag = "row align-y-center gap-small size-full-0 auto-y padding-medium stroke-standard stroke-default radius-medium",
                        testId = "MoreSettingsBanner",
                    },
                    {
                        Icon = React.createElement(
                            Icon,
                            {
                                LayoutOrder = 1,
                                name = IconName.CircleI,
                                size = IconSize.Small,
                            }
                        ),
                        Label = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-default",
                                testId = "MoreSettingsAvailableText",
                                Text = v2.text,
                            }
                        ),
                    }
                ),
            }
        )
    end

    return nil
end