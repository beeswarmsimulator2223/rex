-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useCatalogOffersBannerOffersFetch
-- Decompile time: 5.38 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local useAvatarRoute = require(Parent.AvatarExperienceNavigation).AvatarRoute.Hooks.useAvatarRoute
local FFlagAXCatalogOffersClearOnLogout = (require(Parent.AvatarExperienceFlags)).FFlagAXCatalogOffersClearOnLogout

require(AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore)

local catalogOffersBannerImpressionsStore = require(AvatarExperienceCatalog.Stores.catalogOffersBannerImpressionsStore)
local getLocalUserId = require(AvatarExperienceCatalog.Utils.getLocalUserId)

return function(a1, a2)
    -- Line: 55
    -- upvalues: FFlagAXCatalogOffersClearOnLogout (val), React (val), getLocalUserId (val), Players (val)
    -- upvalues: catalogOffersBannerImpressionsStore (val), useAvatarRoute (val)
    local v1

    if not FFlagAXCatalogOffersClearOnLogout then
        v1 = {a2, a1}
        React.useEffect(
            function() -- Line: 135; upvalues: a1 (val), a2 (val)
                if not a1.getHasCompletedOffersFetch(false)
                    and not a1.getOffersFetchInProgress(false) then
                    return a1.fetchOffers(a2)
                end

                return function() -- Line: 140
                end
            end,
            v1
        )
    else
        v1 = {a1, a2}
        React.useEffect(
            function()
                -- Line: 60
                -- upvalues: a1 (val), a2 (val), getLocalUserId (upval), Players (upval)
                -- upvalues: catalogOffersBannerImpressionsStore (upval)
                local u13 = nil

                if not a1.getHasCompletedOffersFetch(false)
                    and not a1.getOffersFetchInProgress(false) then
                    u13 = a1.fetchOffers(a2)
                end

                local u16 = getLocalUserId(Players)

                local function handle()
                    -- Line: 80
                    -- upvalues: getLocalUserId (upval), Players (upval), u16 (ref), u13 (ref), a1 (upval)
                    -- upvalues: catalogOffersBannerImpressionsStore (upval), a2 (upval)
                    local v1 = getLocalUserId(Players)

                    if v1 == u16 then
                        return
                    end

                    u16 = v1

                    if u13 then
                        u13()

                        u13 = nil
                    end

                    a1.setPayload(nil)
                    a1.setDismissed(false)
                    catalogOffersBannerImpressionsStore.clearOfferIds()

                    if v1 ~= nil and v1 ~= "-1" then
                        u13 = a1.fetchOffers(a2)
                    end
                end

                local u24 = nil

                local function bindUserIdSignal() -- Line: 104; upvalues: u24 (ref), Players (upval), handle (val)
                    if u24 then
                        u24:Disconnect()

                        u24 = nil
                    end

                    local LocalPlayer = Players.LocalPlayer

                    if LocalPlayer ~= nil then
                        u24 = (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(handle)
                    end
                end

                if u24 then
                    u24:Disconnect()

                    u24 = nil
                end

                local LocalPlayer = Players.LocalPlayer

                if LocalPlayer ~= nil then
                    u24 = (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(handle)
                end

                local u48 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
                    -- Line: 117
                    -- upvalues: u24 (ref), Players (upval), handle (val)
                    if u24 then
                        u24:Disconnect()

                        u24 = nil
                    end

                    local LocalPlayer = Players.LocalPlayer

                    if LocalPlayer ~= nil then
                        u24 = (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(handle)
                    end

                    handle()
                end)

                return function() -- Line: 122; upvalues: u13 (ref), u24 (ref), u48 (val)
                    if u13 then
                        u13()

                        u13 = nil
                    end

                    if u24 then
                        u24:Disconnect()

                        u24 = nil
                    end

                    u48:Disconnect()
                end
            end,
            v1
        )
    end

    local u20 = React.useRef(true)
    local u22 = useAvatarRoute()
    local v2 = {a2, a1, u22}

    React.useEffect(
        function() -- Line: 149; upvalues: u22 (val), u20 (val), a1 (val), a2 (val)
            local isVisible = false

            if u22 ~= nil then
                isVisible = u22.isVisible
            end

            if isVisible and not u20.current then
                a1.fetchOffers(a2)
            end

            u20.current = isVisible
        end,
        v2
    )
end