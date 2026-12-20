-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredAdViewability.SponsoredAdViewability.useTagAsSponsoredAdViewabilityCandidate
-- Decompile time: 2.66 ms

local Parent = script:FindFirstAncestor("SponsoredAdViewability").Parent
local React = require(Parent.React)

require(Parent.DiscoveryTypes)

local sponsoredAdViewabilityRegistry = require(script.Parent.sponsoredAdViewabilityRegistry)
require(script.Parent.sponsoredAdViewabilityTypes)

return function(a1, a2) -- Line: 15; upvalues: React (val), sponsoredAdViewabilityRegistry (val); types: a1: table
    local encryptedAdTrackingData = if not a2 then nil else a2.encryptedAdTrackingData
    local tileType = if not a2 then nil else a2.tileType
    local mediaType = if not a2 then nil else a2.mediaType
    local videoPlaybackStateRef = if not a2 then nil else a2.videoPlaybackStateRef
    local videoSource = if not a2 then nil else a2.videoSource
    local isFullscreen = if not a2 then nil else a2.isFullscreen
    local v1 = {
        encryptedAdTrackingData,
        tileType,
        a1,
        mediaType,
        videoPlaybackStateRef,
        videoSource,
        isFullscreen,
    }

    React.useEffect(
        function()
            -- Line: 24
            -- upvalues: encryptedAdTrackingData (val), tileType (val), mediaType (val), a1 (val)
            -- upvalues: sponsoredAdViewabilityRegistry (upval), videoPlaybackStateRef (val), videoSource (val)
            -- upvalues: isFullscreen (val)
            if encryptedAdTrackingData ~= nil and tileType ~= nil and mediaType ~= nil then
                local current = a1.current

                if current == nil then
                    return
                end

                return sponsoredAdViewabilityRegistry.bind(
                    current,
                    {
                        encryptedAdTrackingData = encryptedAdTrackingData,
                        tileType = tileType,
                        mediaType = mediaType,
                        videoPlaybackStateRef = videoPlaybackStateRef,
                        videoSource = videoSource,
                        isFullscreen = isFullscreen,
                    }
                )
            end
        end,
        v1
    )
end