-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicContentsRodux.TopicContentsRodux.TopicContentsReducer
-- Decompile time: 3.18 ms

local TopicContentsRodux = script:FindFirstAncestor("TopicContentsRodux")
local TopicContentsModel = require(TopicContentsRodux.TopicContentsModel)
local AddTopicContents = require(TopicContentsRodux.AddTopicContents)
local Parent = TopicContentsRodux.Parent
local Cryo = require(Parent.Cryo)
local AddTopicInfos = require(Parent.TopicInfosRodux).AddTopicInfos

require(Parent.DiscoveryTypes)

return {
    key = "TopicContentsKey",
    reducer = function(a1, a2)
        -- Line: 12
        -- upvalues: AddTopicInfos (val), TopicContentsModel (val), Cryo (val), AddTopicContents (val)
        local v1 = a1 or {}

        if a2.type == AddTopicInfos.name then
            local uniqueKey, v2
            local v3 = {}

            for k, v in pairs(a2.topicInfos) do
                uniqueKey = v.uniqueKey
                v2 = v1[v.uniqueKey] or TopicContentsModel.new()
                v3[uniqueKey] = v2
            end

            return (Cryo.Dictionary.join(v1, v3))
        end

        if a2.type == AddTopicContents.name then
            local topicContents = a2.topicContents
            local v4 = v1[a2.topicKey]

            if v4 ~= nil then
                if a2.isAppend then
                    topicContents.entries = Cryo.List.join(v4.entries, topicContents.entries)
                end

                if topicContents.updatedTimestamp == nil then
                    topicContents.updatedTimestamp = v4.updatedTimestamp
                end
            end

            if topicContents.updatedTimestamp == nil then
                topicContents.updatedTimestamp = tick()
            end

            v1 = Cryo.Dictionary.join(
                v1,
                {[a2.topicKey] = topicContents}
            )
        end

        return v1
    end,
}