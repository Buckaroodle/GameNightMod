SMODS.Joker {
    key = 'gomoku',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'mult'
    },
    --unlocked = false,
    pos = {
        x = 7,
        y = 7
    },
    config = {
        extra = {
            mult = 15,
        }
    },
    rarity = 1,
    cost = 4,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult,
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main and #context.scoring_hand >= 5 then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}