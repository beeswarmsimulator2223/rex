-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.GalleryUnavailable
-- Decompile time: 2.22 ms

local u51
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens
local getCloudClientService = require(CorePackages.Workspace.Packages.InExperienceCloudPlay).getCloudClientService
local FFlagLuaAppCloudClientRobloxRealityNameParam = require(CorePackages.Workspace.Packages.InExperienceCloudPlay.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName = require(CorePackages.Workspace.Packages.InExperienceCloudPlay.FStringLuaAppCloudClientRobloxRealityName)
local u45 = {
    title = "Feature.CloudClient.Heading.GalleryUnavailableCloudPlay",
    body = "Feature.CloudClient.Description.GalleryUnavailableCloudPlay",
}

if not FFlagLuaAppCloudClientRobloxRealityNameParam then
    u51 = {
        title = "Feature.CloudClient.Heading.GalleryUnavailableRobloxReality",
        body = "Feature.CloudClient.Description.GalleryUnavailableRobloxReality",
    }
else
    u51 = {
        title = {
            "Feature.CloudClient.Heading.GalleryUnavailableRobloxRealityV2",
            productName = FStringLuaAppCloudClientRobloxRealityName,
        },
    }
    u51.body = {
        "Feature.CloudClient.Description.GalleryUnavailableRobloxRealityV2",
        productName = FStringLuaAppCloudClientRobloxRealityName,
    }
end

return function()
    -- Line: 38
    -- upvalues: useTokens (val), getCloudClientService (val), u51 (val), u45 (val), useLocalization (val), React (val)
    -- upvalues: View (val), Icon (val), IconName (val), Text (val)
    local v1 = useTokens()
    local v2 = getCloudClientService()
    local v3 = if not v2 then u45 else if not v2.IsRobloxRealityEnvironment then u45 else u51
    local v4 = useLocalization({title = v3.title, body = v3.body})

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center size-full",
            testId = "gallery-unavailable",
            padding = {bottom = UDim.new(0, v1.Margin.Large)},
        },
        {
            IconFrame = React.createElement(
                View,
                {tag = "col align-x-center align-y-center size-2400-2400", LayoutOrder = 1},
                {
                    Icon = React.createElement(
                        Icon,
                        {
                            name = IconName.TriangleExclamation,
                            size = v1.Size.Size_1800,
                        }
                    ),
                }
            ),
            Message = React.createElement(
                View,
                {tag = "col gap-xsmall size-full-0 auto-y", LayoutOrder = 2},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-label-large text-wrap content-emphasis",
                            testId = "gallery-unavailable-title",
                            LayoutOrder = 1,
                            Text = v4.title,
                        }
                    ),
                    Body = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium text-wrap content-default",
                            testId = "gallery-unavailable-body",
                            LayoutOrder = 2,
                            Text = v4.body,
                        }
                    ),
                }
            ),
        }
    )
end