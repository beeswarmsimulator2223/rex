-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Benchmarks["TranslatedTextMessage.bench"]
-- Decompile time: 5.26 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local render = (require(Parent.Dev.ReactTestingLibrary)).render
local BenchmarkUtils = require(Parent.Dev.BenchmarkUtils)
local benchFile = BenchmarkUtils.benchFile
local benchmarkWarm = BenchmarkUtils.benchmarkWarm
local benchmarkInstanceCount = BenchmarkUtils.benchmarkInstanceCount
local Config = require(ExpChat.Config)
local Helpers = ExpChat.ChatWindow.Helpers
local getMessageSettings = require(Helpers.getMessageSettings)
local getMessageText = require(Helpers.getMessageText)
local TranslatedTextMessageV2 = require(ExpChat.ChatWindow.UI.TranslatedTextMessageV2)
local u40 = {
    FontFace = Config.ChatWindowFont,
    TextColor3 = Config.ChatWindowTextColor3,
    TextSize = Config.ChatWindowTextSize,
    TextStrokeColor3 = Config.ChatWindowTextStrokeColor,
    TextStrokeTransparency = Config.ChatWindowTextStrokeTransparency,
    BackgroundColor3 = Config.ChatWindowBackgroundColor3,
    BackgroundTransparency = Config.ChatWindowBackgroundTransparency,
}

local function createMessageElement(a1)
    -- Line: 34
    -- upvalues: getMessageSettings (val), u40 (val), React (val), TranslatedTextMessageV2 (val), getMessageText (val)
    -- types: a1: table?
    local v1 = {
        text = "Sample text chat message text!",
        translation = "Exemple de texte de message de chat !",
        useTranslation = false,
        prefixText = "<font color=\"#FFA500\">PrefixText</font>",
        isUserVerified = false,
        isSpatialUIEnabled = false,
        isTrustedConnection = false,
        wasRewritten = false,
        isRewriteWindowOpen = false,
    }

    if a1 then
        for i, j in a1 do
            v1[i] = j
        end
    end

    local v2 = {
        current = {
            userId = 0,
            messageId = "0",
            text = v1.text,
            translation = v1.translation,
            useTranslation = v1.useTranslation,
            prefixText = v1.prefixText,
            chatWindowMessageProperties = v1.chatWindowMessageProperties,
        },
    }
    local v3 = getMessageSettings(v2.current, u40)

    return React.createElement(
        TranslatedTextMessageV2,
        {
            chatWindowSettings = u40,
            textTransparency = React.createBinding(0),
            onTextMessageLabelButtonActivated = function() -- Line: 71
            end,
            isSpatialUIEnabled = v1.isSpatialUIEnabled,
            originalBodyText = React.createBinding(getMessageText(v2.current.useTranslation, v3.translation, v3.text)),
            originalPrefixText = React.createBinding(v3.prefixText or ""),
            shouldShowTranslationToggle = React.createBinding(false),
            bodyTextProperties = React.createBinding(v3.bodyTextProperties),
            prefixTextProperties = React.createBinding(v3.prefixTextProperties),
            layoutOrder = React.createBinding(0),
            visible = React.createBinding(true),
            isUserVerified = React.createBinding(v1.isUserVerified),
            message = v2,
            isTrustedConnection = React.createBinding(v1.isTrustedConnection),
            wasRewritten = React.createBinding(v1.wasRewritten),
            isRewriteWindowOpen = React.createBinding(v1.isRewriteWindowOpen),
            chatWindowTransparencyBindable = React.createBinding(0),
            arButtonPadding = React.createBinding(UDim.new(0, 0)),
        }
    )
end

local function messageList(a1)
    -- Line: 93
    -- upvalues: createMessageElement (val), React (val), Foundation (val)
    -- types: a1: table?
    local v1 = {}

    for i = 1, 50 do
        v1[i] = (createMessageElement(a1))
    end

    return React.createElement(
        Foundation.FoundationProvider,
        {device = "Desktop", colorMode = "Dark"},
        {
            List = React.createElement(
                "Frame",
                {Size = UDim2.fromScale(1, 1)},
                v1
            ),
        }
    )
end

local u51 = messageList()
local u54 = messageList({useTranslation = true})
local u57 = messageList({isUserVerified = true})

benchFile(
    script,
    function()
        -- Line: 110
        -- upvalues: benchmarkWarm (val), render (val), u51 (val), u54 (val), u57 (val), benchmarkInstanceCount (val)
        benchmarkWarm(
            ("Render %* TranslatedTextMessages"):format(50),
            function() -- Line: 111; upvalues: render (upval), u51 (upval)
                render(u51):unmount()
            end
        )

        benchmarkWarm(
            ("Render %* TranslatedTextMessages with translation"):format(50),
            function() -- Line: 115; upvalues: render (upval), u54 (upval)
                render(u54):unmount()
            end
        )

        benchmarkWarm(
            ("Render %* TranslatedTextMessages (verified user)"):format(50),
            function() -- Line: 119; upvalues: render (upval), u57 (upval)
                render(u57):unmount()
            end
        )

        benchmarkInstanceCount(("Mount %* TranslatedTextMessages"):format(50), u51)
    end
)