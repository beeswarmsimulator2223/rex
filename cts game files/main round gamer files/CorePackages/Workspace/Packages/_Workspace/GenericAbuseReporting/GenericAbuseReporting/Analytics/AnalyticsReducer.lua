-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Analytics.AnalyticsReducer
-- Decompile time: 2.67 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.Cryo).Dictionary
local u19 = require(GenericAbuseReporting.Logger):new("AbuseReport Analytics")
local OnFormCommentUpdated = require(GenericAbuseReporting.Analytics.Actions.OnFormCommentUpdated)
local OnFormReasonSelected = require(GenericAbuseReporting.Analytics.Actions.OnFormReasonSelected)
local OnFormLoaded = require(GenericAbuseReporting.Analytics.Actions.OnFormLoaded)
local createReducer = Rodux.createReducer
local v1 = {}

v1[OnFormLoaded.name] = function(a1, a2) -- Line: 37; upvalues: u19 (val), Dictionary (val); types: a1: table
    u19:trace("OnFormLoaded")
    return Dictionary.union(
        a1,
        {
            context = a2.context,
            place_id = a2.place_id,
            accumulated_time_ms = a2.accumulated_time_ms,
        }
    )
end

v1[OnFormReasonSelected.name] = function(a1, a2)
    -- Line: 45
    -- upvalues: u19 (val), Dictionary (val)
    -- types: a1: table
    u19:trace("OnFormReasonSelected - reason_selection: {}", a2.reason_selection)
    return Dictionary.union(
        a1,
        {
            reason_selection = a2.reason_selection,
            reason_change_count = a1.reason_change_count + 1,
        }
    )
end

v1[OnFormCommentUpdated.name] = function(a1, a2)
    -- Line: 52
    -- upvalues: u19 (val), Dictionary (val)
    -- types: a1: table
    u19:trace("OnFormCommentUpdated - comment_added: {}", a2.comment_added)
    return Dictionary.union(
        a1,
        {comment_added = a2.comment_added}
    )
end

return {
    reducer = createReducer(
        {},
        v1
    ),
    initialState = {
        interaction_type = 0,
        context = "Unknown",
        event_type = "GenericAbuseReportWithReasonAndComment",
        place_id = 0,
        accumulated_time_ms = 0,
        reason_selection = "",
        reason_change_count = 0,
        comment_added = false,
    },
}