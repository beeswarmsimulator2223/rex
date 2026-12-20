-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostOutcome.handlePostOutcomeToast
-- Decompile time: 3.68 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlags = require(Parent.SharedFlags)
local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local dispatchPostOutcome = require(script.Parent.dispatchPostOutcome)
local findPostOutcomeRecord = require(script.Parent.findPostOutcomeRecord)
local sendrPostOutcomeToast = require(script.Parent.sendrPostOutcomeToast)
local u39 = require(Parent.Loggers).Logger:new("Moments.Upload")
local FFlagMomentsHidePostOutcomeToast = SharedFlags.FFlagMomentsHidePostOutcomeToast

return function(a1, a2)
    -- Line: 19
    -- upvalues: sendrPostOutcomeToast (val), u39 (val), getLocalUserId (val), MomentsGetMomentsUserStore (val)
    -- upvalues: findPostOutcomeRecord (val), dispatchPostOutcome (val), SharedFlags (val)
    -- upvalues: FFlagMomentsHidePostOutcomeToast (val)
    -- types: a2: function?
    local v1 = sendrPostOutcomeToast.parse(a1)

    if v1 == nil then
        u39:debug("event=post_outcome_toast decision=shown reason=no_outcome hasLifecycleData={}", (tostring(a1.lifecycleData ~= nil)))
        return
    end

    local v2 = getLocalUserId()
    local v3, v4 = findPostOutcomeRecord(
        (if v2 == nil then
            nil
        else
            MomentsGetMomentsUserStore(false).getPendingUserMoments(false)[v2])
            or {},
        v1.correlationId
    )

    if v2 ~= nil and v3 ~= nil then
        local v5
        local v6 = {outcome = v1, record = v3, userId = v2, matchedByCorrelationId = v4}

        if not SharedFlags.FFlagMomentsPostFeedbackListener then
            v5 = nil
        else
            v5 = false

            if a2 ~= nil then
                v5 = a2() ~= nil
            end
        end

        v6.shownElsewhere = v5

        function v6.hideToast()
            -- Line: 47
            -- upvalues: FFlagMomentsHidePostOutcomeToast (upval), a2 (val), sendrPostOutcomeToast (upval), a1 (val)
            if not FFlagMomentsHidePostOutcomeToast then
                return false, "hide_flag_off"
            end

            local v1 = if a2 == nil then nil else a2()

            if v1 ~= nil then
                return false, v1
            end

            if not sendrPostOutcomeToast.dismiss(a1) then
                return false, "no_notification_id"
            end

            return true, nil
        end

        dispatchPostOutcome(v6)

        return
    end

    u39:debug("event=post_outcome_toast status={} decision=shown reason=unmatched correlationId={}", v1.status, v1.correlationId)
end