-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Party.PartyMicIcon
-- Decompile time: 6.23 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local VoiceChat = require(CorePackages.Workspace.Packages.VoiceChat)
local useParticipant = CrossExperienceVoice.Hooks.useParticipant
local useIsVoiceConnected = CrossExperienceVoice.Hooks.useIsVoiceConnected
local useIsActiveParticipant = CrossExperienceVoice.Hooks.useIsActiveParticipant
local useIsParticipantMuted = CrossExperienceVoice.Hooks.useIsParticipantMuted
local Parent_3 = script.Parent.Parent.Parent
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local FFlagTokenizeUnibarConstantsWithStyleProvider = (require(Parent_3.ChromeShared.Flags)).FFlagTokenizeUnibarConstantsWithStyleProvider
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local u69 = game:DefineFastInt("PartyMicVoiceIndicatorFrameBuffer", 3)

local function getLoadingIndicatorIcon(a1, a2, a3, a4, a5)
    -- Line: 28
    -- upvalues: VoiceChat (val)
    -- types: a2: boolean, a3: boolean, a4: boolean?, a5: number?
    if a3 and a1 and not a2 then
        if a4 then
            return VoiceChat.Utils.GetIcon("Unmuted", "MicLight", a5)
        end

        return VoiceChat.Utils.GetIcon("Unmuted0", "MicLight")
    end

    return VoiceChat.Utils.GetIcon("Muted", "MicLight")
end

function PartyMicIcon(a1)
    -- Line: 44
    -- upvalues: Players (val), useIsVoiceConnected (val), useParticipant (val), useIsActiveParticipant (val)
    -- upvalues: React (val), useIsParticipantMuted (val), HttpService (val)
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), u69 (val), RunService (val)
    -- upvalues: getLoadingIndicatorIcon (val), ImageSetLabel (val)
    local UserId = Players and Players.LocalPlayer and Players.LocalPlayer.UserId or -1
    local u9 = useIsVoiceConnected()
    local u13 = useParticipant(UserId)
    local u16 = useIsActiveParticipant(UserId)
    local u20 = React.useRef(u16)
    local u25 = useIsParticipantMuted(UserId) == true
    local u29 = React.useRef(0)
    local u33, u34 = React.useState(0)
    local u39 = React.useMemo(
        function() -- Line: 53; upvalues: HttpService (upval)
            return HttpService:GenerateGUID()
        end,
        {}
    )
    local ICON_SIZE = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        36
    else
        UnibarStyle.use().ICON_SIZE
    local v1 = {u13}

    React.useEffect(
        function() -- Line: 66; upvalues: u13 (val), a1 (val)
            if u13 then
                a1.isLocalPlayerMutedSignal:fire(u13.isMuted)
            end
        end,
        v1
    )

    v1 = {u9}
    React.useEffect(
        function() -- Line: 72; upvalues: a1 (val), u9 (val)
            a1.isVoiceConnectedSignal:fire(u9)
        end,
        v1
    )

    local u77 = React.useCallback(
        function() -- Line: 76; upvalues: u20 (val), u29 (val), u69 (upval), u34 (val)
            if u20.current then
                local current = u29.current

                if u69 < current then
                    u34(math.random())

                    u29.current = 0

                    return
                end

                u29.current = u29.current + 1
            end
        end,
        {}
    )
    local v2 = {u16}

    React.useEffect(
        function() -- Line: 87; upvalues: u20 (val), u16 (val)
            u20.current = u16
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 91; upvalues: RunService (upval), u39 (val), u77 (val)
            RunService:BindToRenderStep(u39, 1, u77)
            return function() -- Line: 94; upvalues: RunService (upval), u39 (upval)
                RunService:UnbindFromRenderStep(u39)
            end
        end,
        {}
    )

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
            Icon = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(ICON_SIZE, ICON_SIZE),
                    Image = React.useMemo(
                        function()
                            -- Line: 99
                            -- upvalues: getLoadingIndicatorIcon (upval), u13 (val), u25 (val), u9 (val), u16 (val)
                            -- upvalues: u33 (val)
                            return getLoadingIndicatorIcon(u13, u25, u9, u16, u33)
                        end,
                        {u13, u25, u9, u16, u33}
                    ),
                },
                {
                    React.createElement(
                        "UICorner",
                        {Name = "Corner", CornerRadius = UDim.new(1, 0)}
                    ),
                }
            ),
        }
    )
end

return PartyMicIcon