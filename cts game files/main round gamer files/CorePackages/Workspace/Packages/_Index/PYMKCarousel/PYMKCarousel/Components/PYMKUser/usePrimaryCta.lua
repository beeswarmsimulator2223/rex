-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKUser.usePrimaryCta
-- Decompile time: 2.12 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local React = dependencies.React
local usePYMKCarouselUserButtons = require(Parent.Components.PYMKUser.usePYMKCarouselUserButtons)

require(Parent.Common.DirectRecommendationTypes)

local FFlagLuaAppEnableSduiHomePage = require(Parent_2.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = require(Parent_2.SharedFlags).FFlagPymkCarouselExtendProps
local FFlagPYMKViewProfileAfterAccept = require(Parent.Flags.FFlagPYMKViewProfileAfterAccept)
local EntityType = (require(Parent_2.UserList)).Enums.EntityType

return function(a1)
    -- Line: 30
    -- upvalues: usePYMKCarouselUserButtons (val), EntityType (val), FFlagPymkCarouselExtendProps (val)
    -- upvalues: FFlagLuaAppEnableSduiHomePage (val), FFlagPYMKViewProfileAfterAccept (val), React (val)
    -- types: a1: table
    local v1 = {
        userId = a1.entityId,
        showToast = a1.showToast,
        fireAnalyticsEvent = a1.fireAnalyticsEvent,
        absolutePosition = a1.absolutePosition,
    }
    v1.contactId = if a1.entityType ~= EntityType.Contact then nil else a1.entityId
    v1.recommendation = if FFlagPymkCarouselExtendProps then
        a1.recommendation
    else
        if not FFlagLuaAppEnableSduiHomePage then nil else a1.recommendation
    v1.onViewProfile = if not FFlagPYMKViewProfileAfterAccept then nil else a1.onViewProfile
    local u33 = usePYMKCarouselUserButtons(v1)

    return React.useMemo(
        function() -- Line: 43; upvalues: u33 (val)
            local v1 = u33()[1]

            if not v1 then
                return nil
            end

            return {
                type = v1.buttonType,
                onActivated = v1.onActivated,
                isDisabled = v1.isDisabled,
                isLoading = v1.isLoading,
                focusEventName = v1.focusEvent,
            }
        end,
        {u33}
    )
end