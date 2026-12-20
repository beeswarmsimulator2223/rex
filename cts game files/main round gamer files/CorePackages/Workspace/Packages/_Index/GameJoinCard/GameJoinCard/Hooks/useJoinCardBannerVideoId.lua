-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.useJoinCardBannerVideoId
-- Decompile time: 4.21 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getGameMediaStore = require(Parent.DataHydration).Game.getGameMediaStore
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local GameMediaImageType = DiscoveryTypes.GameMediaImageType
local PlayabilityStatusEnum = DiscoveryTypes.PlayabilityStatusEnum
local VideoUtils = require(Parent.VideoUtils)
local isVideoEligibleForPlayability = VideoUtils.isVideoEligibleForPlayability
local useCanDevicePlayVideoPreview = VideoUtils.useCanDevicePlayVideoPreview
local EdpVideoBlockingConfig = VideoUtils.EdpVideoBlockingConfig

local function isValidVideoId(a1) -- Line: 31
    if a1 == nil then
        return false
    end

    local v1 = tostring(a1)
    local v2 = false

    if v1 ~= "" then
        v2 = v1 ~= "0"
    end

    return v2
end

return function(a1, a2, a3)
    -- Line: 39
    -- upvalues: getGameMediaStore (val), SignalsReact (val), useCanDevicePlayVideoPreview (val)
    -- upvalues: EdpVideoBlockingConfig (val), React (val), isVideoEligibleForPlayability (val)
    -- upvalues: PlayabilityStatusEnum (val), GameMediaImageType (val)
    -- types: a1: string, a2: string?, a3: boolean
    local u12 = SignalsReact.useSignalState((getGameMediaStore(false).getAndFetchGameMedia(a1)).data)
    local u17 = useCanDevicePlayVideoPreview(EdpVideoBlockingConfig, a1, "GameJoinCard")

    return React.useMemo(
        function()
            -- Line: 46
            -- upvalues: a3 (val), a1 (val), a2 (val), u12 (val), isVideoEligibleForPlayability (upval)
            -- upvalues: PlayabilityStatusEnum (upval), GameMediaImageType (upval), u17 (val)
            if a3 and a1 ~= "" and a2 ~= nil and u12 ~= nil then
                local v1, v2, videoId
                local v3 = isVideoEligibleForPlayability

                if not v3(
                    true,
                    {
                        isPlayable = a2 == PlayabilityStatusEnum.Playable,
                        playabilityStatus = a2,
                    }
                ) then
                    return nil
                end

                local v4 = nil
                local v5 = nil
                local v6 = nil

                for i, j in u12, v5, v6 do
                    if j.assetTypeId ~= GameMediaImageType.YouTubeVideo then
                        videoId = j.videoId

                        if videoId ~= nil then
                            v2 = tostring(videoId)
                            v1 = false

                            if v2 ~= "" then
                                v1 = v2 ~= "0"
                            end
                        else
                            v1 = false
                        end

                        if v1 then
                            v4 = tostring(j.videoId)
                            break
                        end
                    end
                end

                if v4 ~= nil and u17() then
                    return v4
                end

                return nil
            end

            return nil
        end,
        {a3, a1, a2, u12, u17}
    )
end