-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Share.copyMomentShareLink
-- Decompile time: 2.17 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local fetchShareLink = require(script.Parent.fetchShareLink)
local readAppPolicy = require(script.Parent.readAppPolicy)

return function(a1) -- Line: 18; upvalues: fetchShareLink (val), readAppPolicy (val), default (val)
    if a1.feedItemId ~= nil and a1.feedItemId ~= "" then
        local success, err = pcall(fetchShareLink, a1)

        if success and err then
            local u8 = "Failed"
            return if not pcall(function()
                -- Line: 29
                -- upvalues: readAppPolicy (upval), default (upval), err (val), u8 (ref)
                local v1 = readAppPolicy()

                if (not v1
                        or not v1.EnableShareCaptureCTA or not v1.EligibleForCapturesFeature)
                    and true then
                    default:setClipboardText({context = "MomentsFeed", text = err})

                    u8 = "Copied"

                    return
                end

                default:shareUrl({context = "MomentsFeed", url = err})

                u8 = "Shared"
            end) then
                "Failed"
            else
                u8
        end

        return "Failed"
    end

    return "Failed"
end