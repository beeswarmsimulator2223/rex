-- Script path: game:GetService("Chat").ClientChatModules.MessageCreatorModules.DefaultChatMessage
-- Decompile time: 9.86 ms

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local u23 = require(script.Parent:WaitForChild("Util"))

function CreateMessageLabel(a1, a2) -- Line: 6; upvalues: ChatSettings (val), u23 (val)
    local TagColor, v1, v2
    local FromSpeaker = a1.FromSpeaker
    local SpeakerDisplayName = if not ChatSettings.PlayerDisplayNamesEnabled then
        FromSpeaker
    else
        if not a1.SpeakerDisplayName then FromSpeaker else a1.SpeakerDisplayName
    local Message = a1.Message
    local ExtraData = a1.ExtraData or {}
    local Font = ExtraData.Font or ChatSettings.DefaultFont
    local TextSize = ExtraData.TextSize or ChatSettings.ChatWindowTextSize
    local NameColor = ExtraData.NameColor or ChatSettings.DefaultNameColor
    local ChatColor = ExtraData.ChatColor or ChatSettings.DefaultMessageColor
    local v3 = ExtraData.ChannelColor or ChatColor
    local Tags = ExtraData.Tags or {}
    local v4 = string.format("[%s]:", SpeakerDisplayName)

    u23:GetStringTextBounds(v4, Font, TextSize)

    local u167 = u23:GetNumberOfSpaces(v4, Font, TextSize) + 1
    local u322, u274 = u23:CreateBaseMessage("", Font, TextSize, ChatColor)
    local v5 = u23:AddNameButtonToBaseMessage(u274, NameColor, v4, FromSpeaker)
    local v6 = nil
    v4 = UDim2.new(0, 0, 0, 0)

    if a2 ~= a1.OriginalChannel then
        local v7 = string.format("{%s}", a1.OriginalChannel)
        v4 = UDim2.new(0, (u23:AddChannelButtonToBaseMessage(u274, v3, v7, a1.OriginalChannel)).Size.X.Offset + u23:GetStringTextBounds(" ", Font, TextSize).X, 0, 0)
        u167 = u167 + u23:GetNumberOfSpaces(v7, Font, TextSize) + 1
    end

    v3 = {}

    for k, v in pairs(Tags) do
        TagColor = v.TagColor or Color3.fromRGB(255, 0, 255)
        v2 = string.format("[%s] ", v.TagText or "???")
        v1 = u23:AddTagLabelToBaseMessage(u274, TagColor, v2)
        v1.Position = v4
        u167 = u167 + u23:GetNumberOfSpaces(v2, Font, TextSize)
        v4 = v4 + UDim2.new(0, v1.Size.X.Offset, 0, 0)

        table.insert(v3, v1)
    end

    v5.Position = v4

    local function UpdateTextFunction(a1_2) -- Line: 60; upvalues: a1 (val), u274 (val), u167 (ref)
        if a1.IsFiltered then
            u274.Text = (string.rep(" ", u167)) .. a1_2.Message
            return
        end

        local MessageLengthUtf8 = a1_2.MessageLengthUtf8 or a1_2.MessageLength
        u274.Text = (string.rep(" ", u167)) .. string.rep("_", MessageLengthUtf8)
    end

    UpdateTextFunction(a1)

    local v8 = {
        [v5] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
        [u274] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        },
    }

    for k2, i in pairs(v3) do
        string.format("Tag%d", k2)

        v8[i] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    if v6 then
        v8[v6] = {
            TextTransparency = {FadedIn = 0, FadedOut = 1},
            TextStrokeTransparency = {FadedIn = 0.75, FadedOut = 1},
        }
    end

    local v9, v10, v11 = u23:CreateFadeFunctions(v8)
    local v12 = {
        [u23.KEY_BASE_FRAME] = u322,
        [u23.KEY_BASE_MESSAGE] = u274,
        [u23.KEY_UPDATE_TEXT_FUNC] = UpdateTextFunction,
    }

    v12[u23.KEY_GET_HEIGHT] = function(a1) -- Line: 71; upvalues: u23 (upval), u274 (val), u322 (val)
        return u23:GetMessageHeight(u274, u322, a1)
    end

    v12[u23.KEY_FADE_IN] = v9
    v12[u23.KEY_FADE_OUT] = v10
    v12[u23.KEY_UPDATE_ANIMATION] = v11

    return v12
end

local v1 = {}
v1[u23.KEY_MESSAGE_TYPE] = ChatConstants.MessageTypeDefault
v1[u23.KEY_CREATOR_FUNCTION] = CreateMessageLabel

return v1