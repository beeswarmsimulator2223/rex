-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.AvatarMomentPostHydration
-- Decompile time: 3.54 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.DataHydration.MomentsStoreTypes)
require(Moments.Components.Feed.FeedTypes)

local deriveMomentFromPost = require(Moments.Utils.deriveMomentFromPost)

return {
    getAvatarPostPayload = function(a1) -- Line: 15
        local content, content_2, outfit_id, rbxm_data, slots
        local v1 = nil
        local v2 = nil
        local tracks = a1.tracks

        if tracks == nil then
            return nil, nil
        end

        local v3 = nil
        local v4 = nil

        for i, j in tracks, v3, v4 do
            slots = j.slots

            if slots ~= nil then
                for k, n in slots do
                    content = n.content

                    if content ~= nil then
                        if content.type == "avatar_annotation" then
                            outfit_id = content.value.outfit_id

                            if typeof(outfit_id) == "number" and outfit_id > 0 then
                                v2 = outfit_id
                            end
                        elseif content.type == "visual" then
                            content_2 = content.value.content

                            if content_2 ~= nil and content_2.type == "scene" then
                                rbxm_data = content_2.value.rbxm_data

                                if typeof(rbxm_data) == "buffer" and 0 < (buffer.len(rbxm_data)) then
                                    v1 = rbxm_data
                                end
                            end
                        end
                    end
                end
            end
        end

        return v1, v2
    end,
    classifyPost = function(a1, a2, a3, a4) -- Line: 54; upvalues: deriveMomentFromPost (val); types: a3: buffer, a4: number
        local moment = deriveMomentFromPost(a1.moment, a2) or a1.moment

        if moment == a1.moment then
            local metadata = a2.metadata

            if metadata ~= nil
                and typeof(metadata.caption) == "string"
                and metadata.caption ~= "" then
                moment = table.clone(moment)
                moment.metadata = table.clone(a1.moment.metadata)
                moment.metadata.description = metadata.caption
            end
        end

        return {
            kind = "avatarMoment",
            moment = moment,
            outfit = {source = {type = "outfit", id = a4}},
            rbxmData = a3,
        }
    end,
}