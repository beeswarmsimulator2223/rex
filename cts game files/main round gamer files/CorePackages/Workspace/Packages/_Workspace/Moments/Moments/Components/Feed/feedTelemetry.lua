-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.feedTelemetry
-- Decompile time: 1.87 ms

local Moments = script:FindFirstAncestor("Moments")
local FFlagMomentsCreatorFollowPreference = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)

require(script.Parent.FeedTypes)

return {
    createNoopTelemetry = function() -- Line: 24; upvalues: FFlagMomentsCreatorFollowPreference (val)
        return {
            logView = function(a1, a2) -- Line: 26
            end,
            logAction = function(a1, a2, a3) -- Line: 27; types: a3: table
                return nil
            end,
            logPreference = if not FFlagMomentsCreatorFollowPreference then
                nil
            else
                function(a1, a2) -- Line: 36
                end,
        }
    end,
    createRecordingTelemetry = function() -- Line: 72; upvalues: FFlagMomentsCreatorFollowPreference (val)
        local u0 = {}
        local u1 = {}
        local u4 = if not FFlagMomentsCreatorFollowPreference then nil else {}

        return {
            views = u0,
            actions = u1,
            preferences = u4,
            logView = function(a1, a2) -- Line: 81; upvalues: u0 (val)
                table.insert(
                    u0,
                    {attribution = a1, info = a2}
                )
            end,
            logAction = function(a1, a2, a3) -- Line: 84; upvalues: u1 (val); types: a3: table
                table.insert(
                    u1,
                    {actionType = a1, attribution = a2, payload = a3}
                )
                return nil
            end,
            logPreference = if not FFlagMomentsCreatorFollowPreference then
                nil
            else
                function(a1, a2) -- Line: 94; upvalues: u4 (val)
                    table.insert(
                        assert(u4, "Expected preference records when preferences are enabled"),
                        {preferenceType = a1, attribution = a2}
                    )
                end,
        }
    end,
}