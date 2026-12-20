-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.sharePrivateExperience
-- Decompile time: 1.38 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local UniversalShareSheet = require(Parent.ShareSheet).UniversalShareSheet
local SharedFlags = require(Parent.SharedFlags)
local createExperienceShareLink = require(BuildExperience.utils.createExperienceShareLink)
local FFlagEnableShareSheet = SharedFlags.FFlagEnableShareSheet
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies

return function(a1)
    -- Line: 33
    -- upvalues: createExperienceShareLink (val), FFlagEnableShareSheet (val), UniversalShareSheet (val)
    -- upvalues: isSubjectToDesktopPolicies (val), default (val)
    -- types: a1: number
    return (createExperienceShareLink(a1)):andThen(function(a1)
        -- Line: 34
        -- upvalues: FFlagEnableShareSheet (upval), UniversalShareSheet (upval), isSubjectToDesktopPolicies (upval)
        -- upvalues: default (upval)
        -- types: a1: string?
        if a1 == nil then
            error("sharePrivateExperience: no share link returned")
        end

        if FFlagEnableShareSheet then
            UniversalShareSheet.show({
                context = "BuildExperiencePrivateInvitesShareLink",
                url = a1,
                recipientSource = UniversalShareSheet.RecipientSource.OneToOneFriends,
            })
            return nil
        end

        if isSubjectToDesktopPolicies() then
            default:setClipboardText({context = "BuildExperiencePrivateInvitesShareLink", text = a1})
            return {copiedToClipboard = true, url = a1}
        end

        default:shareUrl({context = "BuildExperiencePrivateInvitesShareLink", url = a1})

        return {copiedToClipboard = false, url = a1}
    end)
end