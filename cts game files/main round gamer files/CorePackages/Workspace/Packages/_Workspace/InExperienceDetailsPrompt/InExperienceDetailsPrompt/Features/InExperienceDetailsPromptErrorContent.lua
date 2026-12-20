-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Features.InExperienceDetailsPromptErrorContent
-- Decompile time: 2.69 ms

local Parent = script:FindFirstAncestor("InExperienceDetailsPrompt").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local EnumGameDetailErrorTypes = require(Parent.DiscoveryTypes).EnumGameDetailErrorTypes

local function getErrorDisplayMessage(a1, a2)
    -- Line: 18
    -- upvalues: EnumGameDetailErrorTypes (val)
    -- types: a1: string, a2: table
    if a1 == EnumGameDetailErrorTypes.ExperienceUnavailable then
        return a2.experienceUnavailable
    end

    return a2.noInternet
end

return function(a1)
    -- Line: 25
    -- upvalues: useTokens (val), useLocalization (val), EnumGameDetailErrorTypes (val), React (val), View (val)
    -- upvalues: Icon (val), Enums (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        experienceUnavailable = "Feature.GamePage.QuickLaunch.LaunchError.TemporarilyUnavailable",
        noInternet = "Feature.EmptyStatePage.Message.NoInternet",
    })

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y items-center gap-medium padding-bottom-large padding-top-large"},
        {
            Icon = React.createElement(
                Icon,
                {
                    layoutOrder = 1,
                    name = Enums.IconName.TriangleExclamation,
                    size = v1.Size.Size_1700,
                }
            ),
            Message = React.createElement(
                Text,
                {
                    tag = "text-body-large size-full-0 auto-y text-center text-wrap",
                    layoutOrder = 2,
                    Text = if a1.errorType ~= EnumGameDetailErrorTypes.ExperienceUnavailable then
                        v2.noInternet
                    else
                        v2.experienceUnavailable,
                }
            ),
        }
    )
end