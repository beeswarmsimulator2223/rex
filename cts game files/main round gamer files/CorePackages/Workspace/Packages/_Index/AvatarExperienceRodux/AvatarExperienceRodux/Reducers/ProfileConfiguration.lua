-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.ProfileConfiguration
-- Decompile time: 1.98 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)

require(AvatarExperienceRodux.Types.RoduxTypes)

local ApplyProfileConfiguration = require(AvatarExperienceRodux.Actions.ApplyProfileConfiguration)
local CharacterHistoryStateChangeButtonActivated = AvatarExperienceCommon.State.Actions.CharacterHistoryStateChangeButtonActivated
local FFlagAXBackgroundsPersistence = AvatarExperienceFlags.FFlagAXBackgroundsPersistence
local createReducer = Rodux.createReducer
local v1 = {}

v1[ApplyProfileConfiguration.name] = function(a1, a2) -- Line: 37; upvalues: Cryo (val)
    return Cryo.Dictionary.join(a1, a2.profileConfiguration)
end

v1[CharacterHistoryStateChangeButtonActivated.name] = function(a1, a2)
    -- Line: 43
    -- upvalues: FFlagAXBackgroundsPersistence (val)
    if FFlagAXBackgroundsPersistence and a2.equipped then
        return {BackgroundAssetId = a2.equipped.BackgroundAssetId}
    end

    return a1
end

return createReducer(
    {},
    v1
)