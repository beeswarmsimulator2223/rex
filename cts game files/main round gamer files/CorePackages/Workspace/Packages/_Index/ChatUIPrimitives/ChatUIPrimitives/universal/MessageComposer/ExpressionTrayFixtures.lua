-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageComposer.ExpressionTrayFixtures
-- Decompile time: 1.11 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
require(ChatUIPrimitives.UniversalMessage.Types)

local v1 = {
    quickWordsGroup = {
        categoryGroupId = "quick-words",
        name = "Quick Words",
        categories = {
            {
                categoryId = "general",
                name = "General",
                items = {
                    {content = {kind = "preset", presetId = "good-game", text = "Good game"}},
                    {content = {kind = "preset", presetId = "good-luck", text = "Good luck"}},
                    {content = {kind = "preset", presetId = "play-again", text = "Play again"}},
                },
            },
            {
                categoryId = "play-together",
                name = "Play together",
                items = {
                    {content = {kind = "preset", presetId = "want-to-play", text = "Want to play?"}},
                    {content = {kind = "preset", presetId = "join-me", text = "Join me"}},
                },
            },
        },
    },
    emojisGroup = {
        categoryGroupId = "emojis",
        name = "Emojis",
        categories = {
            {
                categoryId = "top-picks",
                name = "Top picks",
                items = {
                    {
                        content = {
                            kind = "emoji",
                            emojiId = "grinning-face",
                            unicode = "😀",
                            name = "grinning-face",
                        },
                    },
                    {
                        content = {
                            kind = "emoji",
                            emojiId = "waving-hand",
                            unicode = "👋",
                            name = "waving-hand",
                        },
                    },
                    {
                        content = {kind = "emoji", emojiId = "thumbs-up", unicode = "👍", name = "thumbs-up"},
                    },
                    {
                        content = {
                            kind = "emoji",
                            emojiId = "party-popper",
                            unicode = "🎉",
                            name = "party-popper",
                        },
                    },
                },
            },
        },
    },
}
v1.enabledCatalog = {status = "enabled", categoryGroups = {v1.quickWordsGroup, v1.emojisGroup}}
v1.disabledCatalog = {status = "disabled", categoryGroups = {}}
v1.quickWordsOnlyCatalog = {status = "enabled", categoryGroups = {v1.quickWordsGroup}}
v1.emojisOnlyCatalog = {status = "enabled", categoryGroups = {v1.emojisGroup}}

return v1