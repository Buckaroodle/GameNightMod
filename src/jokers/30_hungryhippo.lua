SMODS.Joker {
    key = 'hungryhippo',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'xmult',
        'joker'
    },
    pos = {
        x = 1,
        y = 6
    },
    config = {
        extra = {
            Xmult = 1,
            Xmult_gain = 1
        }
    },
    rarity = 2,
    cost = 6,
    perishable_compat = false,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.Xmult,
                card.ability.extra.Xmult_gain
            }
        }
    end,
    calculate = function(self, card, context)
        if context.setting_blind and not context.blueprint then
            local jokers_to_destroy = {}
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] ~= card and not SMODS.is_eternal(G.jokers.cards[i], card) and G.jokers.cards[i]:has_attribute('food') then
                    jokers_to_destroy[#jokers_to_destroy+1] = G.jokers.cards[i]
                end
            end
            for i = 1, #G.consumeables.cards do
                if G.consumeables.cards[i].ability.set == 'Joker' and G.consumeables.cards[i] ~= card and not SMODS.is_eternal(G.consumeables.cards[i], card) and G.consumeables.cards[i]:has_attribute('food') then
                    jokers_to_destroy[#jokers_to_destroy+1] = G.consumeables.cards[i]
                end
            end
            if #jokers_to_destroy > 0 then
                card.ability.extra.Xmult = card.ability.extra.Xmult + (card.ability.extra.Xmult_gain * #jokers_to_destroy)
                SMODS.destroy_cards(jokers_to_destroy)
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.MULT,
                }
            end
        end
        if context.joker_main then
            return {
                Xmult = card.ability.extra.Xmult
            }
        end
    end
}