-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.DeferredAvatarMomentContainer
-- Decompile time: 1.92 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local MomentsCommon = require(Parent.MomentsCommon)
local AvatarMomentContainer = require(script.Parent.AvatarMomentContainer)

require(Moments.Components.Feed.FeedTypes)

local useDeferredAvatarMomentViewModel = require(script.Parent.useDeferredAvatarMomentViewModel)
local FFlagMomentsDeferAvatarPostsHydration = require(Parent.SharedFlags).FFlagMomentsDeferAvatarPostsHydration

return function(a1)
    -- Line: 18
    -- upvalues: FFlagMomentsDeferAvatarPostsHydration (val), useDeferredAvatarMomentViewModel (val), React (val)
    -- upvalues: MomentsCommon (val), AvatarMomentContainer (val)
    -- types: a1: table
    local v1

    if (if not FFlagMomentsDeferAvatarPostsHydration then
        nil
    else
        useDeferredAvatarMomentViewModel(a1.item))
        == nil then
        return React.createElement(
            MomentsCommon.Media.MomentMediaView,
            {
                showLoadingSkeleton = true,
                suppressTapToToggle = true,
                momentId = a1.item.moment.momentId,
            }
        )
    end

    if FFlagMomentsDeferAvatarPostsHydration and v1.item == nil then
        return React.createElement(
            MomentsCommon.Media.MomentMediaView,
            {
                showLoadingSkeleton = true,
                suppressTapToToggle = true,
                momentId = a1.item.moment.momentId,
            }
        )
    end

    return React.createElement(
        AvatarMomentContainer,
        {index = a1.index, item = v1.item}
    )
end