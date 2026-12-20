-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.SplitPaneVariant
-- Decompile time: 10.87 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local SharedFlags = require(Parent.SharedFlags)
local AppSplitView = require(Parent.AppSplitView)
local SplitPaneSlot = AppSplitView.Enums.SplitPaneSlot
local FFlagSplitPaneExperimentVariants = SharedFlags.FFlagSplitPaneExperimentVariants
local FFlagSplitPaneVariantDefaultCollapsed = SharedFlags.FFlagSplitPaneVariantDefaultCollapsed
local FFlagSplitPaneVariantAvatarOnHomeOnly = SharedFlags.FFlagSplitPaneVariantAvatarOnHomeOnly
local FFlagSplitPaneVariantCollapsedAutoOpen = SharedFlags.FFlagSplitPaneVariantCollapsedAutoOpen
local FFlagSplitPaneAvatarOnlyAlwaysExpanded = SharedFlags.FFlagSplitPaneAvatarOnlyAlwaysExpanded
local u19 = {
    name = "DefaultOpen",
    defaultOpen = true,
    autoExpandOnSupportOpen = true,
    avatarOnHome = true,
    supportSlotEligible = true,
    profileSupportSlotEligibleWhenCollapsed = true,
    educationModal = true,
}
local u20 = {
    name = "DefaultCollapsed",
    defaultOpen = false,
    autoExpandOnSupportOpen = false,
    avatarOnHome = true,
    supportSlotEligible = true,
    profileSupportSlotEligibleWhenCollapsed = false,
    educationModal = true,
}
local u21 = {
    name = "AvatarOnHomeOnly",
    defaultOpen = true,
    autoExpandOnSupportOpen = true,
    avatarOnHome = true,
    supportSlotEligible = false,
    profileSupportSlotEligibleWhenCollapsed = true,
    educationModal = true,
}
local u22 = {
    name = "CollapsedAutoOpen",
    defaultOpen = false,
    autoExpandOnSupportOpen = true,
    avatarOnHome = false,
    supportSlotEligible = true,
    profileSupportSlotEligibleWhenCollapsed = true,
    educationModal = false,
}
local u28 = false
local u29 = u19

local function resolveVariant()
    -- Line: 88
    -- upvalues: u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
    -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
    -- upvalues: u20 (val), u28 (ref), u29 (ref)
    local v1 = u19

    if FFlagSplitPaneVariantCollapsedAutoOpen then
        v1 = u22
    elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
        v1 = u21
    elseif FFlagSplitPaneVariantDefaultCollapsed then
        v1 = u20
    end

    u28 = true
    u29 = v1

    return v1
end

return {
    getVariantConfig = function()
        -- Line: 103
        -- upvalues: u28 (ref), u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref)
        if not u28 then
            local v1 = u19

            if FFlagSplitPaneVariantCollapsedAutoOpen then
                v1 = u22
            elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                v1 = u21
            elseif FFlagSplitPaneVariantDefaultCollapsed then
                v1 = u20
            end

            u28 = true
            u29 = v1
        end

        return u29
    end,
    isPaneCollapsedByDefault = function()
        -- Line: 110
        -- upvalues: u28 (ref), u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref)
        if not u28 then
            local v1 = u19

            if FFlagSplitPaneVariantCollapsedAutoOpen then
                v1 = u22
            elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                v1 = u21
            elseif FFlagSplitPaneVariantDefaultCollapsed then
                v1 = u20
            end

            u28 = true
            u29 = v1
        end

        return not u29.defaultOpen
    end,
    shouldAutoExpandOnSupportOpen = function()
        -- Line: 114
        -- upvalues: u28 (ref), u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref)
        if not u28 then
            local v1 = u19

            if FFlagSplitPaneVariantCollapsedAutoOpen then
                v1 = u22
            elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                v1 = u21
            elseif FFlagSplitPaneVariantDefaultCollapsed then
                v1 = u20
            end

            u28 = true
            u29 = v1
        end

        return u29.autoExpandOnSupportOpen
    end,
    isSupportPaneAlwaysExpanded = function()
        -- Line: 119
        -- upvalues: u28 (ref), u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref)
        if not u28 then
            local v1 = u19

            if FFlagSplitPaneVariantCollapsedAutoOpen then
                v1 = u22
            elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                v1 = u21
            elseif FFlagSplitPaneVariantDefaultCollapsed then
                v1 = u20
            end

            u28 = true
            u29 = v1
        end

        return not u29.supportSlotEligible
    end,
    shouldCollapseOnSupportClose = function()
        -- Line: 124
        -- upvalues: u28 (ref), u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref)
        if not u28 then
            local v1 = u19

            if FFlagSplitPaneVariantCollapsedAutoOpen then
                v1 = u22
            elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                v1 = u21
            elseif FFlagSplitPaneVariantDefaultCollapsed then
                v1 = u20
            end

            u28 = true
            u29 = v1
        end

        return not u29.avatarOnHome
    end,
    shouldShowAvatarOnHome = function()
        -- Line: 128
        -- upvalues: u28 (ref), u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref)
        if not u28 then
            local v1 = u19

            if FFlagSplitPaneVariantCollapsedAutoOpen then
                v1 = u22
            elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                v1 = u21
            elseif FFlagSplitPaneVariantDefaultCollapsed then
                v1 = u20
            end

            u28 = true
            u29 = v1
        end

        return u29.avatarOnHome
    end,
    isEducationModalEnabled = function()
        -- Line: 132
        -- upvalues: u28 (ref), u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref)
        if not u28 then
            local v1 = u19

            if FFlagSplitPaneVariantCollapsedAutoOpen then
                v1 = u22
            elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                v1 = u21
            elseif FFlagSplitPaneVariantDefaultCollapsed then
                v1 = u20
            end

            u28 = true
            u29 = v1
        end

        return u29.educationModal
    end,
    getGameDetailsSplitPaneEligibility = function()
        -- Line: 138
        -- upvalues: FFlagSplitPaneExperimentVariants (val), u28 (ref), u19 (val)
        -- upvalues: FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref), SplitPaneSlot (val)
        if FFlagSplitPaneExperimentVariants then
            if not u28 then
                local v1 = u19

                if FFlagSplitPaneVariantCollapsedAutoOpen then
                    v1 = u22
                elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                    v1 = u21
                elseif FFlagSplitPaneVariantDefaultCollapsed then
                    v1 = u20
                end

                u28 = true
                u29 = v1
            end

            if not u29.supportSlotEligible then
                return nil
            end
        end

        return SplitPaneSlot.Support
    end,
    getProfileSplitPaneEligibility = function(a1)
        -- Line: 145
        -- upvalues: FFlagSplitPaneExperimentVariants (val), u28 (ref), u19 (val)
        -- upvalues: FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref), AppSplitView (val), SplitPaneSlot (val)
        -- types: a1: string?
        if FFlagSplitPaneExperimentVariants then
            if not u28 then
                local v1 = u19

                if FFlagSplitPaneVariantCollapsedAutoOpen then
                    v1 = u22
                elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                    v1 = u21
                elseif FFlagSplitPaneVariantDefaultCollapsed then
                    v1 = u20
                end

                u28 = true
                u29 = v1
            end

            local v2 = u29

            if not v2.supportSlotEligible then
                return nil
            end

            if a1 == AppSplitView.Enums.SupportPaneMode.Collapsed
                and not v2.profileSupportSlotEligibleWhenCollapsed then
                return nil
            end
        end

        return SplitPaneSlot.Support
    end,
    getProfileRoutePresentation = function(a1)
        -- Line: 161
        -- upvalues: FFlagSplitPaneExperimentVariants (val), SplitPaneSlot (val), u28 (ref), u19 (val)
        -- upvalues: FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref), AppSplitView (val)
        -- types: a1: string?
        local Support_2, v1, v2

        if not FFlagSplitPaneExperimentVariants then
            return {
                rendersAboveSplitPane = false,
                splitPaneEligibility = if a1 == nil then nil else SplitPaneSlot.Support,
                rendersOverlay = a1 == nil,
            }
        end

        if a1 == nil then
            Support_2 = nil
        elseif not FFlagSplitPaneExperimentVariants then
            Support_2 = SplitPaneSlot.Support
        else
            if not u28 then
                v2 = u19

                if FFlagSplitPaneVariantCollapsedAutoOpen then
                    v2 = u22
                elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                    v2 = u21
                elseif FFlagSplitPaneVariantDefaultCollapsed then
                    v2 = u20
                end

                u28 = true
                u29 = v2
            end

            v1 = u29
            Support_2 = if v1.supportSlotEligible then
                if a1 ~= AppSplitView.Enums.SupportPaneMode.Collapsed then
                    SplitPaneSlot.Support
                else
                    if v1.profileSupportSlotEligibleWhenCollapsed then SplitPaneSlot.Support else nil
            else
                nil
        end

        v2 = not (Support_2 ~= nil)

        if v2 then
            v2 = true

            if a1 ~= nil then
                local v3

                if not u28 then
                    v3 = u19

                    if FFlagSplitPaneVariantCollapsedAutoOpen then
                        v3 = u22
                    elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                        v3 = u21
                    elseif FFlagSplitPaneVariantDefaultCollapsed then
                        v3 = u20
                    end

                    u28 = true
                    u29 = v3
                end

                v2 = not u29.defaultOpen

                if v2 then
                    if not u28 then
                        v3 = u19

                        if FFlagSplitPaneVariantCollapsedAutoOpen then
                            v3 = u22
                        elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                            v3 = u21
                        elseif FFlagSplitPaneVariantDefaultCollapsed then
                            v3 = u20
                        end

                        u28 = true
                        u29 = v3
                    end

                    v2 = not u29.autoExpandOnSupportOpen
                end
            end
        end

        return {
            splitPaneEligibility = Support_2,
            rendersOverlay = v2,
            rendersAboveSplitPane = not v1 and not v2,
        }
    end,
    getExperienceDetailSplitPaneEligibility = function()
        -- Line: 184
        -- upvalues: FFlagSplitPaneExperimentVariants (val), FFlagSplitPaneAvatarOnlyAlwaysExpanded (val), u28 (ref)
        -- upvalues: u19 (val), FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref), SplitPaneSlot (val)
        if FFlagSplitPaneExperimentVariants and not FFlagSplitPaneAvatarOnlyAlwaysExpanded then
            if not u28 then
                local v1 = u19

                if FFlagSplitPaneVariantCollapsedAutoOpen then
                    v1 = u22
                elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                    v1 = u21
                elseif FFlagSplitPaneVariantDefaultCollapsed then
                    v1 = u20
                end

                u28 = true
                u29 = v1
            end

            if not u29.supportSlotEligible then
                return nil
            end
        end

        return SplitPaneSlot.Support
    end,
    getDevStoreSeeAllSplitPaneEligibility = function()
        -- Line: 195
        -- upvalues: FFlagSplitPaneExperimentVariants (val), u28 (ref), u19 (val)
        -- upvalues: FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref), SplitPaneSlot (val)
        if FFlagSplitPaneExperimentVariants then
            if not u28 then
                local v1 = u19

                if FFlagSplitPaneVariantCollapsedAutoOpen then
                    v1 = u22
                elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                    v1 = u21
                elseif FFlagSplitPaneVariantDefaultCollapsed then
                    v1 = u20
                end

                u28 = true
                u29 = v1
            end

            if not u29.supportSlotEligible then
                return nil
            end
        end

        return SplitPaneSlot.Support
    end,
    getBadgesSeeAllSplitPaneEligibility = function()
        -- Line: 202
        -- upvalues: FFlagSplitPaneExperimentVariants (val), u28 (ref), u19 (val)
        -- upvalues: FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref), SplitPaneSlot (val)
        if FFlagSplitPaneExperimentVariants then
            if not u28 then
                local v1 = u19

                if FFlagSplitPaneVariantCollapsedAutoOpen then
                    v1 = u22
                elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                    v1 = u21
                elseif FFlagSplitPaneVariantDefaultCollapsed then
                    v1 = u20
                end

                u28 = true
                u29 = v1
            end

            if not u29.supportSlotEligible then
                return nil
            end
        end

        return SplitPaneSlot.Support
    end,
    getLeaderboardSeeAllSplitPaneEligibility = function()
        -- Line: 209
        -- upvalues: FFlagSplitPaneExperimentVariants (val), u28 (ref), u19 (val)
        -- upvalues: FFlagSplitPaneVariantCollapsedAutoOpen (val), u22 (val)
        -- upvalues: FFlagSplitPaneVariantAvatarOnHomeOnly (val), u21 (val), FFlagSplitPaneVariantDefaultCollapsed (val)
        -- upvalues: u20 (val), u29 (ref), SplitPaneSlot (val)
        if FFlagSplitPaneExperimentVariants then
            if not u28 then
                local v1 = u19

                if FFlagSplitPaneVariantCollapsedAutoOpen then
                    v1 = u22
                elseif FFlagSplitPaneVariantAvatarOnHomeOnly then
                    v1 = u21
                elseif FFlagSplitPaneVariantDefaultCollapsed then
                    v1 = u20
                end

                u28 = true
                u29 = v1
            end

            if not u29.supportSlotEligible then
                return nil
            end
        end

        return SplitPaneSlot.Support
    end,
    variantConfigs = {u19, u20, u21, u22},
}