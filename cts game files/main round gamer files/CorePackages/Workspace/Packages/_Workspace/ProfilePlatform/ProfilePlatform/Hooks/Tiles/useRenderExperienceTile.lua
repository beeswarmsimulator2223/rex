-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.Tiles.useRenderExperienceTile
-- Decompile time: 7.25 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigation = require(Parent.Navigation).useNavigation
local OpenGameDetails = require(Parent.GameDetail).OpenGameDetails
local ExperienceTile = require(ProfilePlatform.BaseComponents.Tiles.ExperienceTile)

require(ProfilePlatform.Common.Types)

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: useDispatch (val), useNavigation (val), React (val), OpenGameDetails (val), ExperienceTile (val)
    -- types: a1: string, a2: string?, a3: function?, a4: boolean?
    local u5 = useDispatch()
    local u7 = useNavigation()
    local u8 = a2 or "ProfileExperienceTile_"
    local v1 = {a3, u5, u7}
    local u16 = React.useCallback(
        function(a1, a2, a3_2) -- Line: 29; upvalues: a3 (val), u5 (val), OpenGameDetails (upval), u7 (val)
            return function()
                -- Line: 30
                -- upvalues: a3 (upval), a1 (val), a2 (val), a3_2 (val), u5 (upval), OpenGameDetails (upval), u7 (upval)
                if a3 then
                    a3(a1, a2, a3_2)
                end

                u5(
                    OpenGameDetails(
                        a1.experienceId,
                        u7,
                        {mountAsFullView = false, showBackButton = true}
                    )
                )
            end
        end,
        v1
    )

    return (React.useCallback(
        function(a1_2, a2, a3, a4_2)
            -- Line: 51
            -- upvalues: React (upval), ExperienceTile (upval), u16 (val), a1 (val), a4 (val), u8 (ref)
            -- types: a2: number, a4_2: number?
            return (React.createElement(
                ExperienceTile,
                {
                    item = a1_2,
                    index = a2,
                    onActivated = u16(a1_2, a2, a4_2),
                    impressionsTag = a1,
                    showFooter = a4,
                }
            )), (("%*%*_"):format(u8, a1_2.experienceId))
        end,
        {a1, u16, u8}
    ))
end