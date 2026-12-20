-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat["BubbleChat.storybook"]
-- Decompile time: 1.15 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)

require(CorePackages.Packages.UIBlox).init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))

local StoryStore = require(script.Parent.Helpers.StoryStore)
local ChatSettings = require(script.Parent.ChatSettings)

Roact.setGlobalConfig({elementTracing = true, propValidation = true})

return {
    roact = Roact,
    mapStory = function(a1)
        -- Line: 19
        -- upvalues: Roact (val), RoactRodux (val), StoryStore (val), Cryo (val), ChatSettings (val)
        return function(a1_2)
            -- Line: 20
            -- upvalues: Roact (upval), RoactRodux (upval), StoryStore (upval), a1 (val), Cryo (upval)
            -- upvalues: ChatSettings (upval)
            return Roact.createElement(
                RoactRodux.StoreProvider,
                {store = StoryStore},
                {
                    Story = Roact.createElement(
                        a1,
                        Cryo.Dictionary.join(
                            a1_2,
                            {chatSettings = ChatSettings}
                        )
                    ),
                }
            )
        end
    end,
}