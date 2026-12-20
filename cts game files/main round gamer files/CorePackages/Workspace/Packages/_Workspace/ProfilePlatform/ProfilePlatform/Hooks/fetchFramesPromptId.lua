-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.fetchFramesPromptId
-- Decompile time: 9.25 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local u27 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "modals-api/v1/prompts",
    base = (require(Parent.UrlBuilder)).UrlBase.APIS,
    query = {entryPoint = "SelfUserProfileOpen"},
})()

return function() -- Line: 18; upvalues: Promise (val), HttpService (val), u27 (val)
    return Promise.new(function(a1, a2) -- Line: 19; upvalues: HttpService (upval), u27 (upval)
        (HttpService:RequestInternal({Method = "GET", Url = u27})):Start(function(a1_2, a2_2)
            -- Line: 24
            -- upvalues: a2 (val), HttpService (upval), a1 (val)
            if a1_2 and a2_2 and a2_2.StatusCode == 200 then
                local identifier, pageEntry
                local Body = a2_2.Body
                local v1 = Body

                if typeof(v1) == "string" then
                    local success, err = pcall(function() -- Line: 31; upvalues: HttpService (upval), Body (ref)
                        return HttpService:JSONDecode(Body)
                    end)

                    if not success then
                        a2()
                        return
                    end

                    Body = err
                end

                local pageEntries = Body and (Body.pageEntries or Body.page_entries)

                if not pageEntries then
                    a2()
                    return
                end

                local v2 = nil
                local v3 = nil

                for i, j in pageEntries, v2, v3 do
                    pageEntry = j.pageEntry or j.page_entry

                    if (pageEntry and (pageEntry.robloxComponent or pageEntry.roblox_component))
                        == "ProfileCompletionCardCarousel" then
                        identifier = pageEntry.identifier

                        if identifier and identifier ~= "" then
                            a1(identifier)
                            return
                        end
                    end
                end

                a2()

                return
            end

            a2()
        end)
    end)
end