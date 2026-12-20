-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useNavigateToSortLinkWebView
-- Decompile time: 4.72 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local useNavigation = require(Parent.Navigation).useNavigation
local React = require(Parent.React)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local t = require(Parent.t)
local mutedError = require(Parent.Loggers).mutedError
local LinkingProtocol = require(Parent.LinkingProtocol)
local DeepLinkSource = LinkingProtocol.Enums.DeepLinkSource
local default = LinkingProtocol.LinkingProtocol.default
local u58 = t.strictInterface({
    action = t.string,
    linkPath = t.string,
    webViewSupported = t.boolean,
    gameSetTypeId = t.optional(t.string),
    durationInSeconds = t.optional(t.number),
})

local function validateEventSchema(a1) -- Line: 30; upvalues: u58 (val), mutedError (val)
    local v1, v2 = u58(a1)

    if not v1 then
        mutedError(v2)
    end
end

return function()
    -- Line: 38
    -- upvalues: useNavigation (val), useAppPolicy (val), useRoactService (val), AppEventIngestService (val)
    -- upvalues: React (val), u58 (val), mutedError (val), UrlBuilder (val), default (val), DeepLinkSource (val)
    -- upvalues: AppPage (val)
    local u1 = useNavigation()
    local u4 = useAppPolicy(function(a1) -- Line: 40
        return a1.getWebViewSupport()
    end)
    local u7 = useRoactService(AppEventIngestService)

    return React.useCallback(
        function(a1, a2, a3, a4, a5)
            -- Line: 46
            -- upvalues: u4 (val), u58 (upval), mutedError (upval), u7 (val), UrlBuilder (upval), default (upval)
            -- upvalues: DeepLinkSource (upval), u1 (val), AppPage (upval)
            -- types: a1: string, a2: string, a3: string, a4: string?, a5: function?
            local function v1(a1_2, a2_2)
                -- Line: 47
                -- upvalues: a1 (val), a4 (val), u4 (upval), u58 (upval), mutedError (upval), u7 (upval), a2 (val)
                -- types: a1_2: string, a2_2: number?
                local v1 = {
                    linkPath = a1,
                    action = a1_2,
                    gameSetTypeId = a4,
                    webViewSupported = u4,
                    durationInSeconds = a2_2,
                }
                local v2, v3 = u58(v1)

                if not v2 then
                    mutedError(v3)
                end

                u7:sendEventDeferred(a2, "navigateToSortLink", v1)
            end

            local v2 = {action = "click", linkPath = a1, gameSetTypeId = a4, webViewSupported = u4}
            local v3, v4 = u58(v2)

            if not v3 then
                mutedError(v4)
            end

            u7:sendEventDeferred(a2, "navigateToSortLink", v2)

            if not u4 then
                warn("WebView is not supported on this platform")
                return
            end

            local fromString = UrlBuilder.fromString
            v3 = if string.find(a1, "/") ~= 1 then a1 else a1:gsub("/", "www:", 1)
            local u42 = fromString(v3)()
            local u44 = os.clock()
            v4 = {action = "open", linkPath = a1, gameSetTypeId = a4, webViewSupported = u4}
            local v5, v6 = u58(v4)

            if not v5 then
                mutedError(v6)
            end

            u7:sendEventDeferred(a2, "navigateToSortLink", v4)

            ;(default:isURLRegistered(u42)):andThen(function(a1_2)
                -- Line: 71
                -- upvalues: default (upval), u42 (val), DeepLinkSource (upval), u1 (upval), AppPage (upval), a3 (val)
                -- upvalues: u44 (val), a1 (val), a4 (val), u4 (upval), u58 (upval), mutedError (upval), u7 (upval)
                -- upvalues: a2 (val), a5 (val)
                if not a1_2 then
                    u1.navigate(
                        AppPage.GenericWebPage,
                        {
                            detail = u42,
                            extraProps = {
                                title = a3,
                                onClose = function()
                                    -- Line: 84
                                    -- upvalues: u44 (upval), a1 (upval), a4 (upval), u4 (upval), u58 (upval)
                                    -- upvalues: mutedError (upval), u7 (upval), a2 (upval), a5 (upval)
                                    local v1 = os.clock() - u44
                                    local v2 = {
                                        action = "close",
                                        linkPath = a1,
                                        gameSetTypeId = a4,
                                        webViewSupported = u4,
                                        durationInSeconds = v1,
                                    }
                                    local v3, v4 = u58(v2)

                                    if not v3 then
                                        mutedError(v4)
                                    end

                                    u7:sendEventDeferred(a2, "navigateToSortLink", v2)

                                    if a5 then
                                        a5()
                                    end
                                end,
                            },
                        }
                    )
                    return
                end

                if not default:isInternalDlicEnabled() then
                    default:detectURL(u42)
                    return
                end

                local v1 = default:createInternalDlic(u42, DeepLinkSource.LuaInternal)
                default:detectDeeplinkIntent(v1)
            end)
        end,
        {u1, u4}
    )
end