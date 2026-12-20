-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MediaSelectionPage.useCaptureSelectionViewModel
-- Decompile time: 3.75 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceLocalizeCaptureShowMore = require(BuildExperience.Flags.FFlagBuildExperienceLocalizeCaptureShowMore)
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 29
    -- upvalues: SignalsReact (val), React (val), FFlagBuildExperienceLocalizeCaptureShowMore (val)
    -- upvalues: useLocalization (val), LocalizationStrings (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState(a1.captureSource.getCaptures)
    local v2 = SignalsReact.useSignalState(a1.captureSource.getIsFinished)
    local u14, u15 = React.useState(nil)
    local v3 = if not FFlagBuildExperienceLocalizeCaptureShowMore then
        nil
    else
        useLocalization({showMore = LocalizationStrings.MEDIA_SELECTION_SHOW_MORE})
    local v4 = {u14}
    local v5 = React.useMemo(
        function() -- Line: 37; upvalues: u14 (val)
            if u14 ~= nil and typeof(u14) == "Object" then
                return Content.fromObject(u14)
            end

            return nil
        end,
        v4
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 44; upvalues: u15 (val)
            u15(a1)
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v7 = {u14, a1.onCaptureConfirmed}

    return {
        captures = v1,
        selectedCapture = u14,
        previewContent = v5,
        isFinished = v2,
        onCaptureSelected = v6,
        onConfirm = useCallback_2(
            function() -- Line: 48; upvalues: u14 (val), a1 (val)
                if u14 ~= nil then
                    a1.onCaptureConfirmed(u14)
                end
            end,
            v7
        ),
        onShowMore = a1.captureSource.fetchMore,
        showMoreText = if not FFlagBuildExperienceLocalizeCaptureShowMore then nil else v3.showMore,
    }
end