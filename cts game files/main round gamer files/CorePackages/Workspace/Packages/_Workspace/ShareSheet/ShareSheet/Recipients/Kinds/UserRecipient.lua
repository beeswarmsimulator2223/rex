-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.Kinds.UserRecipient
-- Decompile time: 2.98 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local React = require(Parent.React)

require(script.Parent.RecipientKind)

local UserProfile = require(Parent.DataHydration.UserProfile)
local useExternalChatUserEligibility = require(Parent.AppChat.useExternalChatUserEligibility)
local v1 = {
    useEligibility = function(a1) -- Line: 26; upvalues: useExternalChatUserEligibility (val), React (val)
        local v1 = {}
        local isActive = a1.isActive and #a1.recipients > 0
        v1.isActive = isActive
        local u12 = useExternalChatUserEligibility(v1)

        return React.useMemo(
            function() -- Line: 29; upvalues: u12 (val)
                return {
                    isLoading = u12.isLoading,
                    isEligible = function() -- Line: 32; upvalues: u12 (upval)
                        return u12.isEligible
                    end,
                }
            end,
            {u12}
        )
    end,
    canSend = function(a1, a2) -- Line: 41
        return a1.canSendToUser(a2.userId)
    end,
    send = function(a1, a2, a3) -- Line: 44
        return a1.sendToUser(a2.userId, a3)
    end,
    getName = function(a1, a2) -- Line: 47; upvalues: UserProfile (val)
        local v1 = UserProfile.getAndFetchUserInfo(a1.userId).info(a2)

        if v1 then
            return v1.displayName
        end

        return ""
    end,
    getParticipantIds = function(a1) -- Line: 51
        return {a1.userId}
    end,
}

return {
    create = function(a1) -- Line: 21; types: a1: string
        return {kind = "user", id = ("user:%*"):format(a1), userId = a1}
    end,
    kind = v1,
}