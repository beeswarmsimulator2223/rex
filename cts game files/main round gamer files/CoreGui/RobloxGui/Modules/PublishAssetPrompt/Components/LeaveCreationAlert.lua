-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.LeaveCreationAlert
-- Decompile time: 1.35 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local React = require(CorePackages.Packages.React)

return function(a1)
    -- Line: 19
    -- upvalues: React (val), InteractiveAlert (val), RobloxTranslator (val), ButtonType (val)
    -- types: a1: table
    return React.createElement(
        InteractiveAlert,
        {
            title = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.LeaveCreationTitle"),
            bodyText = RobloxTranslator:FormatByKey("CoreScripts.PublishCommon.UnsavedWarning"),
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = false,
                        props = {
                            onActivated = a1.closePrompt,
                            text = RobloxTranslator:FormatByKey("CoreScripts.PublishCommon.Leave"),
                        },
                    },
                    {
                        isDefaultChild = true,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = a1.cancelClosePrompt,
                            text = RobloxTranslator:FormatByKey("CoreScripts.PublishCommon.Stay"),
                        },
                    },
                },
            },
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = a1.screenSize,
        }
    )
end