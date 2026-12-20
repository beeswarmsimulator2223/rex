-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.AllowInventoryReadAccessPrompt
-- Decompile time: 2.60 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Parent = script.Parent.Parent.Parent
local SetAllowInventoryReadAccess = require(Parent.Thunks.SetAllowInventoryReadAccess)
local v1 = Roact.PureComponent:extend("AllowInventoryReadAccessPrompt")
v1.validateProps = t.strictInterface({
    gameName = t.string,
    screenSize = t.Vector2,
    setAvatarReadAccessAllowed = t.callback,
    setAvatarReadAccessDenied = t.callback,
})

function v1.render(a1)
    -- Line: 31
    -- upvalues: Roact (val), InteractiveAlert (val), RobloxTranslator (val), ButtonType (val)
    return Roact.createElement(
        InteractiveAlert,
        {
            title = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.InventoryReadAccessPromptTitle"),
            bodyText = RobloxTranslator:FormatByKey(
                "CoreScripts.AvatarEditorPrompts.InventoryReadAccessPromptText",
                {RBX_NAME = a1.props.gameName}
            ),
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            onActivated = a1.props.setAvatarReadAccessDenied,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.InventoryReadAccessPromptNo"),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = a1.props.setAvatarReadAccessAllowed,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.InventoryReadAccessPromptYes"),
                        },
                    },
                },
            },
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = a1.props.screenSize,
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 65
        return {gameName = a1.gameName, screenSize = a1.screenSize}
    end,
    function(a1) -- Line: 72; upvalues: SetAllowInventoryReadAccess (val)
        return {
            setAvatarReadAccessDenied = function() -- Line: 74; upvalues: a1 (val), SetAllowInventoryReadAccess (upval)
                return a1(SetAllowInventoryReadAccess(false))
            end,
            setAvatarReadAccessAllowed = function() -- Line: 78; upvalues: a1 (val), SetAllowInventoryReadAccess (upval)
                return a1(SetAllowInventoryReadAccess(true))
            end,
        }
    end
)(v1)