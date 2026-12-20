-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Composer.useComposerKeyboardConnections
-- Decompile time: 7.01 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (game:GetService("CorePackages")).Packages._Index.Foundation.Foundation.Parent
local Parent_2 = (script:FindFirstAncestor("AppBlox")).Parent
local React = require(Parent.React)
local FFlagAppBloxComposerLatestReturnHandler = (require(Parent_2.SharedFlags)).FFlagAppBloxComposerLatestReturnHandler

local function isReturnKey(a1) -- Line: 19
    local v1 = true

    if a1 ~= Enum.KeyCode.Return then
        v1 = a1 == Enum.KeyCode.KeypadEnter
    end

    return v1
end

local u29 = {}

function u29.current() -- Line: 25
end

return function(a1)
    -- Line: 28
    -- upvalues: React (val), u29 (val), FFlagAppBloxComposerLatestReturnHandler (val), UserInputService (val)
    -- types: a1: table
    local u4 = React.useRef(false)
    local u8 = React.useRef(nil)
    local u15 = u29

    if FFlagAppBloxComposerLatestReturnHandler then
        u15 = React.useRef(a1.onReturnPressed)
        u15.current = a1.onReturnPressed
    end

    local u23 = React.useCallback(
        function() -- Line: 41; upvalues: u8 (val), u4 (val)
            if u8.current then
                u8.current:Disconnect()

                u8.current = nil
            end

            u4.current = false
        end,
        {}
    )
    local v1 = if not FFlagAppBloxComposerLatestReturnHandler then
        {a1.enabled, a1.onReturnPressed}
    else
        {a1.enabled, a1.inputBegan}
    local v2 = React.useCallback(
        function()
            -- Line: 52
            -- upvalues: a1 (val), u4 (val), UserInputService (upval), u8 (val)
            -- upvalues: FFlagAppBloxComposerLatestReturnHandler (upval), u15 (ref)
            if a1.enabled and not u4.current then
                u8.current = (a1.inputBegan or UserInputService.InputBegan):Connect(function(a1_2, a2)
                    -- Line: 59
                    -- upvalues: FFlagAppBloxComposerLatestReturnHandler (upval), u15 (upval), a1 (upval)
                    -- upvalues: UserInputService (upval)
                    -- types: a1_2: userdata, a2: boolean
                    local KeyCode = a1_2.KeyCode
                    local v1 = true

                    if KeyCode ~= Enum.KeyCode.Return then
                        v1 = KeyCode == Enum.KeyCode.KeypadEnter
                    end

                    if v1 then
                        (if not FFlagAppBloxComposerLatestReturnHandler then a1.onReturnPressed else u15.current)(a2, UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift))
                    end
                end)
                u4.current = true
            end
        end,
        v1
    )
    local v3 = {u23}

    React.useEffect(
        function() -- Line: 74; upvalues: u23 (val)
            return function() -- Line: 75; upvalues: u23 (upval)
                u23()
            end
        end,
        v3
    )

    return {connect = v2, disconnect = u23}
end