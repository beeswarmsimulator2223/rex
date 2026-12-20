-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Cta.CtaRow
-- Decompile time: 5.19 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local FriendsCommon = require(Parent.FriendsCommon)
local SocialExperienceJoin = require(Parent.SocialExperienceJoin)

require(UserList.Common.Types)

local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId
local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience
local useCtaForRow = require(UserList.Hooks.useCtaForRow)
local useProfileCta = require(UserList.Hooks.useProfileCta)
local composeCtaRow = require(script.Parent.composeCtaRow)
local FFlagUserListCanonicalCtaAnalytics = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListSurfacePresenceWins = (require(Parent.SharedFlags)).FFlagUserListSurfacePresenceWins

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: useProfileCta (val), useGetPresenceByUserId (val), useJoinUserInExperience (val), useCtaForRow (val)
    -- upvalues: FFlagUserListCanonicalCtaAnalytics (val), FFlagUserListSurfaceExtensions (val)
    -- upvalues: FFlagUserRowCtaAnalytics (val), composeCtaRow (val), FFlagUserListSurfacePresenceWins (val)
    -- types: a1: table
    local id = a1.entity.id
    local v1, v2 = useProfileCta(id)
    local u9 = useGetPresenceByUserId(id)
    local u32 = useCtaForRow(
        v1,
        v2,
        a1.actionHandlers,
        id,
        a1.ctaConfig,
        useJoinUserInExperience(
            id,
            {presence = u9}
        ),
        if not FFlagUserListCanonicalCtaAnalytics then nil else a1.index
    )

    if not FFlagUserListSurfaceExtensions and not FFlagUserRowCtaAnalytics then
        local ctaConfig_2 = a1.ctaConfig
        local v3 = false

        if ctaConfig_2 ~= nil then
            v3 = false

            if ctaConfig_2.showLoadingPlaceholder ~= false then
                v3 = ctaConfig_2.primaryCtaMinWidth ~= nil
            end
        end

        local u50 = if not u32.isLoading or not v3 or not ctaConfig_2 then
            nil
        else
            {
                minWidth = ctaConfig_2.primaryCtaMinWidth,
                maxWidth = ctaConfig_2.primaryCtaMaxWidth,
            }
        local renderRow = a1.renderRow

        if not renderRow then
            return a1.createRow({
                presence = if not u9 then nil else u9.userPresenceType,
                primaryCta = u32.primaryCta,
                secondaryCta = u32.secondaryCta,
                ctaLoading = u50,
            })
        end

        local createRow = a1.createRow

        return renderRow(
            function(a1)
                -- Line: 78
                -- upvalues: u9 (val), FFlagUserListSurfacePresenceWins (upval), u32 (val), u50 (val), createRow (val)
                local v1 = table.clone(a1)
                v1.presence = if not u9 then nil else u9.userPresenceType

                if FFlagUserListSurfacePresenceWins and a1.presence ~= nil then
                    v1.presence = a1.presence
                end

                v1.primaryCta = u32.primaryCta
                v1.secondaryCta = u32.secondaryCta
                v1.ctaLoading = u50

                return createRow(v1)
            end,
            a1.entity,
            a1.index or 0
        )
    end

    return composeCtaRow(a1, a1.ctaConfig, u9, u32)
end)