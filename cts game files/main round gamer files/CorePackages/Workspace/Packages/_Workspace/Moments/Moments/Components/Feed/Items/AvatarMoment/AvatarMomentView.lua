-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.AvatarMomentView
-- Decompile time: 2.65 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local FFlagProfileRenderAvatarMoments = require(Parent.SharedFlags).FFlagProfileRenderAvatarMoments
local FFlagMomentsAvatarSceneStage = require(Moments.Flags.FFlagMomentsAvatarSceneStage)
local MomentItem = require(Moments.Components.Feed.Items.Moment.MomentItem)

require(Moments.Components.Feed.Items.Moment.MomentContext)

local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
require(Parent.MomentsTypes)

return function(a1)
    -- Line: 28
    -- upvalues: React (val), MomentsCommon (val), GetMomentsPreferencesStore (val), FFlagMomentsAvatarSceneStage (val)
    -- upvalues: Foundation (val), FFlagProfileRenderAvatarMoments (val), MomentItem (val)
    -- types: a1: table
    local v1 = React.createElement(
        MomentsCommon.Media.MomentMediaView,
        {
            suppressTapToToggle = true,
            momentId = a1.moment.momentId,
            getScaleType = GetMomentsPreferencesStore(false).getMediaScaleType,
        }
    )

    if FFlagMomentsAvatarSceneStage and a1.viewportFrameRef ~= nil then
        v1 = React.createElement(
            Foundation.View,
            {tag = "size-full", backgroundStyle = {Transparency = 1}},
            {
                SceneViewport = React.createElement(
                    "ViewportFrame",
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 0,
                        Size = UDim2.fromScale(1, 1),
                        ref = a1.viewportFrameRef,
                    },
                    {
                        WorldModel = React.createElement(
                            "WorldModel",
                            {ref = a1.worldModelRef}
                        ),
                    }
                ),
                Media = v1,
            }
        )
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "size-full",
            backgroundStyle = {Transparency = 1},
            ref = if FFlagProfileRenderAvatarMoments then
                a1.pageRef
            else
                if not FFlagMomentsAvatarSceneStage then nil else a1.pageRef,
        },
        {
            Moment = React.createElement(
                MomentItem,
                {
                    isStaticMedia = true,
                    isWorkspaceRendered = true,
                    data = a1.data,
                    moment = a1.moment,
                    mediaSurface = v1,
                }
            ),
        }
    )
end