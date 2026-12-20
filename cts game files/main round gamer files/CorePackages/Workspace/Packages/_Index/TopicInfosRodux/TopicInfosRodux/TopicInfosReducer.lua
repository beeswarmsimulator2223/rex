-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicInfosRodux.TopicInfosRodux.TopicInfosReducer
-- Decompile time: 6.03 ms

local TopicInfosRodux = script:FindFirstAncestor("TopicInfosRodux")
local AddTopicInfos = require(TopicInfosRodux.AddTopicInfos)
local Parent = TopicInfosRodux.Parent
local Cryo = require(Parent.Cryo)

require(Parent.DiscoveryTypes)

return {
    key = "TopicInfosKey",
    reducer = function(a1, a2) -- Line: 14; upvalues: AddTopicInfos (val), Cryo (val); types: a1: table?
        local v1 = a1 or {}
        local v2 = v1

        assert(v2, "")

        if a2.type == AddTopicInfos.name then
            v1 = {}

            for i, j in a2.topicInfos do
                v1[j.uniqueKey] = j
            end

            v2 = Cryo.Dictionary.join(v2, v1)
        end

        return v2
    end,
}