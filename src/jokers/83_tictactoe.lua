SMODS.Joker {
    key = 'tictactoe',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'hand_type',
        'mult'
    },
    --unlocked = false,
    pos = {
        x = 7,
        y = 8
    },
    config = {
        extra = {
            mult = 3,
            poker_hand = 'Three of a Kind'
        }
    },
    rarity = 1,
    cost = 3,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult,
                localize(card.ability.extra.poker_hand, 'poker_hands')
            }
        }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and next(context.poker_hands[card.ability.extra.poker_hand]) then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}