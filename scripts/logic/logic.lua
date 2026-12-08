function has(item)
    return Tracker:ProviderCountForCode(item) > 0
end

function has_not(item)
    return Tracker:ProviderCountForCode(item) == 0
end


-- Visibility Rules
function hasGoalOfAtLeastMechanicalBosses()
    return true
end

function hasGoalOfAtLeastPlantera()
    return has("goal_plantera") or has("goal_golem") or has("goal_empress_of_light") or has("goal_lunatic_cultist") or has("goal_moon_lord") or has("goal_zenith")
end

function hasGoalOfAtLeastGolem()
    return has("goal_golem") or has("goal_empress_of_light") or has("goal_lunatic_cultist") or has("goal_moon_lord") or has("goal_zenith")
end

function hasGoalOfAtLeastEmpressOfLight()
    return has("goal_empress_of_light") or has("goal_lunatic_cultist") or has("goal_moon_lord") or has("goal_zenith")
end

function hasGoalOfAtLeastLunaticCultist()
    return has("goal_lunatic_cultist") or has("goal_moon_lord") or has("goal_zenith")
end

function hasGoalOfAtLeastMoonLord()
    return has("goal_moon_lord") or has("goal_zenith")
end

function hasGoalOfAtLeastZenith()
    return has("goal_zenith")
end

function hasAchievementsEarly()
    return has("achievements_early")
end

function hasAchievementsNormal()
    return has("achievements_normal")
end

function hasAchievementsGrindy()
    return has("achievements_grindy")
end

function hasAchievementsFishing()
    return has("achievements_fishing")
end
