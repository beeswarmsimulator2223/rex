-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.reportBackgroundUserActionCounter
-- Decompile time: 1.93 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceAnalytics")).Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local Constants = require(script.Parent.Constants)
local sendAXCounterV2 = require(script.Parent.sendAXCounterV2)
local AvatarBackground = AvatarExperienceCommon.Constants.ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground
local u22 = {
    Equip = Constants.AVATAR_EVENT_COUNTER_NAME.AXEquipBackground,
    Unequip = Constants.AVATAR_EVENT_COUNTER_NAME.AXUnequipBackground,
    TryOn = Constants.AVATAR_EVENT_COUNTER_NAME.AXTryOnBackground,
    RemoveTryOn = Constants.AVATAR_EVENT_COUNTER_NAME.AXRemoveTryOnBackground,
}
local u31 = {}

function u31.report(a1) -- Line: 25; upvalues: sendAXCounterV2 (val), u22 (val); types: a1: string
    sendAXCounterV2(u22[a1])
end

function u31.reportIfAvatarBackgroundAsset(a1, a2, a3)
    -- Line: 30
    -- upvalues: AvatarBackground (val), u31 (val)
    -- types: a1: string, a2: string?, a3: string?
    if AvatarBackground and a2 == "Asset" and a3 == AvatarBackground then
        u31.report(a1)
    end
end

return u31