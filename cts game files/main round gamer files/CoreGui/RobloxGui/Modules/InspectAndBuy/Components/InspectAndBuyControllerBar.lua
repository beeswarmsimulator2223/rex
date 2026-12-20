-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.InspectAndBuyControllerBar
-- Decompile time: 2.00 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local ControllerBar = UIBlox.App.Bar.ControllerBar
local ControllerShortcutKeycodes = require(script.Parent.Common.ControllerShortcutKeycodes)
local Favorite = ControllerShortcutKeycodes.Favorite
local TryOn = ControllerShortcutKeycodes.TryOn
local t = require(CorePackages.Packages.t)
local v1 = Roact.PureComponent:extend("InspectAndBuyControllerBar")
v1.validateProps = t.strictInterface({showTryOn = t.boolean, showFavorite = t.boolean, isFavorited = t.boolean})

function v1.render(a1)
    -- Line: 31
    -- upvalues: RobloxTranslator (val), TryOn (val), Favorite (val), Roact (val), CoreGui (val), ControllerBar (val)
    local v1, v2
    local v3 = {
        {
            text = RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Confirm"),
            keyCode = Enum.KeyCode.ButtonA,
        },
    }

    if a1.props.showTryOn then
        v1 = {}
        v2 = a1.props.tryingOn and RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.TakeOff")
            or RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.TryOn")
        v1.text = v2
        v1.keyCode = TryOn

        table.insert(v3, 1, v1)
    end

    if a1.props.showFavorite then
        v1 = {}
        v2 = a1.props.isFavorited
            and RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Unfavorite")
            or RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Favorite")
        v1.text = v2
        v1.keyCode = Favorite

        table.insert(v3, 1, v1)
    end

    return Roact.createElement(
        Roact.Portal,
        {target = CoreGui},
        {
            InspectAndBuyControllerBar = Roact.createElement(
                "ScreenGui",
                {DisplayOrder = 1, ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
                {
                    ControllerBar = Roact.createElement(
                        ControllerBar,
                        {
                            leftHint = {
                                text = RobloxTranslator:FormatByKey("CoreScripts.TopBar.Back"),
                                keyCode = Enum.KeyCode.ButtonB,
                            },
                            rightHints = v3,
                        }
                    ),
                }
            ),
        }
    )
end

return v1