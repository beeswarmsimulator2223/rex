-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getReplyLabelDescriptor
-- Decompile time: 4.39 ms

return function(a1) -- Line: 35; types: a1: table
    local senderIsLocalUser = a1.senderIsLocalUser
    local senderRepliedToSelf = a1.senderRepliedToSelf
    local senderRepliedToLocalUser = a1.senderRepliedToLocalUser

    if senderIsLocalUser and senderRepliedToSelf then
        return "Feature.Chat.Label.YouRepliedToYou"
    end

    if not a1.isGroup then
        if senderIsLocalUser and not senderRepliedToSelf then
            return "Feature.Chat.Label.OneToOne.YouRepliedToThem"
        end

        if not senderIsLocalUser and senderRepliedToLocalUser then
            return "Feature.Chat.Label.OneToOne.ThemRepliedToYou"
        end

        if not senderIsLocalUser and senderRepliedToSelf then
            return "Feature.Chat.Label.OneToOne.ThemRepliedToThem"
        end

        return "Feature.Chat.Label.UnknownUser"
    end

    if senderIsLocalUser and not senderRepliedToSelf then
        return {"Feature.Chat.Label.Group.YouRepliedToThem", DISPLAY_NAME = a1.repliedToName}
    end

    if not senderIsLocalUser and senderRepliedToLocalUser then
        return {"Feature.Chat.Label.Group.ThemRepliedToYou", DISPLAY_NAME = a1.senderName}
    end

    if not senderIsLocalUser and senderRepliedToSelf then
        return {"Feature.Chat.Label.Group.ThemRepliedToThem", DISPLAY_NAME = a1.senderName}
    end

    if not senderIsLocalUser and not senderRepliedToLocalUser then
        return {
            "Feature.Chat.Label.Group.ThemRepliedToOther",
            DISPLAY_NAME_1 = a1.senderName,
            DISPLAY_NAME_2 = a1.repliedToName,
        }
    end

    return "Feature.Chat.Label.UnknownUser"
end