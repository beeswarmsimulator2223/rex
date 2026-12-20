-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendsMenuShareGameInviteLink
-- Decompile time: 3.32 ms

local Parent = script:FindFirstAncestor("FriendsMenu").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local IconSize = Foundation.Enums.IconSize
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ReducerDependencies = require(Parent.NotificationsCommon).ReducerDependencies
local ShareLinksNetworking = ReducerDependencies.ShareLinksNetworking
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local DeviceInfo = require(Parent.NotificationsCommon).DeviceInfo
local Throttle = (require(Parent.NotificationsCommon)).Throttle
local Popover = Foundation.Popover
local PopoverAlign = Foundation.Enums.PopoverAlign

return function(a1)
    -- Line: 27
    -- upvalues: useDispatch (val), DeviceInfo (val), React (val), ShareLinksNetworking (val), ShareLinksRodux (val)
    -- upvalues: default (val), useLocalization (val), Foundation (val), Throttle (val), Popover (val), IconSize (val)
    -- upvalues: PopoverAlign (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u5 = DeviceInfo.isDesktopDevice()
    local u9, u10 = React.useState(false)

    local function u11()
        -- Line: 31
        -- upvalues: u5 (val), u9 (val), u2 (val), ShareLinksNetworking (upval), ShareLinksRodux (upval)
        -- upvalues: default (upval)
        if u5 and u9 then
            return
        end

        ;((u2(
            (ShareLinksNetworking.GenerateLink.API({
                linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue(),
            }))
        )):andThen(function(a1) -- Line: 40; upvalues: default (upval)
            if a1 and a1.responseBody and a1.responseBody.shortUrl and default then
                default:shareUrl({context = "V1Menu", url = a1.responseBody.shortUrl})
            end
        end)):catch(function(a1) -- Line: 53
            warn(a1)
        end)
    end

    local v1 = useLocalization({
        copied = "Feature.SocialShare.Label.Copied",
        copyLink = if u5 then
            "Feature.SocialShare.Label.CopyLinkToShareWithPeople"
        else
            "Feature.SocialShare.ShareWithPeopleYouKnow",
    })

    return React.createElement(
        Foundation.View,
        {
            tag = "row size-full-1400 padding-x-xxlarge gap-medium align-y-center",
            LayoutOrder = a1.layoutOrder,
            onActivated = Throttle(function() -- Line: 66; upvalues: u11 (val), u5 (val), u10 (val)
                u11()

                if u5 then
                    u10(true)

                    task.delay(
                        2,
                        function() -- Line: 70; upvalues: u10 (upval)
                            u10(false)
                        end
                    )
                end
            end),
        },
        {
            PopoverRoot = React.createElement(
                Popover.Root,
                {isOpen = u9},
                {
                    ShareIconContainer = React.createElement(
                        Foundation.View,
                        {
                            tag = "col radius-circle bg-surface-300 align-x-center align-y-center",
                            Size = UDim2.fromOffset(56, 56),
                        },
                        {
                            ShareIcon = React.createElement(
                                Foundation.Icon,
                                {
                                    name = if u5 then "icons/menu/link" else "icons/actions/share",
                                    size = IconSize.Medium,
                                }
                            ),
                        }
                    ),
                    PopoverAnchor = React.createElement(
                        Popover.Anchor,
                        nil,
                        {
                            LabelText = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "text-title-large size-full align-x-left text-align-x-left",
                                    Text = v1.copyLink,
                                }
                            ),
                        }
                    ),
                    Content = React.createElement(
                        Popover.Content,
                        {tags = "size-full auto-y", hasArrow = false, align = PopoverAlign.End},
                        {
                            CopiedPopoverText = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "auto-xy text-title-small text-align-x-center padding-medium",
                                    Text = v1.copied,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end