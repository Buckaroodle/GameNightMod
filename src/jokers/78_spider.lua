SMODS.Joker {
    key = 'spider',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'hand_type',
        'perma_bonus',
        'mult'
    },
    --unlocked = false,
    pos = {
        x = 8,
        y = 1
    },
    config = {
        extra = {
            mult = 8,
            poker_hand = 'Straight Flush'
        }
    },
    rarity = 2,
    cost = 7,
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
            context.other_card.ability.perma_mult = (context.other_card.ability.perma_mult or 0) + card.ability.extra.mult
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
    end
}