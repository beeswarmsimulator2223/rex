-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.useChatLandingSearchFade
-- Decompile time: 5.85 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local FIntAppChatSearchFadeMilliseconds = require(AppChat.Flags.FIntAppChatSearchFadeMilliseconds)

return function(a1)
    -- Line: 27
    -- upvalues: Foundation (val), Motion (val), React (val), UserInputService (val)
    -- upvalues: FIntAppChatSearchFadeMilliseconds (val)
    -- types: a1: boolean
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local v1, u15 = Motion.useMotion({progress = if not a1 then 0 else 1})
    local u20, u21 = React.useState(a1)
    local v2, u26 = React.useState(not a1)
    local u30 = React.useRef(nil)
    local v3 = {a1, u20}

    React.useEffect(
        function() -- Line: 37; upvalues: a1 (val), u20 (val), u30 (val), UserInputService (upval)
            if not a1 and u20 then
                local FocusedTextBox = UserInputService:GetFocusedTextBox()
                local current = u30.current

                if current ~= nil and FocusedTextBox ~= nil and FocusedTextBox:IsDescendantOf(current) then
                    FocusedTextBox:ReleaseFocus()
                end

                local u22 = UserInputService.TextBoxFocused:Connect(function(a1)
                    -- Line: 41
                    -- upvalues: u30 (upval)
                    -- types: a1: userdata?
                    local current = u30.current

                    if current ~= nil and a1 ~= nil and a1:IsDescendantOf(current) then
                        a1:ReleaseFocus()
                    end
                end)

                return function() -- Line: 49; upvalues: u22 (val)
                    u22:Disconnect()
                end
            end
        end,
        v3
    )

    v3 = {u15, a1, reducedMotion}
    React.useEffect(
        function()
            -- Line: 54
            -- upvalues: a1 (val), u21 (val), u26 (val), u15 (val), Motion (upval), reducedMotion (val)
            -- upvalues: FIntAppChatSearchFadeMilliseconds (upval)
            local u0 = false

            if not a1 then
                u26(true)
            else
                u21(true)
            end

            local createState = Motion.createState
            local v1 = {
                default = Motion.transition({
                    duration = if not reducedMotion then FIntAppChatSearchFadeMilliseconds / 1000 else 0,
                    easingStyle = Enum.EasingStyle.Quad,
                }),
            }

            u15(
                createState(
                    {progress = if not a1 then 0 else 1},
                    v1
                ),
                {
                    onAnimationComplete = function(a1_2) -- Line: 70; upvalues: u0 (ref), a1 (upval), u26 (upval), u21 (upval)
                        if not u0 and a1_2 == true then
                            if a1 then
                                u26(false)
                                return
                            end

                            u21(false)
                        end
                    end,
                }
            )

            return function() -- Line: 82; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v3
    )

    return {
        fadeProgress = v1.progress,
        isSearchLayerRendered = u20,
        isDefaultLayerRendered = v2,
        searchLayerRef = u30,
    }
end