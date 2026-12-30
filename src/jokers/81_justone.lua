SMODS.Joker {
    key = 'justone',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'mult',
        'perma_bonus'
    },
    pos = {
        x = 7,
        y = 10
    },
    config = {
        extra = {
            mult = 1,
        }
    },
    rarity = 1,
    cost = 3,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult,
            }
        }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            context.other_card.ability.perma_mult = (context.other_card.ability.perma_mult or 0) + card.ability.extra.mult
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
    end
}