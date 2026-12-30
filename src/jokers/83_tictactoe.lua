SMODS.Joker {
    key = 'tictactoe',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'chips'
    },
    --unlocked = false,
    pos = {
        x = 7,
        y = 8
    },
    config = {
        extra = {
            chips = 70,
        }
    },
    rarity = 1,
    cost = 4,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips,
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main and #context.scoring_hand >= 3 then
            return {
                chips = card.ability.extra.chips
            }
        end
    end
}