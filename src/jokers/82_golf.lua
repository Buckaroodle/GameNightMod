SMODS.Joker {
    key = 'golf',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'chips'
    },
    --unlocked = false,
    pos = {
        x = 7,
        y = 9
    },
    config = {
        extra = {
            chips = 40,
        }
    },
    rarity = 1,
    cost = 3,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips,
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main and #context.scoring_hand >= 2 then
            return {
                chips = card.ability.extra.chips
            }
        end
    end
}