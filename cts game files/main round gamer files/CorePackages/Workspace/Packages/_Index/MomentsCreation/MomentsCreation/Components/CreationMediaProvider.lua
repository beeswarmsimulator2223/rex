-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.CreationMediaProvider
-- Decompile time: 1.14 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)

require(Parent.Signals)

local MomentsCommon = require(Parent.MomentsCommon)
local enableAudioPlaybackInApp = require(Parent.MediaPlayback).enableAudioPlaybackInApp
local feedPlaybackSuspension = MomentsCommon.Media.feedPlaybackSuspension

require(MomentsCreation.Types.CreationFlowTypes)

return function(a1)
    -- Line: 45
    -- upvalues: React (val), enableAudioPlaybackInApp (val), feedPlaybackSuspension (val)
    -- types: a1: table
    React.useEffect(
        function() -- Line: 46; upvalues: enableAudioPlaybackInApp (upval)
            enableAudioPlaybackInApp()
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 51; upvalues: feedPlaybackSuspension (upval)
            feedPlaybackSuspension.setSuspended(true)
            return function() -- Line: 53; upvalues: feedPlaybackSuspension (upval)
                feedPlaybackSuspension.setSuspended(false)
            end
        end,
        {}
    )

    return React.createElement(React.Fragment, nil, a1.children)
end