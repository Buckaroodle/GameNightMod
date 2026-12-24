SMODS.Joker {
    key = 'dead_hand',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'hands',
        'destroy_card'
    },
    --unlocked = false,
    pos = {
        x = 7,
        y = 4
    },
    soul_pos = {
        x = 7,
        y = 5
    },
    config = {
        extra = {
            hands = 1,
        }
    },
    rarity = 1,
    cost = 6,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.hands,
            }
        }
    end,
    calculate = function(self, card, context)
        if context.remove_playing_cards and context.removed and #context.removed > 0 then
            local hands_to_give = #context.removed * card.ability.extra.hands
            ease_hands_played(hands_to_give)
            card_eval_status_text(
                context.blueprint_card or card,
                "extra",
                nil,
                nil,
                nil,
                { message = localize({ type = "variable", key = "a_hands", vars = { card.ability.extra.hands } }) }
            )
            return nil, true
        end
    end
}