-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.Hooks.useFilteredMediaItems
-- Decompile time: 2.95 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)
local VideoUtils = require(Parent.VideoUtils)
local useCanDevicePlayVideoPreview = VideoUtils.useCanDevicePlayVideoPreview
local EdpVideoBlockingConfig = VideoUtils.EdpVideoBlockingConfig
local useIsVideoEligible = require(Parent.GameTile).useIsVideoEligible
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local LoggingProtocol = require(Parent.LoggingProtocol)
local reportWarning = require(Parent.DiscoveryAnalytics).Points.reportWarning
local isYouTubeVideo = require(MediaGallery.isYouTubeVideo)
local isValidIdentifier = require(MediaGallery.isValidIdentifier)

require(MediaGallery.MediaGalleryTypes)

return function(a1, a2, a3)
    -- Line: 39
    -- upvalues: useAppPolicy (val), useIsVideoEligible (val), isValidIdentifier (val)
    -- upvalues: useCanDevicePlayVideoPreview (val), EdpVideoBlockingConfig (val), React (val), isYouTubeVideo (val)
    -- upvalues: reportWarning (val), LoggingProtocol (val)
    -- types: a1: table, a2: string, a3: string
    local u5 = useAppPolicy(function(a1) -- Line: 40
        return a1.getShowVideoThumbnails()
    end)
    local v1 = useIsVideoEligible(a2)
    local u13 = not isValidIdentifier(a2) or v1
    local u18 = useCanDevicePlayVideoPreview(EdpVideoBlockingConfig, a2, a3)

    return React.useMemo(
        function()
            -- Line: 50
            -- upvalues: u18 (val), u13 (val), a1 (val), isValidIdentifier (upval), isYouTubeVideo (upval), u5 (val)
            -- upvalues: reportWarning (upval), LoggingProtocol (upval), a3 (val)
            local default, v1, v2, v3
            local v4 = u18() and u13
            local v5 = false

            for i, j in a1 do
                if isValidIdentifier(j.videoId) and not isYouTubeVideo(j.assetTypeId) then
                    v5 = true
                    break
                end
            end

            local v6 = v5 and u13
            local v7 = {}
            local v8 = nil
            local v9 = nil

            for k, n in a1, v8, v9 do
                if not isYouTubeVideo(n.assetTypeId) then
                    if not isValidIdentifier(n.videoId) then
                        if isValidIdentifier(n.imageId) then
                            table.insert(v7, n)
                        else
                            v1 = reportWarning
                            default = LoggingProtocol.default
                            v2 = {
                                appPage = a3,
                                assetTypeId = tostring(n.assetTypeId),
                                hasVideoId = tostring((isValidIdentifier(n.videoId))),
                                hasVideoHash = tostring((isValidIdentifier(n.videoHash))),
                            }
                            v3 = false

                            if n.videoTitle ~= nil then
                                v3 = n.videoTitle ~= ""
                            end

                            v2.hasVideoTitle = tostring(v3)
                            v1(default, "MediaGallery", "Dropping non-video MediaItem with invalid imageId", v2)
                        end
                    elseif v4 then
                        table.insert(v7, n)
                    end
                elseif not v6 and u5 then
                    table.insert(v7, n)
                end
            end

            return v7
        end,
        {a1, u5, u13, u18, a3}
    )
end