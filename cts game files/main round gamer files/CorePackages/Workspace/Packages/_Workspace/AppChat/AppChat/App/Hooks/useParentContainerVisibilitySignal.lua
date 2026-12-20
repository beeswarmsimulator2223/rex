-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Hooks.useParentContainerVisibilitySignal
-- Decompile time: 3.74 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local EnteredChatFromEntryPoint = require(AppChat.Actions.EnteredChatFromEntryPoint)
local setAppChatVisible = require(AppChat.App.AppChatVisible).setAppChatVisible
local ParentContainerContext = require(AppChat.Contexts.ParentContainer.ParentContainerContext)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

return function()
    -- Line: 13
    -- upvalues: React (val), ParentContainerContext (val), useDispatch (val), setAppChatVisible (val)
    -- upvalues: EnteredChatFromEntryPoint (val)
    local v1 = React.useContext(ParentContainerContext)
    local visibilitySignal = v1.visibilitySignal
    local getShouldSetAppChatVisible = v1.getShouldSetAppChatVisible
    local entryPoint = v1.entryPoint
    local u8 = useDispatch()
    local v2 = {setAppChatVisible, u8, visibilitySignal, getShouldSetAppChatVisible, entryPoint}

    React.useEffect(
        function()
            -- Line: 20
            -- upvalues: visibilitySignal (val), getShouldSetAppChatVisible (val), setAppChatVisible (upval)
            -- upvalues: entryPoint (val), u8 (val), EnteredChatFromEntryPoint (upval)
            local u6 = visibilitySignal:connect(function(a1, a2)
                -- Line: 23
                -- upvalues: getShouldSetAppChatVisible (upval), setAppChatVisible (upval), entryPoint (upval)
                -- upvalues: u8 (upval), EnteredChatFromEntryPoint (upval)
                if not getShouldSetAppChatVisible(a1) then
                    setAppChatVisible(false)
                    return
                end

                setAppChatVisible(true)
                u8(EnteredChatFromEntryPoint(a2 or entryPoint))
            end)
            return function() -- Line: 33; upvalues: u6 (ref)
                if u6 then
                    u6:disconnect()
                end
            end
        end,
        v2
    )
end