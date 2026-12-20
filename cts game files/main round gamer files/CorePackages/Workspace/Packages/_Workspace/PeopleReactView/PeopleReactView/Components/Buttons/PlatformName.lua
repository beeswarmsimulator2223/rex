-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Buttons.PlatformName
-- Decompile time: 8.80 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PeopleService = require(Parent.PeopleService)
local SignalsReact = require(Parent.SignalsReact)
local Constants = require(PeopleReactView.Constants)
local Button = Foundation.Button
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), React (val), PeopleService (val), useSignalState (val), View (val), Constants (val)
    -- upvalues: Button (val), ButtonVariant (val), ButtonSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local u7 = React.useMemo(
        function() -- Line: 31; upvalues: PeopleService (upval)
            return PeopleService.getService("PeopleUtility")
        end,
        {}
    )
    local u12 = React.useMemo(
        function() -- Line: 35; upvalues: PeopleService (upval)
            return PeopleService.getService("PeopleListStore")
        end,
        {}
    )
    local useMemo_3 = React.useMemo
    local v2 = {a1.UserId}
    local v3 = useMemo_3(
        function() -- Line: 40; upvalues: u12 (val), a1 (val)
            return u12.getPlatformName(a1.UserId)
        end,
        v2
    )
    local useMemo_4 = React.useMemo
    local v4 = {a1.UserId}
    local v5 = useMemo_4(
        function() -- Line: 44; upvalues: u12 (val), a1 (val)
            return u12.getPlatformProfileId(a1.UserId)
        end,
        v4
    )
    v2 = useSignalState(v3)
    local u30 = useSignalState(v5)
    local v6 = {u30}
    local u36 = React.useMemo(
        function() -- Line: 52; upvalues: u7 (val), u30 (val)
            return u7.canShowPlatformProfile(u30)
        end,
        v6
    )
    local v7 = {u30}
    local v8 = React.useCallback(
        function() -- Line: 57; upvalues: u7 (val), u30 (val)
            u7.showPlatformProfile(u30)
        end,
        v7
    )
    local u46 = React.useRef(nil)
    local v9 = {u36}
    v7 = React.useCallback(
        function(a1) -- Line: 63; upvalues: u46 (val), u36 (val); types: a1: userdata?
            u46.current = a1

            if a1 and u36 then
                a1.NextSelectionLeft = a1
                a1.NextSelectionRight = nil
            end
        end,
        v9
    )
    local v10 = v2

    if v10 then
        v10 = false

        if type(v2) == "string" then
            v10 = 0 < (string.len(v2))
        end
    end

    if not v10 then
        return nil
    end

    return React.createElement(
        View,
        {tag = "row gap-xsmall align-y-center auto-x size-0-full", LayoutOrder = -1},
        {
            PlatformIconContainer = React.createElement(
                View,
                {tag = "auto-xy", LayoutOrder = 1},
                {
                    PlatformIcon = React.createElement(
                        "ImageLabel",
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            Image = Constants.PEOPLEPAGE.PERSON_ROW.PLATFORM_LOGO_IMAGE,
                            Size = UDim2.fromOffset(v1.Size.Size_900, v1.Size.Size_900),
                            ImageColor3 = v1.Color.Content.Default.Color3,
                        }
                    ),
                }
            ),
            PlatformNameButton = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    onActivated = v8,
                    text = v2,
                    variant = ButtonVariant.Text,
                    size = ButtonSize.Small,
                    isDisabled = not u36,
                    Selectable = u36,
                    ref = v7,
                }
            ),
        }
    )
end