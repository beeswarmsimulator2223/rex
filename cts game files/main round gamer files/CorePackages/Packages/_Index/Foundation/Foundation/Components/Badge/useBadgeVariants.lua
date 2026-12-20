-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Badge.useBadgeVariants
-- Decompile time: 6.76 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BadgeVariant = require(Foundation.Enums.BadgeVariant)
local Dash = require(Parent.Dash)
local BadgeShape = require(Foundation.Enums.BadgeShape)
local BadgeSize = require(Foundation.Enums.BadgeSize)
local IconPosition = require(Foundation.Enums.IconPosition)
local IconSize = require(Foundation.Enums.IconSize)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local Flags = require(Foundation.Utility.Flags)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

function variantsFactory(a1)
    -- Line: 36
    -- upvalues: BadgeVariant (val), Flags (val), BadgeSize (val), IconSize (val), BadgeShape (val), IconPosition (val)
    -- upvalues: Dash (val)
    local v1 = {}
    v1[BadgeVariant.Alert] = {
        container = {
            backgroundStyle = {Transparency = 0.8, Color3 = a1.Color.System.Alert.Color3},
        },
        content = {style = a1.Color.Content.Emphasis},
        icon = {style = a1.Color.System.Alert},
    }
    v1[BadgeVariant.Success] = {
        container = {
            backgroundStyle = {Transparency = 0.8, Color3 = a1.Color.System.Success.Color3},
        },
        content = {style = a1.Color.Content.Emphasis},
        icon = {style = a1.Color.System.Success},
    }
    v1[BadgeVariant.Warning] = {
        container = {
            backgroundStyle = {Transparency = 0.8, Color3 = a1.Color.System.Warning.Color3},
        },
        content = {style = a1.Color.Content.Emphasis},
        icon = {style = a1.Color.System.Warning},
    }
    v1[BadgeVariant.Contrast] = {
        container = {backgroundStyle = a1.Color.System.Contrast},
        content = {style = a1.Inverse.Content.Emphasis},
        icon = {style = a1.Inverse.Content.Emphasis},
    }
    v1[BadgeVariant.Standard] = {
        container = {backgroundStyle = a1.Color.ActionStandard.Background},
        content = {style = a1.Color.ActionStandard.Foreground},
        icon = {style = a1.Color.ActionStandard.Foreground},
    }
    v1[BadgeVariant.Neutral] = nil
    local OverMedia = BadgeVariant.OverMedia
    local v2 = {}
    local v3 = {}
    local OverMedia_0 = if not Flags.FoundationBadgeOverMediaAdaptive then
        a1.LightMode.Surface.Surface_100
    else
        a1.Color.OverMedia.OverMedia_0
    v3.backgroundStyle = OverMedia_0
    v3.stroke = if not Flags.FoundationBadgeOverMediaAdaptive then
        {
            Color = a1.LightMode.Stroke.Default.Color3,
            Transparency = a1.LightMode.Stroke.Default.Transparency,
        }
    else
        nil
    v2.container = v3
    v3 = {}
    local OverMedia_0_2 = if not Flags.FoundationBadgeOverMediaAdaptive then
        a1.LightMode.Content.Emphasis
    else
        a1.Inverse.OverMedia.OverMedia_0
    v3.style = OverMedia_0_2
    v2.content = v3
    v3 = {}
    local OverMedia_0_3 = if not Flags.FoundationBadgeOverMediaAdaptive then
        a1.LightMode.Content.Emphasis
    else
        a1.Inverse.OverMedia.OverMedia_0
    v3.style = OverMedia_0_3
    v2.icon = v3
    v1[OverMedia] = v2
    v1[BadgeVariant.OverMediaWhite] = {
        container = {
            backgroundStyle = a1.LightMode.Surface.Surface_100,
            stroke = {
                Color = a1.LightMode.Stroke.Default.Color3,
                Transparency = a1.LightMode.Stroke.Default.Transparency,
            },
        },
        content = {style = a1.LightMode.Content.Emphasis},
        icon = {style = a1.LightMode.Content.Emphasis},
    }
    v1[BadgeVariant.Emphasis] = {
        container = {backgroundStyle = a1.Color.System.Emphasis},
        content = {style = a1.DarkMode.Content.Emphasis},
        icon = {style = a1.DarkMode.Content.Emphasis},
    }
    local v4 = {}
    v4[BadgeSize.XSmall] = {
        container = {tag = "gap-xxsmall size-0-400 padding-x-xsmall"},
        text = {tag = "text-caption-small"},
        icon = {size = IconSize.XSmall},
    }
    v4[BadgeSize.Small] = {
        container = {tag = "gap-xsmall size-0-600 padding-x-small"},
        text = {tag = "text-caption-medium"},
        icon = {size = IconSize.XSmall},
    }
    v4[BadgeSize.Medium] = {
        container = {tag = "gap-xsmall size-0-600 padding-x-small"},
        text = {tag = "text-caption-medium"},
        icon = {size = IconSize.XSmall},
    }

    return {
        common = {
            container = {tag = "row align-x-center align-y-center auto-xy"},
            text = {tag = "auto-xy text-align-x-left text-truncate-split"},
        },
        variants = v1,
        shapes = {
            [BadgeShape.Pill] = {container = {tag = "radius-circle"}},
            [BadgeShape.Box] = {container = {tag = "radius-small"}},
        },
        sizes = v4,
        iconPlacement = {
            [IconPosition.Left] = {text = {tag = "padding-right-xsmall"}},
            [IconPosition.Right] = {text = {tag = "padding-left-xsmall"}},
            [Dash.None] = {text = {tag = "padding-x-xsmall"}},
        },
    }
end

return function(a1, a2, a3, a4, a5)
    -- Line: 197
    -- upvalues: VariantsContext (val), composeStyleVariant (val), Dash (val)
    local v1 = VariantsContext.useVariants("Badge", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.variants[a2], v1.shapes[a3], v1.sizes[a4], v1.iconPlacement[if not a5 then Dash.None else a5])
end