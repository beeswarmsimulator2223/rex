-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicInfosRodux.TopicInfosRodux.AddTopicInfos
-- Decompile time: 25.56 ms

local Parent = script:FindFirstAncestor("TopicInfosRodux").Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(Parent.DiscoveryTypes)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 12; types: a1: table
        return {topicInfos = a1}
    end
)