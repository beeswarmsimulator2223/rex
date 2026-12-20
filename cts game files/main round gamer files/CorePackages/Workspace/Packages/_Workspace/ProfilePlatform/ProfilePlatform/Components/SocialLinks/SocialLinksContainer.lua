-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.SocialLinks.SocialLinksContainer
-- Decompile time: 3.31 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local SocialLinksCarousel = require(ProfilePlatform.Components.SocialLinks.SocialLinksCarousel)
local Enums = require(ProfilePlatform.Common.Enums)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local SocialMediaTypes = Enums.SocialMediaTypes
local Images = UIBlox.App.ImageSet.Images
local u38 = {}
u38[SocialMediaTypes.Twitter] = Images["icons/brands/x"]
u38[SocialMediaTypes.Facebook] = Images["icons/brands/facebook"]
u38[SocialMediaTypes.Discord] = Images["icons/brands/discord"]
u38[SocialMediaTypes.YouTube] = Images["icons/brands/youtube"]
u38[SocialMediaTypes.Twitch] = Images["icons/brands/twitch"]
u38[SocialMediaTypes.Guilded] = Images["icons/brands/guilded"]
u38[SocialMediaTypes.X] = Images["icons/brands/x"]

return function(a1)
    -- Line: 31
    -- upvalues: useProfileJsonComponent (val), Enums (val), useLocalization (val), TextKeys (val), u38 (val)
    -- upvalues: React (val), SocialLinksCarousel (val)
    -- types: a1: table
    local u5 = useProfileJsonComponent(Enums.Components.SocialLinks)
    local u22 = useLocalization({
        facebook = TextKeys.Facebook,
        twitter = TextKeys.X,
        youtube = TextKeys.YouTube,
        twitch = TextKeys.Twitch,
        guilded = TextKeys.Guilded,
        discord = TextKeys.Discord,
        x = TextKeys.X,
    })

    local function u23(a1) -- Line: 43; upvalues: u22 (val), u38 (upval)
        local v1, v2
        local v3 = {}

        for k, v in pairs(a1) do
            v1 = u22[k]
            v2 = u38[k]

            if v and v2 then
                table.insert(
                    v3,
                    {key = k, logo = u38[k], url = v.url, name = v1}
                )
            end
        end

        return v3
    end

    local v1 = {u5, u22}
    local v2 = React.useMemo(
        function() -- Line: 60; upvalues: u23 (val), u5 (val)
            return (u23(u5))
        end,
        v1
    )

    if #v2 > 0 then
        return React.createElement(
            SocialLinksCarousel,
            {layoutOrder = a1.layoutOrder, items = v2, title = a1.title}
        )
    end

    return React.None
end