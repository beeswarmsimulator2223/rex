-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.MessageCreatorModules.DefaultChatMessage
-- Decompile time: 15.01 ms

local success, err = pcall(function() -- Line: 8
    return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
local u5 = success and err
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local Util = require(script.Parent:WaitForChild("Util"))
local u36 = utf8.char(57344)

function IsPlayerVerified(a1) -- Line: 23; upvalues: Players (val)
    local PlayerByUserId = Players:GetPlayerByUserId(a1)

    if not PlayerByUserId then
        return false
    end

    local success, err = pcall(function() -- Line: 30; upvalues: PlayerByUserId (val)
        return PlayerByUserId.HasVerifiedBadge
    end)

    if success then
        return err
    end

    return false
end

function AppendVerifiedBadge(a1) -- Line: 37; upvalues: u36 (val)
    return a1 .. u36
end

function CreateMessageLabel(a1, a2, a3) -- Line: 41; upvalues: ChatSettings (val), Util (val), u5 (ref)
    local TagColor, v1, v2, v3
    local FromSpeaker = a1.FromSpeaker
    local SpeakerDisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
        FromSpeaker
    else
        if not a1.SpeakerDisplayName then FromSpeaker else a1.SpeakerDisplayName
    local SpeakerUserId = a1.SpeakerUserId

    if IsPlayerVerified(SpeakerUserId) then
        SpeakerDisplayName = AppendVerifiedBadge(SpeakerDisplayName)
    end

    local Message = a1.Message
    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local NameColor = ExtraData.NameColor or ChatSettings.DefaultNameColor
    local ChatColor = ExtraData.ChatColor or ChatSettings.DefaultMessageColor
    local v4 = ExtraData.ChannelColor or ChatColor
    local Tags = ExtraData.Tags or {}
    local v5 = string.format("[%s]:", SpeakerDisplayName)

    Util:GetStringTextBounds(v5, Font, TextSize)

    local u175 = Util:GetNumberOfSpaces(v5, Font, TextSize) + 1
    local u385, u332 = Util:CreateBaseMessage("", Font, TextSize, ChatColor)
    local u388 = Util:AddNameButtonToBaseMessage(u332, NameColor, v5, FromSpeaker)
    local v6 = nil
    local u166 = UDim2.new(0, 0, 0, 0)

    if a2 ~= a1.OriginalChannel then
        v1 = string.format("{%s}", a1.OriginalChannel)
        u166 = UDim2.new(0, (Util:AddChannelButtonToBaseMessage(u332, v4, v1, a1.OriginalChannel)).Size.X.Offset + Util:GetStringTextBounds(" ", Font, TextSize).X, 0, 0)
        u175 = u175 + Util:GetNumberOfSpaces(v1, Font, TextSize) + 1
    end

    v1 = {}

    for k, v in pairs(Tags) do
        TagColor = v.TagColor or Color3.fromRGB(255, 0, 255)
        v2 = string.format("[%s] ", v.TagText or "???")
        v3 = Util:AddTagLabelToBaseMessage(u332, TagColor, v2)
        v3.Position = u166
        u175 = u175 + Util:GetNumberOfSpaces(v2, Font, TextSize)
        u166 = u166 + UDim2.new(0, v3.Size.X.Offset, 0, 0)

        table.insert(v1, v3)
    end

    u388.Position = u166
    local u193 = false
    local u194 = nil

    if u5 then
        pcall(function() -- Line: 105; upvalues: u194 (ref), Util (upval), u332 (val), u166 (ref), u388 (val)
            u194 = Util:AddTranslationButtonToBaseMessage(u332)
            u166 = u166 + UDim2.new(0, u388.Size.X.Offset + 2, 0, 0)
            u194.Position = u166
        end)
    end

    local function useOriginalText(a1_2)
        -- Line: 112
        -- upvalues: u193 (ref), a1 (val), u332 (val), Util (upval), u175 (ref)
        u193 = false

        if a1.IsFiltered then
            u332.Text = (Util:CreateLeadingSpaces(u175)) .. Util:SanitizeForRichText(a1_2.Message)
            return
        end

        local MessageLengthUtf8 = a1_2.MessageLengthUtf8 or a1_2.MessageLength
        u332.Text = (Util:CreateLeadingSpaces(u175)) .. string.rep("_", MessageLengthUtf8)
    end

    local function useTranslatedText(a1)
        -- Line: 122
        -- upvalues: u194 (ref), u175 (ref), u193 (ref), useOriginalText (val), u332 (val), Util (upval)
        if u194 == nil then
            return
        end

        if u194.Visible == false then
            u175 = u175 + 6
        end

        u194.Visible = true
        u193 = true

        if a1.TranslatedMessage == "" then
            useOriginalText(a1)
            return
        end

        u332.Text = (Util:CreateLeadingSpaces(u175)) .. Util:SanitizeForRichText(a1.TranslatedMessage)
    end

    local function UpdateTextFunction_Chat(a1_2)
        -- Line: 142
        -- upvalues: a1 (val), u194 (ref), u175 (ref), u193 (ref), useOriginalText (val), u332 (val), Util (upval)
        a1.TranslatedMessage = a1_2.TranslatedMessage

        if not a1_2.TranslatedMessage then
            useOriginalText(a1_2)
            return
        end

        if u194 == nil then
            return
        end

        if u194.Visible == false then
            u175 = u175 + 6
        end

        u194.Visible = true
        u193 = true

        if a1_2.TranslatedMessage == "" then
            useOriginalText(a1_2)
            return
        end

        u332.Text = (Util:CreateLeadingSpaces(u175))
            .. Util:SanitizeForRichText(a1_2.TranslatedMessage)
    end

    local function UpdateTextFunction(a1_2)
        -- Line: 151
        -- upvalues: u5 (upval), a1 (val), u194 (ref), u175 (ref), u193 (ref), useOriginalText (val), u332 (val)
        -- upvalues: Util (upval)
        if not u5 then
            if a1.IsFiltered then
                u332.Text = (Util:CreateLeadingSpaces(u175)) .. Util:SanitizeForRichText(a1_2.Message)
                return
            end

            local MessageLengthUtf8 = a1_2.MessageLengthUtf8 or a1_2.MessageLength
            u332.Text = (Util:CreateLeadingSpaces(u175)) .. string.rep("_", MessageLengthUtf8)

            return
        end

        a1.TranslatedMessage = a1_2.TranslatedMessage

        if not a1_2.TranslatedMessage then
            useOriginalText(a1_2)
            return
        end

        if u194 == nil then
            return
        end

        if u194.Visible == false then
            u175 = u175 + 6
        end

        u194.Visible = true
        u193 = true

        if a1_2.TranslatedMessage == "" then
            useOriginalText(a1_2)
            return
        end

        u332.Text = (Util:CreateLeadingSpaces(u175))
            .. Util:SanitizeForRichText(a1_2.TranslatedMessage)
    end

    local function toggleTranslation()
        -- Line: 164
        -- upvalues: u193 (ref), a1 (val), u194 (ref), u175 (ref), useOriginalText (val), u332 (val), Util (upval)
        -- upvalues: a3 (val)
        if u193 or not a1.TranslatedMessage then
            useOriginalText(a1)
        else
            local v1 = a1

            if u194 ~= nil then
                if u194.Visible == false then
                    u175 = u175 + 6
                end

                u194.Visible = true
                u193 = true

                if v1.TranslatedMessage ~= "" then
                    u332.Text = (Util:CreateLeadingSpaces(u175))
                        .. Util:SanitizeForRichText(v1.TranslatedMessage)
                else
                    useOriginalText(v1)
                end
            end
        end

        if a3 then
            a3()
        end
    end

    if u5 and u194 ~= nil then
        local u219 = u194.MouseButton1Click:connect(function()
            -- Line: 176
            -- upvalues: u193 (ref), a1 (val), u194 (ref), u175 (ref), useOriginalText (val), u332 (val), Util (upval)
            -- upvalues: a3 (val)
            if u193 or not a1.TranslatedMessage then
                useOriginalText(a1)
            else
                local v1 = a1

                if u194 ~= nil then
                    if u194.Visible == false then
                        u175 = u175 + 6
                    end

                    u194.Visible = true
                    u193 = true

                    if v1.TranslatedMessage ~= "" then
                        u332.Text = (Util:CreateLeadingSpaces(u175))
                            .. Util:SanitizeForRichText(v1.TranslatedMessage)
                    else
                        useOriginalText(v1)
                    end
                end
            end

            if a3 then
                a3()
            end
        end)
        local u220 = nil
        u220 = (u194.Changed:connect(function(a1) -- Line: 181; upvalues: u219 (val), u220 (ref)
            if a1 == "Parent" then
                u219:Disconnect()
                u220:Disconnect()
            end
        end))
    end

    UpdateTextFunction(a1)

    v3 = {
        [u388] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    if u5 and u194 ~= nil then
        v3[u194] = {ImageTransparency = {FadedIn = 0, FadedOut = 1}}
    end

    v3[u332] = {
        TextTransparency = {FadedIn = 0, FadedOut = 1},
        TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
    }

    for k2, i in pairs(v1) do
        string.format("Tag%d", k2)

        v3[i] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    if v6 then
        v3[v6] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    local v7, v8, v9 = Util:CreateFadeFunctions(v3)
    local v10 = {
        [Util.KEY_BASE_FRAME] = u385,
        [Util.KEY_BASE_MESSAGE] = u332,
        [Util.KEY_UPDATE_TEXT_FUNC] = UpdateTextFunction,
    }

    v10[Util.KEY_GET_HEIGHT] = function(a1) -- Line: 191; upvalues: Util (upval), u332 (val), u385 (val)
        return Util:GetMessageHeight(u332, u385, a1)
    end

    v10[Util.KEY_FADE_IN] = v7
    v10[Util.KEY_FADE_OUT] = v8
    v10[Util.KEY_UPDATE_ANIMATION] = v9

    return v10
end

local v1 = {}
v1[Util.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeDefault
v1[Util.KEY_CREATOR_FUNCTION] = CreateMessageLabel

return v1