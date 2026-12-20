-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.AccountSectionInitializer
-- Decompile time: 1.57 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Settings = CoreGui:WaitForChild("RobloxGui").Modules.Settings
local Utility = require(Settings.Utility)
local Theme = require(Settings.Theme)
local onAccountManagementButtonActivated = require(Settings.onAccountManagementButtonActivated)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local u35 = UDim2.new(0.6, -10, 0, 35)
local u41 = UDim2.new(0.4, 10, 0.5, 0)

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: Utility (val), RobloxTranslator (val), u35 (val), onAccountManagementButtonActivated (val), Theme (val)
    -- upvalues: u41 (val)
    local v1, v2, v3 = Utility:MakeStyledButton(
        "AccountManagementButton",
        RobloxTranslator:FormatByKey("CommonUI.Messages.Action.View"),
        u35,
        function() -- Line: 26; upvalues: onAccountManagementButtonActivated (upval), a3 (val), a4 (val)
            onAccountManagementButtonActivated(a3, a4)
        end,
        a1
    )
    v2.Font = Theme.font(Enum.Font.SourceSans)
    v1.Size = u35
    v1.AnchorPoint = Vector2.new(0, 0.5)
    v1.Position = u41
    a1.AccountManagementFrame = Utility:AddNewRowObject(a1, RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AccountManagement"), v1, nil, nil, (RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AccountManagementDescription")))
    a1.AccountManagementFrame.LayoutOrder = a2.AccountManagementFrame

    v3(a1.AccountManagementFrame)

    return a1.AccountManagementFrame, v1
end