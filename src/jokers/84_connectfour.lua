SMODS.Joker {
    key = 'connectfour',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'hand_type',
        'chips'
    },
    --unlocked = false,
    pos = {
        x = 7,
        y = 6
    },
    config = {
        extra = {
            chips = 40,
            poker_hand = 'Four of a Kind'
        }
    },
    rarity = 1,
    cost = 3,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips,
                localize(card.ability.extra.poker_hand, 'poker_hands')
            }
        }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and next(context.poker_hands[card.ability.extra.poker_hand]) then
            return {
                chips = card.ability.extra.chips
            }
        end
    end
}