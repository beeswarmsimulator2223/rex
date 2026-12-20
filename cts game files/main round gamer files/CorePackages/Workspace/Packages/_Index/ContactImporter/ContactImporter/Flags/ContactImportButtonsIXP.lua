-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Flags.ContactImportButtonsIXP
-- Decompile time: 1.46 ms

local Parent = (script:FindFirstAncestor("ContactImporter")).Parent
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local u14 = game:DefineFastString("ContactImportLayer", "Social.ContactList")
local u20 = game:DefineFastString("ContactImportGreenFindFriendsButtonExperimentVariable", "green_find_friends_button")
local u26 = game:DefineFastString("ContactImportRemoveCloseButtonExperimentVariable", "remove_close_button")
local useUserExperiment = RoactAppExperiment.useUserExperiment

local function u28(a1) -- Line: 12; upvalues: u14 (val), u20 (val)
    local v1 = (a1 or {})[u14] or {}
    return v1[u20] == true
end

local function u29(a1) -- Line: 18; upvalues: u14 (val), u26 (val)
    local v1 = (a1 or {})[u14] or {}
    return v1[u26] == true
end

return {
    isGreenFindFriendsButtonExperimentEnabled = u28,
    isRemoveCloseButtonExperimentEnabled = u29,
    useIsGreenFindFriendsButtonExperimentEnabled = function(a1) -- Line: 27; upvalues: useUserExperiment (val), u14 (val), u28 (val); types: a1: table
        return useUserExperiment(
            {u14},
            u28,
            a1.isExposureEnabled
        )
    end,
    useIsRemoveCloseButtonExperimentEnabled = function(a1) -- Line: 34; upvalues: useUserExperiment (val), u14 (val), u29 (val); types: a1: table
        return useUserExperiment(
            {u14},
            u29,
            a1.isExposureEnabled
        )
    end,
}