-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.usePersonalizedRecommendationsMenuItems
-- Decompile time: 1.91 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local IconName = Foundation.Enums.IconName

return function(a1)
    -- Line: 10
    -- upvalues: useLocalization (val), React (val), IconName (val), Parent (val)
    -- types: a1: string?
    local u3 = useLocalization({label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"})
    return React.useMemo(
        function() -- Line: 15; upvalues: a1 (val), IconName (upval), u3 (val), Parent (upval)
            if a1 == nil then
                return nil
            end

            return {
                {
                    id = "personalizedRecommendations",
                    icon = IconName.Gear,
                    text = u3.label,
                    onActivated = function() -- Line: 24; upvalues: Parent (upval), a1 (upval)
                        local AccountSettingsEntryPoints = require(Parent.AccountSettingsEntryPoints)
                        AccountSettingsEntryPoints.openAccountSettings(
                            AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
                            {surfaceKey = a1}
                        )
                    end,
                },
            }
        end,
        {a1, u3.label}
    )
end