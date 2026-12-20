-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredAdViewability.SponsoredAdViewability.sponsoredAdViewabilityRegistry
-- Decompile time: 3.29 ms

local CollectionService = game:GetService("CollectionService")
local Constants = require(script.Parent.Constants)

require(script.Parent.sponsoredAdViewabilityTypes)

local u15 = {}
local u16 = 0

return {
    bind = function(a1, a2)
        -- Line: 16
        -- upvalues: u16 (ref), u15 (val), Constants (val), CollectionService (val)
        -- types: a1: userdata
        local v1 = a2.mediaType == "video"

        if not (a2.mediaType == "image") and not v1 then
            return function() -- Line: 20
            end
        end

        if v1 ~= (a2.videoPlaybackStateRef ~= nil) then
            return function() -- Line: 23
            end
        end

        if a2.isFullscreen == true and not v1 then
            return function() -- Line: 26
            end
        end

        u16 = u16 + 1
        local u29 = tostring(u16)
        u15[u29] = a2

        a1:SetAttribute(Constants.ViewabilityTargetIdAttribute, u29)
        CollectionService:AddTag(a1, Constants.CandidateTag)

        return function()
            -- Line: 34
            -- upvalues: a1 (val), Constants (upval), u29 (val), CollectionService (upval), u15 (upval)
            if (a1:GetAttribute(Constants.ViewabilityTargetIdAttribute)) == u29 then
                CollectionService:RemoveTag(a1, Constants.CandidateTag)
                a1:SetAttribute(Constants.ViewabilityTargetIdAttribute, nil)
            end

            u15[u29] = nil
        end
    end,
    get = function(a1) -- Line: 44; upvalues: u15 (val); types: a1: string
        return u15[a1]
    end,
    _clear = function() -- Line: 48; upvalues: u15 (val)
        for i in u15 do
            u15[i] = nil
        end
    end,
    _size = function() -- Line: 54; upvalues: u15 (val)
        local v1 = 0

        for i in u15 do
            v1 = v1 + 1
        end

        return v1
    end,
}