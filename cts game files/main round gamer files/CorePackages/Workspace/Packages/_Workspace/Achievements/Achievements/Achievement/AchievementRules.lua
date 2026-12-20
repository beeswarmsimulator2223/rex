-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.Achievement.AchievementRules
-- Decompile time: 3.49 ms

return {
    AchievementPollster = function(a1) -- Line: 8; types: a1: number
        return a1 >= 5
    end,
    AchievementMarathon = function(a1) -- Line: 11; types: a1: number
        return a1 >= 3600
    end,
    Achievement20DayRoll = function(a1) -- Line: 14; types: a1: number
        return a1 >= 20
    end,
    Achievement10DayRoll = function(a1) -- Line: 17; types: a1: number
        return a1 >= 10
    end,
    Achievement3DayRoll = function(a1) -- Line: 20; types: a1: number
        return a1 >= 3
    end,
    AchievementFoursCompany = function(a1) -- Line: 23; types: a1: number
        return a1 >= 3
    end,
    AchievementOneNameManyFaces = function(a1) -- Line: 26; types: a1: boolean
        return a1
    end,
    AchievementStrengthInNumbers = function(a1) -- Line: 3; types: a1: number
        return a1 >= 0
    end,
    AchievementTrailblazer = function(a1) -- Line: 30; types: a1: number
        return a1 >= 15
    end,
    AchievementExplorer = function(a1) -- Line: 33; types: a1: number
        return a1 >= 5
    end,
    AchievementScout = function(a1) -- Line: 36; types: a1: number
        return a1 >= 1
    end,
}