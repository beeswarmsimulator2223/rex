-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.UserVoteFeedbackMetadataDerivedFields
-- Decompile time: 1.23 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
require(Parent.Signals)

local GetFFlagEdpPlayerFeedbackEnabled = (require(Parent.SharedFlags)).GetFFlagEdpPlayerFeedbackEnabled
require(script.Parent.UserVoteFeedbackMetadataStoreTypes)

return {
    calculateDerivedField = function(a1, a2, a3) -- Line: 13; upvalues: GetFFlagEdpPlayerFeedbackEnabled (val); types: a1: string
        if a1 ~= "isHidden" then
            return nil
        end

        if GetFFlagEdpPlayerFeedbackEnabled() and a2 and a2.canSubmitReview then
            return false
        end

        return true
    end,
}