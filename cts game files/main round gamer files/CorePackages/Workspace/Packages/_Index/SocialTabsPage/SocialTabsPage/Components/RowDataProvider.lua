-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Components.RowDataProvider
-- Decompile time: 2.05 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local useJoinUserInExperience = (require(Parent.SocialExperienceJoin)).useJoinUserInExperience
local DataHydration = require(Parent.DataHydration)
local useCTAForRow = require(SocialTabsPage.Hooks.useCTAForRow)

require(SocialTabsPage.Common.Types)

local useGetPresenceByUserId = (require(Parent.FriendsCommon)).Hooks.useGetPresenceByUserId
local u29 = {
    lastLocation = "",
    userPresenceType = DataHydration.Presence.PresenceEnums.PresenceType.Offline,
}

return React.memo(function(a1)
    -- Line: 30
    -- upvalues: useGetPresenceByUserId (val), u29 (val), useJoinUserInExperience (val), useCTAForRow (val)
    -- types: a1: table
    local v1 = useGetPresenceByUserId(a1.entity.id) or u29
    return a1.createRow({
        presence = v1.userPresenceType,
        primaryCta = useCTAForRow(
            a1.ctaResult,
            a1.actionHandlers,
            a1.entity.id,
            (useJoinUserInExperience(
                a1.entity.id,
                {presence = v1}
            ))
        ),
    })
end)