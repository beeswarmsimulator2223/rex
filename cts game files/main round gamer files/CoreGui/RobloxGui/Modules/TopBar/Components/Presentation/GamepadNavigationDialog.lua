-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadNavigationDialog
-- Decompile time: 5.82 ms

local CorePackages = game:GetService("CorePackages")
game:GetService("AppStorageService")
game:GetService("HttpService")

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local React = require(CorePackages.Packages.React)

require(CorePackages.Packages.Roact)

local RoactRodux = require(CorePackages.Packages.RoactRodux)
require(CorePackages.Packages.t)

local UIBlox = require(CorePackages.Packages.UIBlox)
local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local withStyle = UIBlox.Core.Style.withStyle
local GamepadNavigationDialogShowCounter = require(script.GamepadNavigationDialogShowCounter)
local Parent_2 = script.Parent.Parent
local Parent_3 = script.Parent.Parent.Parent
local Actions = Parent_2.Parent.Actions
local SetGamepadNavigationDialogOpen = require(Actions.SetGamepadNavigationDialogOpen)
local GetFStringGamepadNavigationDialogABTestLayerName = require(Parent_3.Flags.GetFStringGamepadNavigationDialogABTestLayerName)
local FFlagAlwaysShowGamepadNavigationDialog = require(Parent_3.Flags.FFlagAlwaysShowGamepadNavigationDialog)
local FFlagTopBarDeprecateGamepadNavigationDialogRodux = require(Parent_3.Flags.FFlagTopBarDeprecateGamepadNavigationDialogRodux)
local u82 = GetFStringGamepadNavigationDialogABTestLayerName()
local v1 = RoactAppExperiment.connectUserLayer(
    {u82},
    function(a1, a2) -- Line: 71; upvalues: u82 (val), FFlagAlwaysShowGamepadNavigationDialog (val)
        local v1 = a1[u82] or {}
        return {
            appStorageKey = "GamepadMenuVirtualCursorPromptShown",
            maxShownCount = 1,
            isGamepadNavigationDialogEnabled = FFlagAlwaysShowGamepadNavigationDialog or v1.isGamepadNavigationDialogEnabled,
            selectButtonDismissesGamepadNavigationDialog = v1.selectButtonDismissesGamepadNavigationDialog,
        }
    end
)(GamepadNavigationDialogShowCounter)

if FFlagTopBarDeprecateGamepadNavigationDialogRodux then
    return function(a1)
        -- Line: 31
        -- upvalues: React (val), UserInputService (val), GuiService (val), GamepadNavigationDialogShowCounter (val)
        -- upvalues: FFlagAlwaysShowGamepadNavigationDialog (val)
        local v1, u5 = React.useState(false)
        React.useEffect(
            function() -- Line: 34; upvalues: UserInputService (upval), u5 (val), GuiService (upval)
                local u0 = nil

                local function disconnectGamepadConnected() -- Line: 36; upvalues: u0 (ref)
                    if u0 then
                        u0:Disconnect()

                        u0 = nil
                    end
                end

                if not UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1) then
                    u0 = (UserInputService.GamepadConnected:Connect(function()
                        -- Line: 45
                        -- upvalues: u5 (upval), u0 (ref)
                        u5(true)

                        if u0 then
                            u0:Disconnect()

                            u0 = nil
                        end
                    end))
                else
                    u5(true)
                end

                ;(GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(disconnectGamepadConnected)

                return disconnectGamepadConnected
            end,
            {}
        )

        if v1 then
            return (React.createElement(
                GamepadNavigationDialogShowCounter,
                {
                    selectButtonDismissesGamepadNavigationDialog = false,
                    appStorageKey = "GamepadMenuVirtualCursorPromptShown",
                    maxShownCount = 1,
                    isGamepadNavigationDialogEnabled = FFlagAlwaysShowGamepadNavigationDialog,
                    isGamepadNavigationDialogOpen = v1,
                    SetGamepadNavigationDialogOpen = u5,
                }
            ))
        end

        return nil
    end
end

return RoactRodux.connect(
    function(a1) -- Line: 86
        return {isGamepadNavigationDialogOpen = a1.displayOptions.isGamepadNavigationDialogOpen}
    end,
    function(a1) -- Line: 90; upvalues: SetGamepadNavigationDialogOpen (val)
        return {
            SetGamepadNavigationDialogOpen = function(a1_2) -- Line: 92; upvalues: a1 (val), SetGamepadNavigationDialogOpen (upval)
                return a1(SetGamepadNavigationDialogOpen(a1_2))
            end,
        }
    end
)(v1)