-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Card.CardThumbnail
-- Decompile time: 10.91 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local Input = Responsive.Input
local useLastInputMode = require(Parent.FocusNavigationUtils).useLastInputMode
local Foundation = require(Parent.Foundation)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ControlState = Foundation.Enums.ControlState
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local Image = Foundation.Image
local View = Foundation.View
local PersonButtonConfigs = require(PeopleReactView.Configs.PersonButtonConfigs)
local useGetPeopleService = require(PeopleReactView.Hooks.useGetPeopleService)
local useIsComponentInputEnded = require(PeopleReactView.Hooks.useIsComponentInputEnded)
local CardMenu = require(PeopleReactView.Components.Card.CardMenu)
local ConnectButton = require(PeopleReactView.Components.Card.ConnectButton)
local FFlagSideSheetOpenPeoplePage = require(Parent.SharedFlags).FFlagSideSheetOpenPeoplePage
local FFlagPeoplePageAvatarBackground = require(PeopleReactView.Flags.FFlagPeoplePageAvatarBackground)
local useAvatarBackgroundImage = if not FFlagPeoplePageAvatarBackground then
    nil
else
    require(PeopleReactView.Hooks.useAvatarBackgroundImage)
local u78 = game:DefineFastFlag("PeoplePageFixCardMenuZIndex", false)

return React.memo(function(a1)
    -- Line: 49
    -- upvalues: React (val), usePreferredInput (val), useLastInputMode (val), useGetPeopleService (val)
    -- upvalues: PersonButtonConfigs (val), FFlagPeoplePageAvatarBackground (val), useAvatarBackgroundImage (val)
    -- upvalues: SignalsReact (val), FFlagSideSheetOpenPeoplePage (val), useIsComponentInputEnded (val)
    -- upvalues: ControlState (val), Input (val), View (val), StateLayerAffordance (val), Image (val), getRbxThumb (val)
    -- upvalues: ThumbnailType (val), ThumbnailSize (val), u78 (val), CardMenu (val), ConnectButton (val)
    -- upvalues: InputSize (val)
    -- types: a1: table
    local u66, v1
    local v2 = React.useRef(nil)
    local u6 = usePreferredInput()
    local u8 = useLastInputMode()
    local Constants = useGetPeopleService("Constants")
    local PeopleVoiceChatStore = useGetPeopleService("PeopleVoiceChatStore")
    local u18 = PersonButtonConfigs(a1.person.UserId)
    local v3 = nil

    if FFlagPeoplePageAvatarBackground then
        v3 = useAvatarBackgroundImage(a1.person.UserId)
    end

    local v4 = {u18}
    local u33 = React.useMemo(
        function() -- Line: 65; upvalues: u18 (val), Constants (val)
            return u18[Constants.PERSON_BUTTONS.INSPECT]
        end,
        v4
    )
    local u42 = SignalsReact.useSignalState(PeopleVoiceChatStore.getPlayerIsTalking(a1.person.UserId))
    local u46, u47 = React.useState(false)
    local u51, u52 = React.useState(false)
    local u61 = nil
    local u62 = nil

    if FFlagSideSheetOpenPeoplePage then
        local v5
        v5, v1 = React.useState(false)
        u61 = v5
        u62 = v1
    end

    u66, v1 = React.useState(false)
    local u72 = useIsComponentInputEnded(v2)
    local v6 = React.useCallback(
        function(a1) -- Line: 80; upvalues: u47 (val), ControlState (upval)
            u47(a1 == ControlState.Hover)
        end,
        {}
    )
    local v7 = React.useCallback(
        function(a1) -- Line: 84; upvalues: u52 (val), ControlState (upval)
            u52(a1 == ControlState.Hover)
        end,
        {}
    )
    local v8 = if not FFlagSideSheetOpenPeoplePage then
        nil
    else
        React.useCallback(
            function(a1) -- Line: 89; upvalues: u62 (ref), ControlState (upval)
                local v1 = u62
                local v2 = true

                if a1 ~= ControlState.Hover then
                    v2 = a1 == ControlState.Pressed
                end

                v1(v2)
            end,
            {}
        )
    local v9 = {u46, u66, u42, u6, u8}
    local v10 = React.useMemo(
        function() -- Line: 94; upvalues: u46 (val), u66 (val), u42 (val), u8 (val), u6 (val), Input (upval)
            local v1 = u46

            if not v1 then
                v1 = u66

                if not v1 then
                    v1 = u42

                    if not v1 then
                        v1 = true

                        if u8 ~= "Focus" then
                            v1 = u6 ~= Input.Pointer
                        end
                    end
                end
            end

            return v1
        end,
        v9
    )
    local v11 = if not FFlagSideSheetOpenPeoplePage then {u51, u66, u72} else {u51, u61, u66, u72}
    local v12 = React.useMemo(
        function()
            -- Line: 104
            -- upvalues: FFlagSideSheetOpenPeoplePage (upval), u51 (val), u61 (ref), u66 (val), u72 (val)
            if FFlagSideSheetOpenPeoplePage then
                return u51 or u61 or u66 or u72
            end

            return u51 or u66 or u72
        end,
        v11
    )
    local useCallback_4 = React.useCallback
    local v13 = {u33.onActivated}
    v9 = useCallback_4(
        function() -- Line: 115; upvalues: u33 (val), Constants (val)
            u33.onActivated(Constants.ANALYTICS.ENTRY_POINT.PEOPLE_CARD)
        end,
        v13
    )
    local createElement = React.createElement
    local v14 = {
        tag = "size-full aspect-1-1 radius-medium",
        selection = {Selectable = u33.shouldShow()},
        LayoutOrder = a1.layoutOrder,
    }
    local v15 = {}
    local None = if not v12 then StateLayerAffordance.Background else StateLayerAffordance.None
    v15.affordance = None
    v14.stateLayer = v15
    v14.onActivated = if not u33.shouldShow() then nil else v9
    v14.onStateChanged = v6
    v14.ref = v2
    v15 = {
        AvatarBackground = if not v3 then
            nil
        else
            React.createElement(
                Image,
                {
                    tag = "size-full radius-top-medium",
                    ZIndex = 0,
                    testId = "person-card-avatar-background",
                    Image = v3,
                    ScaleType = Enum.ScaleType.Crop,
                }
            ),
        AvatarThumbnailContainer = React.createElement(
            View,
            {tag = "size-full padding-medium"},
            {
                AvatarThumbnail = React.createElement(
                    Image,
                    {
                        tag = "size-full",
                        Image = getRbxThumb(ThumbnailType.Avatar, a1.person.UserId, ThumbnailSize.Medium),
                    }
                ),
            }
        ),
        ThumbnailHeaderBar = React.createElement(
            View,
            {
                tag = "row size-full-0 auto-y align-x-right padding-small",
                ZIndex = if not u78 then nil else 2,
            },
            {
                CardMenuBackground = React.createElement(
                    View,
                    {
                        AutomaticSize = Enum.AutomaticSize.XY,
                        selection = {Selectable = false},
                        stateLayer = {affordance = StateLayerAffordance.None},
                        onStateChanged = v7,
                        Visible = v10,
                    },
                    {
                        CardMenu = React.createElement(
                            CardMenu,
                            {person = a1.person, onIsOpenChanged = v1}
                        ),
                    }
                ),
            }
        ),
    }
    v15.ConnectButtonAnchor = if not FFlagSideSheetOpenPeoplePage or not a1.isCompactCardLayout then
        nil
    else
        React.createElement(
            View,
            {tag = "position-bottom-left anchor-bottom-left auto-xy padding-small", ZIndex = 2},
            {
                ConnectButtonBackground = React.createElement(
                    ConnectButton,
                    {person = a1.person, size = InputSize.Small, onStateChanged = v8}
                ),
            }
        )

    return (createElement(View, v14, v15))
end)