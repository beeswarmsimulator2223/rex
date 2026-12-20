-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicContentsRodux.TopicContentsRodux.AddTopicContents
-- Decompile time: 0.81 ms

local Parent = script:FindFirstAncestor("TopicContentsRodux").Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(Parent.DiscoveryTypes)

return makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 8; types: a1: string, a3: boolean?
        return {topicKey = a1, topicContents = a2, isAppend = a3}
    end
)