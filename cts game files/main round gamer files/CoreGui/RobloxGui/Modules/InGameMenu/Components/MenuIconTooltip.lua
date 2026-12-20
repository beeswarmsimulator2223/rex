-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.MenuIconTooltip
-- Decompile time: 3.75 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Parent = script.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local SetMenuIconTooltipOpen = require(Parent.Actions.SetMenuIconTooltipOpen)
local Constants = require(Parent.Parent.TopBar.Constants)
local Tooltip = UIBlox.App.Dialog.Tooltip
local v1 = Roact.PureComponent:extend("MenuIconTooltip")
v1.validateProps = t.strictInterface({isTooltipOpen = t.boolean, onDismiss = t.callback})

function v1.init(a1) -- Line: 28; upvalues: Signals (val), Display (val)
    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 29; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)
end

function v1.render(a1)
    -- Line: 37
    -- upvalues: withLocalization (val), Constants (val), Roact (val), CoreGui (val), Tooltip (val)
    return withLocalization({bodyText = "CoreScripts.InGameMenu.EducationalPopup.MenuIconTooltip"})(function(a1_2)
        -- Line: 40
        -- upvalues: Constants (upval), a1 (val), Roact (upval), CoreGui (upval), Tooltip (upval)
        local v1 = Constants.TopBarHeight * a1.state.UiScale
        local v2 = Vector2.new(Constants.ScreenSideOffset * a1.state.UiScale, v1 - 32)
        local isTooltipOpen = a1.props.isTooltipOpen

        if isTooltipOpen then
            local createElement = Roact.createElement
            local Portal = Roact.Portal
            local v3 = {
                TooltipScreenGui = Roact.createElement(
                    "ScreenGui",
                    {IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
                    {
                        Tooltip = Roact.createElement(
                            Tooltip,
                            {
                                forceClickTriggerPoint = true,
                                triggerPosition = v2,
                                triggerSize = Vector2.new(32, 32),
                                bodyText = a1_2.bodyText,
                                onDismiss = a1.props.onDismiss,
                            }
                        ),
                    }
                ),
            }
            isTooltipOpen = createElement(
                Portal,
                {target = CoreGui},
                v3
            )
        end

        return isTooltipOpen
    end)
end

function v1.willUnmount(a1) -- Line: 65
    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 72
        return {isTooltipOpen = a1.nativeClosePrompt.menuIconTooltipOpen}
    end,
    function(a1) -- Line: 76; upvalues: SetMenuIconTooltipOpen (val)
        return {
            onDismiss = function() -- Line: 78; upvalues: a1 (val), SetMenuIconTooltipOpen (upval)
                a1(SetMenuIconTooltipOpen(false))
            end,
        }
    end
)(v1)