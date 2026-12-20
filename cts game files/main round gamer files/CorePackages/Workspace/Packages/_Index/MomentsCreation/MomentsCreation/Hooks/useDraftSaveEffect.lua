-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useDraftSaveEffect
-- Decompile time: 2.15 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local MomentsCommon = require(Parent.MomentsCommon)
local GetCreationFlowStore = require(MomentsCreation.Stores.GetCreationFlowStore)
local MomentsDraftStorage = require(MomentsCreation.Storage.MomentsDraftStorage)
local isAvatarMoment = require(MomentsCreation.Utils.isAvatarMoment)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local FFlagMomentsCommentsCreatorControl = require(MomentsCreation.Flags.FFlagMomentsCommentsCreatorControl)
local FFlagMomentsCreateAvatarPosts = (require(Parent.SharedFlags)).FFlagMomentsCreateAvatarPosts
local EventNames = MomentsCommon.Analytics.EventNames

return function(a1)
    -- Line: 26
    -- upvalues: GetCreationFlowStore (val), React (val), Signals (val), FFlagMomentsCommentsCreatorControl (val)
    -- upvalues: FFlagMomentsCreateAvatarPosts (val), isAvatarMoment (val), MomentsDraftStorage (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val)
    -- types: a1: boolean?
    local u3 = GetCreationFlowStore(false)
    local v1 = {u3, a1}

    React.useEffect(
        function()
            -- Line: 29
            -- upvalues: a1 (val), Signals (upval), u3 (val), FFlagMomentsCommentsCreatorControl (upval)
            -- upvalues: FFlagMomentsCreateAvatarPosts (upval), isAvatarMoment (upval), MomentsDraftStorage (upval)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
            if a1 then
                return nil
            end

            return Signals.createEffect(function(a1)
                -- Line: 34
                -- upvalues: u3 (upval), FFlagMomentsCommentsCreatorControl (upval)
                -- upvalues: FFlagMomentsCreateAvatarPosts (upval), isAvatarMoment (upval), MomentsDraftStorage (upval)
                -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
                local v1 = u3.getSelectedCapture(a1)
                local v2 = u3.getDescription(a1)
                local v3 = if not FFlagMomentsCommentsCreatorControl then
                    nil
                else
                    u3.getCommentsEnabled(a1)
                local v4 = u3.getEditsMap(a1)

                if v1 == nil then
                    return
                end

                if FFlagMomentsCreateAvatarPosts and isAvatarMoment(v1) then
                    return
                end

                if not MomentsDraftStorage.save({
                    captureRef = {localId = v1.LocalId, captureType = v1.CaptureType},
                    description = v2,
                    commentsEnabled = v3,
                    edits = v4,
                }) then
                    fireAnalyticsEvent(
                        EventNames.DraftSaveFailedEvent,
                        {}
                    )
                end
            end)
        end,
        v1
    )
end