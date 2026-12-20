-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.GenerateConversations
-- Decompile time: 2.08 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Cryo = require(Parent.Cryo)

return {
    init = function() -- Line: 11; upvalues: Cryo (val)
        local function generate(a1) -- Line: 12
            return {
                presenceImage = "",
                alias = "(alias)",
                id = a1,
                title = string.format("default dog chat no. %d", a1),
                thumbnails = {"rbxassetid://2610133241"},
                messages = {
                    keys = {"messageId"},
                    values = {messageId = {content = "a message placeholder 🎷🐛"}},
                },
                shortRelativeTime = "now+" .. a1,
            }
        end

        local u1 = {}

        for i = 0, 200 do
            table.insert(u1, (generate(i)))
        end

        return {
            getItemList = function() -- Line: 38; upvalues: u1 (val)
                return u1
            end,
            loadNext = function(a1) -- Line: 42; upvalues: Cryo (upval), generate (val)
                return Cryo.List.join(
                    a1,
                    {(generate(a1[#a1].id + 1))}
                )
            end,
            loadPrevious = function(a1) -- Line: 46; upvalues: Cryo (upval), generate (val)
                return Cryo.List.join(
                    {(generate(a1[1].id - 1))},
                    a1
                )
            end,
        }
    end,
}