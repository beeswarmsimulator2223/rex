-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.logCreationEntryResolved
-- Decompile time: 1.71 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local MomentsCommon = require(Parent.MomentsCommon)
local FFlagMomentsCreationGalleryExitAnalytics = MomentsCommon.Flags.FFlagMomentsCreationGalleryExitAnalytics
local Analytics = MomentsCommon.Analytics
local u12 = {
    GalleryOpened = "gallery_opened",
    EducationShown = "education_shown",
    PermissionDenied = "permission_denied",
    ReadError = "read_error",
    GalleryUnavailable = "gallery_unavailable",
    RequestInFlight = "request_in_flight",
}

return {
    Outcome = u12,
    resolveGalleryOutcome = function(a1, a2, a3) -- Line: 57; upvalues: u12 (val); types: a1: boolean, a2: number, a3: string?
        if not a1 then
            if a3 == u12.PermissionDenied then
                return u12.PermissionDenied
            end

            return u12.ReadError
        end

        if a2 == 0 then
            return u12.EducationShown
        end

        return u12.GalleryOpened
    end,
    log = function(a1, a2, a3)
        -- Line: 64
        -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (val), Analytics (val)
        -- types: a1: string, a2: string?, a3: table?
        local v1 = {entryOutcome = a1}

        if a2 ~= nil then
            v1.creationSessionId = a2
        end

        if FFlagMomentsCreationGalleryExitAnalytics and a3 ~= nil then
            v1.eligibleCaptureCount = tostring(a3.eligible)
            v1.totalCaptureCount = tostring(a3.total)
        end

        Analytics.fireAnalyticsEvent(Analytics.EventNames.MomentCreationEntryResolved, v1)
    end,
}