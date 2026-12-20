-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadMenu.QuickMenuControllerBar
-- Decompile time: 2.20 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local LocalizationService = game:GetService("LocalizationService")
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local InGameMenuConstants = require(RobloxGui.Modules.InGameMenuConstants)
local ControllerBar = UIBlox.App.Bar.ControllerBar

require(CorePackages.Workspace.Packages.RobloxTranslator)

local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local useSelector = (require(CorePackages.Workspace.Packages.RoactUtils)).Hooks.RoactRodux.useSelector

return function(a1)
    -- Line: 27
    -- upvalues: Localization (val), LocalizationService (val), React (val), useSelector (val), Roact (val)
    -- upvalues: CoreGui (val), InGameMenuConstants (val), ControllerBar (val)
    local v1 = Localization.new(LocalizationService.RobloxLocaleId)
    local v2 = {
        {text = v1:Format("CoreScripts.TopBar.Respawn"), keyCode = Enum.KeyCode.ButtonY},
        {text = v1:Format("CoreScripts.TopBar.Leave"), keyCode = Enum.KeyCode.ButtonX},
    }

    if a1.chatMenuEnabled then
        table.insert(
            v2,
            1,
            {
                text = v1:Format(
                    if not useSelector(
                        (React.useCallback(function(a1) -- Line: 44
                            return a1.chat.visible
                        end))
                    ) then
                        "CoreScripts.TopBar.ShowChat"
                    else
                        "CoreScripts.TopBar.HideChat"
                ),
                keyCode = Enum.KeyCode.ButtonR1,
            }
        )
    end

    return React.createElement(
        Roact.Portal,
        {target = CoreGui},
        {
            QuickMenuControllerBar = React.createElement(
                "ScreenGui",
                {DisplayOrder = InGameMenuConstants.DisplayOrder.ControllerBar},
                {
                    ControllerBar = React.createElement(
                        ControllerBar,
                        {
                            leftHint = {
                                text = v1:Format("CoreScripts.TopBar.Back"),
                                keyCode = Enum.KeyCode.ButtonB,
                            },
                            rightHints = v2,
                        }
                    ),
                }
            ),
        }
    )
end