SMODS.Joker {
    key = 'gomoku',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'hand_type',
        'mult'
    },
    --unlocked = false,
    pos = {
        x = 7,
        y = 7
    },
    config = {
        extra = {
            mult = 5,
            poker_hand = 'Five of a Kind'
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
    end,
    in_pool = function(self, args)
        local hand_types = {'Five of a Kind', 'Flush Five'}
        for i = 1, #hand_types do
            if hand_types[i].played and hand_types[i].played > 0 then
                return true
            end
        end
        return false
    end
}