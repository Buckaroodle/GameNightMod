SMODS.Joker {
    key = 'dominanttrait',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'xmult',
        'joker'
    },
    pos = {
        x = 0,
        y = 2
    },
    config = {
        extra = {
            Xmult = 2.5
        }
    },
    rarity = 3,
    cost = 7,
    --blueprint_compat = false,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.Xmult
            }
        }
    end,

    set_ability = function(self, card, initial)
        card:set_eternal(true)
    end,

    calculate = function(self, card, context)
        --[[if context.card_added or context.buying_self then
            G.E_MANAGER:add_event(Event({
            func = function() 
                for _, jokers in ipairs(G.jokers.cards) do
                    if jokers.config.center.eternal_compat == true then
                        jokers:add_sticker("eternal", true)
                    end
                end
                for i = 1, #G.consumeables.cards do
                    if G.consumeables.cards[i].ability.set == 'Joker' and G.consumeables.cards[i].config.center.eternal_compat == true then
                        G.consumeables.cards[i]:add_sticker("eternal", true)
                    end
                end
                return true 
            end,
            }))
        end]]
        if context.end_of_round and context.game_over == false and context.main_eval and context.beat_boss then
            local eligible_jokers = {}
            for _, joker in ipairs(G.jokers.cards) do
                if joker.config.center.eternal_compat == true and not SMODS.is_eternal(joker, self) then
                    eligible_jokers[#eligible_jokers+1] = joker
                    --joker:add_sticker("eternal", true)
                end
            end
            if #eligible_jokers > 0 then
                local chosen_joker = pseudorandom_element(eligible_jokers, 'bgn_dominanttrait')
                chosen_joker:add_sticker("eternal", true)
            end
        end
        if context.joker_main then
            return {
                Xmult = card.ability.extra.Xmult
            }
        end
    end,

    in_pool = function(self, args)
        if args.source == 'sho' or args.source == 'buf' then
            return true
        else
            return false
        end
    end
}