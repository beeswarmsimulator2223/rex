-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SpawnEffectTooltip.SpawnEffectTooltipApp
-- Decompile time: 2.59 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local u27 = game:DefineFastInt("SpawnEffectTooltipDurationSeconds", 4)

return function(a1)
    -- Line: 17
    -- upvalues: React (val), u27 (val), View (val), Snackbar_DEPRECATED (val), RobloxTranslator (val), IconName (val)
    -- types: a1: table
    local v1, u5 = React.useState(true)
    local useEffect = React.useEffect
    local v2 = {a1.onDismissed}

    useEffect(
        function() -- Line: 19; upvalues: u27 (upval), u5 (val), a1 (val)
            local u3 = task.delay(
                u27,
                function() -- Line: 20; upvalues: u5 (upval), a1 (upval)
                    u5(false)
                    a1.onDismissed()
                end
            )
            return function() -- Line: 24; upvalues: u3 (val)
                task.cancel(u3)
            end
        end,
        v2
    )

    if not v1 then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center anchor-bottom-center size-full-0 auto-y",
            Position = UDim2.fromScale(0.5, 0.9),
        },
        {
            SnackbarContent = React.createElement(
                Snackbar_DEPRECATED,
                {
                    title = RobloxTranslator:FormatByKey("Feature.RobloxSubscription.Notification.SpawnEffectFTUX"),
                    icon = IconName.RobloxPlus,
                }
            ),
        }
    )
end