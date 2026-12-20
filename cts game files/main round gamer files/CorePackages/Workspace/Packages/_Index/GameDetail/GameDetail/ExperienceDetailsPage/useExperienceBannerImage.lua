-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.useExperienceBannerImage
-- Decompile time: 2.48 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GameMediaImageType = (require(Parent.DiscoveryTypes)).GameMediaImageType
local DataHydration = require(Parent.DataHydration)
local DataStatus = DataHydration.DataStatus
local getGameMediaStore = DataHydration.Game.getGameMediaStore
local Url = (require(Parent.Http)).Url
local u31 = game:DefineFastFlag("ExperienceBannerImageAllowCustomDimensions", false)
local u37 = game:DefineFastFlag("ExperienceBannerImageDefaultFallback", false)

return function(a1, a2, a3, a4)
    -- Line: 37
    -- upvalues: getGameMediaStore (val), SignalsReact (val), u31 (val), React (val), DataStatus (val), u37 (val)
    -- upvalues: GameMediaImageType (val), Url (val)
    -- types: a1: string, a2: string?, a3: number?, a4: number?
    local v1 = getGameMediaStore(false).getAndFetchGameMedia(a1)
    local u13 = SignalsReact.useSignalState(v1.data)
    local u17 = SignalsReact.useSignalState(v1.status)
    local u20 = u31 and a3 or 768
    local u24 = u31 and a4 or 432

    return React.useMemo(
        function()
            -- Line: 54
            -- upvalues: u17 (val), DataStatus (upval), u37 (upval), u13 (val), GameMediaImageType (upval), u20 (val)
            -- upvalues: u24 (val), a2 (val), Url (upval)
            if u17 == DataStatus.NotReady then
                return {status = "Loading"}
            end

            if not u37 then
                if u17 ~= DataStatus.Failed and u13 then
                    for i, j in u13 do
                        if j.assetTypeId == GameMediaImageType.Image and j.imageId then
                            return {
                                status = "Success",
                                url = string.format("rbxthumb://type=Asset&id=%s&w=%d&h=%d", tostring(j.imageId), u20, u24),
                            }
                        end
                    end

                    return {status = "NotFound"}
                end

                return {status = "NotFound"}
            end

            if u17 == DataStatus.Failed then
                return {status = "Failed"}
            end

            if u13 then
                for k, n in u13 do
                    if n.assetTypeId == GameMediaImageType.Image and n.imageId then
                        return {
                            status = "Success",
                            url = string.format("rbxthumb://type=Asset&id=%s&w=%d&h=%d", tostring(n.imageId), u20, u24),
                        }
                    end
                end
            end

            if a2 ~= nil and a2 ~= "" then
                return {status = "Fallback", url = Url:getPlaceDefaultThumbnailUrl(a2, u20, u24)}
            end

            return {status = "NotFound"}
        end,
        {u17, u13, u20, u24, a2}
    )
end