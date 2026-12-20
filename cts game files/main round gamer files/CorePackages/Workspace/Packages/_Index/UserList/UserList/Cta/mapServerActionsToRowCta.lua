-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Cta.mapServerActionsToRowCta
-- Decompile time: 8.60 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local Foundation = require(Parent.Foundation)
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

local FFlagUserListCanonicalCtaAnalytics = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListActionsV2 = require(Parent.SharedFlags).FFlagUserListActionsV2
local FFlagUserListHideNotJoinableJoin = (require(Parent.SharedFlags)).FFlagUserListHideNotJoinableJoin
local IconName = Foundation.Enums.IconName
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonTypes = Enums.ButtonTypes
local Joinability = Enums.Joinability
local u35 = {}
u35.AddFriend = {buttonType = ButtonTypes.Add, handlerKey = ButtonTypes.Add}
u35.AcceptFriendRequest = {
    supportsDismiss = true,
    buttonType = ButtonTypes.Accept,
    handlerKey = ButtonTypes.Accept,
}
u35.PendingFriendRequest = {isDisabled = true, buttonType = ButtonTypes.Pending}
u35.CannotAddFriend = {isDisabled = true, buttonType = ButtonTypes.Add}
u35.Chat = {
    buttonType = ButtonTypes.Chat,
    handlerKey = ButtonTypes.Chat,
    variant = ButtonVariant.Standard,
}
u35.JoinExperience = {buttonType = ButtonTypes.Join}

local function u52() -- Line: 55
end

local function isSupported(a1, a2) -- Line: 57; types: a1: table?, a2: string
    if not a1 then
        return true
    end

    for i, j in a1 do
        if j == a2 then
            return true
        end
    end

    return false
end

local function isJoinable(a1, a2) -- Line: 69; upvalues: ButtonTypes (val), Joinability (val)
    if a2 and a2.enableJoinabilityCheck and a1.type == ButtonTypes.JoinExperience then
        return a1.joinability ~= Joinability.NotJoinable
    end

    return true
end

return function(a1, a2, a3, a4, a5)
    -- Line: 76
    -- upvalues: u35 (val), FFlagUserListHideNotJoinableJoin (val), ButtonTypes (val), Joinability (val)
    -- upvalues: FFlagUserListCanonicalCtaAnalytics (val), u52 (val), FFlagUserListActionsV2 (val), IconName (val)
    -- types: a3: string, a5: number?
    if a1 and a1.buttons then
        local type, u170, u98, v1, v2, v3, v4
        local supportedActions = if not a4 then nil else a4.supportedActions
        local buttons = a1.buttons
        local v5 = nil
        local v6 = nil
        local v7, v8 = a4, a2

        for i, j in buttons, v5, v6 do
            v1 = u35[j.type]

            if FFlagUserListHideNotJoinableJoin
                and not (if not v7 then
                    true
                else
                    if not v7.enableJoinabilityCheck then
                        true
                    else
                        if j.type == ButtonTypes.JoinExperience then
                            j.joinability ~= Joinability.NotJoinable
                        else
                            true) then
                continue
            end

            if v1 then
                type = j.type

                if supportedActions then
                    v4 = supportedActions

                    for k, n in v4 do
                        if n == type then
                            if false then
                                break
                            end

                            u98 = if not v1.handlerKey then nil else v8[v1.handlerKey]
                            v3 = {type = v1.buttonType}
                            v3.onActivated = if not u98 then
                                u52
                            else
                                function()
                                    -- Line: 99
                                    -- upvalues: u98 (val), a3 (val), FFlagUserListCanonicalCtaAnalytics (upval)
                                    -- upvalues: a5 (val)
                                    u98(a3, if not FFlagUserListCanonicalCtaAnalytics then nil else a5)
                                end
                            v3.isDisabled = if not FFlagUserListActionsV2 then
                                v1.isDisabled
                            else
                                if v1.isDisabled then
                                    true
                                else
                                    if j.disabledReason == nil then nil else true
                            v3.disabledReason = j.disabledReason
                            v3.variant = v1.variant
                            v3.minWidth = if not v7 then nil else v7.primaryCtaMinWidth
                            v3.maxWidth = if not v7 then nil else v7.primaryCtaMaxWidth
                            v4 = nil

                            if v1.supportsDismiss and v7 and v7.showDismissForRequests then
                                u170 = v8[ButtonTypes.Dismiss]
                                v4 = {
                                    type = ButtonTypes.Dismiss,
                                    icon = IconName.X,
                                    onActivated = if not u170 then
                                        u52
                                    else
                                        function()
                                            -- Line: 119
                                            -- upvalues: u170 (val), a3 (val)
                                            -- upvalues: FFlagUserListCanonicalCtaAnalytics (upval), a5 (val)
                                            u170(a3, if not FFlagUserListCanonicalCtaAnalytics then nil else a5)
                                        end,
                                }
                            end

                            return {primaryCta = v3, secondaryCta = v4}
                        end
                    end

                    v2 = false
                else
                    v2 = true
                end

                if v2 then
                    u98 = if not v1.handlerKey then nil else v8[v1.handlerKey]
                    v3 = {type = v1.buttonType}
                    v3.onActivated = if not u98 then
                        u52
                    else
                        function()
                            -- Line: 99
                            -- upvalues: u98 (val), a3 (val), FFlagUserListCanonicalCtaAnalytics (upval), a5 (val)
                            u98(a3, if not FFlagUserListCanonicalCtaAnalytics then nil else a5)
                        end
                    v3.isDisabled = if not FFlagUserListActionsV2 then
                        v1.isDisabled
                    else
                        if v1.isDisabled then
                            true
                        else
                            if j.disabledReason == nil then nil else true
                    v3.disabledReason = j.disabledReason
                    v3.variant = v1.variant
                    v3.minWidth = if not v7 then nil else v7.primaryCtaMinWidth
                    v3.maxWidth = if not v7 then nil else v7.primaryCtaMaxWidth
                    v4 = nil

                    if v1.supportsDismiss and v7 and v7.showDismissForRequests then
                        u170 = v8[ButtonTypes.Dismiss]
                        v4 = {
                            type = ButtonTypes.Dismiss,
                            icon = IconName.X,
                            onActivated = if not u170 then
                                u52
                            else
                                function()
                                    -- Line: 119
                                    -- upvalues: u170 (val), a3 (val), FFlagUserListCanonicalCtaAnalytics (upval)
                                    -- upvalues: a5 (val)
                                    u170(a3, if not FFlagUserListCanonicalCtaAnalytics then nil else a5)
                                end,
                        }
                    end

                    return {primaryCta = v3, secondaryCta = v4}
                end
            end
        end

        return {}
    end

    return {}
end