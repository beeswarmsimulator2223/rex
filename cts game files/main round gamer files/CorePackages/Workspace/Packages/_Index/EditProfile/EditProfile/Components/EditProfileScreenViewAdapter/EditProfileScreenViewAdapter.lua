-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditProfileScreenViewAdapter.EditProfileScreenViewAdapter
-- Decompile time: 6.49 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Display = require(Parent.Display)

require(EditProfile.Common.Enums)

local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local GetDisplayStore = Display.GetDisplayStore
local useEditProfileScreenConfig = require(EditProfile.Hooks.useEditProfileScreenConfig)
local EditProfileModal = require(EditProfile.BaseComponents.EditProfileModal)
local EditProfileScreen = require(EditProfile.BaseComponents.EditProfileScreen)
local FocusNavigatorWrapper = require(EditProfile.Utils.FocusNavigatorWrapper)
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagSplitPaneFullBleedEditProfile = (require(Parent.SharedFlags)).FFlagSplitPaneFullBleedEditProfile

local function EditorSlot(a1) -- Line: 36; upvalues: React (val), View (val); types: a1: table
    local u4 = React.useRef(nil)
    local useLayoutEffect = React.useLayoutEffect
    local v1 = {a1.host}

    useLayoutEffect(
        function() -- Line: 39; upvalues: a1 (val), u4 (val)
            local host = a1.host
            host.Parent = u4.current

            return function() -- Line: 42; upvalues: host (val)
                host.Parent = nil
            end
        end,
        v1
    )

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", ref = u4}
    )
end

local function createEditorHost() -- Line: 54
    local Frame = Instance.new("Frame")
    Frame.Name = "EditorHost"
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.fromScale(1, 0)
    Frame.AutomaticSize = Enum.AutomaticSize.Y

    return Frame
end

return function(a1)
    -- Line: 64
    -- upvalues: useEditProfileScreenConfig (val), GetDisplayStore (val), useTokens (val), React (val)
    -- upvalues: FFlagAXEnableProfileTab (val), FFlagSplitPaneFullBleedEditProfile (val), Parent (val)
    -- upvalues: createEditorHost (val), EditorSlot (val), ReactRoblox (val), Cryo (val), EditProfileScreen (val)
    -- upvalues: EditProfileModal (val), FocusNavigatorWrapper (val)
    -- types: a1: table
    local v1, v2, v3
    local u6 = useEditProfileScreenConfig(a1.navigation.state.params.screen)
    local v4 = GetDisplayStore(false)
    local v5 = useTokens()
    local u15 = React.useRef(nil)
    local u19 = React.useRef(false)
    local useEffect = React.useEffect
    local v6 = {u15.current}

    useEffect(
        function() -- Line: 73; upvalues: u15 (val), u19 (val)
            if u15.current and u15.current.focus and not u19.current then
                u19.current = true
                u15.current.focus()
            end
        end,
        v6
    )

    local useMemo = React.useMemo
    v6 = {u6.component, u6.registerSaveHandler, u15}
    local v7 = useMemo(
        function() -- Line: 80; upvalues: u6 (val), u15 (val), React (upval)
            local v1 = {registerSaveHandler = u6.registerSaveHandler, textBoxRef = u15}

            if u6.updateErrorState then
                v1.updateErrorState = u6.updateErrorState
            end

            return (React.createElement(u6.component, v1))
        end,
        v6
    )
    local v8 = FFlagAXEnableProfileTab and a1.navigation.state.params.fullBleed == true
    v6 = v7
    local v9 = nil

    if FFlagSplitPaneFullBleedEditProfile then
        v1 = React.useContext(require(Parent.SplitPane).PaneHostContext)

        if v1 ~= nil then
            v8 = not v1.isFullScreen
        end

        local u59 = React.useMemo(
            createEditorHost,
            {}
        )
        v3 = {u59}

        React.useEffect(
            function() -- Line: 100; upvalues: u59 (val)
                return function() -- Line: 101; upvalues: u59 (upval)
                    u59:Destroy()
                end
            end,
            v3
        )

        v6 = React.createElement(
            EditorSlot,
            {host = u59}
        )
        v9 = ReactRoblox.createPortal(v7, u59)
    end

    v1 = Cryo.Dictionary.join(
        u6,
        {
            component = if not FFlagSplitPaneFullBleedEditProfile then v7 else v6,
            isDisabled = u6.hasError == true,
            fullBleed = v8,
        }
    )
    local v10 = if (v4.getDisplaySize(false)) == Enum.DisplaySize.Small then
        React.createElement(EditProfileScreen, v1)
    else
        if not v8 then
            React.createElement(EditProfileModal, v1)
        else
            React.createElement(EditProfileScreen, v1)

    if v8 then
        return FocusNavigatorWrapper(
            {onClose = u6.onClose},
            {
                Content = v10,
                Editor = if not FFlagSplitPaneFullBleedEditProfile then nil else v9,
            }
        )
    end

    v3 = {onClose = u6.onClose}
    local v11 = {}
    local createElement_2 = React.createElement
    local v12 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = v5.Color.Common.Scrim.Transparency,
        BackgroundColor3 = v5.Color.Common.Scrim.Color3,
        Active = true,
        AutoButtonColor = false,
    }
    local Activated = React.Event.Activated
    v12[Activated] = if v2 then nil else u6.onClose
    v11[1] = (createElement_2(
        "ImageButton",
        v12,
        {Content = v10}
    ))
    v11.Editor = if not FFlagSplitPaneFullBleedEditProfile then nil else v9

    return FocusNavigatorWrapper(v3, v11)
end