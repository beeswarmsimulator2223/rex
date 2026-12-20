-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChatPrompt["VoiceChatPrompt.storybook"]
-- Decompile time: 0.57 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

require(CorePackages.Packages.UIBlox).init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))
Roact.setGlobalConfig({elementTracing = true, propValidation = true})

return {
    roact = Roact,
    mapStory = function(a1) -- Line: 14; upvalues: Roact (val)
        return function(a1_2) -- Line: 15; upvalues: Roact (upval), a1 (val)
            return Roact.createElement(a1, a1_2)
        end
    end,
}