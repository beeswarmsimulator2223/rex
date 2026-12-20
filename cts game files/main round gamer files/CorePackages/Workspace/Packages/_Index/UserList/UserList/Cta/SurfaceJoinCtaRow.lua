-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Cta.SurfaceJoinCtaRow
-- Decompile time: 3.89 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local FriendsCommon = require(Parent.FriendsCommon)
local DataHydration = require(Parent.DataHydration)
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId
local InGame = DataHydration.Presence.PresenceEnums.PresenceType.InGame
local useCtaForRow = require(UserList.Hooks.useCtaForRow)
local useProfileCta = require(UserList.Hooks.useProfileCta)
local composeCtaRow = require(script.Parent.composeCtaRow)
local FFlagUserListCanonicalCtaAnalytics = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: useProfileCta (val), useGetPresenceByUserId (val), InGame (val), React (val), useCtaForRow (val)
    -- upvalues: FFlagUserListCanonicalCtaAnalytics (val), Enums (val), composeCtaRow (val)
    -- upvalues: FFlagUserRowCtaAnalytics (val)
    -- types: a1: table
    local id = a1.entity.id
    local ctaConfig = a1.ctaConfig
    local join = ctaConfig.join
    local v1, v2 = useProfileCta(id)
    local v3 = useGetPresenceByUserId(id)
    local universeId = if not v3 then nil else v3.universeId
    local u22 = false

    if v3 ~= nil then
        u22 = false

        if v3.userPresenceType == InGame then
            u22 = false

            if universeId ~= nil then
                u22 = universeId ~= ""
            end
        end
    end

    local onActivated = join.onActivated
    local v4 = {id, u22, onActivated}
    local v5 = useCtaForRow(
        v1,
        v2,
        a1.actionHandlers,
        id,
        ctaConfig,
        React.useMemo(
            function() -- Line: 50; upvalues: onActivated (val), id (val), u22 (val)
                return {
                    isLoading = false,
                    joinExperience = function() -- Line: 52; upvalues: onActivated (upval), id (upval)
                        onActivated(id)
                    end,
                    isInExperience = u22,
                }
            end,
            v4
        ),
        if not FFlagUserListCanonicalCtaAnalytics then nil else a1.index
    )
    local primaryCta = v5.primaryCta

    if primaryCta
        and primaryCta.type == Enums.ButtonTypes.Join
        and join.isVisible
        and not join.isVisible(v3) then
        primaryCta = nil
    end

    local isLoading = v5.isLoading

    if isLoading and join.isJoinExpected and not join.isJoinExpected(id, v3) then
        isLoading = false
    end

    return composeCtaRow(
        a1,
        ctaConfig,
        v3,
        {
            isSelfProfileCta = if not FFlagUserRowCtaAnalytics then nil else v5.isSelfProfileCta,
            primaryCta = primaryCta,
            secondaryCta = v5.secondaryCta,
            isLoading = isLoading,
        }
    )
end)