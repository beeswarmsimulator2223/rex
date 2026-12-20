-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SchoolInviteCandidates.SchoolInviteCandidates.getSchoolInviteCandidates
-- Decompile time: 1.41 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = (require(Parent.UrlBuilder)).UrlBase

require(Parent_2.Types)

local u17 = ("%*/school-verification-api/v1/school-verification/invite-candidates"):format(UrlBase.APIS)

return function(a1) -- Line: 21; upvalues: HttpClient (val), u17 (val)
    return HttpClient.asPromise(
        (HttpClient.fetch({
            method = "GET",
            analyticsKey = "school-verification.get-invite-candidates",
            url = u17,
            network = a1,
            decode = function(a1) -- Line: 27
                if type(a1) ~= "table" then
                    error("invite-candidates response is not an object")
                end

                local v1 = {}

                for i, j in a1.data do
                    table.insert(
                        v1,
                        {userId = tostring(j.userId), invited = j.invited}
                    )
                end

                return v1
            end,
        }))
    )
end