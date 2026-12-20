-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow.hooks.useSocialCountsData
-- Decompile time: 6.07 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Localization = require(Parent.Localization)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileJson = require(ProfilePlatform.Hooks.useProfileJson)
local useLocalization = Localization.Hooks.useLocalization
local abbreviateCount = Localization.abbreviateCount
local SocialCountsConfig = require(script.Parent.Parent.config.SocialCountsConfig)
local FFlagProfilePlatformGracefulVisibility = require(ProfilePlatform.Flags.FFlagProfilePlatformGracefulVisibility)

return function(a1, a2, a3, a4)
    -- Line: 29
    -- upvalues: useProfileJsonComponent (val), Enums (val), FFlagProfilePlatformGracefulVisibility (val)
    -- upvalues: useProfileJson (val), React (val), Cryo (val), SocialCountsConfig (val), useLocalization (val)
    -- upvalues: abbreviateCount (val)
    -- types: a1: string, a2: boolean, a3: boolean, a4: table?
    local counts = useProfileJsonComponent(Enums.Components.UserProfileHeader).counts
    local u24 = true

    if FFlagProfilePlatformGracefulVisibility then
        local v1 = useProfileJson()
        local v2 = false

        if v1.components ~= nil then
            v2 = v1.components[Enums.Components.Friends] ~= nil
        end

        u24 = v2
    end

    local u32 = useLocalization(
        (React.useMemo(
            function() -- Line: 42; upvalues: Cryo (upval), SocialCountsConfig (upval)
                return Cryo.Dictionary.map(
                    SocialCountsConfig.RowConfig,
                    function(a1) -- Line: 43
                        return a1.textKey
                    end
                )
            end,
            {}
        ))
    )
    local u40 = useLocalization(
        (React.useMemo(
            function() -- Line: 50; upvalues: Cryo (upval), SocialCountsConfig (upval)
                return Cryo.Dictionary.map(
                    SocialCountsConfig.RowConfig,
                    function(a1) -- Line: 51
                        return a1.singleTextKey
                    end
                )
            end,
            {}
        ))
    )

    return (React.useMemo(
        function()
            -- Line: 58
            -- upvalues: counts (val), SocialCountsConfig (upval), FFlagProfilePlatformGracefulVisibility (upval)
            -- upvalues: u24 (ref), u32 (val), u40 (val), a4 (val), abbreviateCount (upval), a3 (val), a2 (val)
            local v1, v2, v3, v4
            local v5 = {}
            local v6 = nil
            local v7 = nil

            for i, j in counts, v6, v7 do
                v1 = SocialCountsConfig.RowConfig[i]

                if v1 then
                    v2 = counts[v1.enabledKey]

                    if v2 == nil then
                        v2 = true
                    end

                    if FFlagProfilePlatformGracefulVisibility and i == "friendsCount" then
                        v2 = v2 and u24
                    end

                    v3 = u32[i]

                    if j == 1 and u40[i] then
                        v3 = u40[i]
                    end

                    v4 = nil

                    if v1.getLeading and a4 then
                        v4 = v1.getLeading({mutualFriendIds = a4})
                    end

                    table.insert(
                        v5,
                        {
                            fieldName = i,
                            count = abbreviateCount(j),
                            text = v3,
                            layoutOrder = v1.layoutOrder,
                            leading = v4,
                            isDisabled = v1.getIsDisabled(a3, a2, v2),
                        }
                    )
                end
            end

            table.sort(
                v5,
                function(a1, a2) -- Line: 101
                    return a1.layoutOrder < a2.layoutOrder
                end
            )

            return v5
        end,
        {counts, u32, u40, a3, a2, a4, u24}
    ))
end