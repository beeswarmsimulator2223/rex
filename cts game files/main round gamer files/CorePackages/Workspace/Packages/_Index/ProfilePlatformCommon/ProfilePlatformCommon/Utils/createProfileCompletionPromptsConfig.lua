-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfilePlatformCommon.ProfilePlatformCommon.Utils.createProfileCompletionPromptsConfig
-- Decompile time: 0.97 ms

local Parent = script:FindFirstAncestor("ProfilePlatformCommon").Parent
local PromptsEntryPoint = (require(Parent.ServerTriggeredModals)).PromptsEntryPoint
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local u27 = game:DefineFastFlag("ProfileCompletionReplaceOnFetch", false)

return function()
    -- Line: 18
    -- upvalues: SduiLoadTimer (val), PromptsEntryPoint (val), AppPage (val), u27 (val)
    -- upvalues: FFlagSduiAllowNoConfigsBuilt (val)
    return {
        configKey = "ProfileCompletion",
        clearOnEmptyResponse = true,
        entryPoint = PromptsEntryPoint.SelfUserProfileOpen,
        surfaceKey = AppPage.ProfilePlatform,
        replaceOnFetch = if not u27 then nil else true,
        allowNoConfigsBuilt = if not FFlagSduiAllowNoConfigsBuilt then nil else true,
        loadTimer = SduiLoadTimer.createLoadTimer("ProfileCompletion"),
    }
end