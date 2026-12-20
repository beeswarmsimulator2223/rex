-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Flags.EditProfileIXP
-- Decompile time: 2.29 ms

local Parent = script:FindFirstAncestor("EditProfile").Parent
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local getFStringSelfProfileView = require(Parent.SharedFlags).getFStringSelfProfileView
local useUserExperiment = RoactAppExperiment.useUserExperiment
local FFlagEditProfileSetupNewExperimentFlow = require(script.Parent.FFlagEditProfileSetupNewExperimentFlow)
local u24 = game:DefineFastString("EditProfileExperimentKey", "can_view_edit_profile")

local function u25(a1)
    -- Line: 11
    -- upvalues: getFStringSelfProfileView (val), FFlagEditProfileSetupNewExperimentFlow (val), u24 (val)
    local v1 = (a1 or {})[getFStringSelfProfileView()] or {}

    if FFlagEditProfileSetupNewExperimentFlow then
        return v1[u24] == true
    end

    return v1.can_view_edit_profile == true
end

return {
    isExperimentEnabled = u25,
    useIsExperimentEnabled = function(a1)
        -- Line: 25
        -- upvalues: useUserExperiment (val), getFStringSelfProfileView (val), u25 (val)
        -- types: a1: table?
        return useUserExperiment(
            {getFStringSelfProfileView()},
            u25,
            if not a1 then nil else a1.isExposureEnabled
        )
    end,
}