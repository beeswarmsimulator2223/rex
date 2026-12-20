-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialContextToasts.SocialContextToasts.ToastWrapper
-- Decompile time: 5.55 ms

local SocialContextToasts = script:FindFirstAncestor("SocialContextToasts")
local Parent = SocialContextToasts.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Toast = UIBlox.App.Dialog.Toast
local useStyle = UIBlox.Core.Style.useStyle
local Colors = UIBlox.App.Style.Colors
local Cryo = require(Parent.Cryo)
local CoPlayFooter = UIBlox.App.Tile.ExperienceTileMetadata.CoPlayFooter
local getLocalizedStrings = require(Parent.NotificationsCommon).LocalizationHelper.getLocalizedStrings
local SocialContextToastAnalyticsActionTypes = require(SocialContextToasts.Enums.SocialContextToastAnalyticsActionTypes)
local SocialContextToastEvents = require(SocialContextToasts.SocialContextToastEvents)
local u43 = Vector2.new(48, 48)
local u47 = Vector2.new(36, 36)

local function makeCoPlayFooter(a1, a2, a3) -- Line: 32; upvalues: React (val), CoPlayFooter (val), Colors (val)
    return function(a1_2)
        -- Line: 33
        -- upvalues: a1 (val), React (upval), CoPlayFooter (upval), a3 (val), a2 (val), Colors (upval)
        local Offset = a1_2.Size.X.Offset
        local v1 = if #a1 ~= 1 then (Offset - -9) / 2 else Offset

        return React.createElement(
            CoPlayFooter,
            {
                faceGroupCount = 1,
                users = a1,
                size = a1_2.Size,
                showEmphasisBorder = a3,
                styleProps = {
                    faceGroupGap = -9,
                    faceWidth = v1,
                    faceHeight = v1,
                    badgeHeight = v1,
                    badgeBorderColor = a2.Theme.SystemPrimaryContent,
                    faceBorderColor = a2.Theme.SystemPrimaryContent,
                    faceBackgroundColor = {Colors.Smoke, Transparency = 0},
                    showEmphasisBorder = a3,
                },
            }
        )
    end
end

local u49 = {areUsersActive = true}

return function(a1)
    -- Line: 60
    -- upvalues: Cryo (val), u49 (val), React (val), SocialContextToastEvents (val)
    -- upvalues: SocialContextToastAnalyticsActionTypes (val), useStyle (val), getLocalizedStrings (val), Toast (val)
    -- upvalues: CoPlayFooter (val), Colors (val), u43 (val), u47 (val)
    -- types: a1: table
    local v1
    local u6 = Cryo.Dictionary.join(u49, a1)
    local analyticsProps = u6.analyticsProps
    local v2 = React.useCallback(function()
        -- Line: 65
        -- upvalues: u6 (val), SocialContextToastEvents (upval), analyticsProps (val)
        -- upvalues: SocialContextToastAnalyticsActionTypes (upval)
        local v1 = nil

        if u6.userIdList then
            v1 = table.concat(u6.userIdList)
        end

        SocialContextToastEvents(
            analyticsProps.eventIngest,
            {
                toastType = analyticsProps.toastType,
                friendId = v1,
                universeId = analyticsProps.gameId,
                placeId = analyticsProps.placeId,
                actionType = SocialContextToastAnalyticsActionTypes.ForceDismissed,
            }
        )
    end)

    if u6.onActivated == nil then
        u6.onActivated = v2
    end

    local u16 = useStyle()
    local v3 = getLocalizedStrings(u6.toastStrings)
    local userIdList = u6.userIdList
    local createElement = React.createElement
    local v4 = {duration = 6}
    local v5 = {}

    if not userIdList then
        v1 = nil
    else
        local areUsersActive = u6.areUsersActive
        v1 = function(a1)
            -- Line: 33
            -- upvalues: userIdList (val), React (upval), CoPlayFooter (upval), areUsersActive (val), u16 (val)
            -- upvalues: Colors (upval)
            local Offset = a1.Size.X.Offset
            local v1 = if #userIdList ~= 1 then (Offset - -9) / 2 else Offset

            return React.createElement(
                CoPlayFooter,
                {
                    faceGroupCount = 1,
                    users = userIdList,
                    size = a1.Size,
                    showEmphasisBorder = areUsersActive,
                    styleProps = {
                        faceGroupGap = -9,
                        faceWidth = v1,
                        faceHeight = v1,
                        badgeHeight = v1,
                        badgeBorderColor = u16.Theme.SystemPrimaryContent,
                        faceBorderColor = u16.Theme.SystemPrimaryContent,
                        faceBackgroundColor = {Colors.Smoke, Transparency = 0},
                        showEmphasisBorder = areUsersActive,
                    },
                }
            )
        end
            or nil
    end

    v5.iconImage = v1
    v5.toastTitle = v3.label
    v5.iconSize = if not userIdList then u47 else if not (#userIdList > 1) then u47 else u43
    v5.onActivated = u6.onActivated
    v5.buttonText = v3.button
    v5.buttonType = u6.buttonType
    v5.onTouchSwipeUp = v2
    v4.toastContent = v5

    return createElement(Toast, v4)
end