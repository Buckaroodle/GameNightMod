SMODS.Joker {
    key = 'squop',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'passive',
        'booster',
        'seals',
    },
    pos = {
        x = 8,
        y = 0
    },
    rarity = 2,
    cost = 6,
    blueprint_compat = false,
    calculate = function(self, card, context)
        if context.create_booster_card and not context.blueprint then
            if context.booster.ability.name:find('Standard') then
                local chosen_seal = SMODS.poll_seal {key = 'bgn_squop', guaranteed = true}
                return {
                    booster_create_flags = { set = "Playing Card", seal = chosen_seal, key_append = "bgn_fishwish" }
                }
            end
        end
    end
}