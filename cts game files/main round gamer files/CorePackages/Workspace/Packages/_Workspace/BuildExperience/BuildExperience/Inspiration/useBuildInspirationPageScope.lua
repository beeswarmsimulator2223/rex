-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.useBuildInspirationPageScope
-- Decompile time: 10.39 ms

local Players = game:GetService("Players")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(Parent.SduiCoreSystem)

local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local chatConstants = require(BuildExperience.Chat.chatConstants)

require(BuildExperience.Chat.chatTypes)

local GetBuildPromptDraftStore = require(BuildExperience.Stores.GetBuildPromptDraftStore)
local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local BuildInspirationPageScopeFields = require(script.Parent.BuildInspirationPageScopeFields)
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef

local function usePageScopeFunction(a1, a2, a3) -- Line: 29; upvalues: React (val); types: a2: string
    local v1 = {a1, a2, a3}
    React.useEffect(
        function() -- Line: 30; upvalues: a1 (val), a3 (val), a2 (val)
            if a1 ~= nil and a3 ~= nil then
                local v1 = a2
                a1.set(
                    v1,
                    function() -- Line: 35; upvalues: a3 (upval)
                        return a3
                    end
                )

                return function() -- Line: 38; upvalues: a1 (upval), a2 (upval), a3 (upval)
                    if (a1.get(a2)) == a3 then
                        a1.set(a2, nil)
                    end
                end
            end

            return nil
        end,
        v1
    )
end

return function(a1, a2)
    -- Line: 51
    -- upvalues: usePageScopeRef (val), React (val), GetBuildPromptDraftStore (val), chatConstants (val), Players (val)
    -- upvalues: BuildInspirationConstants (val), BuildInspirationPageScopeFields (val)
    -- types: a1: string, a2: table
    local u4 = usePageScopeRef(a1)
    local onOpenChat = a2.onOpenChat
    local v1 = {onOpenChat}
    local u11 = React.useMemo(
        function()
            -- Line: 56
            -- upvalues: onOpenChat (val), GetBuildPromptDraftStore (upval), chatConstants (upval), Players (upval)
            -- upvalues: BuildInspirationConstants (upval)
            if onOpenChat == nil then
                return nil
            end

            return function(a1)
                -- Line: 60
                -- upvalues: GetBuildPromptDraftStore (upval), onOpenChat (upval), chatConstants (upval)
                -- upvalues: Players (upval), BuildInspirationConstants (upval)
                -- types: a1: string
                (GetBuildPromptDraftStore()).queueDraft({text = a1})

                onOpenChat(
                    {
                        isNewGameTarget = true,
                        experienceName = chatConstants.BUILD_CHAT_PAGE_TITLE,
                        creatorName = if not Players.LocalPlayer then nil else Players.LocalPlayer.Name,
                    },
                    BuildInspirationConstants.ChatOpenSource
                )
            end
        end,
        v1
    )
    local OpenChatWithPrompt = BuildInspirationPageScopeFields.OpenChatWithPrompt
    local v2 = {u4, OpenChatWithPrompt, u11}

    React.useEffect(
        function() -- Line: 30; upvalues: u4 (val), u11 (val), OpenChatWithPrompt (val)
            if u4 ~= nil and u11 ~= nil then
                local v1 = OpenChatWithPrompt
                u4.set(
                    v1,
                    function() -- Line: 35; upvalues: u11 (upval)
                        return u11
                    end
                )

                return function() -- Line: 38; upvalues: u4 (upval), OpenChatWithPrompt (upval), u11 (upval)
                    if (u4.get(OpenChatWithPrompt)) == u11 then
                        u4.set(OpenChatWithPrompt, nil)
                    end
                end
            end

            return nil
        end,
        v2
    )

    local OpenSeeMore = BuildInspirationPageScopeFields.OpenSeeMore
    local onOpenSeeMore = a2.onOpenSeeMore
    local v3 = {u4, OpenSeeMore, onOpenSeeMore}

    React.useEffect(
        function() -- Line: 30; upvalues: u4 (val), onOpenSeeMore (val), OpenSeeMore (val)
            if u4 ~= nil and onOpenSeeMore ~= nil then
                local v1 = OpenSeeMore
                u4.set(
                    v1,
                    function() -- Line: 35; upvalues: onOpenSeeMore (upval)
                        return onOpenSeeMore
                    end
                )

                return function() -- Line: 38; upvalues: u4 (upval), OpenSeeMore (upval), onOpenSeeMore (upval)
                    if (u4.get(OpenSeeMore)) == onOpenSeeMore then
                        u4.set(OpenSeeMore, nil)
                    end
                end
            end

            return nil
        end,
        v3
    )
end