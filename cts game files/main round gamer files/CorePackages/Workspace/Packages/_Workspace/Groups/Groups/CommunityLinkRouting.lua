-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.CommunityLinkRouting
-- Decompile time: 13.73 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(Parent.NavigationRodux)

local UrlBase = require(Parent.UrlBuilder).UrlBase
local CommunityListRouting = require(Groups.CommunityListRouting)

local function shouldOpenInCommunities(a1) -- Line: 28; upvalues: CommunityListRouting (val); types: a1: string?
    return CommunityListRouting.isValidGroupId(a1)
        and CommunityListRouting.getShouldUseLuaCommunityList()
end

local function getCurrentRoute(a1) -- Line: 32
    local v1
    local v2 = if not a1 then nil else a1[#a1]

    if v1 then
        return v2, v1[#v1]
    end

    return v2, nil
end

local function communityPostsPage(a1) -- Line: 39; upvalues: AppPage (val); types: a1: string
    return {
        name = AppPage.Groups,
        extraProps = {expandedBranch = "posts", enterFrom = "direct", groupId = a1},
    }
end

local function communityPage(a1, a2, a3) -- Line: 50; upvalues: AppPage (val); types: a1: string, a2: string?
    return {
        name = AppPage.Groups,
        extraProps = {enterFrom = "direct", groupId = a1, source = a2, onClose = a3},
    }
end

local function getWebViewUrl(a1) -- Line: 63
    local detail = a1.detail

    if type(detail) == "string" and string.match(string.lower(detail), "^https?://") then
        return detail
    end

    return nil
end

local function getWebViewCommunity(a1) -- Line: 69; types: a1: string?
    if a1 == nil then
        return nil, nil
    end

    local v1 = string.lower(a1)
    local v2 = string.match(v1, "^[^#?]*")
    local v3 = string.match(v2, "/communities/(%d+)") or string.match(v2, "/groups/(%d+)")

    return v3, string.match(v1, "#.*")
end

local function replaceWebView(a1, a2, a3) -- Line: 78; upvalues: AppPage (val); types: a2: string, a3: table
    local detail = a1[#a1].detail
    local v1 = if type(detail) ~= "string" then
        nil
    else
        if not string.match(string.lower(detail), "^https?://") then nil else detail

    if v1 and (string.lower(v1)) == string.lower(a2) then
        return {}
    end

    return a3.routePagesOverCurrentHistory(
        {
            history = {
                (table.move(
                    a1,
                    1,
                    #a1 - 1,
                    1,
                    {}
                )),
            },
        },
        {a3.communityWebPage(a2)},
        AppPage.Home
    )
end

local function isPostsPath(a1) -- Line: 89; types: a1: string
    local v1 = string.find(a1, "#!")

    if v1 == nil then
        return false
    end

    local v2 = string.match(string.lower((string.sub(a1, v1 + 2))), "^/([^/?#]*)")
    local v3 = true

    if v2 ~= "forums" then
        v3 = v2 == "announcements"
    end

    return v3
end

return {
    openFromWebView = function(a1, a2, a3, a4, a5)
        -- Line: 98
        -- upvalues: getWebViewCommunity (val), UrlBase (val), replaceWebView (val), CommunityListRouting (val)
        -- upvalues: AppPage (val)
        -- types: a1: string, a2: string, a3: table, a5: table
        local v1
        local v2 = if not a4 then nil else a4[#a4]
        local v3 = if not v1 then nil else v1[#v1]

        if v2 ~= nil and v3 ~= nil and a5.isWebViewPage(v3) and next(a3) == nil then
            local v4
            local detail = v3.detail
            local v5, v6 = getWebViewCommunity(if type(detail) ~= "string" then nil else if not string.match(string.lower(detail), "^https?://") then nil else detail)
            local v7 = v5 == a1
            local v8 = ("%*/communities/%*%*"):format(UrlBase.new("www"), a1, a2)

            if v7 and v6 and v6 ~= "#!/about" and not string.find(a2, "#", 1, true) then
                return replaceWebView(v2, v8 .. v6, a5)
            end

            local v9 = CommunityListRouting.isValidGroupId(a1)
                and CommunityListRouting.getShouldUseLuaCommunityList()

            if not v9 then
                return replaceWebView(v2, ("%*#!/"):format((string.match(v8, "^[^#]*"))), a5)
            end

            v9 = v2[#v2 - 1]

            if not v7 then
                v4 = v1 or v8
            elseif not v9 or not a5.isWebViewPage(v9) then
                v4 = nil
            else
                local detail_2 = v9.detail
                v4 = if type(detail_2) ~= "string" then
                    nil
                else
                    if not string.match(string.lower(detail_2), "^https?://") then
                        nil
                    else
                        detail_2
            end

            if v9 and v9.name == AppPage.Groups then
                local v10 = table.move(
                    v2,
                    1,
                    #v2 - 2,
                    1,
                    {}
                )

                if #v10 == 0 then
                    table.insert(
                        v10,
                        {name = AppPage.Home}
                    )
                end

                table.insert(
                    v10,
                    {
                        name = AppPage.Groups,
                        extraProps = {
                            enterFrom = "direct",
                            groupId = a1,
                            source = v4,
                            onClose = if not v9.extraProps then nil else v9.extraProps.onClose,
                        },
                    }
                )

                return {v10}
            end

            return a5.routePagesOverCurrentHistory(
                {
                    history = {
                        if not v7 then v2 else table.move(
                            v2,
                            1,
                            #v2 - 1,
                            1,
                            {}
                        ),
                    },
                },
                {
                    {
                        name = AppPage.Groups,
                        extraProps = {enterFrom = "direct", groupId = a1, source = v4},
                    },
                },
                AppPage.Home
            )
        end

        return nil
    end,
    openTabOverCommunities = function(a1, a2, a3, a4, a5)
        -- Line: 156
        -- upvalues: AppPage (val), CommunityListRouting (val)
        -- types: a1: string, a2: string, a3: string, a5: table
        local v1 = if not a4 then nil else a4[#a4]
        local v2 = if not v1 then nil else v1[#v1]

        if a4 and v2 and v2.name == AppPage.Groups then
            return a5.routePagesOverCurrentHistory(
                {history = a4},
                {a5.communityWebPage(a3)},
                AppPage.Home
            )
        end

        local v3 = string.find(a2, "#!")

        if v3 ~= nil then
            local v4 = string.match(string.lower((string.sub(a2, v3 + 2))), "^/([^/?#]*)")
            v1 = true

            if v4 ~= "forums" then
                v1 = v4 == "announcements"
            end
        else
            v1 = false
        end

        if v1 then
            v1 = CommunityListRouting.isValidGroupId(a1)
                and CommunityListRouting.getShouldUseLuaCommunityList()

            if v1 then
                return {
                    {
                        {name = AppPage.Home},
                        {
                            name = AppPage.Groups,
                            extraProps = {expandedBranch = "posts", enterFrom = "direct", groupId = a1},
                        },
                        (a5.communityWebPage(a3)),
                    },
                }
            end
        end

        return nil
    end,
    openFromGroupLink = function(a1, a2, a3, a4, a5)
        -- Line: 182
        -- upvalues: CommunityListRouting (val), AppPage (val)
        -- types: a1: string?, a2: string, a3: boolean, a4: string?, a5: table
        if a1 ~= nil then
            local v1 = CommunityListRouting.isValidGroupId(a1)
                and CommunityListRouting.getShouldUseLuaCommunityList()

            if v1 then
                local v2, v3

                if a3 then
                    v1 = {}
                    v2 = {{name = AppPage.Home}}
                    v3 = {
                        {name = AppPage.Home},
                        {
                            name = AppPage.Groups,
                            extraProps = {expandedBranch = "posts", enterFrom = "direct", groupId = a1},
                        },
                        (a5.communityWebPage(a2)),
                    }
                    v1[1] = v2
                    v1[2] = v3

                    return v1
                end

                v1 = {}
                v2 = {{name = AppPage.Home}}
                v3 = {}
                local v4 = {name = AppPage.Home}
                local v5 = {
                    name = AppPage.Groups,
                    extraProps = {
                        enterFrom = "direct",
                        groupId = a1,
                        source = if not a4 then nil else if a4 == "" then nil else a4,
                    },
                }
                v3[1] = v4
                v3[2] = v5
                v1[1] = v2
                v1[2] = v3

                return v1
            end
        end

        return nil
    end,
}