-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditSocialLinksModal.EditSocialLinksModalContainer
-- Decompile time: 4.10 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local HttpService = game:GetService("HttpService")
local EditSocialLinksModal = require(script.Parent.EditSocialLinksModal)
local Parent = EditProfile.Parent
local React = require(Parent.React)
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local getDeepValue = LuaSocialLibrariesDeps.SocialLibraries.config({}).Dictionary.getDeepValue
local SocialLinksNetworking = require(EditProfile.Networking.SocialLinksNetworking)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useNavigation = require(Parent.Navigation).useNavigation
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagProfileEnableSocialNetworksUsernames = (require(Parent.SharedFlags)).FFlagProfileEnableSocialNetworksUsernames

return function()
    -- Line: 25
    -- upvalues: useDispatch (val), useLocalUserId (val), useNavigation (val), useSelector (val), getDeepValue (val)
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: SocialLinksNetworking (val), FFlagProfileEnableSocialNetworksUsernames (val), HttpService (val)
    -- upvalues: React (val), EditSocialLinksModal (val)
    local u1 = useDispatch()
    local u3 = useLocalUserId()
    local u5 = useNavigation()
    local v1 = useSelector(function(a1) -- Line: 30; upvalues: getDeepValue (upval)
        return getDeepValue(a1, "Profile.SocialLinks.selfSocialLinks")
    end)

    local function openEditSocialNetworksErrorModal(a1)
        -- Line: 38
        -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u1 (val)
        -- upvalues: NavigateDown (upval)
        local v1 = {name = AppPage.EditSocialNetworksError, extraProps = {errorCode = a1}}

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        u1(NavigateDown(v1))
    end

    return React.createElement(
        EditSocialLinksModal,
        {
            socialNetworksVisbility = v1.visibility,
            socialNetworks = v1.socialLinks,
            cancelOnActivated = function() -- Line: 34; upvalues: u5 (val)
                u5.goBack()
            end,
            saveOnActivated = function(a1, a2, a3, a4, a5, a6)
                -- Line: 52
                -- upvalues: u1 (val), SocialLinksNetworking (upval), u3 (val)
                -- upvalues: FFlagProfileEnableSocialNetworksUsernames (upval), u5 (val), HttpService (upval)
                -- upvalues: openEditSocialNetworksErrorModal (val)
                -- types: a1: string, a2: string, a3: string, a4: string, a5: string, a6: string
                return ((u1(
                    (SocialLinksNetworking.SetSocialLinks.API({
                        promotionChannelsVisibilityPrivacy = a1,
                        facebook = a2,
                        twitter = a3,
                        youtube = a4,
                        twitch = a5,
                        guilded = a6,
                    }))
                )):andThen(function(a1)
                    -- Line: 68
                    -- upvalues: u1 (upval), SocialLinksNetworking (upval), u3 (upval)
                    -- upvalues: FFlagProfileEnableSocialNetworksUsernames (upval), u5 (upval)
                    u1(
                        SocialLinksNetworking.GetSelfSocialLinks.API({alwaysReturnUrls = false, filterLink = false})
                    ):catch(function(a1) -- Line: 70
                    end)

                    ;((u1(
                        (SocialLinksNetworking.GetSocialLinks.API({alwaysReturnUrls = true, filterLink = true, userId = u3}))
                    )):andThen(function(a1)
                        -- Line: 77
                        -- upvalues: FFlagProfileEnableSocialNetworksUsernames (upval), u1 (upval)
                        -- upvalues: SocialLinksNetworking (upval), u3 (upval)
                        if FFlagProfileEnableSocialNetworksUsernames then
                            u1(
                                SocialLinksNetworking.GetSocialLinks.API({alwaysReturnUrls = false, filterLink = true, userId = u3})
                            )
                        end
                    end)):catch(function(a1) -- Line: 86
                    end)

                    u5.goBack()
                end)):catch(function(a1)
                    -- Line: 89
                    -- upvalues: HttpService (upval), openEditSocialNetworksErrorModal (upval)
                    local success, err = pcall(function() -- Line: 90; upvalues: HttpService (upval), a1 (val)
                        return HttpService:JSONDecode(a1.Body)
                    end)
                    local v1 = -1

                    if success then
                        v1 = err
                            and err.errors and err.errors[1] and err.errors[1].code
                            or -1
                    end

                    openEditSocialNetworksErrorModal(v1)
                end)
            end,
        }
    )
end